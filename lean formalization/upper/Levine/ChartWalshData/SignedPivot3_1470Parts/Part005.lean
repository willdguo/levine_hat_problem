import Levine.ChartWalshData.SignedPivot3_1470Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 7 3 [0x110011006300530051007100510071, 0x7c007c005d007c007c001e003e001c], 5, ![
    ⟨extendPacket1 0x2a002a00410019002a006a00220002, extendPacket1 0x1ce21ce24d512a811ce204e663626666⟩,
    ⟨extendPacket1 0x6c006c0064005c005c005400540054, extendPacket1 0x1af81af865781fa81fa8602860286028⟩,
    ⟨extendPacket1 0x1900190070004a0019001900190019, extendPacket1 0x2a812a811d5401e22a812a812a812a81⟩,
    ⟨extendPacket1 0x280028002200280028003800280038, extendPacket1 0x7a847a8463627a847a847ad07a847ad0⟩,
    ⟨extendPacket1 0x600060006800500050006000580060, extendPacket1 0x1d001d006280185018501d0067d01d00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x4600460007000f00020006000a0002, extendPacket1 0x30003000b00070009000b00090001, extendPacket1 0x6180618004b004b0066001e00660660⟩,
      ⟨extendPacket1 0x20002000c000c000c000a000c000c, extendPacket1 0x9000900120012001200110012001a, extendPacket1 0x6060606007800780078018600780660⟩,
      ⟨extendPacket1 0xe000e000b0003000e000c00060002, extendPacket1 0x1b001b00190015001b001a001b0001, extendPacket1 0x1e001e00330033001e0198001e0000⟩], [
      ⟨0, 1, extendPacket1 0x5020502001d008f02fa258e026f2561⟩,
      ⟨0, 2, extendPacket1 0x2a80000290800002920⟩,
      ⟨0, 3, extendPacket1 0x52805280078000002a8059702d00769⟩,
      ⟨0, 4, extendPacket1 0x8f008f004f00dd00f7096f02fa0e78⟩,
      ⟨1, 2, extendPacket1 0x2fa0000000002822222⟩,
      ⟨1, 3, extendPacket1 0x23f023f002a0000008f000000bf0000⟩,
      ⟨1, 4, extendPacket1 0x180018002a00dd0000052800000000⟩,
      ⟨2, 3, extendPacket1 0x2820000⟩,
      ⟨2, 4, extendPacket1 0x520000000002820000⟩,
      ⟨3, 4, extendPacket1 0x8f008f002a000000dd055000950000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x31003100310019003100190076000e, extendPacket1 0xc000c00050001000c00040003001b, extendPacket1 0x5005500550052a8050052a800348408c⟩,
      ⟨extendPacket1 0x5f005f0070005c005c007300220056, extendPacket1 0x70007000400020002000500010003, extendPacket1 0x4830483141407800780222242420606⟩,
      ⟨extendPacket1 0x280028001400450045004d004d001b, extendPacket1 0x80008000600030006000600060005, extendPacket1 0x2a802a8050282409240940a142090483⟩,
      ⟨extendPacket1 0x44004400550053002800270013004d, extendPacket1 0xa000a0007000500080007000d0006, extendPacket1 0x60186018050503035280480303034209⟩,
      ⟨extendPacket1 0x6e006e00130016007400190076000e, extendPacket1 0xb000b000d0006000a00040003001b, extendPacket1 0x1e001e11220a0a210c000000000000⟩,
      ⟨extendPacket1 0x77007700770019003100190076000e, extendPacket1 0xf000f000f0001000c00040003001b, extendPacket1 0x140a140a001e00000000000000000000⟩,
      ⟨extendPacket1 0x26002600310019003100190076000e, extendPacket1 0x13001300050001000c00040003001b, extendPacket1 0xa0a0a0a000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x1619161945892dbf000040324349270a⟩,
      ⟨0, 2, extendPacket1 0x132913294096083706882b19032f6503⟩,
      ⟨0, 3, extendPacket1 0xea50ea50138000002a8000001124225⟩,
      ⟨0, 4, extendPacket1 0x2a002a000000000000000000004225⟩,
      ⟨1, 2, extendPacket1 0x202f202f5092010a008f0982023d2299⟩,
      ⟨1, 3, extendPacket1 0x42ac42ac002a0000032f00000000002a⟩,
      ⟨1, 4, extendPacket1 0xe2a0e2a00000000000000000000002a⟩,
      ⟨2, 3, extendPacket1 0x5185518510040000701f000042090282⟩,
      ⟨2, 4, extendPacket1 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x19001900460046006f006c006f004f, extendPacket1 0x40004000a00160007000a00070007, extendPacket1 0x2a802a8006180618004b0078004b004b⟩,
      ⟨extendPacket1 0xc000c004100740047004b0047006c, extendPacket1 0x1200120001000a000f000d000f000a, extendPacket1 0x2a802a844112424004b0033004b0078⟩,
      ⟨extendPacket1 0x2a002a0064006d006f0075006f0023, extendPacket1 0x100010002000b0007000e0007000d, extendPacket1 0x186018600078002d0000304800000033⟩,
      ⟨extendPacket1 0x75007500220049006f001f006f004f, extendPacket1 0x60006000800110007000f00070007, extendPacket1 0x30483048424222110000300300000000⟩,
      ⟨extendPacket1 0x19001900630046006f006c006f004f, extendPacket1 0x40004000900160007000a00070007, extendPacket1 0x3300000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x11e111e1044222ad000020f20000026b⟩,
      ⟨0, 2, extendPacket1 0x18c418c4000008c0129c0000429c02d0⟩,
      ⟨0, 3, extendPacket1 0x44e3200502fa111002fa02fa⟩,
      ⟨0, 4, extendPacket1 0xa500a5000020570000000000000000⟩,
      ⟨1, 2, extendPacket1 0x22082208000006d8000000b900000239⟩,
      ⟨1, 3, extendPacket1 0x2a80408002a0052002a0078⟩,
      ⟨1, 4, extendPacket1 0x20d020d0000045a0000000000000000⟩,
      ⟨2, 3, extendPacket1 0x1091005242090213⟩,
      ⟨2, 4, extendPacket1 0x81d0000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 1470 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1470 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 1470 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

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

end Levine.ChartWalshPrice.SignedPivot3_1470
