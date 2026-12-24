import Levine.ChartWalshData.SignedPivot4_1591Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1591 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1591 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1591 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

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

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0x21002100630045], 7, ![
    ⟨extendPacket3 0x92009200310092, extendPacket3 0x5542554255015542⟩,
    ⟨extendPacket3 0xc400c400e40051, extendPacket3 0x4148414841185f41⟩,
    ⟨extendPacket3 0x8000800080008, extendPacket3 0x7f807f807f807f80⟩,
    ⟨extendPacket3 0x10001000100010, extendPacket3 0x4000400040004⟩,
    ⟨extendPacket3 0x31003100b20020, extendPacket3 0x5501550155120050⟩,
    ⟨extendPacket3 0x400040006000c4, extendPacket3 0xa100a100a404148⟩,
    ⟨extendPacket3 0x80008000800080, extendPacket3 0x3320332033203320⟩], [
    ⟨16, [
      ⟨extendPacket3 0x31003100390059, extendPacket3 0x10001000050006, extendPacket3 0x550055002a8020c1⟩,
      ⟨extendPacket3 0x21002100560007, extendPacket3 0x18001800120023, extendPacket3 0x5050505140a4141⟩,
      ⟨extendPacket3 0x29002900590015, extendPacket3 0x1c001c00250062, extendPacket3 0x285028520c12121⟩,
      ⟨extendPacket3 0xe000e0007001d, extendPacket3 0x2f002f00330066, extendPacket3 0x61806180030340a1⟩,
      ⟨extendPacket3 0x80008000140059, extendPacket3 0x400040006a0006, extendPacket3 0x3300330018600000⟩,
      ⟨extendPacket3 0x25002500250059, extendPacket3 0x7a007a006b0006, extendPacket3 0x2d002d05280000⟩,
      ⟨extendPacket3 0x2d002d00390059, extendPacket3 0x7e007e00050006, extendPacket3 0x2d002d00000000⟩], [
      ⟨0, 1, extendPacket3 0x4120412001ab02a1⟩,
      ⟨0, 2, extendPacket3 0x62d162d1096b4120⟩,
      ⟨0, 3, extendPacket3 0x4408440814200000⟩,
      ⟨0, 4, extendPacket3 0x50285028158b0000⟩,
      ⟨0, 5, extendPacket3 0x4120412016c001f0⟩,
      ⟨0, 6, extendPacket3 0x1690169013e84381⟩,
      ⟨1, 2, extendPacket3 0x20ea20ea0f120000⟩,
      ⟨1, 3, extendPacket3 0x1ab0000⟩,
      ⟨1, 4, extendPacket3 0x5280000⟩,
      ⟨1, 5, extendPacket3 0x2fa02a1⟩,
      ⟨1, 6, extendPacket3 0x34b0000⟩,
      ⟨2, 3, extendPacket3 0x221022100a200000⟩,
      ⟨2, 4, extendPacket3 0x2b002b003510000⟩,
      ⟨2, 5, extendPacket3 0x20a020a029cb23f1⟩,
      ⟨2, 6, extendPacket3 0x273827380f0820a0⟩,
      ⟨3, 5, extendPacket3 0x2e00000⟩,
      ⟨4, 5, extendPacket3 0x1a0000⟩,
      ⟨5, 6, extendPacket3 0x34b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5600560018000f, extendPacket3 0x30003000c0027, extendPacket3 0x140a140a66000483⟩,
      ⟨extendPacket3 0x16001600670017, extendPacket3 0x2300230013002b, extendPacket3 0x18181818410a0303⟩,
      ⟨extendPacket3 0x1e001e00490005, extendPacket3 0x270027002d006a, extendPacket3 0x4092409220c10528⟩,
      ⟨extendPacket3 0x2f002f000f000d, extendPacket3 0x3700370037006e, extendPacket3 0x4830483048302a8⟩,
      ⟨extendPacket3 0xa000a001c000f, extendPacket3 0x4d004d006e0027, extendPacket3 0x8a208a201e00000⟩,
      ⟨extendPacket3 0x2b002b002d000f, extendPacket3 0x550055006f0027, extendPacket3 0x40a140a102a80000⟩], [
      ⟨0, 1, extendPacket3 0x45a345a340910000⟩,
      ⟨0, 2, extendPacket3 0x633063361800483⟩,
      ⟨0, 3, extendPacket3 0x1ab01ab45a30573⟩,
      ⟨0, 4, extendPacket3 0x4442444245b90000⟩,
      ⟨0, 5, extendPacket3 0x54e154e107c80000⟩,
      ⟨0, 6, extendPacket3 0x4713471341200789⟩,
      ⟨1, 2, extendPacket3 0xc130c1301ab0351⟩,
      ⟨1, 3, extendPacket3 0x1ab005b⟩,
      ⟨1, 4, extendPacket3 0x1e101e105280000⟩,
      ⟨1, 5, extendPacket3 0x4a004a02fa0000⟩,
      ⟨1, 6, extendPacket3 0x408b030a⟩,
      ⟨2, 3, extendPacket3 0x890089001ab01ab⟩,
      ⟨2, 4, extendPacket3 0x1ab0000⟩,
      ⟨2, 5, extendPacket3 0x93b093b210b005b⟩,
      ⟨2, 6, extendPacket3 0xc130c13000001ab⟩,
      ⟨3, 6, extendPacket3 0x1ab01ab00000000⟩,
      ⟨4, 5, extendPacket3 0x1ab01ab001a0000⟩,
      ⟨4, 6, extendPacket3 0x1ab01ab00000000⟩,
      ⟨5, 6, extendPacket3 0x34b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x800080031001f, extendPacket3 0x400040001002f, extendPacket3 0x5500550055000483⟩,
      ⟨extendPacket3 0xf500f500080027, extendPacket3 0x12001200040033, extendPacket3 0x1441144166000303⟩,
      ⟨extendPacket3 0x27002700220025, extendPacket3 0x3300330058007a, extendPacket3 0x303030322220528⟩,
      ⟨extendPacket3 0x1200120013002d, extendPacket3 0x4100410059007e, extendPacket3 0x42424242112202a8⟩], [
      ⟨0, 1, extendPacket3 0x1142114205320000⟩,
      ⟨0, 2, extendPacket3 0x5651565144080483⟩,
      ⟨0, 3, extendPacket3 0x110801ab⟩,
      ⟨0, 4, extendPacket3 0x158b158b11120483⟩,
      ⟨0, 5, extendPacket3 0x1ab01ab00000000⟩,
      ⟨0, 6, extendPacket3 0x43da43da50280789⟩,
      ⟨1, 2, extendPacket3 0x351035106630351⟩,
      ⟨1, 3, extendPacket3 0x2a1⟩,
      ⟨1, 4, extendPacket3 0x5620562000001ab⟩,
      ⟨1, 6, extendPacket3 0x43c0030a⟩,
      ⟨2, 3, extendPacket3 0x22400000⟩,
      ⟨2, 4, extendPacket3 0x224001ab⟩,
      ⟨2, 5, extendPacket3 0x5b⟩,
      ⟨2, 6, extendPacket3 0xc130c13224001ab⟩,
      ⟨4, 5, extendPacket3 0x1ab01ab00000000⟩,
      ⟨4, 6, extendPacket3 0x798079800000000⟩,
      ⟨5, 6, extendPacket3 0xb8b0b8b00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x46004600030008, extendPacket3 0xb000b00510004, extendPacket3 0x140a140a00332a80⟩,
      ⟨extendPacket3 0x60006000b0012, extendPacket3 0x2b002b00550041, extendPacket3 0x1e001e0000332222⟩,
      ⟨extendPacket3 0x2300230003001a, extendPacket3 0x51005100510045, extendPacket3 0x22222222000008a2⟩,
      ⟨extendPacket3 0x4000400030008, extendPacket3 0x62006200510004, extendPacket3 0x2828282800000000⟩], [
      ⟨0, 1, extendPacket3 0x1ab01ab00000a20⟩,
      ⟨0, 2, extendPacket3 0x2b612b61034b23aa⟩,
      ⟨0, 3, extendPacket3 0x4a004a00000000⟩,
      ⟨0, 4, extendPacket3 0x4a004a00000000⟩,
      ⟨0, 5, extendPacket3 0x15c115c100000000⟩,
      ⟨0, 6, extendPacket3 0x633063307c80351⟩,
      ⟨1, 2, extendPacket3 0x277227720000030a⟩,
      ⟨1, 3, extendPacket3 0x4a004a00000000⟩,
      ⟨1, 4, extendPacket3 0x562056200000000⟩,
      ⟨1, 5, extendPacket3 0x4a004a00000000⟩,
      ⟨1, 6, extendPacket3 0x1ab01ab00000bd0⟩,
      ⟨2, 3, extendPacket3 0xa200a2000000000⟩,
      ⟨2, 4, extendPacket3 0x22102210001a0000⟩,
      ⟨2, 5, extendPacket3 0x210b210b00000000⟩,
      ⟨2, 6, extendPacket3 0x52820a0⟩,
      ⟨4, 6, extendPacket3 0x528052800000000⟩,
      ⟨5, 6, extendPacket3 0xa200a2000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x180018002a0018, extendPacket3 0xc000c005c000c, extendPacket3 0x1e001e0008a20780⟩,
      ⟨extendPacket3 0x1a001a001b0002, extendPacket3 0x450045005d0049, extendPacket3 0x1860186008a20660⟩,
      ⟨extendPacket3 0x20002002a000a, extendPacket3 0x490049005c004d, extendPacket3 0x6600660000001e0⟩], [
      ⟨0, 1, extendPacket3 0x5320000⟩,
      ⟨0, 2, extendPacket3 0xc590c5908c004d8⟩,
      ⟨0, 3, extendPacket3 0x10e910e900000000⟩,
      ⟨0, 4, extendPacket3 0x1a0000⟩,
      ⟨0, 6, extendPacket3 0x1690169041200789⟩,
      ⟨1, 2, extendPacket3 0x663030a⟩,
      ⟨1, 6, extendPacket3 0x43c0030a⟩,
      ⟨2, 3, extendPacket3 0x93b093b00000000⟩,
      ⟨2, 6, extendPacket3 0xa200a20000001ab⟩,
      ⟨3, 6, extendPacket3 0x1ab01ab00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xc000c00040028, extendPacket3 0x66006600620014, extendPacket3 0x78007800782a80⟩,
      ⟨extendPacket3 0x140014000c0022, extendPacket3 0x6a006a00660059, extendPacket3 0x78007800782222⟩,
      ⟨extendPacket3 0xc000c0004002a, extendPacket3 0x6600660062005d, extendPacket3 0x8a2⟩], [
      ⟨0, 1, extendPacket3 0xa20⟩,
      ⟨0, 2, extendPacket3 0x23aa⟩,
      ⟨0, 6, extendPacket3 0x351⟩,
      ⟨1, 2, extendPacket3 0x4a004a001a030a⟩,
      ⟨1, 3, extendPacket3 0x4a004a00000a20⟩,
      ⟨1, 6, extendPacket3 0xbd0⟩,
      ⟨2, 3, extendPacket3 0x31b031b000020a0⟩,
      ⟨2, 5, extendPacket3 0x31b031b034b0000⟩,
      ⟨2, 6, extendPacket3 0xa200a200a2020a0⟩,
      ⟨3, 5, extendPacket3 0x2b002b000000000⟩,
      ⟨3, 6, extendPacket3 0x1ab01ab00000000⟩,
      ⟨5, 6, extendPacket3 0xb8b0b8b0b8b0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x69006900210049, extendPacket3 0x3c003c0009000e, extendPacket3 0x20942094050520c1⟩,
      ⟨extendPacket3 0x1c001c00460069, extendPacket3 0x6e006e001a001e, extendPacket3 0x2d002d0140a2094⟩,
      ⟨extendPacket3 0x82008200260061, extendPacket3 0x90009003a001a, extendPacket3 0x1144114406060505⟩,
      ⟨extendPacket3 0x4e004e00fc00f3, extendPacket3 0xf000f000e001b, extendPacket3 0x210c210c120c0055⟩,
      ⟨extendPacket3 0xa500a500fb00fb, extendPacket3 0x3a003a003d001f, extendPacket3 0x120c120c05050505⟩], [
      ⟨0, 1, extendPacket3 0x10e910e905320000⟩,
      ⟨0, 2, extendPacket3 0x22102210176b0528⟩,
      ⟨0, 4, extendPacket3 0x11081108159101f0⟩,
      ⟨0, 5, extendPacket3 0x1108110801ab0000⟩,
      ⟨0, 6, extendPacket3 0x351035107c80000⟩,
      ⟨1, 2, extendPacket3 0x26d926d9001a0000⟩,
      ⟨1, 4, extendPacket3 0x5280528052801ab⟩,
      ⟨1, 5, extendPacket3 0x2fa02fa01b10000⟩,
      ⟨2, 4, extendPacket3 0x20a020a0035120fb⟩,
      ⟨2, 5, extendPacket3 0x210b210b00000000⟩,
      ⟨2, 6, extendPacket3 0xb8b0b8b0f080000⟩,
      ⟨4, 5, extendPacket3 0x2b002b0001a0000⟩,
      ⟨5, 6, extendPacket3 0x89008900b8b0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x6700670029002f, extendPacket3 0x130013000d0037, extendPacket3 0x410a410a2a803480⟩,
      ⟨extendPacket3 0x88008800170092, extendPacket3 0x440044003b0001, extendPacket3 0x4c804c8048035500⟩,
      ⟨extendPacket3 0xfd00fd001f0043, extendPacket3 0x160016003f0043, extendPacket3 0x909090904832121⟩,
      ⟨extendPacket3 0x6f006f00b5004b, extendPacket3 0x17001700230047, extendPacket3 0x4830483061840a1⟩,
      ⟨extendPacket3 0x6700670064002f, extendPacket3 0x13001300420037, extendPacket3 0x60180000⟩], [
      ⟨0, 1, extendPacket3 0x44084408001a5500⟩,
      ⟨0, 2, extendPacket3 0x408b408b24235651⟩,
      ⟨0, 3, extendPacket3 0x44080000⟩,
      ⟨0, 4, extendPacket3 0x45e945e944081420⟩,
      ⟨0, 5, extendPacket3 0x41201420⟩,
      ⟨0, 6, extendPacket3 0x4408440800004381⟩,
      ⟨1, 2, extendPacket3 0xdb80db829d1005b⟩,
      ⟨1, 4, extendPacket3 0x562056200000000⟩,
      ⟨1, 5, extendPacket3 0x1a0000⟩,
      ⟨1, 6, extendPacket3 0x43da0000⟩,
      ⟨2, 3, extendPacket3 0x22400000⟩,
      ⟨2, 4, extendPacket3 0x890089008da20a0⟩,
      ⟨2, 5, extendPacket3 0xb8b20a0⟩,
      ⟨2, 6, extendPacket3 0x8900890210b20a0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591
