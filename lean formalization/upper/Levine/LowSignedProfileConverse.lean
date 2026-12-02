import Levine.GradientPackedTable

namespace Levine.LowSigned
open CutSpace Anchor GradientMask GradientPacked GradientPackedTable SpaceCensus SpaceCensus.Packed Finset
open private less_bit pad_length pad_value from Levine.GradientPacked
open scoped BigOperators

set_option maxRecDepth 8192
set_option exponentiation.threshold 4096

private theorem leTables_of (a b : Planes) (each : ∀ z : Fin 1024, value a (code z) ≤ value b (code z)) :
    leTables a b=true := by
  apply beq_iff_eq.mpr
  let k := max a.length b.length
  have same : (pad b k).length=(pad a k).length :=
    (pad_length _ _ (le_max_right ..)).trans (pad_length _ _ (le_max_left ..)).symm
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_and,Nat.zero_testBit]
  by_cases small : j<1024
  · let z : Fin 1024 := ⟨j,small⟩
    have on : nativeMask.testBit j=true := (Nat.testBit_two_pow_sub_one 1024 j).trans (decide_eq_true small)
    rw [on,Bool.and_true]
    apply Bool.eq_false_iff.mpr
    intro bad
    have cmp := (less_bit (pad b k) (pad a k) 0 (code z) same).mp bad
    simp only [pad_value,Nat.zero_testBit,Bool.false_eq_true,and_false,or_false] at cmp
    exact (not_lt_of_ge (each z)) cmp
  · have off : nativeMask.testBit j=false := (Nat.testBit_two_pow_sub_one 1024 j).trans (decide_eq_false small)
    simp [off]

private theorem maxima_le (t : List Planes) (z : Fin 1024) (b : ℕ)
    (each : ∀ p ∈ t,value p (code z) ≤ b) : value (maxima t) (code z) ≤ b := by
  induction t with
  | nil => exact Nat.zero_le _
  | cons x t ih =>
    rw [show maxima (x::t)=maximum x (maxima t) from rfl, maximum_value]
    exact max_le (each _ (List.mem_cons_self ..)) (ih (fun p h=>each p (List.mem_cons_of_mem _ h)))

theorem verifies_of_upper (c : ℕ) (p : Planes) (upper : ∀ z : Fin 1024,
    distanceRange c (pack (CensusOrientation.bitRepresentative z)) ≤ (value p (code z):ℤ)) :
    verifies c p=true := by
  apply List.all_eq_true.mpr
  intro d mem
  obtain ⟨r,rfl⟩ := List.mem_ofFn.mp mem
  apply leTables_of
  intro z
  rw [plus_value]
  apply maxima_le
  intro y hy
  obtain ⟨s,rfl⟩ := List.mem_ofFn.mp hy
  let f := entry c (pack (CensusOrientation.bitRepresentative z))
  have high : f s ≤ univ.sup' univ_nonempty f := Finset.le_sup' _ (mem_univ s)
  have low : univ.inf' univ_nonempty f ≤ f r := Finset.inf'_le _ (mem_univ r)
  have paid := upper z
  change univ.sup' univ_nonempty f-univ.inf' univ_nonempty f ≤ _ at paid
  have sub : GradientMask.entry c (pack (CensusOrientation.bitRepresentative z)) s ≤
      GradientMask.entry c (pack (CensusOrientation.bitRepresentative z)) r + (value p (code z):ℤ) := by
    change f s≤f r+_
    omega
  rw [←row_value,←row_value] at sub
  exact_mod_cast sub

end Levine.LowSigned
