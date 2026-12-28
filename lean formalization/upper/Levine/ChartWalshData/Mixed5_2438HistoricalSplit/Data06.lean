import Levine.ChartWalshData.Mixed5_2438HistoricalSplit.Data05

namespace Levine.ChartWalshPrice.Mixed5_2438

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

def testImage := atIndex (Pivot.Mixed.test plan minors hints)

end Levine.ChartWalshPrice.Mixed5_2438
