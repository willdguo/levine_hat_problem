import Levine.ChartWalshData.Mixed5_2109Parts.SpectrumData

namespace Levine.ChartWalshPrice.Mixed5_2109
open Adaptive SpaceCensus PhysicalCutMasks GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem spectrumPart12 : Segment testSpectrum 12 15 :=
  @segment _ 12 3 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed5_2109
