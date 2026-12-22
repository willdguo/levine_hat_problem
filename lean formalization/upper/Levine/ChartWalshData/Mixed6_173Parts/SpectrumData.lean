import Levine.ChartWalshData.Mixed6_173Parts.Data
import Levine.ChartWalshCacheEquality

namespace Levine.ChartWalshPrice.Mixed6_173
open Adaptive SpaceCensus PhysicalCutMasks GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def testSpectrum := Pivot.Mixed.Cached.atEq 10 cachedSpectra (Pivot.Mixed.Cached.spectra 6 plan)

end Levine.ChartWalshPrice.Mixed6_173
