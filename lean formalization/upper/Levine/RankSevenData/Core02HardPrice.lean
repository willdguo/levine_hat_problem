import Levine.RankSevenData.Core02Hard00
import Levine.RankSevenData.Glue02R00Bounds
import Levine.RankSevenData.Core02Offer00
import Levine.RankSevenData.Core02Offer01
import Levine.RankSevenData.Core02Offer02
import Levine.RankSevenData.Core02Offer03
import Levine.RankSevenData.Core02Offer04
import Levine.RankSevenData.Core02Offer05
import Levine.RankSevenData.Core02Offer06
import Levine.RankSevenData.Core02Offer07
import Levine.RankSevenData.Core02Offer08

namespace Levine.RankSeven.Data.Core02.HardPrice

open Anchor Quotient GraphicMinor SpaceCensus LowSigned CoreProfile
open Glue02R00Bounds (B ext old)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def first : GlueAlternatives.Card := ⟨H0.q,H0.offset,38⟩
private abbrev stencil := CoordinateData.R00.certificate
private def bank : List (GlueOffers.Entry stencil Chart02.p Chart02.r (Chart02.rep 7)) := [Core02Offer00.entry,Core02Offer01.entry,Core02Offer02.entry,Core02Offer03.entry,Core02Offer04.entry,Core02Offer05.entry,Core02Offer06.entry,Core02Offer07.entry,Core02Offer08.entry]
private theorem exterior : ∀ j,encode (GlueChart.slot 2 (stencil.outside j)) = ext j := by decide +kernel
private theorem oldAxes : ∀ j,encode (vector (stencil.paths j).frequency) = old j := by decide +kernel

private def branch (xs : List ℕ) (single : ℕ) :=
  GlueBoxes.check B (GlueCost.limit first.offset first.amount xs.length) xs (GlueAssignments.choices 4)
    (GlueOffers.finish ext old bank xs single)
    (GlueAssignments.steps (GlueAssignments.capacity xs single) (List.finRange 7)) (fun _=>0)
private theorem tested : GlueAlternatives.covers 7 branch = true := by decide +kernel

theorem pays : Pays 2 (layout 0) ArchiveCore02.loc Chart02.p Chart02.r (Chart02.rep 7) :=
  GlueOffers.pays 2 (layout 0) ArchiveCore02.loc Chart02.p Chart02.r (Chart02.rep 7)
    stencil ext exterior old oldAxes first bank B H0.P00R07_pays Glue02R00Bounds.base
    Glue02R00Bounds.bounds.1 Glue02R00Bounds.bounds.2 tested

end Levine.RankSeven.Data.Core02.HardPrice
