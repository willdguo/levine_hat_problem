import Levine.GraphSpanIndex
import Levine.GraphSpanKernelSound
import Levine.GraphSpanChart
import Levine.MarkedCutTests
import Levine.PhysicalChartPredicate
import Levine.Quotient.Archive.Dims3
import Levine.RankThreeLowData

/-! Connect the unsigned exhaustive search with the signed classification.
The entire ambient word is still available to the rule at every leaf. -/
namespace Levine.RankThreeLowCharts

open Anchor CutSpace FiniteGame GraphCutSpan SpaceCensus PhysicalChartRanks

def Signed : Prop := ∀ k id : ℕ, ∀ {n : ℕ} {i j : Point → Fin n},
  LowStarChart.Pattern i j (RankThreeLowData.stars k id) →
  ∀ f : Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f → VisibleCensus.Listed i j

def accept (k : ℕ) : Option LayoutIndex → ℕ → List ℕ → Bool
  | none, _, _ => false
  | some table, _, s => table.lookupStars (RankThreeLowData.stars k) s

def Row (k : ℕ) : Prop := Signed → Checked (Archive.basis 3 k)

theorem of_replay (k : ℕ) (bound : k < Archive.count 3) (t : Kernel.Table 3)
    (table : Option LayoutIndex) (valid : t.chart.valid k = true)
    (tags : t.agrees = true) (replayed : t.run (accept k table) = true) :
    Row k := by
  intro signed n₀ i₀ j₀
  have rank := Archive.dim_of_rank (Archive.dims3 k (Nat.zero_le _) bound)
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) t.chart MarkedCutTable.all_words rank
    valid _ (t.sound (by decide) tags _ replayed) ?_ i₀ j₀
  intro m s accepted n i j _ _ pattern f high
  cases table with
  | none => simp [accept] at accepted
  | some index =>
    have hit : index.hits (RankThreeLowData.stars k) s = true := by
      rw [← LayoutIndex.lookupStars_eq]
      exact accepted
    obtain ⟨id, ⟨ordered⟩⟩ := index.found hit pattern
    exact signed k id ordered f high

def Rows (ks : List ℕ) : Prop := ∀ k ∈ ks, Row k

theorem empty : Rows [] := by simp [Rows]

theorem cons {k : ℕ} {ks : List ℕ} (first : Row k) (tail : Rows ks) : Rows (k::ks) := by
  intro j hj
  rcases List.mem_cons.mp hj with rfl | mem
  · exact first
  · exact tail j mem

theorem append {a b : List ℕ} (first : Rows a) (second : Rows b) : Rows (a ++ b) := by
  intro k hk
  exact (List.mem_append.mp hk).elim (first k) (second k)

end Levine.RankThreeLowCharts
