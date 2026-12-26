import Levine.ChartWalshData.StreamCompact4_4406Parts.PlanData
import Levine.ChartWalshData.StreamCompact4_4406Parts.EvidenceData
import Levine.ChartWalshData.StreamCompact4_4406Parts.ScoresData
import Levine.ChartWalshData.StreamCompact4_4406Parts.HintsData

namespace Levine.ChartWalshPrice.StreamCompact4_4406
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def testImage := atIndex (Pivot.Spaces.test 4 plan (LocalDoubleCut.Polar.Star4406.guard (evidence.fast scores 4406)) hints)

end Levine.ChartWalshPrice.StreamCompact4_4406
