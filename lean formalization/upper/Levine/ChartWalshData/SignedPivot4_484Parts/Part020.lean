import Levine.ChartWalshData.SignedPivot4_484Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot4_484

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xf3001100f60075, 0x1c006c00190019], 6, ![
    ⟨extendPacket1 0xd900e200ba00ba, extendPacket1 0x2c8160061c821c82⟩,
    ⟨extendPacket1 0x6c002400910091, extendPacket1 0x4c8784850015001⟩,
    ⟨extendPacket1 0xba009100580058, extendPacket1 0x1c8250017c847c84⟩,
    ⟨extendPacket1 0x58008000240024, extendPacket1 0x7c84055078487848⟩,
    ⟨extendPacket1 0xc0004800c00080, extendPacket1 0x6507c8006500550⟩,
    ⟨extendPacket1 0xa000e000a000e0, extendPacket1 0x560066005600660⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6c0046002b002b, extendPacket1 0x2000b00030003, extendPacket1 0x4c818184c804c80⟩,
      ⟨extendPacket1 0x63001100580058, extendPacket1 0x5000c00040004, extendPacket1 0x300311114c804c80⟩,
      ⟨extendPacket1 0xf0035002b002b, extendPacket1 0x7000e00030003, extendPacket1 0x4b090900000000⟩,
      ⟨extendPacket1 0x580046002b002b, extendPacket1 0x8000b00030003, extendPacket1 0x3480000000000000⟩], [
      ⟨0, 1, extendPacket1 0xccf18795cbc5cbc⟩,
      ⟨0, 2, extendPacket1 0x308c00001cb11cb1⟩,
      ⟨0, 3, extendPacket1 0x243a007800000000⟩,
      ⟨1, 2, extendPacket1 0x87f187950025002⟩,
      ⟨1, 3, extendPacket1 0x11000000000⟩,
      ⟨2, 3, extendPacket1 0x1089007800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x81002400240024, extendPacket1 0x9000200080008, extendPacket1 0x5005484830483048⟩,
      ⟨extendPacket1 0x340057000f000f, extendPacket1 0xa0007000b000b, extendPacket1 0x7800484830483048⟩,
      ⟨extendPacket1 0xe2002400240024, extendPacket1 0xc000200080008, extendPacket1 0x6006000000000000⟩,
      ⟨extendPacket1 0x3b002400240024, extendPacket1 0xd000200080008, extendPacket1 0x4803000000000000⟩], [
      ⟨0, 1, extendPacket1 0x2802187950845084⟩,
      ⟨0, 2, extendPacket1 0x807708860016001⟩,
      ⟨0, 3, extendPacket1 0x1006000000780078⟩,
      ⟨1, 2, extendPacket1 0x1801287a208a208a⟩,
      ⟨1, 3, extendPacket1 0x4803000000780078⟩,
      ⟨2, 3, extendPacket1 0x2005000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_484
