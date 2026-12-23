import Levine.ChartWalshData.SignedPivot4_5584Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot4_5584

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xc10091, 0x1e004e], 6, ![
    ⟨extendPacket1 0x2a0062, extendPacket1 0x18826d02⟩,
    ⟨extendPacket1 0x3400f4, extendPacket1 0x79086508⟩,
    ⟨extendPacket1 0x200011, extendPacket1 0x1645541⟩,
    ⟨extendPacket1 0xf80020, extendPacket1 0x62f00164⟩,
    ⟨extendPacket1 0x590048, extendPacket1 0x20c17580⟩,
    ⟨extendPacket1 0xc000b0, extendPacket1 0x1c001770⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1e0042, extendPacket1 0x30009, extendPacket1 0x208a0066⟩,
      ⟨extendPacket1 0xa000a, extendPacket1 0x50019, extendPacket1 0x8a20066⟩,
      ⟨extendPacket1 0x140042, extendPacket1 0x60009, extendPacket1 0x28280000⟩], [
      ⟨0, 1, extendPacket1 0x2d1f0000⟩,
      ⟨0, 2, extendPacket1 0x1ab3184⟩,
      ⟨0, 4, extendPacket1 0x110e⟩,
      ⟨1, 2, extendPacket1 0x20190000⟩,
      ⟨1, 3, extendPacket1 0xa70000⟩,
      ⟨2, 4, extendPacket1 0x2140⟩,
      ⟨3, 4, extendPacket1 0x34⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5584
