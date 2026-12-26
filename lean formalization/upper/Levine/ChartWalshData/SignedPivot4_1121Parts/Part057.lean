import Levine.ChartWalshData.SignedPivot4_1121Parts.Part056

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket10 := widen 8 0 0

def packet10 : Section.Packet :=
  ⟨0, masks 8 0 [0x1f], 7, ![
    ⟨extendPacket10 0x31, extendPacket10 0x5501⟩,
    ⟨extendPacket10 0xf2, extendPacket10 0x6902⟩,
    ⟨extendPacket10 0x6c, extendPacket10 0x288⟩,
    ⟨extendPacket10 0x18, extendPacket10 0x7f84⟩,
    ⟨extendPacket10 0x80, extendPacket10 0xa10⟩,
    ⟨extendPacket10 0x40, extendPacket10 0x520⟩,
    ⟨extendPacket10 0xa0, extendPacket10 0xa40⟩], [
    ⟨16, [
      ⟨extendPacket10 0x18, extendPacket10 0x8, extendPacket10 0x6600⟩,
      ⟨extendPacket10 0x29, extendPacket10 0x9, extendPacket10 0x285⟩,
      ⟨extendPacket10 0x1e, extendPacket10 0x16, extendPacket10 0x4092⟩,
      ⟨extendPacket10 0x2f, extendPacket10 0x17, extendPacket10 0x483⟩,
      ⟨extendPacket10 0xa9, extendPacket10 0x19, extendPacket10 0x2094⟩], [
      ⟨0, 1, extendPacket10 0x6503⟩,
      ⟨0, 2, extendPacket10 0x4505⟩,
      ⟨0, 3, extendPacket10 0x4589⟩,
      ⟨0, 4, extendPacket10 0x4759⟩,
      ⟨1, 2, extendPacket10 0x971⟩,
      ⟨1, 3, extendPacket10 0x971⟩,
      ⟨1, 4, extendPacket10 0x2850⟩,
      ⟨2, 4, extendPacket10 0x856⟩,
      ⟨3, 4, extendPacket10 0x9fd⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x31, extendPacket10 0x1, extendPacket10 0x5500⟩,
      ⟨extendPacket10 0x2c, extendPacket10 0x24, extendPacket10 0x528⟩,
      ⟨extendPacket10 0x1d, extendPacket10 0x25, extendPacket10 0x5028⟩], [
      ⟨0, 1, extendPacket10 0xd54⟩,
      ⟨0, 2, extendPacket10 0x558c⟩,
      ⟨0, 3, extendPacket10 0x8da⟩,
      ⟨0, 5, extendPacket10 0x1420⟩,
      ⟨1, 5, extendPacket10 0x4505⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
