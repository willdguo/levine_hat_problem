import Levine.ChartWalshData.SignedPivot5_3542Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 5 3542 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3542 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 5 3542 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 9 2 [0x11b011b00db00d3], 8, ![
    ⟨extendPacket3 0xb100b101310131, extendPacket3 0x7701770111011101⟩,
    ⟨extendPacket3 0x174017401740174, extendPacket3 0x3d083d083d083d08⟩,
    ⟨extendPacket3 0x162016201620008, extendPacket3 0x2302230223027f80⟩,
    ⟨extendPacket3 0x80008001000162, extendPacket3 0x2204220444042302⟩,
    ⟨extendPacket3 0x110011000900100, extendPacket3 0x4410441022104404⟩,
    ⟨extendPacket3 0xc000c000c00090, extendPacket3 0x2320232023202210⟩,
    ⟨extendPacket3 0xa000a0012000c0, extendPacket3 0x2240224044402320⟩,
    ⟨extendPacket3 0x188018801880120, extendPacket3 0x1980198019804440⟩], [
    ⟨16, [
      ⟨extendPacket3 0xb200b200a20031, extendPacket3 0x340034002c0011, extendPacket3 0x4422442244220505⟩,
      ⟨extendPacket3 0x18201820036006a, extendPacket3 0x6c006c004e001c, extendPacket3 0x6600661e001806⟩,
      ⟨extendPacket3 0x12001201a5002f, extendPacket3 0x7400740063001f, extendPacket3 0x4242424241410483⟩,
      ⟨extendPacket3 0x230023018201a1, extendPacket3 0x7d007d006c0021, extendPacket3 0x303030300661111⟩,
      ⟨extendPacket3 0x1880188018801a9, extendPacket3 0x80008000800025, extendPacket3 0x1980198019800891⟩,
      ⟨extendPacket3 0x6a006a01af0031, extendPacket3 0x8c008c008f0011, extendPacket3 0x1806180602850000⟩,
      ⟨extendPacket3 0x3f003f00a20031, extendPacket3 0x970097002c0011, extendPacket3 0x483048300000000⟩], [
      ⟨0, 1, extendPacket3 0x7d507d535540923⟩,
      ⟨0, 2, extendPacket3 0x149014902191175c⟩,
      ⟨0, 3, extendPacket3 0x3281328150cd123b⟩,
      ⟨0, 4, extendPacket3 0x3cc03cc000015ee⟩,
      ⟨0, 5, extendPacket3 0x7d507d503991122⟩,
      ⟨0, 6, extendPacket3 0x6219621914c50000⟩,
      ⟨0, 7, extendPacket3 0x1ab01ab10890000⟩,
      ⟨1, 2, extendPacket3 0xef60ef6180161d5⟩,
      ⟨1, 3, extendPacket3 0x2a802a8049670ef6⟩,
      ⟨1, 4, extendPacket3 0x4c80⟩,
      ⟨1, 5, extendPacket3 0x2a80⟩,
      ⟨1, 6, extendPacket3 0x23a323a30cc40000⟩,
      ⟨1, 7, extendPacket3 0x5b205b20cc40000⟩,
      ⟨2, 3, extendPacket3 0x1ab01ab440804cc⟩,
      ⟨2, 4, extendPacket3 0x4cc⟩,
      ⟨2, 5, extendPacket3 0x20ba⟩,
      ⟨2, 6, extendPacket3 0x1ab01ab067e0000⟩,
      ⟨2, 7, extendPacket3 0x3cc03cc03990000⟩,
      ⟨3, 4, extendPacket3 0x4cc⟩,
      ⟨3, 5, extendPacket3 0x2670267044c0000⟩,
      ⟨3, 6, extendPacket3 0x267026740440000⟩,
      ⟨3, 7, extendPacket3 0x267026705e70000⟩,
      ⟨4, 5, extendPacket3 0x1ab01ab00000000⟩,
      ⟨4, 6, extendPacket3 0x267026700000000⟩,
      ⟨4, 7, extendPacket3 0x1ab01ab00000000⟩,
      ⟨5, 6, extendPacket3 0x1ab01ab01ab0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3000300530093, extendPacket3 0x35003500050049, extendPacket3 0x303030330031122⟩,
      ⟨extendPacket3 0x32003200160032, extendPacket3 0x3c003c00060078, extendPacket3 0x60606060a0a4422⟩,
      ⟨extendPacket3 0x11001101a1003a, extendPacket3 0x4100410011007c, extendPacket3 0x4141414122111980⟩,
      ⟨extendPacket3 0x13001300024005c, extendPacket3 0x580058003a0086, extendPacket3 0x44444444181804c8⟩,
      ⟨extendPacket3 0x3000300530007, extendPacket3 0x3500350005008b, extendPacket3 0x4848⟩], [
      ⟨0, 1, extendPacket3 0x47c447c411220888⟩,
      ⟨0, 2, extendPacket3 0x267026712bb552a⟩,
      ⟨0, 3, extendPacket3 0x41ba41ba112202b2⟩,
      ⟨0, 4, extendPacket3 0x466f466f12bb1122⟩,
      ⟨0, 5, extendPacket3 0x7d507d513101122⟩,
      ⟨0, 6, extendPacket3 0x7d507d5000002b2⟩,
      ⟨0, 7, extendPacket3 0x4cc⟩,
      ⟨1, 2, extendPacket3 0x7d507d52b2b0888⟩,
      ⟨1, 3, extendPacket3 0x88804cc⟩,
      ⟨1, 4, extendPacket3 0x45a345a329190923⟩,
      ⟨1, 5, extendPacket3 0x8880c44⟩,
      ⟨1, 6, extendPacket3 0xc44⟩,
      ⟨1, 7, extendPacket3 0x4c80⟩,
      ⟨2, 3, extendPacket3 0x2670267039904cc⟩,
      ⟨2, 4, extendPacket3 0x45a3⟩,
      ⟨2, 5, extendPacket3 0x39940c4⟩,
      ⟨2, 6, extendPacket3 0x40c4⟩,
      ⟨2, 7, extendPacket3 0x40c4⟩,
      ⟨3, 4, extendPacket3 0x23201ab⟩,
      ⟨3, 5, extendPacket3 0x3cc03cc000001ab⟩,
      ⟨3, 6, extendPacket3 0x267026700000000⟩,
      ⟨3, 7, extendPacket3 0x4cc⟩,
      ⟨4, 5, extendPacket3 0x3990000⟩,
      ⟨4, 6, extendPacket3 0x2670267000001ab⟩,
      ⟨5, 6, extendPacket3 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1c501c500150045, extendPacket3 0x3000300330003, extendPacket3 0x4209420909092409⟩,
      ⟨extendPacket3 0x16001601320008, extendPacket3 0x6000600340004, extendPacket3 0xa0a0a0a22221e00⟩,
      ⟨extendPacket3 0x27002700030053, extendPacket3 0xf000f00350009, extendPacket3 0x4803480333333003⟩,
      ⟨extendPacket3 0x1c501c501a60016, extendPacket3 0x300030056000a, extendPacket3 0x18180a0a⟩], [
      ⟨0, 1, extendPacket3 0x8880888383b01ab⟩,
      ⟨0, 2, extendPacket3 0x466f466f01ab175c⟩,
      ⟨0, 3, extendPacket3 0x401140110000123b⟩,
      ⟨0, 4, extendPacket3 0x2320000⟩,
      ⟨0, 5, extendPacket3 0x11220000⟩,
      ⟨0, 6, extendPacket3 0x11220000⟩,
      ⟨1, 2, extendPacket3 0x419041929190c44⟩,
      ⟨1, 3, extendPacket3 0x923092300002b2b⟩,
      ⟨1, 4, extendPacket3 0x21910000⟩,
      ⟨1, 5, extendPacket3 0x8880000⟩,
      ⟨1, 6, extendPacket3 0x8880000⟩,
      ⟨2, 3, extendPacket3 0x1ab01ab00000319⟩,
      ⟨2, 4, extendPacket3 0x22080000⟩,
      ⟨2, 5, extendPacket3 0x3990000⟩,
      ⟨2, 6, extendPacket3 0x3990000⟩,
      ⟨4, 5, extendPacket3 0x3990000⟩,
      ⟨4, 6, extendPacket3 0x2320000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1a101a1002701ec, extendPacket3 0x110011000f0026, extendPacket3 0x1111111103036018⟩,
      ⟨extendPacket3 0x15001501f100a9, extendPacket3 0x33003300210035, extendPacket3 0x909090912210891⟩,
      ⟨extendPacket3 0x240024009301aa, extendPacket3 0x3a003a0025004c, extendPacket3 0x1818181811226180⟩,
      ⟨extendPacket3 0x1a101a100270015, extendPacket3 0x110011000f0063, extendPacket3 0x909⟩], [
      ⟨0, 1, extendPacket3 0x1e7f1e7f219101ab⟩,
      ⟨0, 2, extendPacket3 0x328101ab⟩,
      ⟨0, 3, extendPacket3 0x1490149001ab0000⟩,
      ⟨0, 4, extendPacket3 0x5b205b2000001ab⟩,
      ⟨0, 5, extendPacket3 0x10891089039902b2⟩,
      ⟨0, 6, extendPacket3 0x319⟩,
      ⟨1, 2, extendPacket3 0x232484c⟩,
      ⟨1, 3, extendPacket3 0x888088800002111⟩,
      ⟨1, 4, extendPacket3 0x5b205b200000923⟩,
      ⟨1, 5, extendPacket3 0x7d507d500002111⟩,
      ⟨1, 6, extendPacket3 0x2999⟩,
      ⟨2, 3, extendPacket3 0x23240c4⟩,
      ⟨2, 4, extendPacket3 0x2b2⟩,
      ⟨2, 5, extendPacket3 0x23240c4⟩,
      ⟨2, 6, extendPacket3 0x40c4⟩,
      ⟨3, 4, extendPacket3 0x419041900000000⟩,
      ⟨4, 5, extendPacket3 0x4190419000002b2⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x310031003100a2, extendPacket3 0x9000900090058, extendPacket3 0x5500550050054422⟩,
      ⟨extendPacket3 0x7000700110132, extendPacket3 0x47004700410068, extendPacket3 0x4b004b0041412222⟩,
      ⟨extendPacket3 0x36003601110024, extendPacket3 0x4e004e00490072, extendPacket3 0x1e001e0011446018⟩,
      ⟨extendPacket3 0x3100310031002c, extendPacket3 0x9000900090076, extendPacket3 0x618⟩], [
      ⟨0, 1, extendPacket3 0x7c667c6600000000⟩,
      ⟨0, 2, extendPacket3 0x5098509800000000⟩,
      ⟨0, 3, extendPacket3 0x63b263b201ab0000⟩,
      ⟨0, 6, extendPacket3 0x552a552a10890000⟩,
      ⟨1, 2, extendPacket3 0x7d507d500006519⟩,
      ⟨1, 3, extendPacket3 0x2a802a8000002111⟩,
      ⟨1, 4, extendPacket3 0x2111⟩,
      ⟨1, 5, extendPacket3 0x26c4⟩,
      ⟨2, 3, extendPacket3 0x4711⟩,
      ⟨2, 4, extendPacket3 0x319⟩,
      ⟨2, 5, extendPacket3 0x607e⟩,
      ⟨3, 4, extendPacket3 0x1ab⟩,
      ⟨3, 5, extendPacket3 0x1ab⟩,
      ⟨3, 6, extendPacket3 0x40440000⟩,
      ⟨4, 6, extendPacket3 0x1ab⟩,
      ⟨5, 6, extendPacket3 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x12101210032001e, extendPacket3 0x190019003c000e, extendPacket3 0x1111111160066180⟩,
      ⟨extendPacket3 0x1a601a600b00039, extendPacket3 0x56005600580015, extendPacket3 0x1818181822442a80⟩,
      ⟨extendPacket3 0x1a501a500120027, extendPacket3 0x6300630074001b, extendPacket3 0x909090942424b00⟩], [
      ⟨0, 1, extendPacket3 0x1e7f1e7f00002476⟩,
      ⟨0, 2, extendPacket3 0x14901490000046ba⟩,
      ⟨0, 3, extendPacket3 0x153b153b00001390⟩,
      ⟨0, 4, extendPacket3 0x419041900000000⟩,
      ⟨0, 5, extendPacket3 0x419041900000000⟩,
      ⟨0, 6, extendPacket3 0x153b153b00000000⟩,
      ⟨1, 2, extendPacket3 0x888088821914c80⟩,
      ⟨1, 3, extendPacket3 0x3ec5⟩,
      ⟨1, 4, extendPacket3 0xd3a0d3a000064b2⟩,
      ⟨1, 5, extendPacket3 0xf5d0f5d21910000⟩,
      ⟨1, 6, extendPacket3 0x21910000⟩,
      ⟨2, 3, extendPacket3 0x67e07d5⟩,
      ⟨2, 4, extendPacket3 0x4190419000045a3⟩,
      ⟨2, 5, extendPacket3 0x3990000⟩,
      ⟨2, 6, extendPacket3 0x5e70000⟩,
      ⟨3, 4, extendPacket3 0x419041900000000⟩,
      ⟨3, 5, extendPacket3 0x44c0000⟩,
      ⟨3, 6, extendPacket3 0x40440000⟩,
      ⟨4, 6, extendPacket3 0x419041900000000⟩,
      ⟨5, 6, extendPacket3 0x44c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x101010100070011, extendPacket3 0x51005100470081, extendPacket3 0x11111111004b1441⟩,
      ⟨extendPacket3 0x1af01af00040019, extendPacket3 0x8f008f00720085, extendPacket3 0x1089108900780a41⟩,
      ⟨extendPacket3 0xe000e00230036, extendPacket3 0x9e009e007d009a, extendPacket3 0x198019800331e00⟩], [
      ⟨0, 1, extendPacket3 0x1e7f1e7f25dd1d66⟩,
      ⟨0, 2, extendPacket3 0x1089108922080319⟩,
      ⟨0, 3, extendPacket3 0x153b153b01ab0000⟩,
      ⟨0, 4, extendPacket3 0x153b153b03991122⟩,
      ⟨0, 5, extendPacket3 0x1ab0000⟩,
      ⟨0, 6, extendPacket3 0x153b153b044c0000⟩,
      ⟨0, 7, extendPacket3 0x1db31db300000000⟩,
      ⟨1, 2, extendPacket3 0x7d507d527ef0c44⟩,
      ⟨1, 3, extendPacket3 0x1fd4⟩,
      ⟨1, 4, extendPacket3 0x419041925dd4c80⟩,
      ⟨1, 5, extendPacket3 0x67e0000⟩,
      ⟨1, 7, extendPacket3 0x45a3⟩,
      ⟨2, 3, extendPacket3 0x2320319⟩,
      ⟨2, 4, extendPacket3 0x4190419203a0319⟩,
      ⟨2, 5, extendPacket3 0x1ab0000⟩,
      ⟨2, 6, extendPacket3 0x44c0000⟩,
      ⟨2, 7, extendPacket3 0x567⟩,
      ⟨3, 4, extendPacket3 0x419041902320000⟩,
      ⟨3, 5, extendPacket3 0x1ab0000⟩,
      ⟨4, 6, extendPacket3 0x4190419044c0000⟩,
      ⟨4, 7, extendPacket3 0x5b205b200000000⟩,
      ⟨5, 6, extendPacket3 0x44c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x40004004501f1, extendPacket3 0x72007200030041, extendPacket3 0x2828282824091221⟩,
      ⟨extendPacket3 0x3500350029001d, extendPacket3 0x7b007b00910067, extendPacket3 0x2828282822111221⟩,
      ⟨extendPacket3 0x40004006c01f1, extendPacket3 0x72007200920041, extendPacket3 0x6180000⟩], [
      ⟨0, 1, extendPacket3 0x294c294c0d6f1445⟩,
      ⟨0, 2, extendPacket3 0x1445⟩,
      ⟨0, 4, extendPacket3 0x3990000⟩,
      ⟨0, 5, extendPacket3 0x5b205b200001089⟩,
      ⟨0, 7, extendPacket3 0x9230000⟩,
      ⟨1, 2, extendPacket3 0xb112111⟩,
      ⟨1, 3, extendPacket3 0x2b2b2b2b00000000⟩,
      ⟨1, 4, extendPacket3 0x25dd0000⟩,
      ⟨1, 5, extendPacket3 0x7d507d5000023a3⟩,
      ⟨1, 6, extendPacket3 0x567⟩,
      ⟨1, 7, extendPacket3 0x44c0000⟩,
      ⟨2, 5, extendPacket3 0x2208⟩,
      ⟨2, 6, extendPacket3 0x567⟩,
      ⟨2, 7, extendPacket3 0x29190000⟩,
      ⟨3, 5, extendPacket3 0x1ab01ab00000000⟩,
      ⟨5, 6, extendPacket3 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18001800350003, extendPacket3 0x980098007b0069, extendPacket3 0x780078024090033⟩,
      ⟨extendPacket3 0x3c003c003f000b, extendPacket3 0xa200a20097006d, extendPacket3 0x780078024090033⟩], [
      ⟨0, 1, extendPacket3 0x63b263b228b20000⟩,
      ⟨0, 2, extendPacket3 0x32810319⟩,
      ⟨0, 3, extendPacket3 0x27ba27ba01ab1390⟩,
      ⟨0, 4, extendPacket3 0x3cc03cc00000000⟩,
      ⟨0, 5, extendPacket3 0x3cc03cc03990000⟩,
      ⟨0, 6, extendPacket3 0x1ab0000⟩,
      ⟨0, 7, extendPacket3 0x67e067e09230000⟩,
      ⟨1, 2, extendPacket3 0x3ddc2111⟩,
      ⟨1, 3, extendPacket3 0x23a323a365991445⟩,
      ⟨1, 4, extendPacket3 0x45a345a300000000⟩,
      ⟨1, 5, extendPacket3 0x7d507d525dd23a3⟩,
      ⟨1, 6, extendPacket3 0x659907d5⟩,
      ⟨1, 7, extendPacket3 0x5b205b2044c0000⟩,
      ⟨2, 3, extendPacket3 0x567⟩,
      ⟨2, 5, extendPacket3 0x2111⟩,
      ⟨2, 6, extendPacket3 0x567⟩,
      ⟨2, 7, extendPacket3 0x29190000⟩,
      ⟨3, 7, extendPacket3 0x1ab01ab00000000⟩,
      ⟨4, 7, extendPacket3 0x1ab01ab00000000⟩,
      ⟨5, 7, extendPacket3 0x3cc03cc00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542
