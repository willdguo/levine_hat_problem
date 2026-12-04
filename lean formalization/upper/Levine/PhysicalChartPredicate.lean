import Levine.ArchivePhysicalBase

namespace Levine.PhysicalChartRanks
open Anchor CutSpace FiniteGame GraphRelabel QuotientBridge SpaceCensus ArchivePhysical

/-- Every high-scoring physical graph over this quotient representative
has a listed orientation. The rule may use the entire ambient word. -/
def Checked (b : Basis) : Prop := ∀ {n : ℕ} (i j : Point → Fin n), (∀ v,i v≠j v) → IsOdd i j →
  LinearMap.range (projected i j)=decode b → ∀ f : Word n → Four →ₗ[Bit] Bit,
    High i j f → VisibleCensus.Listed i j

end Levine.PhysicalChartRanks
