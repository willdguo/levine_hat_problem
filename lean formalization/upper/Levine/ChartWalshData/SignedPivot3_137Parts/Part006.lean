import Levine.ChartWalshData.SignedPivot3_137Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x770077007700170019007900750011], 6, ![
    ⟨extendPacket2 0x71007100710031007a007a00320062, extendPacket2 0x441144114411552108a208a266127726⟩,
    ⟨extendPacket2 0x720072007200720024002c00710024, extendPacket2 0x77227722772277227808078844117808⟩,
    ⟨extendPacket2 0x80008000800080031003900080008, extendPacket2 0x7f807f807f807f8055212aa17f807f80⟩,
    ⟨extendPacket2 0x500050005000340018001800500031, extendPacket2 0x113411341134780c7f847f8411345521⟩,
    ⟨extendPacket2 0x240024002400400040004800240040, extendPacket2 0x780878087808113011306eb078081130⟩,
    ⟨extendPacket2 0x600060006000600060006000600060, extendPacket2 0x11401140114011401140114011401140⟩], [
    ⟨16, [
      ⟨extendPacket2 0x710071007100030015002c00080008, extendPacket2 0x10001000100130006000200040004, extendPacket2 0x4411441144110303052807802a801980⟩,
      ⟨extendPacket2 0x800080008000b0018001500160015, extendPacket2 0x4000400040017000800060011000a, extendPacket2 0x4c804c804c800483078005280a0a0909⟩,
      ⟨extendPacket2 0x7a007a007a0006000d000d001e001d, extendPacket2 0x600060006001a000e000e0015000e, extendPacket2 0x8a208a208a2060602a802a8208a1089⟩,
      ⟨extendPacket2 0xd000d000d000e0015002c00080008, extendPacket2 0x1d001d001d001e0006000200040004, extendPacket2 0x2d002d002d01860000000000000000⟩,
      ⟨extendPacket2 0xe000e000e00030015002c00080008, extendPacket2 0x1e001e001e00130006000200040004, extendPacket2 0x1e001e001e00000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x40b840b840b8000018d509c4000001e0⟩,
      ⟨0, 2, extendPacket2 0x441d441d441d1f811108000002820000⟩,
      ⟨0, 3, extendPacket2 0x15001500151d30096801e000000000⟩,
      ⟨0, 4, extendPacket2 0x441d441d441d0000000000002a800000⟩,
      ⟨1, 2, extendPacket2 0x888088808880000055007d200000888⟩,
      ⟨1, 3, extendPacket2 0x260026002602b10a0a0a0a00001860⟩,
      ⟨1, 4, extendPacket2 0x442e442e442e00000000000000000000⟩,
      ⟨2, 3, extendPacket2 0x10d707d20000000001d3⟩,
      ⟨2, 4, extendPacket2 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x110011001100080024001800050006, extendPacket2 0x2100210021000400020008001a0013, extendPacket2 0x441144114411078078006600002d001e⟩,
      ⟨extendPacket2 0x12001200120005001e001e000d000e, extendPacket2 0x2200220022000900130013001e0017, extendPacket2 0x442244224422050560186018002d001e⟩,
      ⟨extendPacket2 0x1c001c001c000d0006000600050006, extendPacket2 0x3c003c003c000d001b001b001a0013, extendPacket2 0x780078007802851818061800000000⟩,
      ⟨extendPacket2 0x1f001f001f00080024001800050006, extendPacket2 0x3f003f003f000400020008001a0013, extendPacket2 0x4b004b004b00000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x443b443b443b000060b404b000001980⟩,
      ⟨0, 2, extendPacket2 0x95b095b095b1f81110822a428151866⟩,
      ⟨0, 3, extendPacket2 0x33003300331d30096840b800000000⟩,
      ⟨0, 4, extendPacket2 0x89d089d089d0000000000ac2a800000⟩,
      ⟨0, 5, extendPacket2 0x1c601c601c600000000000000000000⟩,
      ⟨1, 2, extendPacket2 0x260026002600000000202600171108⟩,
      ⟨1, 3, extendPacket2 0x330033003302b110db408b00000000⟩,
      ⟨1, 4, extendPacket2 0x112e112e112e00007861060100000000⟩,
      ⟨1, 5, extendPacket2 0x124c124c124c00000000000000000000⟩,
      ⟨2, 3, extendPacket2 0x10d70000208a00240000⟩,
      ⟨2, 4, extendPacket2 0x202622080033⟩,
      ⟨2, 5, extendPacket2 0xa0a0a0a0a0a00000000000000000000⟩,
      ⟨3, 4, extendPacket2 0x3340b800000000⟩,
      ⟨4, 5, extendPacket2 0x19801980198000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3000300030017000f000f00070017, extendPacket2 0x300030003002b002700270033002b, extendPacket2 0x3300330033004b004b004b004b004b⟩,
      ⟨extendPacket2 0x500050005001f00170017000f001f, extendPacket2 0x1900190019002f002f002f0037002f, extendPacket2 0x2d002d002d004b004b004b004b004b⟩,
      ⟨extendPacket2 0x6000600060017000f000f00070017, extendPacket2 0x1a001a001a002b002700270033002b, extendPacket2 0x1e001e001e00000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x408b408b408b000018d5000000000000⟩,
      ⟨0, 2, extendPacket2 0x1137198000000017113b⟩,
      ⟨0, 3, extendPacket2 0x15001500150000095b003300000000⟩,
      ⟨0, 4, extendPacket2 0x441d441d441d00000000000000000000⟩,
      ⟨0, 5, extendPacket2 0x11040888000000003300⟩,
      ⟨1, 2, extendPacket2 0x331906000000171108⟩,
      ⟨1, 3, extendPacket2 0x260026002600000888110800000000⟩,
      ⟨1, 4, extendPacket2 0x442e442e442e00000000000000000000⟩,
      ⟨1, 5, extendPacket2 0x1906119700003182⟩,
      ⟨2, 3, extendPacket2 0x110801d3003300000033⟩,
      ⟨2, 4, extendPacket2 0x11080000⟩,
      ⟨2, 5, extendPacket2 0x9571108000018440351⟩,
      ⟨3, 5, extendPacket2 0x198001d301d300000000⟩,
      ⟨4, 5, extendPacket2 0x19800000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb000b000b00140004000400140004, extendPacket2 0x70007000700380032003200380032, extendPacket2 0x330033003300780078007800780078⟩,
      ⟨extendPacket2 0x1400140014001c001c001c001c000c, extendPacket2 0x3800380038003c003a003a003c0036, extendPacket2 0x780078007800780078007800780078⟩,
      ⟨extendPacket2 0x170017001700140004000400140004, extendPacket2 0x3b003b003b00380032003200380032, extendPacket2 0x4b004b004b00000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x18d5000000000000⟩,
      ⟨0, 2, extendPacket2 0x95b095b095b11041980000000001108⟩,
      ⟨0, 3, extendPacket2 0x330033003300000968000000000000⟩,
      ⟨0, 4, extendPacket2 0x89d089d089d00000000000000000000⟩,
      ⟨0, 5, extendPacket2 0x1d301d301d311040888000000003300⟩,
      ⟨1, 2, extendPacket2 0x260026002600001906000000001108⟩,
      ⟨1, 3, extendPacket2 0x330033003300000888110800000000⟩,
      ⟨1, 4, extendPacket2 0x112e112e112e00000000000000000000⟩,
      ⟨1, 5, extendPacket2 0x126a126a126a00001906119700003182⟩,
      ⟨2, 3, extendPacket2 0x110801e0000000330000⟩,
      ⟨2, 4, extendPacket2 0x330000000011080033⟩,
      ⟨2, 5, extendPacket2 0xa0a0a0a0a0a09571108000018440351⟩,
      ⟨3, 4, extendPacket2 0x33003300000000⟩,
      ⟨3, 5, extendPacket2 0x198001d301d300000000⟩,
      ⟨4, 5, extendPacket2 0x19801980198000000000000019800000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x2c002c002c0071007a000b0071006a, extendPacket2 0x140014001400110001001500020005, extendPacket2 0x78007800780441108a204b0441108a2⟩,
      ⟨extendPacket2 0x190019001900120013001300130071, extendPacket2 0x25002500250022001d001d000b0018, extendPacket2 0x20c120c120c142423003111100334411⟩,
      ⟨extendPacket2 0x21002100210019001a001a00110013, extendPacket2 0x90009000900350021002100220019, extendPacket2 0x50505050505285010c210c241410033⟩,
      ⟨extendPacket2 0x220022002200650002000200020046, extendPacket2 0xa000a000a00290029002900290003, extendPacket2 0x66006600660028050066006600660c0c⟩,
      ⟨extendPacket2 0x41004100410026006f00210021004e, extendPacket2 0x2900290029002a0007000c000a0007, extendPacket2 0x4444444444440606240905050505408c⟩,
      ⟨extendPacket2 0x2c002c002c00710046000b0071006a, extendPacket2 0x14001400140011000b001500020005, extendPacket2 0xc0c000000000000⟩], [
      ⟨0, 1, extendPacket2 0x65446544654444040000060104834c80⟩,
      ⟨0, 2, extendPacket2 0x483048304831104080e021d05504836⟩,
      ⟨0, 3, extendPacket2 0x4830483048314670000017f0494443b⟩,
      ⟨0, 4, extendPacket2 0x4087080e00000000443b⟩,
      ⟨0, 5, extendPacket2 0x408b408b408b45d700b500ac414f0000⟩,
      ⟨1, 2, extendPacket2 0x2208220822082155083d04b005500888⟩,
      ⟨1, 3, extendPacket2 0x2208220822082237385f048300240000⟩,
      ⟨1, 4, extendPacket2 0x6010601060124057861056300000000⟩,
      ⟨1, 5, extendPacket2 0x24092409240903510000000001d30000⟩,
      ⟨2, 3, extendPacket2 0x18530563104400000000⟩,
      ⟨2, 4, extendPacket2 0x1c601c601c60957400d042f00000000⟩,
      ⟨2, 5, extendPacket2 0x1c601c601c603511108000000000000⟩,
      ⟨3, 4, extendPacket2 0x10db00000000⟩,
      ⟨3, 5, extendPacket2 0x1c601c601c600000155104401f70000⟩,
      ⟨4, 5, extendPacket2 0x1d30000000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1a001a001a007a00710071001b0002, extendPacket2 0x2600260026000600140014000f0021, extendPacket2 0x19801980198008a24411441100336600⟩,
      ⟨extendPacket2 0x2700270027001a000b001100190064, extendPacket2 0x130013001300260015003400260012, extendPacket2 0x9090909090911224c80414102d06018⟩,
      ⟨extendPacket2 0x2f002f002f003700090009000a006c, extendPacket2 0x1700170017001b003c003c002d0016, extendPacket2 0x10891089108909092805285000660618⟩,
      ⟨extendPacket2 0x1a001a001a003f0064006f00290002, extendPacket2 0x2600260026001f00120007000e0021, extendPacket2 0x10896018240902850000⟩,
      ⟨extendPacket2 0x1a001a001a007a004d0027001b0002, extendPacket2 0x26002600260006001e0017000f0021, extendPacket2 0x408c090900000000⟩], [
      ⟨0, 1, extendPacket2 0x550055005500000048850e2504837f80⟩,
      ⟨0, 2, extendPacket2 0x4830483048301d30c3822082d451e61⟩,
      ⟨0, 3, extendPacket2 0x198001e0096802950000⟩,
      ⟨0, 4, extendPacket2 0x4c804c804c801104096800002a806600⟩,
      ⟨0, 5, extendPacket2 0x110400b5082403466600⟩,
      ⟨1, 2, extendPacket2 0x545054505450000683c249605501108⟩,
      ⟨1, 3, extendPacket2 0x680f01d300240000⟩,
      ⟨1, 4, extendPacket2 0x55005500550000004830042f00000000⟩,
      ⟨1, 5, extendPacket2 0x11081108110800332802000001c40000⟩,
      ⟨2, 3, extendPacket2 0x8880033208a01d30000⟩,
      ⟨2, 4, extendPacket2 0x888088808880884403e240933000033⟩,
      ⟨2, 5, extendPacket2 0x8880888088800000033201519800000⟩,
      ⟨3, 4, extendPacket2 0x3300000000⟩,
      ⟨3, 5, extendPacket2 0x86415801f70000⟩,
      ⟨4, 5, extendPacket2 0x3319800000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 137 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 137 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 137 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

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

end Levine.ChartWalshPrice.SignedPivot3_137
