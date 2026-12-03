import Levine.RankSevenData.Core15Hard00
import Levine.RankSevenData.Core15ResidualKernel
import Levine.RankSevenData.Core15ResidualMixed
import Levine.RankSevenData.Glue15Layouts
import Levine.RankSevenData.Glue15R02Bounds
import Levine.RankSevenData.GlueAlternatives

namespace Levine.RankSeven.Data.Core15.HardPrice

open Anchor Quotient GraphicMinor SpaceCensus LowSigned CoreProfile
open Glue15R02Bounds (B ext old)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def first : GlueAlternatives.Card := ⟨H0.q,H0.offset,15⟩
private def second : GlueAlternatives.Card := ⟨Core15ResidualKernel.q,Core15ResidualKernel.offset,Core15ResidualKernel.norm⟩
private def third : GlueAlternatives.Card := ⟨Core15ResidualMixed.q,Core15ResidualMixed.offset,Core15ResidualMixed.norm⟩
private def rest := [second,third]
private def stencil := CoordinateData.R02.certificate
private theorem exterior : ∀ j,encode (GlueChart.slot 15 (stencil.outside j)) = ext j := by decide +kernel
private theorem oldAxes : ∀ j,encode (vector (stencil.paths j).frequency) = old j := by decide +kernel

private def branch (xs : List ℕ) (s : ℕ) :=
  GlueBoxes.check B (GlueCost.limit first.offset first.amount xs.length) xs (GlueAssignments.choices 5)
    (GlueAlternatives.accepted ext old rest xs)
    (GlueAssignments.steps (GlueAssignments.capacity xs s) (List.finRange 6)) (fun _=>0)

private theorem tested : GlueAlternatives.covers 6 branch = true := by decide +kernel

theorem pays : Pays 15 (layout 2) ArchiveCore15.loc Chart15.p Chart15.r (Chart15.rep 15) := by
  apply GlueAlternatives.pays 15 (layout 2) ArchiveCore15.loc Chart15.p Chart15.r (Chart15.rep 15)
    stencil ext exterior old oldAxes first rest B H0.P02R15_pays _ Glue15R02Bounds.base
    Glue15R02Bounds.bounds.1 Glue15R02Bounds.bounds.2 tested
  intro c member
  simp only [rest,List.mem_cons,List.not_mem_nil,or_false] at member
  rcases member with rfl|rfl
  · exact Core15ResidualKernel.pays
  · exact Core15ResidualMixed.pays

end Levine.RankSeven.Data.Core15.HardPrice
