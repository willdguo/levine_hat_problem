import Levine.ChartWalshData.SignedPivot4_182Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0xd40012, 0xb80069], 6, ![
    ⟨extendPacket4 0xb90064, extendPacket4 0xe817908⟩,
    ⟨extendPacket4 0x5a00a1, extendPacket4 0x18827105⟩,
    ⟨extendPacket4 0x90005a, extendPacket4 0x24441882⟩,
    ⟨extendPacket4 0x280028, extendPacket4 0x7f907f90⟩,
    ⟨extendPacket4 0x6c00c8, extendPacket4 0x6885aa0⟩,
    ⟨extendPacket4 0xc80080, extendPacket4 0x5aa02440⟩], [
    ⟨16, [
      ⟨extendPacket4 0x8f003e, extendPacket4 0x130005, extendPacket4 0x10896180⟩,
      ⟨extendPacket4 0x1f0028, extendPacket4 0x170008, extendPacket4 0x30036180⟩,
      ⟨extendPacket4 0x1e003e, extendPacket4 0x1a0005, extendPacket4 0x208a0000⟩], [
      ⟨0, 1, extendPacket4 0x2820000⟩,
      ⟨0, 2, extendPacket4 0x240969f1⟩,
      ⟨0, 3, extendPacket4 0x4a66943⟩,
      ⟨0, 4, extendPacket4 0x8880000⟩,
      ⟨1, 2, extendPacket4 0x10320000⟩,
      ⟨1, 3, extendPacket4 0x2820000⟩,
      ⟨2, 3, extendPacket4 0x24090888⟩,
      ⟨3, 4, extendPacket4 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x29000d, extendPacket4 0x50013, extendPacket4 0x2a80002d⟩,
      ⟨extendPacket4 0x280025, extendPacket4 0x8001b, extendPacket4 0x2a80002d⟩], [
      ⟨0, 2, extendPacket4 0x2eb80000⟩,
      ⟨0, 3, extendPacket4 0xeac0888⟩,
      ⟨0, 4, extendPacket4 0x991⟩,
      ⟨1, 3, extendPacket4 0x5⟩,
      ⟨2, 3, extendPacket4 0x24090888⟩,
      ⟨2, 4, extendPacket4 0x888⟩,
      ⟨3, 4, extendPacket4 0x1ab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_182
