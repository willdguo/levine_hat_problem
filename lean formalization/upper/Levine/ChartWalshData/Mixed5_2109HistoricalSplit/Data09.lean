import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Data08

namespace Levine.ChartWalshPrice.Mixed5_2109

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

def testImage := atIndex (Pivot.Mixed.Cached.fastTest plan.lower cachedSpectra minors hints)

end Levine.ChartWalshPrice.Mixed5_2109
