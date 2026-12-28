import Levine.ChartWalshData.Mixed5_2109HistoricalSplit.Data05

namespace Levine.ChartWalshPrice.Mixed5_2109

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def minors : List (Pivot.Minor 5) := minorData000 ++ minorData016 ++ minorData032 ++ minorData048 ++ minorData064

end Levine.ChartWalshPrice.Mixed5_2109
