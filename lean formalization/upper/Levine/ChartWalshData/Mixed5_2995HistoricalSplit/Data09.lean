import Levine.ChartWalshData.Mixed5_2995HistoricalSplit.Data08

namespace Levine.ChartWalshPrice.Mixed5_2995

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def minors : List (Pivot.Minor 5) := minorData000 ++ minorData012 ++ minorData024 ++ minorData036 ++ minorData048 ++ minorData060 ++ minorData072 ++ minorData084

end Levine.ChartWalshPrice.Mixed5_2995
