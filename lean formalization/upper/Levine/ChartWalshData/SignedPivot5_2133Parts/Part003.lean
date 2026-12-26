import Levine.ChartWalshData.SignedPivot5_2133Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2133

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1ec00ec01ab0069016601e300e30121]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1f1011201f101920071012401f100d2, fill 0xa0136420a013842542128080a016942⟩,
  ⟨fill 0x1920124012400640192014801920088, fill 0x384228082808790838422e8038427180⟩,
  ⟨fill 0xa000a0011201600024011200a00031, fill 0xe500e5036425150782836420e505501⟩,
  ⟨fill 0x180014801480000012000a001c00080, fill 0x5e202e802e80000050700e505f000e00⟩], [
  ⟨0, 1, fill 0x29402a8011700000283200001b28⟩,
  ⟨0, 2, fill 0xa0a2a802a801b28112228600a0a31a8⟩,
  ⟨0, 3, fill 0xa0a23180a0a0000112228600a0a0000⟩,
  ⟨1, 2, fill 0x1b2829402a801a63117022381b282738⟩,
  ⟨1, 3, fill 0xa582912293300001b280a0a0a580c0b⟩,
  ⟨2, 3, fill 0x13490a0a233900000a612a8012690000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2133
