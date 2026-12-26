import Levine.ChartWalshData.SignedPivot5_1164Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_1164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1af01af01af01ad01ab01c901a80057]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xd100d100d100d100d1017201d101b1, fill 0x56015601560156015601220212011261⟩,
  ⟨fill 0x720072007200240124002401720112, fill 0x66026602660278483c48784822022262⟩,
  ⟨fill 0x24002400240160007201d101240188, fill 0x7848784878484460660212013c483880⟩,
  ⟨fill 0x14001800044, fill 0x445047007828⟩,
  ⟨fill 0x18000000000, fill 0x470000000000⟩], [
  ⟨0, 1, fill 0x71a871a871a84470262210f13300303c⟩,
  ⟨0, 2, fill 0x622262226222515835a8330025222802⟩,
  ⟨0, 3, fill 0x5c8162208f0⟩,
  ⟨0, 4, fill 0x263900000000⟩,
  ⟨1, 2, fill 0x5221522152215481162120f215211801⟩,
  ⟨1, 3, fill 0x262108f0⟩,
  ⟨1, 4, fill 0x300300000000⟩,
  ⟨2, 3, fill 0x5c830030000⟩,
  ⟨2, 4, fill 0x163a00000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1164
