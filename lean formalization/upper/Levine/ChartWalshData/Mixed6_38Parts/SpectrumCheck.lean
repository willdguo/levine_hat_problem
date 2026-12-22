import Levine.ChartWalshData.Mixed6_38Parts.Spectrum00
import Levine.ChartWalshData.Mixed6_38Parts.Spectrum02
import Levine.ChartWalshData.Mixed6_38Parts.Spectrum04
import Levine.ChartWalshData.Mixed6_38Parts.Spectrum06
import Levine.ChartWalshData.Mixed6_38Parts.Spectrum08
import Levine.ChartWalshData.Mixed6_38Parts.Spectrum10
import Levine.ChartWalshData.Mixed6_38Parts.Spectrum12
import Levine.ChartWalshData.Mixed6_38Parts.Spectrum14
import Levine.ChartWalshData.Mixed6_38Parts.Spectrum16

namespace Levine.ChartWalshPrice.Mixed6_38
open Adaptive SpaceCensus PhysicalCutMasks GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem spectra_ok : cachedSpectra = Pivot.Mixed.Cached.spectra 6 plan :=
  Pivot.Mixed.Cached.listEq_of_segments 10 17 _ _
    (by rfl) (by rfl) (combine (combine (combine spectrumPart0 spectrumPart2) (combine spectrumPart4 spectrumPart6)) (combine (combine spectrumPart8 spectrumPart10) (combine spectrumPart12 (combine spectrumPart14 spectrumPart16))))

end Levine.ChartWalshPrice.Mixed6_38
