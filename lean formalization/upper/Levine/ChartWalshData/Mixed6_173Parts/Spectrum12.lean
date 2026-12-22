import Levine.ChartWalshData.Mixed6_173Parts.SpectrumData

namespace Levine.ChartWalshPrice.Mixed6_173
open Adaptive SpaceCensus PhysicalCutMasks GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem spectrumPart12 : Segment testSpectrum 12 14 :=
  @segment _ 12 2 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed6_173
