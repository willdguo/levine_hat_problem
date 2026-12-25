import Levine.ChartWalshData.SignedPivot4_3021Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_3021

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0x70007008f0024], 7, ![
    ⟨extendPacket4 0xa500a500d10011, extendPacket4 0x44904497f415541⟩,
    ⟨extendPacket4 0xd600d600a20042, extendPacket4 0x340a340a4f026562⟩,
    ⟨extendPacket4 0xc800c800b400c8, extendPacket4 0x5580558051085580⟩,
    ⟨extendPacket4 0x80008000400080, extendPacket4 0x2904290403042904⟩,
    ⟨extendPacket4 0x200020002000b4, extendPacket4 0x60006000605108⟩,
    ⟨extendPacket4 0x90009000500090, extendPacket4 0x2910291003102910⟩,
    ⟨extendPacket4 0xc000c000c800c0, extendPacket4 0x2a002a0055802a00⟩], [
    ⟨16, [
      ⟨extendPacket4 0xd600d600730011, extendPacket4 0x2000200030001, extendPacket4 0x140a140a30035500⟩,
      ⟨extendPacket4 0xc800c800160042, extendPacket4 0x4000400060002, extendPacket4 0x550055000a0a6060⟩,
      ⟨extendPacket4 0x1e001e00f40048, extendPacket4 0x60006000c000c, extendPacket4 0x208a208a120c3480⟩,
      ⟨extendPacket4 0x2500250025000a, extendPacket4 0x90009000d000e, extendPacket4 0x2d002d00280501e0⟩,
      ⟨extendPacket4 0x48004800730011, extendPacket4 0xc000c00030001, extendPacket4 0x4c804c8000000000⟩], [
      ⟨0, 1, extendPacket4 0x329432943b034114⟩,
      ⟨0, 2, extendPacket4 0x140a140a3117140a⟩,
      ⟨0, 3, extendPacket4 0xf080f082a15140a⟩,
      ⟨1, 2, extendPacket4 0x37833783019f23e8⟩,
      ⟨1, 3, extendPacket4 0x23892389000023e8⟩,
      ⟨2, 3, extendPacket4 0x4f834f8310890000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3021
