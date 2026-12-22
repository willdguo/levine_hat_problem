import Levine.MiddleRankIndex

/-! Refine any graph-census predicate by a kernel-checked collection of
new graph cases, without changing the original predicate or its proof. -/
namespace Levine.PhysicalRemainderFilter

open SpaceCensus PhysicalChartRanks MiddleRankIndex

def remaining (old : ℕ → ℕ → Bool) (v : (r : ℕ) → Verified r)
    (r k : ℕ) : Bool :=
  old r k && !(v r).bits.testBit k

def Required (old : ℕ → ℕ → Bool) : Prop :=
  ∀ r, 3 ≤ r → r ≤ 6 → ∀ k : Fin (Archive.count r),
    old r k.val = true → Checked (Archive.basis r k.val)

theorem discharge (old : ℕ → ℕ → Bool) (v : (r : ℕ) → Verified r)
    (rest : Required (remaining old v)) : Required old := by
  intro r lo hi k h
  by_cases pass : (v r).bits.testBit k.val = true
  · exact (v r).sound k pass
  · exact rest r lo hi k (by simp [remaining, h, pass])

def count (old : ℕ → ℕ → Bool) (v : (r : ℕ) → Verified r) (r : ℕ) : ℕ :=
  ((List.range (Archive.count r)).filter (remaining old v r)).length

theorem count_le (old : ℕ → ℕ → Bool) (v : (r : ℕ) → Verified r) (r : ℕ) :
    count old v r ≤ ((List.range (Archive.count r)).filter (old r)).length := by
  unfold count
  have eq : (List.range (Archive.count r)).filter (remaining old v r) =
      ((List.range (Archive.count r)).filter (old r)).filter
        (fun k => !(v r).bits.testBit k) := by
    simp only [List.filter_filter]
    apply List.filter_congr
    intro k _
    exact Bool.and_comm _ _
  rw [eq]
  exact List.length_filter_le ..

/-- For an exact count, one can reuse a fast, pointwise-equivalent old
census predicate. Numerical tests still require kernel verification. -/
theorem count_eq (old : ℕ → ℕ → Bool) (v : (r : ℕ) → Verified r) (r : ℕ)
    (test : ℕ → Bool) (h : ∀ k, k < Archive.count r → old r k = test k) :
    count old v r =
      ((List.range (Archive.count r)).filter
        (fun k => test k && !(v r).bits.testBit k)).length := by
  unfold count
  apply congrArg List.length
  apply List.filter_congr
  intro k hk
  simp only [remaining, h k (List.mem_range.mp hk)]

end Levine.PhysicalRemainderFilter
