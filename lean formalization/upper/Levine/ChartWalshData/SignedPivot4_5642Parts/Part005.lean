import Levine.ChartWalshData.SignedPivot4_5642Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 5642 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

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

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x3f003f003f003f001f001900160063], 7, ![
    ⟨extendPacket2 0x91009100910091009100a200c100c1, extendPacket2 0x41414141414141414141716248514851⟩,
    ⟨extendPacket2 0xa200a200a200a2004a00bc00f20004, extendPacket2 0x716271627162716210e210e878727878⟩,
    ⟨extendPacket2 0x540054005400540054009100e800e8, extendPacket2 0x71687168716871687168414161806180⟩,
    ⟨extendPacket2 0x400040004000400040004000400010, extendPacket2 0x9040904090409040904090409040014⟩,
    ⟨extendPacket2 0x3000300030003000b800b8005400a2, extendPacket2 0x3100310031003106890689071687162⟩,
    ⟨extendPacket2 0xe800e800e800e80060006000600060, extendPacket2 0x61806180618061800a000a000a000a00⟩,
    ⟨extendPacket2 0x800080008000800080008000800080, extendPacket2 0x14001400140014001400140014001400⟩], [
    ⟨16, [
      ⟨extendPacket2 0x91009100910091004a0091001a00f8, extendPacket2 0x1000100010001000200040006000c, extendPacket2 0x414141414141414110c2414110c22094⟩,
      ⟨extendPacket2 0x540054005400540054002d005a00fc, extendPacket2 0x400040004000400040006000e000e, extendPacket2 0x6060606060606060502840a1006610a4⟩,
      ⟨extendPacket2 0x14001400140014001e00fc00fc0063, extendPacket2 0xc000c000c000c0006000a001c0011, extendPacket2 0x2828282828282828410a198010a43030⟩,
      ⟨extendPacket2 0x27002700270027000a0004001a00f8, extendPacket2 0xf000f000f000f000a00120006000c, extendPacket2 0x480348034803480301e0186000000000⟩,
      ⟨extendPacket2 0x3000300030003004a0091001a00f8, extendPacket2 0x13001300130013000200040006000c, extendPacket2 0x3030303030303030000000000000000⟩,
      ⟨extendPacket2 0x57005700570057004a0091001a00f8, extendPacket2 0x17001700170017000200040006000c, extendPacket2 0x42094209420942090000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x6100610061006140c040c0000034d6⟩,
      ⟨0, 2, extendPacket2 0x413e413e413e413e0146014c0a140000⟩,
      ⟨0, 3, extendPacket2 0x495b495b495b495b0b521f1900580000⟩,
      ⟨0, 4, extendPacket2 0x40c040c040c040c00a861fe00000007c⟩,
      ⟨1, 2, extendPacket2 0x4b004b004b004b146b01b501b534b7⟩,
      ⟨1, 3, extendPacket2 0x295a295a295a295a00b8000015bf34b7⟩,
      ⟨1, 4, extendPacket2 0x4b004b004b004b00000000142034e1⟩,
      ⟨2, 3, extendPacket2 0x2a002a002a002a000000000b8b0000⟩,
      ⟨2, 4, extendPacket2 0x38f038f038f038f0000000001a60000⟩,
      ⟨3, 4, extendPacket2 0xb8b01a60000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x33003300330033008f001a00810004, extendPacket2 0x30003000300030007001100090002, extendPacket2 0x3003300330033003004b08a241412850⟩,
      ⟨extendPacket2 0x670067006700670014002900540029, extendPacket2 0x7000700070007000c001400100005, extendPacket2 0x410a410a410a410a6060089160602850⟩,
      ⟨extendPacket2 0x850085008500850085008b00130004, extendPacket2 0xd000d000d000d000d0015002b0002, extendPacket2 0x2828282828282828002d003321210000⟩,
      ⟨extendPacket2 0x64006400640064005e001a00810004, extendPacket2 0x14001400140014000e001100090002, extendPacket2 0x60186018601860186006000000000000⟩,
      ⟨extendPacket2 0xf500f500f500f5008f001a00810004, extendPacket2 0x150015001500150007001100090002, extendPacket2 0x21212121212121210000000000000000⟩,
      ⟨extendPacket2 0x24002400240024008f001a00810004, extendPacket2 0x1c001c001c001c0007001100090002, extendPacket2 0x18181818181818180000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x75f575f575f575f541e7000040a14ad4⟩,
      ⟨0, 2, extendPacket2 0x610061006100610000010760126a5e⟩,
      ⟨0, 3, extendPacket2 0x9d009d009d009d00a5f0b5840c00000⟩,
      ⟨0, 4, extendPacket2 0x408b408b408b408b0a86009840c00000⟩,
      ⟨0, 5, extendPacket2 0x130000⟩,
      ⟨1, 2, extendPacket2 0x34cb34cb34cb34cb201800b241146001⟩,
      ⟨1, 3, extendPacket2 0x34e134e134e134e10127000020a00000⟩,
      ⟨1, 4, extendPacket2 0x14201420142014200000000020a00000⟩,
      ⟨1, 5, extendPacket2 0x390000⟩,
      ⟨2, 3, extendPacket2 0x2a0b5800000000⟩,
      ⟨2, 5, extendPacket2 0x21060000⟩,
      ⟨3, 4, extendPacket2 0x99b099b099b099b0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x700070007000700029008f00f2002d, extendPacket2 0x180018001800180011000700020007, extendPacket2 0xa140a140a140a142850004b28505028⟩,
      ⟨extendPacket2 0x1700170017001700f2006d00290014, extendPacket2 0x1f001f001f001f0012000e0005000a, extendPacket2 0x4b004b004b004b002850002d28505028⟩,
      ⟨extendPacket2 0xe800e800e800e80029005a00f2002d, extendPacket2 0x200020002000200011001900020007, extendPacket2 0x61806180618061800000006600000000⟩,
      ⟨extendPacket2 0x5e005e005e005e0029008f00f2002d, extendPacket2 0x2e002e002e002e0011000700020007, extendPacket2 0x60066006600660060000000000000000⟩,
      ⟨extendPacket2 0x2e002e002e002e0029008f00f2002d, extendPacket2 0x360036003600360011000700020007, extendPacket2 0x40924092409240920000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x40c040c040c040c0016c002a4ad434aa⟩,
      ⟨0, 2, extendPacket2 0x40c040c040c040c0203201076a5e601c⟩,
      ⟨0, 3, extendPacket2 0x9d009d009d009d000000166000040c0⟩,
      ⟨0, 4, extendPacket2 0x3c403c403c403c40a14016600000000⟩,
      ⟨0, 5, extendPacket2 0x41144114411441140000000000000000⟩,
      ⟨1, 2, extendPacket2 0x20c120c120c120c1211501666001143d⟩,
      ⟨1, 3, extendPacket2 0x84f084f084f084f0000012d0000146b⟩,
      ⟨1, 4, extendPacket2 0x25b025b025b025b0a14000000000000⟩,
      ⟨1, 5, extendPacket2 0x1b501b501b501b50000000000000000⟩,
      ⟨2, 3, extendPacket2 0x8040804080408040000010700000000⟩,
      ⟨2, 4, extendPacket2 0x2100210021002100000000000000000⟩,
      ⟨2, 5, extendPacket2 0x1b501b501b501b50000000000000000⟩,
      ⟨3, 4, extendPacket2 0x19f019f019f019f0000010700000000⟩,
      ⟨3, 5, extendPacket2 0x21152115211521150000000000000000⟩,
      ⟨4, 5, extendPacket2 0x19f019f019f019f0000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5642 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5642 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642
