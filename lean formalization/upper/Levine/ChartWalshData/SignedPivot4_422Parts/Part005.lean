import Levine.ChartWalshData.SignedPivot4_422Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 422 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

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

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0xb800b800b800b800d500a800d80063], 7, ![
    ⟨extendPacket2 0x71007100710071005200f1007100b1, extendPacket2 0x54215421542154216722642154216561⟩,
    ⟨extendPacket2 0xd200d200d200d200f10052005200e4, extendPacket2 0x57225722572257226421672267224908⟩,
    ⟨extendPacket2 0xe400e400e400e4000800e400e40088, extendPacket2 0x49084908490849087f80490849084f80⟩,
    ⟨extendPacket2 0x900090009000900090001000900010, extendPacket2 0x30043004300430043004000430040004⟩,
    ⟨extendPacket2 0xa000a000a000a0002000a000200052, extendPacket2 0x30303030303030300030303000306722⟩,
    ⟨extendPacket2 0x400040004000400064004000c00060, extendPacket2 0x1400140014001407908014031400170⟩,
    ⟨extendPacket2 0x8800880088008800c0008800880080, extendPacket2 0x4f804f804f804f8031404f804f803000⟩], [
    ⟨16, [
      ⟨extendPacket2 0x3500350035003500a3004700230088, extendPacket2 0x150015001500150003000700030004, extendPacket2 0x9090909090909090303420903030780⟩,
      ⟨extendPacket2 0x960096009600960033004200950039, extendPacket2 0x16001600160016000b000a00050005, extendPacket2 0xc120c120c120c1230032222052820c1⟩,
      ⟨extendPacket2 0x410041004100410098000500050045, extendPacket2 0x19001900190019000c000d000d000b, extendPacket2 0x44114411441144114b000528002d2409⟩,
      ⟨extendPacket2 0x930093009300930041002b00260007, extendPacket2 0x1b001b001b001b001a0043000e0013, extendPacket2 0x330033003300335005048306060348⟩,
      ⟨extendPacket2 0x60006000600060049002e00230088, extendPacket2 0x1e001e001e001e001e004e00030004, extendPacket2 0x1e001e001e001e2805618000000000⟩,
      ⟨extendPacket2 0x3100310031003100a3004700230088, extendPacket2 0x210021002100210003000700030004, extendPacket2 0x41414141414141410000000000000000⟩,
      ⟨extendPacket2 0x200020002000200a3004700230088, extendPacket2 0x2a002a002a002a0003000700030004, extendPacket2 0x660066006600660000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x443b443b443b443b4740423a77433061⟩,
      ⟨0, 2, extendPacket2 0x5d5d5d5d5d5d5d5d474065d1414134d1⟩,
      ⟨0, 3, extendPacket2 0x743874387438743832b2440824c5351b⟩,
      ⟨0, 4, extendPacket2 0x740b740b740b740b6044000000000348⟩,
      ⟨0, 5, extendPacket2 0x51655165516551650000000000000000⟩,
      ⟨0, 6, extendPacket2 0x60ab00000000⟩,
      ⟨1, 2, extendPacket2 0x49c949c949c949c90c0b40b843c30601⟩,
      ⟨1, 3, extendPacket2 0x3300330033003300330282133e019b⟩,
      ⟨1, 4, extendPacket2 0x57a057a057a057a00000000000001a8⟩,
      ⟨1, 5, extendPacket2 0x1ca01ca01ca01ca0000000000000000⟩,
      ⟨1, 6, extendPacket2 0x57a00000000⟩,
      ⟨2, 3, extendPacket2 0x11dd11dd11dd11dd210501ca01ca0000⟩,
      ⟨2, 4, extendPacket2 0x1844000000000319⟩,
      ⟨2, 6, extendPacket2 0x28200000000⟩,
      ⟨3, 4, extendPacket2 0x10171017101710170000000000000000⟩,
      ⟨3, 5, extendPacket2 0x11dd11dd11dd11dd0000000000000000⟩,
      ⟨3, 6, extendPacket2 0x1ca00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa300a300a300a3003b00a300030098, extendPacket2 0x3000300030003000f00030013000c, extendPacket2 0x3030303030303034803030303034c80⟩,
      ⟨extendPacket2 0x950095009500950083001500960029, extendPacket2 0x5000500050005001300050016000d, extendPacket2 0xc210c210c210c210303240906182a80⟩,
      ⟨extendPacket2 0x470047004700470028008800250042, extendPacket2 0x700070007000700140040001d0018, extendPacket2 0x48034803480348036180078005056600⟩,
      ⟨extendPacket2 0x420042004200420036003e00060098, extendPacket2 0xa000a000a000a00210046001e000c, extendPacket2 0x66006600660066000a0a208a001e0000⟩,
      ⟨extendPacket2 0xa000a000a000a0003e00a300030098, extendPacket2 0x10001000100010002500030013000c, extendPacket2 0x3030303030303030208a000000000000⟩,
      ⟨extendPacket2 0x3000300030003003b00a300030098, extendPacket2 0x13001300130013000f00030013000c, extendPacket2 0x11111111111111110000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x46b946b946b946b94740235b77430000⟩,
      ⟨0, 2, extendPacket2 0x4b004b004b004b00dc1054941417f9a⟩,
      ⟨0, 3, extendPacket2 0x44084408440844084172000024c50000⟩,
      ⟨0, 4, extendPacket2 0x1017101710171017678f000000007590⟩,
      ⟨0, 5, extendPacket2 0x2ac5000000000000⟩,
      ⟨0, 6, extendPacket2 0x255a00000000⟩,
      ⟨1, 2, extendPacket2 0x48034803480348030c0b01ca43c30000⟩,
      ⟨1, 3, extendPacket2 0x32813281328132810033000010760000⟩,
      ⟨1, 4, extendPacket2 0x1f901f901f901f90483000000000000⟩,
      ⟨1, 6, extendPacket2 0x28200000000⟩,
      ⟨2, 3, extendPacket2 0x942000001ca0000⟩,
      ⟨2, 4, extendPacket2 0x1ca000000000319⟩,
      ⟨2, 5, extendPacket2 0x888000000000000⟩,
      ⟨2, 6, extendPacket2 0x1ca00000000⟩,
      ⟨3, 4, extendPacket2 0x30033003300330030000000000330000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x36003600360036000800030093008f, extendPacket2 0x600060006000600040013001b0017, extendPacket2 0x1e001e001e001e00198011110303004b⟩,
      ⟨extendPacket2 0x33003300330033008b002800070017, extendPacket2 0xb000b000b000b001700500027001b, extendPacket2 0x3300330033003300089119800303004b⟩,
      ⟨extendPacket2 0x50005000500050013008b0093008f, extendPacket2 0xd000d000d000d001b0053001b0017, extendPacket2 0x5280528052805281111089100000000⟩,
      ⟨extendPacket2 0x44004400440044000800030093008f, extendPacket2 0x1400140014001400040013001b0017, extendPacket2 0x28282828282828280000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x17dc17dc17dc17dc000040b851040d90⟩,
      ⟨0, 2, extendPacket2 0x1ca01ca01ca01ca298d483041410971⟩,
      ⟨0, 3, extendPacket2 0x348034803480348031c90000003301f9⟩,
      ⟨0, 4, extendPacket2 0x1024102410241024000014a004830000⟩,
      ⟨0, 5, extendPacket2 0x330000⟩,
      ⟨0, 6, extendPacket2 0x1f900000000⟩,
      ⟨1, 2, extendPacket2 0xbc00bc00bc00bc019bd483043c30518⟩,
      ⟨1, 3, extendPacket2 0x337833783378337800330000037b019b⟩,
      ⟨1, 4, extendPacket2 0x14a007cb0000⟩,
      ⟨1, 5, extendPacket2 0x133e0000⟩,
      ⟨1, 6, extendPacket2 0x1f900000000⟩,
      ⟨2, 3, extendPacket2 0x31c931c931c931c93003000000000000⟩,
      ⟨2, 4, extendPacket2 0x88808880888088819bd000000000033⟩,
      ⟨3, 4, extendPacket2 0x30033003300330030033000000000033⟩,
      ⟨4, 6, extendPacket2 0x101000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422


namespace Levine.ChartWalshPrice.SignedPivot4_422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 422 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 422 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_422
