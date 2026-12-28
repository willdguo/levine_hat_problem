import Levine.GraphBatchCoverage
import Levine.RankThreeConditionalJoin

/-! Rank three has its own complete proof. Both inputs to the resulting
upper bound concern only ranks four through six, by GraphBatch.pending_iff. -/
namespace Levine.GraphBatch.RankThree
open SpaceCensus PhysicalChartRanks

private theorem length_eq {r : ℕ} (lo : 4 ≤ r) (hi : r ≤ 6) :
    (requestedKeys true r).length = rows earlier r :=
  congrArg List.length (requestedKeys_eq lo hi true)

private theorem remove_three {a b c d t : ℕ} (h : a + b + c + d = t) (ha : a = 419) :
    b + c + d = t - 419 := by omega

/-- Apply this to GraphBatch.earlier_total after any replay. -/
theorem earlier_count {total : ℕ}
    (count : rows earlier 3 + rows earlier 4 + rows earlier 5 + rows earlier 6 = total) :
    (requestedKeys true 4).length + (requestedKeys true 5).length +
      (requestedKeys true 6).length = total - 419 := by
  rw [length_eq (r := 4) (by decide) (by decide),
      length_eq (r := 5) (by decide) (by decide),
      length_eq (r := 6) (by decide) (by decide)]
  exact remove_three count earlier_three

theorem upper
    (old : ∀ r, 4 ≤ r → r ≤ 6 → ∀ k ∈ requestedKeys true r,
      Checked (Archive.basis r k))
    (rest : RequiredFor pending) : UnrestrictedUpperBound := by
  refine GraphBatch.upper ?_ rest
  intro r lo hi k mem n
  by_cases eq : r = 3
  · subst r
    have keep : PhysicalRemainder.remaining 3 k.val = true :=
      (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp mem).1).1
    exact RankThreeConditionalCoverage.complete k (Bool.and_eq_true_iff.mp keep).1
  · have lo' : 4 ≤ r := by omega
    have key : k.val ∈ requestedKeys true r := by
      rw [requestedKeys_eq lo' hi]
      exact List.mem_filter.mpr ⟨List.mem_range.mpr k.isLt, mem⟩
    exact old r lo' hi k.val key

end Levine.GraphBatch.RankThree
