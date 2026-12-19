import Levine.LocalDoubleMinors
import Levine.LocalDoubleBatch
import Levine.WeightedStarFast

/-! Use one mask test for all zero columns of a minor. Only the four
unit columns need individual checks. A subset of the column types can
already exclude the entire graphic roster. Check the chosen types and
verify that they really do exclude every allowed mask. -/
namespace Levine.LocalDoubleCut.Fast

open PhysicalCutMasks PhysicalMinorReceipt GraphicMinor
open private edgeMask from Levine.PhysicalMinorReceipt
open private edge_in largest from Levine.LocalDoubleMinors
open private conflicts conflict from Levine.PhysicalMinorRoster

variable {r : ℕ}

private def unitsFirst (w : Witness r) :=
  List.ofFn w.units ++ w.rest

private theorem unitsFirst_eq (w : Witness r) : unitsFirst w = List.ofFn w.piv := by
  rw [List.ofFn_add]
  change unitsFirst w = List.ofFn (fun i : Fin 4 => w.piv (Fin.castAdd w.rest.length i)) ++
    List.ofFn (fun i : Fin w.rest.length => w.piv (Fin.natAdd 4 i))
  simp only [Witness.piv, unitsFirst, Fin.addCases_left, Fin.addCases_right, List.ofFn_get]

private def simple (w : Witness r) (f : Cells r → ℕ) (t : Fin 4) :=
  let bits := f (w.rows t)
  (bits &&& edgeMask w.rest == 0) &&
    (List.finRange 4).all fun a => bits.testBit (w.units a).val == (t == a)

private theorem pivot (w : Witness r) (f : Cells r → ℕ) (t : Fin 4)
    (h : simple w f t = true) (a : Fin (4 + w.rest.length)) :
    (f (w.rows t)).testBit (w.piv a).val = decide (w.selected t = a) := by
  obtain ⟨z, diag⟩ := Bool.and_eq_true_iff.mp h
  refine Fin.addCases (m:=4) (n:=w.rest.length) ?_ ?_ a
  · intro i
    have d := beq_iff_eq.mp (List.all_eq_true.mp diag i (List.mem_finRange i))
    rw [show w.selected t = Fin.castAdd w.rest.length t from rfl, Witness.piv, Fin.addCases_left]
    rw [d, Bool.eq_iff_iff]
    simp only [beq_iff_eq, decide_eq_true_eq, Fin.castAdd_inj]
  · intro i
    have ne : w.selected t ≠ Fin.natAdd 4 i := by
      intro e
      have eq : t.val = 4 + i.val := congrArg Fin.val e
      omega
    rw [decide_eq_false ne]
    have test := congrArg (fun n : ℕ => n.testBit (w.rest.get i).val) (beq_iff_eq.mp z)
    simpa only [Witness.piv, Fin.addCases_right, Nat.testBit_and,
      edge_in _ _ (List.get_mem w.rest i), Bool.and_true, Nat.zero_testBit] using test

def compact (k : ℕ) (a : Witness.Receipt r) (types : List (Fin 16)) :=
  let w := a.witness
  let f := field (r:=r) k
  let m := largest a
  ((a.required &&& m) == a.required) &&
   (List.finRange 4).all (fun t => a.required.testBit (w.rows t).val && simple w f t) &&
   ((m &&& Witness.touches (Witness.chartColumns r k) (unitsFirst w)) == m) &&
   (f 0 == 0) &&
   (conflicts (f ∘ w.rows) types == 33554431)

theorem static_of_compact {k : ℕ} (a : Witness.Receipt r) (types : List (Fin 16))
    (ok : compact k a types = true) : a.static (field k) = true := by
  simp only [compact, Bool.and_eq_true, unitsFirst_eq] at ok
  obtain ⟨⟨⟨⟨req, good⟩, covered⟩, zero⟩, ban⟩ := ok
  have valid (t : Fin 4) := Bool.and_eq_true_iff.mp (List.all_eq_true.mp good t (List.mem_finRange t))
  have pack : a.witness.packedTest (field k) (Witness.chartColumns r k) (largest a) = true := by
    simp only [Witness.packedTest, Bool.and_eq_true, decide_eq_true_eq]
    refine ⟨⟨⟨⟨?_, fun t => pivot _ _ t (valid t).2⟩, covered⟩, zero⟩, ?_⟩
    · intro t
      have hit := congrArg (fun n : ℕ => n.testBit (a.witness.rows t).val) (beq_iff_eq.mp req)
      simpa [Nat.testBit_and, (valid t).1] using hit
    · apply List.all_eq_true.mpr
      intro M hm
      obtain ⟨t, ht, rfl⟩ := List.mem_iff_getElem.mp hm
      let j : Fin 25 := ⟨t, ht⟩
      have hit : (conflicts (field k ∘ a.witness.rows) types).testBit j.val = true := by
        rw [beq_iff_eq.mp ban]
        exact (Nat.testBit_two_pow_sub_one 25 j.val).trans (decide_eq_true j.isLt)
      obtain ⟨v, hv⟩ := conflict a.witness (field k) types j hit
      change Forbidden.roster[t]!.testBit _ = _ at hv
      simp only [getElem!_pos Forbidden.roster t ht] at hv
      exact List.any_eq_true.mpr ⟨v, List.mem_finRange _, by simp [hv]⟩
  have verified := a.witness.verified_of_packedTest _ _ (Witness.chartColumns_read r k)
    (largest a) pack
  simp only [Witness.verified, Bool.and_eq_true, decide_eq_true_eq] at verified
  obtain ⟨⟨⟨_, piv⟩, unique⟩, rejected⟩ := verified
  simp only [Witness.Receipt.static, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨⟨⟨fun t => (valid t).1, piv⟩, ?_⟩, rejected⟩
  intro x allowed miss
  apply unique x
  · rw [largest, Nat.testBit_xor, Nat.testBit_two_pow_sub_one, decide_eq_true x.isLt, allowed]
    rfl
  intro j
  have bit := congrArg (fun m : ℕ => m.testBit (a.witness.piv j).val) miss
  simpa only [Nat.testBit_and, edge_in _ _ (List.mem_ofFn.mpr ⟨j,rfl⟩),
    Bool.and_true,Nat.zero_testBit] using bit

private def checkMany (k : ℕ) : List (Witness.Receipt r) → List (List (Fin 16)) → Bool
  | [], _ => true
  | _::_, [] => false
  | a::as, t::ts => compact k a t && checkMany k as ts

private theorem allStatic (k : ℕ) (xs : List (Witness.Receipt r)) (ts : List (List (Fin 16)))
    (ok : checkMany k xs ts = true) : xs.all (fun a => a.static (field k)) = true := by
  induction xs generalizing ts with
  | nil => rfl
  | cons a as ih =>
    cases ts with
    | nil => contradiction
    | cons t ts =>
      rw [List.all_cons]
      obtain ⟨first,later⟩ := Bool.and_eq_true_iff.mp ok
      exact Bool.and_eq_true_iff.mpr ⟨static_of_compact a t first, ih ts later⟩

open LocalStarPrice
open private budget from Levine.LocalDoubleFast

private def charge : Price → ℕ → ℤ
  | .star a, x => -(WeightedStarBudget.Fast.deficit a x : ℤ)
  | z, x => value z x

private theorem charge_eq : charge = value := by
  funext z m
  cases z with
  | short => rfl
  | marked => rfl
  | star a =>
    change -(WeightedStarBudget.Fast.deficit a m : ℤ) = -(WeightedStarBudget.loss a m : ℤ)
    rw [WeightedStarBudget.Fast.deficit, WeightedStarBudget.Fast.charge_eq, WeightedStarBudget.loss]

private def compactBudget {r : ℕ} (k : ℕ) (z : Price) :=
  ((SevenProduct.Packed.ones (2^(r+4)):ℤ)*SevenProduct.Packed.marker +
    (List.ofFn (fun x : Cells r => charge z (field k x) * matrix x)).sum).toNat

private theorem compactBudget_eq (k : ℕ) (z : Price) :
    compactBudget (r:=r) k z = budget (r:=r) k z := by
  rw [compactBudget, charge_eq]
  rfl

def concise (L k : ℕ) (w : Receipt r) (ts : List (List (Fin 16))) :=
  decide (L ≤ MiddleRankCosts.lookup (SpaceCensus.Archive.basis r k) 0) &&
  w.prices.all (fun z => rawValid z.1 && z.2 == compactBudget (r:=r) k z.1) &&
  checkMany k w.minors ts

theorem data_of_concise {L k : ℕ} (w : Receipt r) (ts : List (List (Fin 16)))
    (ok : concise L k w ts = true) : data L k w = true := by
  simp only [concise, compactBudget_eq, Bool.and_eq_true] at ok
  exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ok.1, allStatic k w.minors ts ok.2⟩

theorem data_merge {L k : ℕ} {u v : Receipt r}
    (left : data L k u = true) (right : data L k v = true) :
    data L k (merge u v) = true := by
  simp only [data, merge, List.all_append, Bool.and_eq_true] at left right ⊢
  exact ⟨⟨left.1.1, left.1.2, right.1.2⟩, left.2, right.2⟩

end Levine.LocalDoubleCut.Fast
