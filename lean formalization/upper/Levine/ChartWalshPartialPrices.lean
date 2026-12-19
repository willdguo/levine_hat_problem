import Levine.LocalDoubleFull

/-! A large image may need many packed price calculations. Check a
subset of addresses for each group of prices and combine these subsets
by union. The last check calls the guard at every address left over.
This lets the kernel release the large coefficient tables between
groups. The proposed subsets need neither be exact nor be disjoint. -/

namespace Levine

open private union from Levine.LocalDoubleFullMasks

private def paymentMask (xs : List (ℕ × List ℕ)) :=
  union (fun a : ℕ × List ℕ => union (fun j : ℕ => 2^j) a.2) xs

end Levine

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Payments

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven LocalDoubleCut.Grid
open PhysicalCutMasks PhysicalCutMasks.Exterior
open Bundle.Sparse LocalDoubleCut.Full
open Anchor Quotient QuotientBridge GraphicMinor RankEight.Fourier RankSeven.Ambient
open SevenProduct.Packed (digit)
open ChartWalsh
open GraphicMinor.Codes (Code vector fromNat)
open private union_bit from Levine.LocalDoubleFullMasks
open private list_sum from Levine.ChartWalshTotal
open private sum_eq from Levine.ChartWalshSparse
open scoped Classical BigOperators
set_option maxHeartbeats 1200000
open private used from Levine.ChartWalshCombined
open private force force_eq from Levine.ChartWalshSparse
open private scan scan_sound from Levine.LocalDoubleFull

variable {r k d : ℕ} {sc : Scheme d} {rot : List (Move (r+4))} {w : Plan}

/-- A convenient representation for a small proposed set of addresses.
The checks below concern the resulting mask, regardless of its encoding. -/
def sparse (d : ℕ) : ℕ → ℕ → ℕ
  | 0, _ => 0
  | n+1, z => (1 <<< (z % 2^d)) ||| sparse d n (z >>> d)

def read (packed j : ℕ) := (packed >>> (32*j)) % SevenProduct.Packed.wordBase

private theorem read_eq (packed j : ℕ) : read packed j = digit packed j := by
  rw [read, SevenProduct.Packed.digit, Nat.shiftRight_eq_div_pow, pow_mul]
  rfl

def value (r : ℕ) (sc : Scheme d) (c : Certificate) (i : Code d) (q : Route d) :=
  let z := cell (labelSum sc.basis q.blocks) (combine r i q.blocks)
  read (slim r c) z.val

def direct (r : ℕ) (sc : Scheme d) (c : Certificate) (i : Code d) :=
  fits r c && decide (sc.routes.length * offset ≤ (sc.routes.map (value r sc c i)).sum)

private theorem cast_sum (xs : List ℕ) :
    (xs.map (fun (x : ℕ) => (x : ℤ) - offset)).sum =
      (xs.sum : ℤ) - (xs.length : ℤ) * offset := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one, ih]
    ring

private theorem direct_nonnegative {T : Submodule Bit (Cube (r+4))}
    {p : FourSubspaces.Index}
    (cover : T ⊔ LinearMap.range (formal r) = ⊤)
    (image : PhysicalFourierBounds.Image T p)
    (valid : sc.valid r p = true)
    (i : Code d) (hi : Models T sc.basis i.val)
    (c : Certificate) (bit : direct r sc c i = true) :
    0 ≤ ∑ x : T, profit c (encode x.val) := by
  simp only [Scheme.valid, Bool.and_eq_true, beq_iff_eq] at valid
  obtain ⟨good,amount⟩ := Bool.and_eq_true_iff.mp bit
  have positive : 0 ≤ ((sc.routes.map (value r sc c i)).map
      (fun (x : ℕ) => (x : ℤ) - offset)).sum := by
    rw [cast_sum, List.length_map, sub_nonneg]
    exact_mod_cast of_decide_eq_true amount
  let g := fun x : Cube (r+4) => profit c (encode x)
  let val := fun s : Label =>
    if h : ∃ z : orthogonal T, syndrome (r:=r) z.val = s
    then coefficient g h.choose.val else 0
  have correct (z : orthogonal T) : val (syndrome (r:=r) z.val) = coefficient g z.val := by
    dsimp only [val]
    have e : ∃ y : orthogonal T, syndrome (r:=r) y.val = syndrome (r:=r) z.val := ⟨z,rfl⟩
    rw [dif_pos e, syndrome_injective T cover e.choose_spec]
  apply PhysicalFourierBounds.nonnegative_on T cover p image g val (fun z => (correct z).le)
  rw [← sumFloors_eq, ← sum_eq, ← list_sum, ← valid.2, List.map_map]
  rw [List.map_map] at positive
  refine positive.trans (le_of_eq (congrArg List.sum (List.map_congr_left ?_)))
  intro q hq
  let z := cell (labelSum sc.basis q.blocks) (combine r i q.blocks)
  have real := correct ⟨vector z,computed_normal T hi q.blocks⟩
  change val (syndrome (r:=r) (vector z)) = _ at real
  rw [show syndrome (r:=r) (vector z) = labelSum sc.basis q.blocks from cell_low _ _] at real
  simp only [Function.comp_apply,value,read_eq]
  rw [real, ← coefficient_eq good (vector z), ← word_val, Codes.word_vector]

def Paid (rot : List (Move (r+4))) (sc : Scheme d) (w : Plan) (z : ℕ) : Prop :=
  ∀ x : Code d, z.testBit x.val = true →
    ∃ c ∈ w.prices, (result rot sc c).testBit (32*x.val+31) = true ∨ direct r sc c x = true

def check (rot : List (Move (r+4))) (sc : Scheme d) (w : Plan)
    (indices : List ℕ) (z : ℕ) :=
  let cs := indices.filterMap (fun i => w.prices[i]?)
  (z &&& gather d (Bundle.union rot sc cs)) == z

theorem paid {z : ℕ} (indices : List ℕ) (yes : check rot sc w indices z = true) :
    Paid rot sc w z := by
  intro x hit
  have point := congrArg (fun a : ℕ => a.testBit x.val) (beq_iff_eq.mp yes)
  dsimp only at point
  rw [Nat.testBit_and,hit,Bool.true_and,gather_bit] at point
  obtain ⟨c,hc,h⟩ := used _ _ _ _ point
  obtain ⟨i,_,mem⟩ := List.mem_filterMap.mp hc
  exact ⟨c,List.mem_of_getElem? mem,Or.inl h⟩

/-- For prices that cover very few additional addresses, look up only
the coefficients needed at those addresses. -/
abbrev Tiny := List (ℕ × List ℕ)

def tinyMask (xs : Tiny) := paymentMask xs

def tinyCheck (r : ℕ) (sc : Scheme d) (w : Plan) (xs : Tiny) :=
  xs.all fun a => (w.prices[a.1]?).any fun c =>
    a.2.all fun j => direct r sc c (fromNat d j)

theorem tinyPaid (xs : Tiny) (yes : tinyCheck r sc w xs = true) :
    Paid rot sc w (tinyMask xs) := by
  intro x hit
  obtain ⟨a,mem,seen⟩ := (union_bit _ _ _).mp hit
  obtain ⟨j,hj,eq⟩ := (union_bit _ _ _).mp seen
  rw [Nat.testBit_two_pow,decide_eq_true_eq] at eq
  subst j
  have ok := List.all_eq_true.mp yes a mem
  cases h : w.prices[a.1]? with
  | none => simp [h] at ok
  | some c =>
    simp only [h, Option.any_some] at ok
    refine ⟨c,List.mem_of_getElem? h,Or.inr ?_⟩
    simpa only [show fromNat d x.val = x from Fin.ext (Nat.mod_eq_of_lt x.isLt)]
      using List.all_eq_true.mp ok x.val hj

theorem join {z a : ℕ} (left : Paid rot sc w z) (right : Paid rot sc w a) :
    Paid rot sc w (z ||| a) := by
  intro x hit
  rw [Nat.testBit_or,Bool.or_eq_true] at hit
  exact hit.elim (left x) (right x)

def test (r : ℕ) (sc : Scheme d) (guard : ℕ → ℕ → Bool)
    (addr : ℕ → ℕ) (p : FourSubspaces.Index) (z : ℕ) :=
  sc.valid r p &&
    scan (fun a => force (Basic.reduced r sc (fromNat d a)) (guard (addr a)))
      d 0 ((2^(2^d)-1) ^^^ z)

theorem resolved (ok : Rotates rot) (patterns : Patterns r) (sc : Scheme d)
    (w : Plan) (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ) (p : FourSubspaces.Index)
    {z : ℕ} (payment : Paid rot sc w z) (yes : test r sc guard addr p z = true) :
    Star.Resolved r k w guard p := by
  intro n i j distinct _ chart rank T image
  obtain ⟨sv,checks⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨x,hx⟩ := index_of_valid image sv
  have full := Ambient.covers i j chart rank
  cases hit : z.testBit x.val with
  | true =>
    obtain ⟨c,hc,h⟩ := payment x hit
    exact Or.inl ⟨c,hc,h.elim (nonnegative ok full image sv x hx c)
      (direct_nonnegative full image sv x hx c)⟩
  | false =>
    refine Or.inr ⟨addr x.val,maskAt r sc x,
      maskAt_iff patterns full image sv x hx,?_⟩
    have bit : ((2^(2^d)-1) ^^^ z).testBit x.val = true := by
      rw [Nat.testBit_xor,Nat.testBit_two_pow_sub_one,decide_eq_true x.isLt,hit]
      rfl
    have checked := scan_sound _ _ _ _ checks x.val x.isLt bit
    simpa only [Nat.zero_add,force_eq,Basic.reduced_eq patterns,
      show fromNat d x.val = x from Fin.ext (Nat.mod_eq_of_lt x.isLt)] using checked

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Payments
