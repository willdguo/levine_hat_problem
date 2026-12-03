import Levine.RankSevenData.Core16Hard00
import Levine.RankSevenData.Glue16R00Bounds
import Levine.RankSevenData.Core16Offer00
import Levine.RankSevenData.Core16Offer01
import Levine.RankSevenData.Core16Offer02
import Levine.RankSevenData.Core16Offer03
import Levine.RankSevenData.Core16Offer04
import Levine.RankSevenData.Core16Offer05
import Levine.RankSevenData.Core16Offer06
import Levine.RankSevenData.Core16Offer07
import Levine.RankSevenData.Core16Offer08
import Levine.RankSevenData.Core16Offer09
import Levine.RankSevenData.Core16Offer10
import Levine.RankSevenData.Core16Offer11
import Levine.RankSevenData.Core16Offer12
import Levine.RankSevenData.Core16Offer13
import Levine.RankSevenData.Core16Offer14
import Levine.RankSevenData.Core16Offer15
import Levine.RankSevenData.Core16Offer16
import Levine.RankSevenData.Core16Offer17
import Levine.RankSevenData.Core16Offer18
import Levine.RankSevenData.Core16Offer19
import Levine.RankSevenData.Core16Offer20
import Levine.RankSevenData.Core16Offer21
import Levine.RankSevenData.Core16Offer22
import Levine.RankSevenData.Core16Offer23
import Levine.RankSevenData.Core16Offer24
import Levine.RankSevenData.Core16Offer25
import Levine.RankSevenData.Core16Offer26
import Levine.RankSevenData.Core16Offer27
import Levine.RankSevenData.Core16Offer28
import Levine.RankSevenData.Core16Offer29
import Levine.RankSevenData.Core16Offer30
import Levine.RankSevenData.Core16Offer31
import Levine.RankSevenData.Core16Offer32
import Levine.RankSevenData.Core16Offer33
import Levine.RankSevenData.Core16Offer34
import Levine.RankSevenData.Core16Offer35
import Levine.RankSevenData.Core16Offer36
import Levine.RankSevenData.Core16Offer37
import Levine.RankSevenData.Core16Offer38
import Levine.RankSevenData.Core16Offer39

namespace Levine.RankSeven.Data.Core16.HardPrice

open Anchor Quotient GraphicMinor SpaceCensus LowSigned CoreProfile
open Glue16R00Bounds (B ext old)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def first : GlueAlternatives.Card := ⟨H0.q,H0.offset,7⟩
private abbrev stencil := CoordinateData.R00.certificate
private def bank : List (GlueOffers.Entry stencil Chart16.p Chart16.r (Chart16.rep 3)) := [Core16Offer00.entry,Core16Offer01.entry,Core16Offer02.entry,Core16Offer03.entry,Core16Offer04.entry,Core16Offer05.entry,Core16Offer06.entry,Core16Offer07.entry,Core16Offer08.entry,Core16Offer09.entry,Core16Offer10.entry,Core16Offer11.entry,Core16Offer12.entry,Core16Offer13.entry,Core16Offer14.entry,Core16Offer15.entry,Core16Offer16.entry,Core16Offer17.entry,Core16Offer18.entry,Core16Offer19.entry,Core16Offer20.entry,Core16Offer21.entry,Core16Offer22.entry,Core16Offer23.entry,Core16Offer24.entry,Core16Offer25.entry,Core16Offer26.entry,Core16Offer27.entry,Core16Offer28.entry,Core16Offer29.entry,Core16Offer30.entry,Core16Offer31.entry,Core16Offer32.entry,Core16Offer33.entry,Core16Offer34.entry,Core16Offer35.entry,Core16Offer36.entry,Core16Offer37.entry,Core16Offer38.entry,Core16Offer39.entry]
private theorem exterior : ∀ j,encode (GlueChart.slot 16 (stencil.outside j)) = ext j := by decide +kernel
private theorem oldAxes : ∀ j,encode (vector (stencil.paths j).frequency) = old j := by decide +kernel

private def branch (xs : List ℕ) (single : ℕ) :=
  GlueBoxes.check B (GlueCost.limit first.offset first.amount xs.length) xs (GlueAssignments.choices 5)
    (GlueOffers.finish ext old bank xs single)
    (GlueAssignments.steps (GlueAssignments.capacity xs single) (List.finRange 6)) (fun _=>0)
private theorem tested : GlueAlternatives.covers 6 branch = true := by decide +kernel

theorem pays : Pays 16 (layout 0) ArchiveCore16.loc Chart16.p Chart16.r (Chart16.rep 3) :=
  GlueOffers.pays 16 (layout 0) ArchiveCore16.loc Chart16.p Chart16.r (Chart16.rep 3)
    stencil ext exterior old oldAxes first bank B H0.P00R03_pays Glue16R00Bounds.base
    Glue16R00Bounds.bounds.1 Glue16R00Bounds.bounds.2 tested

end Levine.RankSeven.Data.Core16.HardPrice
