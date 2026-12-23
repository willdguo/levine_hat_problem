import Levine.ChartWalshData.SignedPivot5_3852Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3852

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x101013101f10011,
  0x7a00d600e200e2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb400c8011400c8, fill 0x6028618018686180⟩,
  ⟨fill 0x2201b1001101b1, fill 0x66222d0155412d01⟩,
  ⟨fill 0xc8003400c000e2, fill 0x618078281e007822⟩,
  ⟨fill 0x131000000000000, fill 0x3501000000000000⟩], [
  ⟨0, 1, fill 0x6a181e006a42⟩,
  ⟨0, 2, fill 0x21202b4114432b05⟩,
  ⟨0, 3, fill 0x6180000000000000⟩,
  ⟨1, 2, fill 0x42d6180184e6180⟩,
  ⟨2, 3, fill 0x6406000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3852
