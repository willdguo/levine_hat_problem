import Levine.GraphSpanMachine

/-! The lightweight arithmetic checker carries chart addresses beside the
corresponding vertex masks. Each finite data file checks that these pairs
agree with its chart before using the precomputed addresses. -/
namespace Levine.GraphCutSpan.Kernel
open SpaceCensus
open private address address_eq from Levine.GraphCutSpan
open private withNat_eq from Levine.GraphSpanSearch

private theorem force_eq {α : Type} (n : ℕ) (f : ℕ → α) : Kernel.withNat n f = f n := by
  cases n <;> rfl

private theorem masks : ∀ j : Fin 11, highMask j.val = Packed.highMask j.val ∧
    lowMask j.val = Packed.fullMask ^^^ Packed.highMask j.val := by decide +kernel

private theorem swap_eq (j : Fin 11) (m : ℕ) : swap j.val m = Packed.swap j m := by
  simp only [swap, Packed.swap, (masks j).1, (masks j).2]

private theorem shift_aux (x : SpaceCensus.Code) (m j : ℕ) (hj : j ≤ 11) :
    shift x.val m j = Packed.shiftAux x m j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    have bound : j < 11 := by omega
    simp only [shift, Packed.shiftAux, dif_pos bound, force_eq, ih (by omega : j ≤ 11),
      swap_eq (⟨j,bound⟩ : Fin 11)]

theorem Table.visit_eq {r : ℕ} (small : r+4 ≤ 11) (t : Table r) (agrees : t.agrees = true)
    (accept : ℕ → List ℕ → Bool) (fuel once closed last lower m : ℕ) (s : List ℕ) :
    t.visit accept fuel once closed last lower m s =
      GraphCutSpan.visit t.chart.family t.chart.tag accept fuel once closed last lower m s := by
  induction fuel generalizing once closed last lower m s with
  | zero => rfl
  | succ fuel ih =>
    simp only [Table.visit, GraphCutSpan.visit, force_eq, withNat_eq, LowStarSearch.pivot]
    split
    · rfl
    · let e := ((closed+1) &&& (32767 ^^^ closed)).log2
      by_cases he : e < 15
      · have pairs := beq_iff_eq.mp (List.all_eq_true.mp agrees e (List.mem_range.mpr he))
        change (_ && (t.bucket e).all _) = (_ && (t.chart.family e).all _)
        rw [pairs, List.all_map]
        congr 2
        funext a
        dsimp only [Function.comp_apply]
        split
        · have shiftRead := shift_aux (address (t.chart.tag a)) m 11 (by decide)
          rw [address_eq small] at shiftRead
          rw [shiftRead]
          exact ih ..
        · rfl
      · change (decide (e < 15) && _ && _ && _) = (decide (e < 15) && _ && _ && _)
        simp [he]

theorem Table.sound {r : ℕ} (small : r+4 ≤ 11) (t : Table r) (agrees : t.agrees = true)
    (terminal : ℕ → List ℕ → Bool) (passed : t.run terminal = true) : t.chart.run terminal = true :=
  (t.visit_eq small agrees _ 30 0 0 15 0 1 []).symm.trans passed

end Levine.GraphCutSpan.Kernel
