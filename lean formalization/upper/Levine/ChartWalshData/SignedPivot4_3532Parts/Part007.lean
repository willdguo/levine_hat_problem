import Levine.ChartWalshData.SignedPivot4_3532Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3532 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3532 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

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

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x54005400c600c6001700c700d600b7, 0xa800a8003a00d900cb001b00e900a8], 6, ![
    ⟨extendPacket2 0x7900790019004a00710071004a0011, extendPacket2 0x2b812b812ac118c25401540118c25541⟩,
    ⟨extendPacket2 0x2a002a004a001100b2004a0079002a, extendPacket2 0x1982198218c25541601218c22b811982⟩,
    ⟨extendPacket2 0x88008800e800e0008800e000e800e0, extendPacket2 0x7984798478c407447984074478c40744⟩,
    ⟨extendPacket2 0x3c003c00f000f8003400f8003c0098, extendPacket2 0x7880788075078d0780878d007887990⟩,
    ⟨extendPacket2 0xf000f0005c00540068005c00980054, extendPacket2 0x750075006c879487ec006c879907948⟩,
    ⟨extendPacket2 0xa000a000c000c000c000c000c000a0, extendPacket2 0x6600660072007200720072007200660⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2a002a004a004a0034004a004a0011, extendPacket2 0x20002000200010008000200010001, extendPacket2 0x1980198010c210c2780010c210c25500⟩,
      ⟨extendPacket2 0x53005300f1001e0045005c0045002a, extendPacket2 0x300030005001100090010000a0002, extendPacket2 0x300330035005410a240904c824091980⟩,
      ⟨extendPacket2 0x16001600f0000f00860016000f00f1, extendPacket2 0xa000a00080013000a0012000b0005, extendPacket2 0xa0a0a0a0550004b18180a0a04c85005⟩,
      ⟨extendPacket2 0xf000f0000100ac000e006a00090069, extendPacket2 0x100010000d0018000e00260016000d, extendPacket2 0x550055000550198211208a228052805⟩,
      ⟨extendPacket2 0x10001005c00060068001b0006006f, extendPacket2 0x1500150010001d00100027001d0013, extendPacket2 0x55005504c818186600048318063480⟩,
      ⟨extendPacket2 0x6e006e0016001700030003004a0011, extendPacket2 0x1e001e0012001f0023002b00010001, extendPacket2 0x208a208a0a0a48030303122100000000⟩,
      ⟨extendPacket2 0xa000a00017004a0034004a004a0011, extendPacket2 0x200020001f00010008000200010001, extendPacket2 0x66006604b0000000000000000000000⟩,
      ⟨extendPacket2 0x20002004a004a0034004a004a0011, extendPacket2 0x260026000200010008000200010001, extendPacket2 0x660066000000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x23232323308c09683003009a18d8443c⟩,
      ⟨0, 2, extendPacket2 0x32b532b5085811fb51e2060110165002⟩,
      ⟨0, 3, extendPacket2 0x2ab42ab40b5110d6404f104d1d8f018d⟩,
      ⟨0, 4, extendPacket2 0x2195219500d011fb16881460112f1c24⟩,
      ⟨0, 5, extendPacket2 0x2c602c600000000404f143e00000000⟩,
      ⟨1, 2, extendPacket2 0x2005200570584019689b0c6120150888⟩,
      ⟨1, 3, extendPacket2 0x1e0416b204e000020156904⟩,
      ⟨1, 4, extendPacket2 0x8f008f005f047a62a5189b30030000⟩,
      ⟨1, 5, extendPacket2 0xff00ff00000000404f084c00000000⟩,
      ⟨2, 3, extendPacket2 0x23902394134009201e00308004620e7⟩,
      ⟨2, 4, extendPacket2 0xff00ff4262047a1309027200000000⟩,
      ⟨2, 5, extendPacket2 0xff00ff000000000380027200000000⟩,
      ⟨3, 4, extendPacket2 0x44804480587000004a50000000020e7⟩,
      ⟨3, 5, extendPacket2 0x4c704c7000000000000012400000000⟩,
      ⟨4, 5, extendPacket2 0x380000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa200a2004500110019001800a2006a, extendPacket2 0x60006001100020011000c00050026, extendPacket2 0x60066006240955000a414b0060061806⟩,
      ⟨extendPacket2 0x9c009c000f00f1005c0069001b0003, extendPacket2 0x280028001300060018000d0027002b, extendPacket2 0x1e001e0004b500504c8028548033003⟩,
      ⟨extendPacket2 0x14001400ac00180066006700140005, extendPacket2 0x2c002c0018000c001e0013002c0035, extendPacket2 0x60606060019807801e00480328282805⟩,
      ⟨extendPacket2 0x6d006d000e0009000d000e006d006a, extendPacket2 0x2d002d001e000e002d001e002e0026, extendPacket2 0x2850285001e028510890186002d0000⟩,
      ⟨extendPacket2 0x30003006200110019001800a2006a, extendPacket2 0x330033002600020011000c00050026, extendPacket2 0x3030303242400000000000000000000⟩,
      ⟨extendPacket2 0xa200a2009c00110019001800a2006a, extendPacket2 0x60006003000020011000c00050026, extendPacket2 0x1e000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x13af13af005f0000142c0cfb08170877⟩,
      ⟨0, 2, extendPacket2 0x123f123f205a10891801423d2015011f⟩,
      ⟨0, 3, extendPacket2 0x2323232300000000104d404f08511169⟩,
      ⟨0, 4, extendPacket2 0x3a903a92462000012e9401100000425⟩,
      ⟨0, 5, extendPacket2 0x208a208a208a0000104d0000009f0000⟩,
      ⟨1, 2, extendPacket2 0x608e608e205a476a08880f3740141196⟩,
      ⟨1, 3, extendPacket2 0x55705c500004803243d2107⟩,
      ⟨1, 4, extendPacket2 0x8f008f0000000002a40aa4000008e5⟩,
      ⟨1, 5, extendPacket2 0x8f008f013000000000000024a20000⟩,
      ⟨2, 3, extendPacket2 0x40044004055700cd108900000046208a⟩,
      ⟨2, 4, extendPacket2 0x5f00000e89012400000425⟩,
      ⟨2, 5, extendPacket2 0x40744074016f00000888000040140000⟩,
      ⟨3, 4, extendPacket2 0x58700000ae80000000020e7⟩,
      ⟨3, 5, extendPacket2 0x5080000084c000000000000⟩,
      ⟨4, 5, extendPacket2 0x13000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3c003c0019006a0017000d006b0006, extendPacket2 0x8000800010025001f00350033001e, extendPacket2 0x78007802a8018060942502848300a0a⟩,
      ⟨extendPacket2 0x6f006f00180063001a006400640017, extendPacket2 0xb000b000c002b003200380038001f, extendPacket2 0x48304832a8030030942502848300a0a⟩,
      ⟨extendPacket2 0x170017001900650017000d006b0006, extendPacket2 0x1f001f00010036001f00350033001e, extendPacket2 0x3030303000028050000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x23ac23ac12601893204e000028440172⟩,
      ⟨0, 2, extendPacket2 0x3a903a93ab210d679e0446260011320⟩,
      ⟨0, 3, extendPacket2 0xcb00cb02a6430035002500208510000⟩,
      ⟨0, 4, extendPacket2 0x3a903a90000084500c4005e0139081a⟩,
      ⟨0, 5, extendPacket2 0x5002143e01390000⟩,
      ⟨1, 2, extendPacket2 0x208a208a0000005f4803108940521169⟩,
      ⟨1, 3, extendPacket2 0xcb00cb002e900cd4803000001a60000⟩,
      ⟨1, 4, extendPacket2 0x8f008f000004250000000002b60000⟩,
      ⟨1, 5, extendPacket2 0x404f104d01a60000⟩,
      ⟨2, 3, extendPacket2 0x208a19e1030840520000⟩,
      ⟨2, 4, extendPacket2 0x4250260009a00000000⟩,
      ⟨2, 5, extendPacket2 0x1b81047300000000⟩,
      ⟨3, 4, extendPacket2 0x204700c4022c02b60000⟩,
      ⟨3, 5, extendPacket2 0x12401a60000⟩,
      ⟨4, 5, extendPacket2 0xc4000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x6c006c00530045006b003b003c0045, extendPacket2 0x380038000300120033000300080011, extendPacket2 0x2a802a8300324094803480307802409⟩,
      ⟨extendPacket2 0x15001500a2006c001400f800620012, extendPacket2 0x39003900060038003c00080025002a, extendPacket2 0x28282828600606187800780044224422⟩,
      ⟨extendPacket2 0x8800880063005b00c300c3001d0014, extendPacket2 0x40004002b00030003000b003a0034, extendPacket2 0x61806180003348033003300340a12828⟩,
      ⟨extendPacket2 0xdb00db006d00bb006b003b00db003b, extendPacket2 0x70007003500070033000300070003, extendPacket2 0x4b004b00002d0a410000000003034803⟩,
      ⟨extendPacket2 0x6c006c006c00f8006b003b003c0045, extendPacket2 0x380038003800080033000300080011, extendPacket2 0x61850500000000000000000⟩,
      ⟨extendPacket2 0x6c006c00bb0043006b003b003c0045, extendPacket2 0x3800380007000f0033000300080011, extendPacket2 0xa4130030000000000000000⟩,
      ⟨extendPacket2 0x6c006c00ba0045006b003b003c0045, extendPacket2 0x380038000a00120033000300080011, extendPacket2 0x1e0000000000000000000000⟩,
      ⟨extendPacket2 0x6c006c00520045006b003b003c0045, extendPacket2 0x380038000e00120033000300080011, extendPacket2 0x424200000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x2b242b2420055935704c581032f34dab⟩,
      ⟨0, 2, extendPacket2 0x6ab06ab038040b130888000060011320⟩,
      ⟨0, 3, extendPacket2 0x2e8c2e8c0b512047000060010ca065c4⟩,
      ⟨0, 4, extendPacket2 0x2e8c2e8c02390000108900000000011f⟩,
      ⟨0, 5, extendPacket2 0x2ab42ab403560000104d000001a64618⟩,
      ⟨1, 2, extendPacket2 0x600160012005131268890000427b19e1⟩,
      ⟨1, 3, extendPacket2 0x17b84463600128020b074106⟩,
      ⟨1, 4, extendPacket2 0xc3f208a0000112f0905⟩,
      ⟨1, 5, extendPacket2 0x16f0508204e0000013909fa⟩,
      ⟨2, 3, extendPacket2 0x416b22631801000044a3208a⟩,
      ⟨2, 4, extendPacket2 0x5f060100000000408b0448⟩,
      ⟨2, 5, extendPacket2 0x16f03090000000001390172⟩,
      ⟨3, 4, extendPacket2 0x5d820180000000000000000⟩,
      ⟨3, 5, extendPacket2 0x467005f0000000004b720e7⟩,
      ⟨4, 5, extendPacket2 0x130005f0000000001a6006d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532
