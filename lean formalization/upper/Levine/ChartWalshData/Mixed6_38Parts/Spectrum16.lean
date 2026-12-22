import Levine.ChartWalshData.Mixed6_38Parts.SpectrumData

namespace Levine.ChartWalshPrice.Mixed6_38
open Adaptive SpaceCensus PhysicalCutMasks GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem spectrumPart16 : Segment testSpectrum 16 17 :=
  @segment _ 16 1 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed6_38
