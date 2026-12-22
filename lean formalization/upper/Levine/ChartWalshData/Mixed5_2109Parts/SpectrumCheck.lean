import Levine.ChartWalshData.Mixed5_2109Parts.Spectrum00
import Levine.ChartWalshData.Mixed5_2109Parts.Spectrum03
import Levine.ChartWalshData.Mixed5_2109Parts.Spectrum06
import Levine.ChartWalshData.Mixed5_2109Parts.Spectrum09
import Levine.ChartWalshData.Mixed5_2109Parts.Spectrum12
import Levine.ChartWalshData.Mixed5_2109Parts.Spectrum15

namespace Levine.ChartWalshPrice.Mixed5_2109
open Adaptive SpaceCensus PhysicalCutMasks GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem spectra_ok : cachedSpectra = Pivot.Mixed.Cached.spectra 5 plan :=
  Pivot.Mixed.Cached.listEq_of_segments 9 18 _ _
    (by rfl) (by rfl) (combine (combine spectrumPart0 (combine spectrumPart3 spectrumPart6)) (combine spectrumPart9 (combine spectrumPart12 spectrumPart15)))

end Levine.ChartWalshPrice.Mixed5_2109
