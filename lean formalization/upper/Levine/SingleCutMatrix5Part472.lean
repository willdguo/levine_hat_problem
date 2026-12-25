import Levine.SingleCutMatrix5Data

namespace Levine.SingleCutMatrix5
open Anchor CutSpace QuotientBridge PhysicalCutMasks SingleCutMasks
open GraphicMinor.Codes (Code vector)
open RankSeven.Ambient (join)
open scoped BigOperators
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part472 : SpaceCensus.CensusTable.Holds test 472 480 := @SpaceCensus.CensusTable.tile test 472 8 (by kernel_check_true)

end Levine.SingleCutMatrix5
