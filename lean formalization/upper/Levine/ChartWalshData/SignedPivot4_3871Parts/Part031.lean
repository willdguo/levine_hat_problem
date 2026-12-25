import Levine.ChartWalshData.SignedPivot4_3871Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_3871

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0xbe0006], 7, ![
    ⟨extendPacket4 0xf900b1, extendPacket4 0x5817c01⟩,
    ⟨extendPacket4 0x620056, extendPacket4 0x6002180a⟩,
    ⟨extendPacket4 0x7c0048, extendPacket4 0x1887980⟩,
    ⟨extendPacket4 0xc80080, extendPacket4 0x50a42924⟩,
    ⟨extendPacket4 0x900090, extendPacket4 0x29302930⟩,
    ⟨extendPacket4 0x400040, extendPacket4 0x6000600⟩,
    ⟨extendPacket4 0xa000a0, extendPacket4 0x29402940⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1e0048, extendPacket4 0x60004, extendPacket4 0x208a1980⟩,
      ⟨extendPacket4 0xc80046, extendPacket4 0x8001a, extendPacket4 0x10a41806⟩,
      ⟨extendPacket4 0x4d000e, extendPacket4 0xd001e, extendPacket4 0x50050186⟩,
      ⟨extendPacket4 0xb0048, extendPacket4 0x130004, extendPacket4 0x44220000⟩,
      ⟨extendPacket4 0x150048, extendPacket4 0x150004, extendPacket4 0x24090000⟩], [
      ⟨0, 1, extendPacket4 0x26de1854⟩,
      ⟨0, 2, extendPacket4 0x68c1854⟩,
      ⟨0, 3, extendPacket4 0x10bd1860⟩,
      ⟨0, 4, extendPacket4 0x8d1860⟩,
      ⟨1, 2, extendPacket4 0x408b08d7⟩,
      ⟨1, 3, extendPacket4 0x60d91980⟩,
      ⟨1, 4, extendPacket4 0x20660000⟩,
      ⟨2, 3, extendPacket4 0x100419b4⟩,
      ⟨2, 4, extendPacket4 0x8d01e0⟩,
      ⟨3, 4, extendPacket4 0x60600000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3871
