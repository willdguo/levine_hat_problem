import Levine.ChartWalshPageSix

/-!
A full six-dimensional page has four variable blocks of four bits.
Each of the sixteen summands uses the XOR of a subset of these blocks.
Pairing subsets that differ by one block lets the two tables be summed
before adding the remaining address bits. At every intermediate sum we
check a bound that prevents carries between packed digits.

Each leaf of the expression tree records a label and a choice of blocks.
The path from the root to the leaf gives a linear map from page positions
to four-bit indices. Testing these maps on coordinate vectors identifies
the multiset of summands with that of the original page checker.
-/
namespace Levine.LocalDoubleCut.Six.Page.Merge

open Grid ChartWalsh SevenProduct.Packed PhysicalCutMasks
open ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle GraphCutSpan.Kernel
open GraphicMinor.Codes (Code xor unit fromNat)
open private run from Levine.LocalDoubleGrid
open private total from Levine.ChartWalshBundle
open private support from Levine.ChartWalshPageBound
open private scan from Levine.LocalDoubleFull

set_option maxHeartbeats 1400000
set_option maxRecDepth 32768

structure Key where
  label : Label
  blocks : List ℕ
  deriving DecidableEq

structure Read (d : ℕ) where
  key : Key
  point : Code d → Code 4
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
  | row (key : Key) : Tree 4
  | grow {e d} (small : e ≤ d) (moves : List (Move d)) (prev : Tree e) : Tree d
  | plus {d} (left right : Tree d) : Tree d

def trace : {d : ℕ} → Tree d → List (Read d)
  | _, .row k => [⟨k,id,fun _ _ => rfl⟩]
  | _, .grow _ ms t => (trace t).map (pull ms)
  | _, .plus a b => trace a ++ trace b

def eval (bank : Key → ℕ) : {d : ℕ} → Tree d → ℕ
  | _, .row k => bank k
  | d, .grow (e:=e) _ ms t => run ms (Lanes.tile (5+e) (eval bank t) (d-e))
  | _, .plus a b => eval bank a + eval bank b

def fetch (bank : Key → ℕ) (i : Code d) (a : Read d) :=
  digit (bank a.key) (a.point i).val

private theorem eval_digit (bank : Key → ℕ)
    (small : ∀ k (i : Code 4), digit (bank k) i.val < 2^28)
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

def rows (rot : List (Move (4+4))) (y : Code 8) (c : Exterior.Certificate) (k : Key) :=
  plane rot ([] : List (Move 4)) (Pages.page 4 (combine 2 y k.blocks).val (slim 6 c)) k.label

private theorem rows_read {rot : List (Move (4+4))} (ok : Rotates (r:=4) rot)
    (y : Code 8) (c : Exterior.Certificate) (k : Key) (i : Code 4) :
    digit (rows rot y c k) i.val =
      digit (Pages.page 4 (combine 2 y k.blocks).val (slim 6 c)) (cell k.label i).val := by
  rw [rows,plane_read ok (le_refl 4)]
  have h : fromNat 4 (perm [] i).val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
  rw [h]

private theorem rows_small {rot : List (Move (4+4))} (ok : Rotates (r:=4) rot)
    (y : Code 8) (c : Exterior.Certificate) (k : Key) (i : Code 4) :
    digit (rows rot y c k) i.val < 2^28 := by
  rw [rows_read ok,Pages.page_read]
  have bound (h : Code 2) (z : Code 8) : 2^(4+4)*h.val+z.val < 2^(6+4) := by
    have a := h.isLt
    have b := z.isLt
    omega
  exact slim_lt 6 c ⟨_,bound _ _⟩

def target (l : Pages.Layout 24 16) (sc : Scheme 24) : List (Read 16) :=
  sc.routes.map fun q =>
    let bs := (l.routes q.blocks).blocks
    ⟨⟨labelSum sc.basis q.blocks,bs⟩, fun x => combine 4 x bs, fun i j => combine_xor 4 i j bs⟩

def valid (l : Pages.Layout 24 16) (sc : Scheme 24) (t : Tree 16) :=
  (sc.routes.length == 16) && decide ((trace t).Perm (target l sc))

private theorem zeroTile (n : ℕ) : Lanes.tile 5 0 n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [Lanes.tile,ih]

variable {rot : List (Move (4+4))} {l : Pages.Layout 24 16}
  {sc : Scheme 24} {t : Tree 16}

private theorem eval_eq (ok : Rotates (r:=4) rot)
    (layout : Pages.valid 6 4 8 l sc = true) (accept : valid l sc t = true)
    (y : Code 8) (c : Exterior.Certificate) (x : Code 16) :
    digit (eval (rows rot y c) t) x.val =
      digit (aggregate 16 (Pages.sections 6 rot l sc y c)) x.val := by
  obtain ⟨size,agree⟩ := Bool.and_eq_true_iff.mp accept
  have eq := beq_iff_eq.mp size
  have permutes : (trace t).Perm (target l sc) := of_decide_eq_true agree
  have len : (trace t).length ≤ 16 := by rw [permutes.length_eq,target,List.length_map,eq]
  have count : (Pages.sections 6 rot l sc y c).length = 16 := by
    rw [Pages.sections,List.length_map,eq]
  have sum := total (support ok layout y c) (le_of_eq count) x
  rw [aggregate,count,show marker-16*offset=0 by decide,zeroTile,Nat.add_zero,sum.1,
    (eval_digit _ (rows_small ok y c) t len x).1,(permutes.map (fetch (rows rot y c) x)).sum_eq]
  rw [target,Pages.sections,List.map_map,List.map_map]
  congr 1
  apply List.map_congr_left
  intro q hq
  have p := List.all_eq_true.mp (Bool.and_eq_true_iff.mp layout).2 q hq
  have good := (Bool.and_eq_true_iff.mp p).1
  simp only [Function.comp_apply,fetch,rows_read ok,Pages.slice]
  rw [Route.readTable_eq ok (by decide) _ good]


def fast (t : Tree 16) (rot : List (Move (4+4))) (y : Code 8) (c : Exterior.Certificate) :=
  if fits 6 c then eval (rows rot y c) t else 0

def union (t : Tree 16) (rot : List (Move (4+4))) (y : Code 8) : List Exterior.Certificate → ℕ
  | [] => 0
  | c :: cs => fast t rot y c ||| union t rot y cs

private theorem prices_eq (ok : Rotates (r:=4) rot)
    (layout : Pages.valid 6 4 8 l sc = true) (accept : valid l sc t = true)
    (y : Code 8) (cs : List Exterior.Certificate) :
    Full.gather 16 (union t rot y cs) = Full.gather 16 (Pages.union 6 rot l sc y cs) := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < 2^16
  · let x : Code 16 := ⟨i,hi⟩
    change (Full.gather _ _).testBit x.val = (Full.gather _ _).testBit x.val
    rw [Full.gather_bit,Full.gather_bit]
    induction cs with
    | nil => rfl
    | cons c cs ih =>
      rw [union,Pages.union,Nat.testBit_or,Nat.testBit_or,ih]
      congr 1
      rw [fast,Pages.result]
      split
      · have h := congrArg (fun z : ℕ => z.testBit 31) (eval_eq ok layout accept y c x)
        simpa only [Lanes.digit_bit,decide_eq_true (by decide : 31 < 32),Bool.true_and] using h
      · rfl
  · simp only [Full.gather,Nat.testBit_mod_two_pow,decide_eq_false hi,Bool.false_and]

def balance (t : Tree 16) (rot : List (Move (4+4))) (cols : Full.Table 6 24)
    (l : Pages.Layout 24 16) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot) (y : Code 8) :=
  let cs := (bank y.val).filterMap (fun j => w.prices[j]?)
  let paid := Full.gather 16 (union t rot y cs)
  let keep := stackedPermitted 16 (planes cols l y) (ps y.val)
  keep ^^^ (keep &&& paid)

def test (t : Tree 16) (rot : List (Move (4+4))) (cols : Full.Table 6 24)
    (l : Pages.Layout 24 16) (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y : ℕ) :=
  scan (Pages.inspect 6 l sc guard addr y) 16 0
    (balance t rot cols l w bank ps (fromNat 8 y))

theorem test_eq (ok : Rotates (r:=4) rot)
    (layout : Pages.valid 6 4 8 l sc = true) (accept : valid l sc t = true)
    (cols : Full.Table 6 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) :
    test t rot cols l sc w bank ps guard addr =
      stackedTest rot cols l sc w bank ps guard addr := by
  funext y
  simp only [test,stackedTest,balance,stackedRemaining,prices_eq ok layout accept]

/-- Merge the rows for subsets that differ on one block. Each child table is
expanded by four address bits. On the second child, flip the low nibble by
the new four bits. -/
private def join8 (a b : Tree 4) : Tree 8 :=
  .plus (.grow (by decide) [] a) (.grow (by decide) [(4,0),(5,1),(6,2),(7,3)] b)

private def join12 (a b : Tree 8) : Tree 12 :=
  .plus (.grow (by decide) [] a) (.grow (by decide) [(8,0),(9,1),(10,2),(11,3)] b)

private def join16 (a b : Tree 12) : Tree 16 :=
  .plus (.grow (by decide) [] a) (.grow (by decide) [(12,0),(13,1),(14,2),(15,3)] b)

/-- The remaining block is already in the low nibble. Read the first
table at zero and the second table at the original nibble. -/
def standard : Tree 16 :=
  let a := join16
    (join12 (join8 (.row ⟨0,[]⟩) (.row ⟨2,[1]⟩))
            (join8 (.row ⟨4,[2]⟩) (.row ⟨6,[1,2]⟩)))
    (join12 (join8 (.row ⟨8,[3]⟩) (.row ⟨10,[1,3]⟩))
            (join8 (.row ⟨12,[2,3]⟩) (.row ⟨14,[1,2,3]⟩)))
  let b := join16
    (join12 (join8 (.row ⟨1,[0]⟩) (.row ⟨3,[0,1]⟩))
            (join8 (.row ⟨5,[0,2]⟩) (.row ⟨7,[0,1,2]⟩)))
    (join12 (join8 (.row ⟨9,[0,3]⟩) (.row ⟨11,[0,1,3]⟩))
            (join8 (.row ⟨13,[0,2,3]⟩) (.row ⟨15,[0,1,2,3]⟩)))
  .plus (.grow le_rfl [(0,0),(1,1),(2,2),(3,3)] a) b

end Levine.LocalDoubleCut.Six.Page.Merge
