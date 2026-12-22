import Levine.ChartWalshData.Mixed6_173Parts.SpectrumData

namespace Levine.ChartWalshPrice.Mixed6_173
open Adaptive SpaceCensus PhysicalCutMasks GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem spectrumPart10 : Segment testSpectrum 10 12 :=
  @segment _ 10 2 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed6_173
