import Levine.ChartWalshData.SignedPivot4_3871Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot4_3871

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x71007100560057], 7, ![
    ⟨extendPacket2 0x62006200f100b1, extendPacket2 0x600260027a017c01⟩,
    ⟨extendPacket2 0x34003400620062, extendPacket2 0x7808780860026002⟩,
    ⟨extendPacket2 0x8000800080008, extendPacket2 0x7f807f807f807f80⟩,
    ⟨extendPacket2 0xf100f100800080, extendPacket2 0x7a017a0129242924⟩,
    ⟨extendPacket2 0xd000d000340034, extendPacket2 0x2f302f3078087808⟩,
    ⟨extendPacket2 0x80008000d000d0, extendPacket2 0x292429242f302f30⟩,
    ⟨extendPacket2 0xe000e000a000a0, extendPacket2 0x2f402f4029402940⟩], [
    ⟨16, [
      ⟨extendPacket2 0x34003400430080, extendPacket2 0x2000200230008, extendPacket2 0x7800780011110924⟩,
      ⟨extendPacket2 0x3c003c004b0034, extendPacket2 0x6000600270010, extendPacket2 0x780078008917800⟩,
      ⟨extendPacket2 0x1500150015000d, extendPacket2 0x1a001a0031001d, extendPacket2 0x2d002d0009094224⟩,
      ⟨extendPacket2 0x1d001d001d0003, extendPacket2 0x1e001e00350023, extendPacket2 0x5280528010893300⟩], [
      ⟨0, 1, extendPacket2 0x18541418⟩,
      ⟨0, 2, extendPacket2 0x6054605418544856⟩,
      ⟨0, 3, extendPacket2 0x6054605412183dce⟩,
      ⟨0, 4, extendPacket2 0x18543056⟩,
      ⟨0, 5, extendPacket2 0x3062⟩,
      ⟨1, 2, extendPacket2 0x3056305601d40601⟩,
      ⟨1, 3, extendPacket2 0x1854185400006180⟩,
      ⟨1, 4, extendPacket2 0x7800780000000000⟩,
      ⟨2, 3, extendPacket2 0x4d004d00a780f3c⟩,
      ⟨2, 4, extendPacket2 0x158d158d08dd0344⟩,
      ⟨2, 5, extendPacket2 0x340344⟩,
      ⟨3, 4, extendPacket2 0x138c138c198019b4⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8000800008003c, extendPacket2 0x20002000040014, extendPacket2 0x924092407800780⟩,
      ⟨extendPacket2 0x13001300130006, extendPacket2 0x290029000b003a, extendPacket2 0x1122112203030618⟩,
      ⟨extendPacket2 0x1b001b001b006c, extendPacket2 0x2d002d000f003c, extendPacket2 0x4803480304830198⟩,
      ⟨extendPacket2 0x4d004d0008003c, extendPacket2 0x2e002e00040014, extendPacket2 0x5005500500000000⟩], [
      ⟨0, 1, extendPacket2 0x7800780000000c4c⟩,
      ⟨0, 2, extendPacket2 0x220e220e2fd70000⟩,
      ⟨0, 3, extendPacket2 0x2d102d16a181418⟩,
      ⟨0, 4, extendPacket2 0x1e001e000000000⟩,
      ⟨1, 2, extendPacket2 0x3353335326de0344⟩,
      ⟨1, 3, extendPacket2 0x2d102d1618001e0⟩,
      ⟨1, 4, extendPacket2 0x1e001e0000008dd⟩,
      ⟨1, 5, extendPacket2 0x34003400000034⟩,
      ⟨2, 3, extendPacket2 0xa0c0a0c0d990b99⟩,
      ⟨2, 4, extendPacket2 0x126c126c00000909⟩,
      ⟨2, 5, extendPacket2 0x340034000007d5⟩,
      ⟨3, 4, extendPacket2 0x138c138c00001980⟩,
      ⟨3, 5, extendPacket2 0x34003400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4500450034000b, extendPacket2 0x2a002a00100027, extendPacket2 0x210c210c78004803⟩,
      ⟨extendPacket2 0x6000600450011, extendPacket2 0x33003300190041, extendPacket2 0x1e001e28054141⟩,
      ⟨extendPacket2 0x6c006c004d00c2, extendPacket2 0x360036001d0042, extendPacket2 0x198019850050942⟩,
      ⟨extendPacket2 0xe000e0034000b, extendPacket2 0x37003700100027, extendPacket2 0x208a208a00000000⟩], [
      ⟨0, 1, extendPacket2 0x408b⟩,
      ⟨0, 2, extendPacket2 0x20df20df590b695d⟩,
      ⟨0, 3, extendPacket2 0x73986180⟩,
      ⟨0, 4, extendPacket2 0x34003400000000⟩,
      ⟨0, 5, extendPacket2 0x34003400006889⟩,
      ⟨0, 6, extendPacket2 0x695d⟩,
      ⟨1, 2, extendPacket2 0x30503050000210b⟩,
      ⟨1, 3, extendPacket2 0x220e220e00006060⟩,
      ⟨1, 4, extendPacket2 0x210b210b00000000⟩,
      ⟨1, 5, extendPacket2 0x20eb⟩,
      ⟨1, 6, extendPacket2 0x20df⟩,
      ⟨2, 3, extendPacket2 0xa4c0000⟩,
      ⟨2, 4, extendPacket2 0x34003400000000⟩,
      ⟨2, 5, extendPacket2 0x331033100000000⟩,
      ⟨3, 4, extendPacket2 0x1e001e000000000⟩,
      ⟨3, 5, extendPacket2 0x34003400000000⟩,
      ⟨4, 5, extendPacket2 0x305030500000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x80008003c0008, extendPacket2 0x4000400140004, extendPacket2 0x1980198007802d00⟩,
      ⟨extendPacket2 0x43004300060005, extendPacket2 0x190019003a0019, extendPacket2 0x1111111106182d00⟩,
      ⟨extendPacket2 0x4b004b006c0008, extendPacket2 0x1d001d003c0004, extendPacket2 0x891089101980000⟩], [
      ⟨0, 1, extendPacket2 0x185418540a4c0000⟩,
      ⟨0, 2, extendPacket2 0x1d401d40000244e⟩,
      ⟨0, 3, extendPacket2 0x1218259a⟩,
      ⟨0, 4, extendPacket2 0x2802⟩,
      ⟨1, 2, extendPacket2 0x1854185405440000⟩,
      ⟨1, 3, extendPacket2 0x1854185401e00000⟩,
      ⟨1, 4, extendPacket2 0x8dd0000⟩,
      ⟨1, 5, extendPacket2 0x340000⟩,
      ⟨2, 3, extendPacket2 0x2d102d10d990909⟩,
      ⟨2, 4, extendPacket2 0xbd80bd809090545⟩,
      ⟨2, 5, extendPacket2 0x7d50000⟩,
      ⟨3, 4, extendPacket2 0x138c138c19800000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3871
