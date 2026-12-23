import Levine.ChartWalshData.SignedPivot4_2426Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2426 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2426 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 2426 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x5d005d005d005d007a00d600e400e7], 7, ![
    ⟨extendPacket2 0xea00ea00ea00ea0079007100710021, extendPacket2 0x3e823e823e823e822981560156015511⟩,
    ⟨extendPacket2 0x7900790079007900fc008200b200e2, extendPacket2 0x29812981298129812088424242124102⟩,
    ⟨extendPacket2 0xfc00fc00fc00fc00ea000800080008, extendPacket2 0x20882088208820883e827f807f807f80⟩,
    ⟨extendPacket2 0x480048004800480048002000100010, extendPacket2 0x7c847c847c847c847c84004400140014⟩,
    ⟨extendPacket2 0x50005000500050005000f400f400f4, extendPacket2 0x31003100310031003105f085f085f08⟩,
    ⟨extendPacket2 0x680068006800680060005000600060, extendPacket2 0x7cc07cc07cc07cc00340031003400340⟩,
    ⟨extendPacket2 0xc800c800c800c800c800c000c000c0, extendPacket2 0x58a058a058a058a058a0272027202720⟩], [
    ⟨16, [
      ⟨extendPacket2 0x160016001600160016008200080021, extendPacket2 0x50005000500050006000200040001, extendPacket2 0x1e001e001e001e001e0042421e004411⟩,
      ⟨extendPacket2 0x27002700270027002700f300850031, extendPacket2 0xf000f000f000f000f000300110009, extendPacket2 0x3030303030303030303144109090505⟩,
      ⟨extendPacket2 0x2900290029002900290007004600f2, extendPacket2 0x12001200120012001100130012000a, extendPacket2 0x89108910891089108910303140a4114⟩,
      ⟨extendPacket2 0x460046004600460046000100370021, extendPacket2 0x150015001500150016002900130001, extendPacket2 0xc120c120c120c120c12550003030000⟩,
      ⟨extendPacket2 0x180018001800180018008200080021, extendPacket2 0x180018001800180018000200040001, extendPacket2 0x19801980198019801980000000000000⟩], [
      ⟨0, 1, extendPacket2 0xe330e330e330e330827565616cb4160⟩,
      ⟨0, 2, extendPacket2 0x180118011801180106fb00001d400000⟩,
      ⟨0, 3, extendPacket2 0x1a131a131a131a130c21561000004437⟩,
      ⟨0, 4, extendPacket2 0x1d561d561d561d5609d9030315c80000⟩,
      ⟨0, 5, extendPacket2 0x57a800000000⟩,
      ⟨1, 2, extendPacket2 0x8670867086708671801000000000000⟩,
      ⟨1, 3, extendPacket2 0x4a904a904a904a90000000000000015⟩,
      ⟨1, 4, extendPacket2 0x1110111011101110151030301e80000⟩,
      ⟨2, 3, extendPacket2 0x12db030300000000⟩,
      ⟨2, 4, extendPacket2 0x11101110111011115de03030a630000⟩,
      ⟨2, 5, extendPacket2 0x30300000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf200f200f200f20085008500180008, extendPacket2 0x1900190019001900030011000c0004, extendPacket2 0x41144114411441140909090934803480⟩,
      ⟨extendPacket2 0xe000e000e000e0048000f004e001e, extendPacket2 0x1d001d001d001d0008001700160016, extendPacket2 0x1980198019801984c80208a208a208a⟩,
      ⟨extendPacket2 0x8200820082008200310027003f003f, extendPacket2 0x210021002100210009001b00170017, extendPacket2 0x424242424242424255000303140a140a⟩,
      ⟨extendPacket2 0x36003600360036003f000900180008, extendPacket2 0x2d002d002d002d0017002d000c0004, extendPacket2 0x60606060606060610892a8000000000⟩,
      ⟨extendPacket2 0x4f004f004f004f0085008500180008, extendPacket2 0x2f002f002f002f00030011000c0004, extendPacket2 0x4c804c804c804c80000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x97604a912621162⟩,
      ⟨0, 2, extendPacket2 0xe330e330e330e3304a9000000000000⟩,
      ⟨0, 3, extendPacket2 0x212021202120212495202bb14200000⟩,
      ⟨0, 4, extendPacket2 0xaf000015c816c8⟩,
      ⟨0, 5, extendPacket2 0x7aa43884388⟩,
      ⟨0, 6, extendPacket2 0x138a00000000⟩,
      ⟨1, 2, extendPacket2 0x888088808880888108926b225e126e1⟩,
      ⟨1, 3, extendPacket2 0x2bb00000000⟩,
      ⟨1, 4, extendPacket2 0xaf01b800000000⟩,
      ⟨1, 5, extendPacket2 0x4460446044604460000000043884388⟩,
      ⟨2, 3, extendPacket2 0x4460446044604461089299020a00000⟩,
      ⟨2, 4, extendPacket2 0x1fe01fe01fe01fe10890b8b20a020a0⟩,
      ⟨2, 5, extendPacket2 0xef00ef00ef00ef00002c8100000000⟩,
      ⟨2, 6, extendPacket2 0x1b0200000000⟩,
      ⟨3, 4, extendPacket2 0x40644064406440640000000000000000⟩,
      ⟨3, 5, extendPacket2 0x40644064406440640000000000000000⟩,
      ⟨4, 6, extendPacket2 0x299000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8500850085008500f2000800270029, extendPacket2 0x6000600060006001c0004001b0005, extendPacket2 0x90909090909090941145500410a0891⟩,
      ⟨extendPacket2 0x48004800480048000e0021002f0039, extendPacket2 0x8000800080008001e0021001f000d, extendPacket2 0x4c804c804c804c80619e5500140a0285⟩,
      ⟨extendPacket2 0x310031003100310019000800110006, extendPacket2 0xa000a000a000a002100040021001a, extendPacket2 0x550055005500550020c1000055000a14⟩,
      ⟨extendPacket2 0x3f003f003f003f000f000800270029, extendPacket2 0x1700170017001700270004001b0005, extendPacket2 0x1089108910891089004b000000000000⟩], [
      ⟨0, 1, extendPacket2 0xc210c210c210c212979000056400000⟩,
      ⟨0, 2, extendPacket2 0x108910891089108931d7561014200a60⟩,
      ⟨0, 3, extendPacket2 0x180118011801180120a0000056400015⟩,
      ⟨0, 4, extendPacket2 0x108910891089108920a0000056400000⟩,
      ⟨0, 5, extendPacket2 0x20a057a857a80000⟩,
      ⟨0, 6, extendPacket2 0x30860000138a0000⟩,
      ⟨1, 2, extendPacket2 0x9760976097609760c21000003030a60⟩,
      ⟨1, 3, extendPacket2 0x419a419a419a419a448d000000000015⟩,
      ⟨1, 4, extendPacket2 0xef00ef00ef00ef01fe000000000000⟩,
      ⟨1, 5, extendPacket2 0x1fe000000000000⟩,
      ⟨2, 3, extendPacket2 0x408b00000303089d⟩,
      ⟨2, 4, extendPacket2 0xef00ef00ef00ef00af0000224b0a60⟩,
      ⟨2, 5, extendPacket2 0x1fe030303030000⟩,
      ⟨2, 6, extendPacket2 0x608400001b020000⟩,
      ⟨3, 4, extendPacket2 0x15⟩,
      ⟨4, 6, extendPacket2 0x29c00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1100110011001100e5002800ec0016, extendPacket2 0x220022002200220023000c001c0012, extendPacket2 0x55005500550055000a412a8020940a0a⟩,
      ⟨extendPacket2 0x700070007000700f3002900190037, extendPacket2 0x270027002700270025002500250013, extendPacket2 0x4b004b004b004b0014412a8020c10a0a⟩,
      ⟨extendPacket2 0x380038003800380028002800010016, extendPacket2 0x300030003000300028000c00290012, extendPacket2 0x1e001e001e001e001e00000000550000⟩], [
      ⟨0, 1, extendPacket2 0xedc0edc0edc0edc0151000000000542⟩,
      ⟨0, 2, extendPacket2 0x6540654065406540705299023a30a60⟩,
      ⟨0, 3, extendPacket2 0x888000002fd0000⟩,
      ⟨0, 4, extendPacket2 0x1f441f441f441f4400000000000002e8⟩,
      ⟨0, 5, extendPacket2 0x7aa07aa4388⟩,
      ⟨0, 6, extendPacket2 0x60c460c460c460c43086000000000000⟩,
      ⟨1, 2, extendPacket2 0x9760976097609760a75000000000641⟩,
      ⟨1, 5, extendPacket2 0x151000000004388⟩,
      ⟨1, 6, extendPacket2 0x30c630c630c630c60000000000000000⟩,
      ⟨2, 3, extendPacket2 0x442244224422442256f92a9323b50000⟩,
      ⟨2, 4, extendPacket2 0x20a00000⟩,
      ⟨2, 5, extendPacket2 0x1512c8126e20000⟩,
      ⟨2, 6, extendPacket2 0x6084000000000000⟩,
      ⟨3, 4, extendPacket2 0x160000⟩,
      ⟨3, 5, extendPacket2 0x1fe0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426
