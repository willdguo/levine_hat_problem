import Levine.ChartWalshData.SignedPivot3_159Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 7 3 [0x4e004e0024002d004a002100050043], 6, ![
    ⟨extendPacket3 0x310031001100520031005200520071, extendPacket3 0x54015401555162025401620262025061⟩,
    ⟨extendPacket3 0x52005200520031006c004400550024, extendPacket3 0x620262026202540102c87c1829497928⟩,
    ⟨extendPacket3 0x640064000800640052000800080008, extendPacket3 0x7d487d487f807d4862027f807f807f80⟩,
    ⟨extendPacket3 0x100010001000100010001000100010, extendPacket3 0x40004000400040004000400040004⟩,
    ⟨extendPacket3 0x200020006400280020003100200020, extendPacket3 0x15001507d487ed00150540101500150⟩,
    ⟨extendPacket3 0x480048004000400048004000400052, extendPacket3 0x7be07be0046004607be0046004606202⟩], [
    ⟨16, [
      ⟨extendPacket3 0x7000700110017001f004c00180007, extendPacket3 0x700070001000f000f0006000c0023, extendPacket3 0x90909091441034804c801981e00004b⟩,
      ⟨extendPacket3 0x1600160019004c004c0006001a000f, extendPacket3 0x160016000500140012000b00250027, extendPacket3 0x140a140a0a410198019806181860004b⟩,
      ⟨extendPacket3 0x1a001a001a00090001001800020007, extendPacket3 0x2200220026001a0019000c00290023, extendPacket3 0x19801980186002d00550078006600000⟩,
      ⟨extendPacket3 0xb000b00020017001f004c00180007, extendPacket3 0x330033002a000f000f0006000c0023, extendPacket3 0x4830483066000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x202a202a57a00000148826b92a800000⟩,
      ⟨0, 2, extendPacket3 0x7d497d495c2343791420220836210051⟩,
      ⟨0, 3, extendPacket3 0x442200000000000000000000⟩,
      ⟨0, 4, extendPacket3 0x540b540b000042094512000000000000⟩,
      ⟨0, 5, extendPacket3 0x54d354d3500200000000000022010000⟩,
      ⟨1, 2, extendPacket3 0x405340534b08452a00a825bb22702208⟩,
      ⟨1, 3, extendPacket3 0x4209000000a8001809100000⟩,
      ⟨1, 4, extendPacket3 0x42094209000044b202fa000000000000⟩,
      ⟨1, 5, extendPacket3 0x40534053420900001111000028022390⟩,
      ⟨2, 3, extendPacket3 0x1080000018011110000⟩,
      ⟨2, 4, extendPacket3 0x4090409000005d94209000000000000⟩,
      ⟨2, 5, extendPacket3 0x91009100c2100001059000014202112⟩,
      ⟨3, 4, extendPacket3 0x900130000000000000⟩,
      ⟨3, 5, extendPacket3 0x6900000000000000710000⟩,
      ⟨4, 5, extendPacket3 0x2820282000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x100010008001e001e001e00070017, extendPacket3 0x19001900040015001600070003002b, extendPacket3 0x55005506600601801986018004b004b⟩,
      ⟨extendPacket3 0x2c002c00120012001a0012000f001f, extendPacket3 0x24002400220021002400210007002f, extendPacket3 0x2a802a86600660001e06600004b004b⟩,
      ⟨extendPacket3 0xa000a0008000c0004000c00070017, extendPacket3 0x2a002a00040034003200260003002b, extendPacket3 0x1e001e0000006180078061800000000⟩,
      ⟨extendPacket3 0x1c001c0008001e001e001e00070017, extendPacket3 0x3c003c00040015001600070003002b, extendPacket3 0x6180618000000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x6408640846a00000000046b823900000⟩,
      ⟨0, 2, extendPacket3 0x65306530426026490000420921120051⟩,
      ⟨0, 3, extendPacket3 0x44224422000000000000000000000000⟩,
      ⟨0, 4, extendPacket3 0x780078000022700000000000000000⟩,
      ⟨0, 5, extendPacket3 0x410222080000600100000000⟩,
      ⟨1, 2, extendPacket3 0x47404740220844220078242322792208⟩,
      ⟨1, 3, extendPacket3 0x42094209000000000000000000000000⟩,
      ⟨1, 4, extendPacket3 0x442201e0000000000000⟩,
      ⟨1, 5, extendPacket3 0xa000a02208500200a8001800002390⟩,
      ⟨2, 3, extendPacket3 0x4090409000000000000000000000000⟩,
      ⟨2, 4, extendPacket3 0x1380138000000000078000000000000⟩,
      ⟨2, 5, extendPacket3 0x7b307b3054910190078000000002112⟩,
      ⟨3, 5, extendPacket3 0xa000a0000000000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x25a025a000002120130000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1700170003000e000e000400170003, extendPacket3 0xf000f0023001d001e0022000b0031, extendPacket3 0x420942090033601801980078004b0033⟩,
      ⟨extendPacket3 0x110011000b0002000a0002001f000b, extendPacket3 0x11001100270029002c0029000f0035, extendPacket3 0x441144110033660001e00660004b0033⟩,
      ⟨extendPacket3 0xc000c0003001c0014001c00170003, extendPacket3 0x3400340023003c003a002e000b0031, extendPacket3 0x6180618000006180078061800000000⟩], [
      ⟨0, 1, extendPacket3 0x4209420943800000000026a123900000⟩,
      ⟨0, 2, extendPacket3 0x4090409427126490000220821120051⟩,
      ⟨0, 3, extendPacket3 0x4090409000000000000000000000000⟩,
      ⟨0, 4, extendPacket3 0x40534053000022700000000000000000⟩,
      ⟨0, 5, extendPacket3 0x445a445a000022080000006000000000⟩,
      ⟨1, 2, extendPacket3 0x42094209410244220078243b22792221⟩,
      ⟨1, 3, extendPacket3 0x42094209000000000000001800000000⟩,
      ⟨1, 4, extendPacket3 0x442201e0000000000000⟩,
      ⟨1, 5, extendPacket3 0x420942090000500200a8006000002390⟩,
      ⟨2, 3, extendPacket3 0x4090409000000000000000000000000⟩,
      ⟨2, 4, extendPacket3 0x780078000000000078000000000051⟩,
      ⟨2, 5, extendPacket3 0x25a025a006910190078000000002112⟩,
      ⟨3, 5, extendPacket3 0x6000000000⟩,
      ⟨4, 5, extendPacket3 0x25a025a000002120130000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6000600130007000f001600080013, extendPacket3 0x1e001e002b00070007000300040039, extendPacket3 0x140a140a00330a4114411e0066000033⟩,
      ⟨extendPacket3 0x1d001d001b0019001100080012001b, extendPacket3 0x250025002f0012001100040021003d, extendPacket3 0x1089108900330a4114411e0066000033⟩,
      ⟨extendPacket3 0x1b001b00130007000f001600080013, extendPacket3 0x3b003b002b00070007000300040039, extendPacket3 0x4830483000000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x540b540b4380043904013ea023900000⟩,
      ⟨0, 2, extendPacket3 0x409040942714e500401220847310051⟩,
      ⟨0, 3, extendPacket3 0x10291029000000000000000000000000⟩,
      ⟨0, 4, extendPacket3 0x540b540b000042095403000000000000⟩,
      ⟨0, 5, extendPacket3 0x50025002000000000000000042000000⟩,
      ⟨1, 2, extendPacket3 0x62b062b4102406300003c2222702221⟩,
      ⟨1, 4, extendPacket3 0x42094209000040630362000000000000⟩,
      ⟨1, 5, extendPacket3 0x408b408b000000001111000021122390⟩,
      ⟨2, 3, extendPacket3 0x780078000000000000000000000000⟩,
      ⟨2, 4, extendPacket3 0x4090409000008604209000000000051⟩,
      ⟨2, 5, extendPacket3 0x68b068b006900001059000005402112⟩,
      ⟨3, 5, extendPacket3 0xd800d8000000000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x2820282000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 159 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 159 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 159 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159
