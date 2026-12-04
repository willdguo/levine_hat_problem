import Levine.ShortCutNumerics
import Levine.LowStarChart

/-! Nonnegative edge costs and the total deficit over the candidates in
a quotient chart. Counting a candidate more than once can only increase
the total deficit. -/
namespace Levine.WeightedStarBudget
open SpaceCensus

structure Certificate where
  scale : ℕ
  threshold : ℕ
  edges : Fin 15 → ℕ

def cost (a : Certificate) (m : ℕ) : ℕ :=
  ((List.finRange 15).map (fun v => if m.testBit v.val then a.edges v else 0)).sum

def loss (a : Certificate) (m : ℕ) : ℕ :=
  if m=0 then 0 else a.threshold - (cost a m + a.scale * (2*SmallCutWeight.weight m))

def totalLoss (a : Certificate) (b : Basis) : ℕ :=
  ((LowStarChart.candidates b).map (loss a)).sum


def edgeSum (a : Certificate) : ℕ := ((List.finRange 15).map a.edges).sum

def pays (a : Certificate) (b : Basis) (p need : ℕ) : Bool :=
  let left := 2*edgeSum a + totalLoss a b
  if a.scale = 0 then decide (left < a.threshold*(p+1))
  else decide (left+a.scale*(need-8) ≤ a.threshold*(p+1))

end Levine.WeightedStarBudget

namespace Levine.WeightedStarData
open WeightedStarBudget

def ticket (w : ℕ) : Certificate where
  scale := w%64
  threshold := (w >>> 6)%64
  edges := fun v => (w >>> (12+6*v.val))%64

end Levine.WeightedStarData
