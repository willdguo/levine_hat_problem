import Levine.ChartWalshData.SignedPivot5_908Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 908 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x132013200f30082, 0x1f401f400350134], 7, ![
    ⟨extendPacket0 0xf100f100d10071, extendPacket0 0x4041404140515401⟩,
    ⟨extendPacket0 0xc800c801c80008, extendPacket0 0x6a806a8040807f80⟩,
    ⟨extendPacket0 0x92009201b20110, extendPacket0 0x7222722258322a04⟩,
    ⟨extendPacket0 0x110011000300064, extendPacket0 0x2a042a0400147928⟩,
    ⟨extendPacket0 0x1a401a400a40040, extendPacket0 0x462846286c280140⟩,
    ⟨extendPacket0 0xc000c000c00192, extendPacket0 0x1500150015005822⟩,
    ⟨extendPacket0 0x120012001000120, extendPacket0 0x2a102a102a002a10⟩], [
    ⟨16, [
      ⟨extendPacket0 0x390039004a001d, extendPacket0 0x30003000e000b, extendPacket0 0x2a802a8010a45280⟩,
      ⟨extendPacket0 0x5a005a01c70174, extendPacket0 0x600060015000c, extendPacket0 0x8a208a2140a120c⟩,
      ⟨extendPacket0 0x310031000f017c, extendPacket0 0x2100210017000e, extendPacket0 0x4141414104830c0c⟩,
      ⟨extendPacket0 0x8000800450048, extendPacket0 0x22002200190012, extendPacket0 0x66006600002d4c80⟩,
      ⟨extendPacket0 0x17b017b004a001d, extendPacket0 0x2f002f000e000b, extendPacket0 0x660066000000000⟩,
      ⟨extendPacket0 0x1cf01cf004a001d, extendPacket0 0x370037000e000b, extendPacket0 0x303030300000000⟩], [
      ⟨0, 1, extendPacket0 0x2add2add408b0294⟩,
      ⟨0, 2, extendPacket0 0x6b006b1115140a⟩,
      ⟨0, 3, extendPacket0 0x40ca40ca00175000⟩,
      ⟨0, 4, extendPacket0 0x4583458340b6440a⟩,
      ⟨1, 2, extendPacket0 0x2b402b4113f035c⟩,
      ⟨1, 3, extendPacket0 0x409c169e⟩,
      ⟨1, 4, extendPacket0 0x473747374583089e⟩,
      ⟨1, 5, extendPacket0 0x2700270000000000⟩,
      ⟨2, 3, extendPacket0 0x4a814a8151b40bc2⟩,
      ⟨2, 4, extendPacket0 0x1102110211280000⟩,
      ⟨2, 5, extendPacket0 0x522052200000000⟩,
      ⟨3, 4, extendPacket0 0x5220522003d0000⟩,
      ⟨4, 5, extendPacket0 0x1102110200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x173017300110031, extendPacket0 0xd000d00210011, extendPacket0 0x66006611115500⟩,
      ⟨extendPacket0 0x1c701c700f00024, extendPacket0 0x15001500280018, extendPacket0 0x4b004b14145028⟩,
      ⟨extendPacket0 0x4500450021002c, extendPacket0 0x1900190029001a, extendPacket0 0x2d002d05050528⟩], [
      ⟨0, 1, extendPacket0 0x140a⟩,
      ⟨0, 2, extendPacket0 0x40a140a111280000⟩,
      ⟨0, 3, extendPacket0 0x410041001745c2⟩,
      ⟨0, 4, extendPacket0 0x40e040e005220000⟩,
      ⟨1, 2, extendPacket0 0x4215421500000000⟩,
      ⟨1, 3, extendPacket0 0x1169⟩,
      ⟨1, 4, extendPacket0 0x4215421500000000⟩,
      ⟨2, 3, extendPacket0 0x29e029e11280000⟩,
      ⟨2, 4, extendPacket0 0x2a002a00000000⟩,
      ⟨3, 4, extendPacket0 0x29e029e05220000⟩,
      ⟨3, 5, extendPacket0 0x5080000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc800c8003f0008, extendPacket0 0x20002001f0002, extendPacket0 0x2a802a80140a2d00⟩,
      ⟨extendPacket0 0x26002601720015, extendPacket0 0x1c001c00240009, extendPacket0 0x1e001e000c122d00⟩,
      ⟨extendPacket0 0x1f001f017d0008, extendPacket0 0x1f001f00330002, extendPacket0 0x3480348018180000⟩], [
      ⟨0, 1, extendPacket0 0x2096209600003c08⟩,
      ⟨0, 2, extendPacket0 0x112811284a960000⟩,
      ⟨0, 3, extendPacket0 0x15c2⟩,
      ⟨0, 4, extendPacket0 0x522052245940000⟩,
      ⟨1, 2, extendPacket0 0x319431940a370000⟩,
      ⟨1, 3, extendPacket0 0x6889688900003941⟩,
      ⟨1, 4, extendPacket0 0x2f942f9405220000⟩,
      ⟨2, 3, extendPacket0 0x4a814a8111020000⟩,
      ⟨2, 4, extendPacket0 0x5e8b0000⟩,
      ⟨2, 5, extendPacket0 0x140a0000⟩,
      ⟨3, 4, extendPacket0 0x5080000⟩,
      ⟨4, 5, extendPacket0 0x140a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_908
