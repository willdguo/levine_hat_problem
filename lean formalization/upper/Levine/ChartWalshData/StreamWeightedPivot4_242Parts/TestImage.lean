import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Prices

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

def testImage := atIndex (Pivot.Parallel.Quick.test 4 plan prices hints)

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
