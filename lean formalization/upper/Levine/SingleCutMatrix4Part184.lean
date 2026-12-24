import Levine.SingleCutMatrix4Data

namespace Levine.SingleCutMatrix4
open Anchor CutSpace QuotientBridge PhysicalCutMasks SingleCutMasks
open GraphicMinor.Codes (Code vector)
open RankSeven.Ambient (join)
open scoped BigOperators
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part184 : SpaceCensus.CensusTable.Holds test 184 192 := @SpaceCensus.CensusTable.tile test 184 8 (by kernel_check_true)

end Levine.SingleCutMatrix4
