import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.MinorData00

namespace Levine.ChartWalshPrice.Mixed5_1255

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def minors : List (Pivot.Minor 5) := minorData000 ++ minorData002 ++ minorData004 ++ minorData006 ++ minorData008 ++ minorData010

end Levine.ChartWalshPrice.Mixed5_1255
