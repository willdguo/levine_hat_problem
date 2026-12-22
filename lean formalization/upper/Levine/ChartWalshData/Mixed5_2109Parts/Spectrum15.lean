import Levine.ChartWalshData.Mixed5_2109Parts.SpectrumData

namespace Levine.ChartWalshPrice.Mixed5_2109
open Adaptive SpaceCensus PhysicalCutMasks GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem spectrumPart15 : Segment testSpectrum 15 18 :=
  @segment _ 15 3 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed5_2109
