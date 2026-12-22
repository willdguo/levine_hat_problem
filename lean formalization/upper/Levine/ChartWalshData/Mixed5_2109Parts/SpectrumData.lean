import Levine.ChartWalshData.Mixed5_2109Parts.Data
import Levine.ChartWalshCacheEquality

namespace Levine.ChartWalshPrice.Mixed5_2109
open Adaptive SpaceCensus PhysicalCutMasks GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def testSpectrum := Pivot.Mixed.Cached.atEq 9 cachedSpectra (Pivot.Mixed.Cached.spectra 5 plan)

end Levine.ChartWalshPrice.Mixed5_2109
