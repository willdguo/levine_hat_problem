import Levine.ChartWalshPartialPrices

/-!
For a three-dimensional image the price sums depend on three six-bit
indices x, y, z. First merge the rows that differ on y, then on z.
The two resulting tables are read at (0,y,z) and (x,y,z). Only the
last layer needs a permutation of the full table. We verify every
resulting address map on the coordinate vectors using linearity.
-/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Payments.Triple

open ChartWalsh SevenProduct.Packed PhysicalCutMasks LocalDoubleCut.Grid
open LocalDoubleCut.Full
open GraphicMinor.Codes (Code xor unit fromNat)
open private run from Levine.LocalDoubleGrid
open private total from Levine.ChartWalshBundle

set_option maxHeartbeats 1400000
set_option maxRecDepth 32768

structure Read (d : ℕ) where
  key : Label
  point : Code d → Code 6
  linear : ∀ i j, point (xor i j) = xor (point i) (point j)

variable {e d : ℕ}

private def same (a b : Read d) :=
  decide (a.key = b.key) && (List.finRange d).all fun j => a.point (unit j) == b.point (unit j)

private theorem same_iff (a b : Read d) : same a b = true ↔ a = b := by
  constructor
  · intro h
    obtain ⟨key,coord⟩ := Bool.and_eq_true_iff.mp h
    have eq := of_decide_eq_true key
    have fn : a.point = b.point := funext (equal_of_unit _ _ a.linear b.linear fun j =>
      beq_iff_eq.mp (List.all_eq_true.mp coord j (List.mem_finRange _)))
    cases a
    cases b
    congr
  · rintro rfl
    simp [same]

instance : DecidableEq (Read d) := fun a b =>
  decidable_of_iff (same a b = true) (same_iff a b)

def pull (ms : List (Move d)) (a : Read e) : Read d where
  key := a.key
  point := fun i => a.point (fromNat e (perm ms i).val)
  linear := by
    intro i j
    rw [perm_xor]
    have h : fromNat e (xor (perm ms i) (perm ms j)).val =
        xor (fromNat e (perm ms i).val) (fromNat e (perm ms j).val) := by
      simpa only [Nat.shiftRight_zero] using slice_xor e 0 (perm ms i) (perm ms j)
    rw [h,a.linear]

inductive Tree : ℕ → Type
  | row (key : Label) : Tree 6
  | grow {e d} (small : e ≤ d) (moves : List (Move d)) (prev : Tree e) : Tree d
  | plus {d} (left right : Tree d) : Tree d

def trace : {d : ℕ} → Tree d → List (Read d)
  | _, .row k => [⟨k,id,fun _ _ => rfl⟩]
  | _, .grow _ ms t => (trace t).map (pull ms)
  | _, .plus a b => trace a ++ trace b

def eval (bank : Label → ℕ) : {d : ℕ} → Tree d → ℕ
  | _, .row k => bank k
  | d, .grow (e:=e) _ ms t => run ms (Lanes.tile (5+e) (eval bank t) (d-e))
  | _, .plus a b => eval bank a + eval bank b

def fetch (bank : Label → ℕ) (i : Code d) (a : Read d) :=
  digit (bank a.key) (a.point i).val

private theorem eval_digit (bank : Label → ℕ)
    (small : ∀ k (i : Code 6), digit (bank k) i.val < 2^28)
    (t : Tree d) (len : (trace t).length ≤ 16) (i : Code d) :
    digit (eval bank t) i.val = ((trace t).map (fetch bank i)).sum ∧
    digit (eval bank t) i.val ≤ (trace t).length*(2^28-1) := by
  induction t with
  | row k =>
    have bound := small k i
    simp only [eval,trace,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,Nat.add_zero,
      fetch,id_eq,List.length_cons,List.length_nil]
    exact ⟨True.intro, by omega⟩
  | @grow e d le ms t ih =>
    rw [trace,List.length_map] at len
    rw [eval,run_any,repeat_digit le,trace,List.length_map,List.map_map]
    exact ih len (fromNat e (perm ms i).val)
  | @plus d a b ia ib =>
    rw [trace,List.length_append] at len
    have fa := ia (by omega)
    have fb := ib (by omega)
    have safe (j : ℕ) (hj : j ≤ i.val) :
        digit (eval bank a) j + digit (eval bank b) j < wordBase := by
      let y : Code d := ⟨j,lt_of_le_of_lt hj i.isLt⟩
      have ha : digit (eval bank a) j ≤ (trace a).length*(2^28-1) := (fa y).2
      have hb : digit (eval bank b) j ≤ (trace b).length*(2^28-1) := (fb y).2
      unfold wordBase
      omega
    rw [eval,Lanes.digit_add _ _ _ safe,trace,List.map_append,List.sum_append,List.length_append]
    exact ⟨congrArg₂ Nat.add (fa i).1 (fb i).1,
      by rw [Nat.add_mul]; exact Nat.add_le_add (fa i).2 (fb i).2⟩


variable {rot : List (Move (6+4))} {sc : Scheme 18} {w : Plan}

private def join12 (a b : Tree 6) : Tree 12 :=
  .plus (.grow (by decide) [] a) (.grow (by decide)
    [(6,0),(7,1),(8,2),(9,3),(10,4),(11,5)] b)

private def join18 (a b : Tree 12) : Tree 18 :=
  .plus (.grow (by decide) [] a) (.grow (by decide)
    [(12,0),(13,1),(14,2),(15,3),(16,4),(17,5)] b)

def tree (sc : Scheme 18) : Tree 18 :=
  let f := fun bs => Tree.row (labelSum sc.basis bs)
  let a := join18 (join12 (f []) (f [1])) (join12 (f [2]) (f [1,2]))
  let b := join18 (join12 (f [0]) (f [0,1])) (join12 (f [0,2]) (f [0,1,2]))
  .plus (.grow le_rfl [(0,0),(1,1),(2,2),(3,3),(4,4),(5,5)] a) b

def rows (rot : List (Move (6+4))) (c : Exterior.Certificate) (s : Label) :=
  plane rot ([] : List (Move 6)) (slim 6 c) s

private theorem rows_read (ok : Rotates (r:=6) rot)
    (c : Exterior.Certificate) (s : Label) (i : Code 6) :
    digit (rows rot c s) i.val = digit (slim 6 c) (cell s i).val := by
  rw [rows,plane_read ok (le_refl 6)]
  have h : fromNat 6 (perm [] i).val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
  rw [h]

private theorem rows_small (ok : Rotates (r:=6) rot)
    (c : Exterior.Certificate) (s : Label) (i : Code 6) :
    digit (rows rot c s) i.val < 2^28 := by
  rw [rows_read ok]
  exact slim_lt _ _ _

def target (sc : Scheme 18) : List (Read 18) :=
  sc.routes.map fun q =>
    ⟨labelSum sc.basis q.blocks, fun x => combine 6 x q.blocks, fun i j => combine_xor 6 i j q.blocks⟩

def valid (sc : Scheme 18) :=
  sc.routes.all (Route.good 6) && (sc.routes.length == 8) &&
    decide ((trace (tree sc)).Perm (target sc))

def bonus := Lanes.tile 5 1073741824 18

private theorem safe_bonus (a : ℕ)
    (le : ∀ x : Code 18, digit a x.val ≤ 8*(2^28-1)) (x : Code 18) :
    digit (a + bonus) x.val = digit a x.val + digit bonus x.val := by
  apply Lanes.digit_add
  intro j hj
  let u : Code 18 := ⟨j,lt_of_le_of_lt hj x.isLt⟩
  have h : digit a j ≤ 8*(2^28-1) := le u
  rw [bonus,Lanes.tile_digit _ _ _ u.isLt (by decide)]
  unfold wordBase
  omega

private theorem eval_eq (ok : Rotates (r:=6) rot) (accept : valid sc = true)
    (c : Exterior.Certificate) (x : Code 18) :
    digit (eval (rows rot c) (tree sc) + bonus) x.val =
      digit (aggregate 18 (tables rot sc c)) x.val := by
  obtain ⟨first,agree⟩ := Bool.and_eq_true_iff.mp accept
  obtain ⟨good,size⟩ := Bool.and_eq_true_iff.mp first
  have eq := beq_iff_eq.mp size
  have permutes : (trace (tree sc)).Perm (target sc) := of_decide_eq_true agree
  have len : (trace (tree sc)).length = 8 := by rw [permutes.length_eq,target,List.length_map,eq]
  have count : (tables rot sc c).length = 8 := by rw [tables,List.length_map,eq]
  have support : bounded 18 (tables rot sc c) := by
    intro a ha i
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp ha
    rw [Route.readTable_eq ok (by decide) q (List.all_eq_true.mp good _ hq)]
    exact slim_lt _ _ _
  have base := total support (by omega)
  have result := eval_digit _ (rows_small ok c) (tree sc) (by omega)
  have bound (i : Code 18) : digit (tables rot sc c).sum i.val ≤ 8*(2^28-1) := by
    simpa only [count] using (base i).2
  have bound' (i : Code 18) : digit (eval (rows rot c) (tree sc)) i.val ≤ 8*(2^28-1) := by
    simpa only [len] using (result i).2
  rw [aggregate, count, show Lanes.tile 5 (marker - 8*offset) 18 = bonus from rfl,
    safe_bonus _ bound' x, safe_bonus _ bound x, (base x).1, (result x).1,
    (permutes.map (fetch (rows rot c) x)).sum_eq]
  rw [target,tables,List.map_map,List.map_map]
  apply congrArg (· + digit bonus x.val)
  apply congrArg List.sum
  apply List.map_congr_left
  intro q hq
  simp only [Function.comp_apply,fetch,rows_read ok]
  rw [Route.readTable_eq ok (by decide) _ (List.all_eq_true.mp good _ hq)]

def fast (rot : List (Move (6+4))) (sc : Scheme 18) (c : Exterior.Certificate) :=
  if fits 6 c then eval (rows rot c) (tree sc) + bonus else 0

def union (rot : List (Move (6+4))) (sc : Scheme 18) : List Exterior.Certificate → ℕ
  | [] => 0
  | c :: cs => fast rot sc c ||| union rot sc cs

private theorem prices_eq (ok : Rotates (r:=6) rot) (accept : valid sc = true)
    (cs : List Exterior.Certificate) :
    gather 18 (union rot sc cs) = gather 18 (Bundle.union rot sc cs) := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < 2^18
  · let x : Code 18 := ⟨i,hi⟩
    change (gather _ _).testBit x.val = (gather _ _).testBit x.val
    rw [gather_bit,gather_bit]
    induction cs with
    | nil => rfl
    | cons c cs ih =>
      rw [union, Bundle.union, Nat.testBit_or, Nat.testBit_or, ih]
      apply congrArg (fun b => b || (Bundle.union rot sc cs).testBit (32*x.val+31))
      rw [fast, Bundle.result]
      split
      · have h := congrArg (fun z : ℕ => z.testBit 31) (eval_eq ok accept c x)
        simpa only [Lanes.digit_bit,decide_eq_true (by decide : 31 < 32),Bool.true_and] using h
      · rfl
  · simp only [gather,Nat.testBit_mod_two_pow,decide_eq_false hi,Bool.false_and]

def check (rot : List (Move (6+4))) (sc : Scheme 18) (w : Plan)
    (indices : List ℕ) (z : ℕ) :=
  let cs := indices.filterMap (fun i => w.prices[i]?)
  (z &&& gather 18 (union rot sc cs)) == z

theorem checked (ok : Rotates (r:=6) rot) (accept : valid sc = true)
    {indices : List ℕ} {z : ℕ} (yes : check rot sc w indices z = true) :
    Payments.check rot sc w indices z = true := by
  simpa only [check, Payments.check, prices_eq ok accept] using yes

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Payments.Triple
