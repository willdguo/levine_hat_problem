import Levine.ChartWalshData.SignedPivot4_3097Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_3097

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x7300f5, 0xd800ab], 6, ![
    ⟨extendPacket1 0x190019, extendPacket1 0x2ac12ac1⟩,
    ⟨extendPacket1 0xb400aa, extendPacket1 0x69080882⟩,
    ⟨extendPacket1 0xaa00c8, extendPacket1 0x8826b84⟩,
    ⟨extendPacket1 0x8800b4, extendPacket1 0x6e846908⟩,
    ⟨extendPacket1 0x680068, extendPacket1 0x7ae07ae0⟩,
    ⟨extendPacket1 0xd80098, extendPacket1 0x6b906e90⟩], [
    ⟨16, [
      ⟨extendPacket1 0x190019, extendPacket1 0x10001, extendPacket1 0x2a8020c1⟩,
      ⟨extendPacket1 0x1e00d1, extendPacket1 0x60005, extendPacket1 0x208a4141⟩,
      ⟨extendPacket1 0x7001e, extendPacket1 0x7000a, extendPacket1 0xa0a6180⟩], [
      ⟨0, 1, extendPacket1 0x22082a80⟩,
      ⟨0, 2, extendPacket1 0x2824151⟩,
      ⟨0, 3, extendPacket1 0x2802⟩,
      ⟨1, 2, extendPacket1 0x28b54209⟩,
      ⟨1, 3, extendPacket1 0x984⟩,
      ⟨2, 3, extendPacket1 0x4130⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x250007, extendPacket1 0xb000b, extendPacket1 0x24090303⟩,
      ⟨extendPacket1 0x220013, extendPacket1 0xc0017, extendPacket1 0x66000303⟩,
      ⟨extendPacket1 0x4d0007, extendPacket1 0x1b000b, extendPacket1 0x42090000⟩], [
      ⟨0, 1, extendPacket1 0x62e20254⟩,
      ⟨0, 2, extendPacket1 0x4b5b⟩,
      ⟨0, 3, extendPacket1 0x44380bb1⟩,
      ⟨0, 4, extendPacket1 0x42094209⟩,
      ⟨1, 2, extendPacket1 0x60010282⟩,
      ⟨1, 3, extendPacket1 0x4b300b7⟩,
      ⟨1, 4, extendPacket1 0x405d00d6⟩,
      ⟨2, 3, extendPacket1 0x6310933⟩,
      ⟨2, 4, extendPacket1 0x1da⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3097
