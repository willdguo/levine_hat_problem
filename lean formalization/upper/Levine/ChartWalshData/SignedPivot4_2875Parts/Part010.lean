import Levine.ChartWalshData.SignedPivot4_2875Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 2875 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2875 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 2875 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0x6c006c0079003f], 7, ![
    ⟨extendPacket5 0x110011004a0011, extendPacket5 0x5541554118c25541⟩,
    ⟨extendPacket5 0x4a004a0054004a, extendPacket5 0x18c218c2794818c2⟩,
    ⟨extendPacket5 0x54005400110054, extendPacket5 0x7948794855417948⟩,
    ⟨extendPacket5 0x600060006000e8, extendPacket5 0x1440144014438c4⟩,
    ⟨extendPacket5 0xa800a800a800a8, extendPacket5 0x39e039e039e039e0⟩,
    ⟨extendPacket5 0x70007000f80070, extendPacket5 0x150015038d00150⟩,
    ⟨extendPacket5 0x80008000800080, extendPacket5 0x4600460046004600⟩], [
    ⟨16, [
      ⟨extendPacket5 0x820082001e004a, extendPacket5 0x1a001a00030002, extendPacket5 0x660066208a10c2⟩,
      ⟨extendPacket5 0x2b002b000f000f, extendPacket5 0x23002300070007, extendPacket5 0x44114411004b04c8⟩,
      ⟨extendPacket5 0x1000100250061, extendPacket5 0x290029000e0021, extendPacket5 0x4141414128054411⟩,
      ⟨extendPacket5 0xe000e0082002b, extendPacket5 0x2e002e00190023, extendPacket5 0x1e001e00664803⟩,
      ⟨extendPacket5 0x280028001a0024, extendPacket5 0x50005000310024, extendPacket5 0x780078008a21818⟩,
      ⟨extendPacket5 0x7c007c001e004a, extendPacket5 0x54005400030002, extendPacket5 0x2a802a800000000⟩], [
      ⟨0, 1, extendPacket5 0x44d544d508455caf⟩,
      ⟨0, 2, extendPacket5 0x427642760917162e⟩,
      ⟨0, 3, extendPacket5 0x434b434b09170000⟩,
      ⟨0, 4, extendPacket5 0x79e079e08880000⟩,
      ⟨0, 5, extendPacket5 0x73c073c28cf067e⟩,
      ⟨0, 6, extendPacket5 0x454a454a00000000⟩,
      ⟨1, 2, extendPacket5 0x19f019f20380888⟩,
      ⟨1, 3, extendPacket5 0x20470000⟩,
      ⟨1, 4, extendPacket5 0x7f007f00000000⟩,
      ⟨1, 5, extendPacket5 0x142014201e0102f⟩,
      ⟨2, 3, extendPacket5 0x7f007f007f0000⟩,
      ⟨2, 4, extendPacket5 0x7f007f00000000⟩,
      ⟨2, 5, extendPacket5 0x7f007f0000007f⟩,
      ⟨2, 6, extendPacket5 0x4209420900000000⟩,
      ⟨3, 4, extendPacket5 0x7f007f007f0000⟩,
      ⟨3, 5, extendPacket5 0x7f007f00000000⟩,
      ⟨4, 5, extendPacket5 0x12d0000⟩,
      ⟨4, 6, extendPacket5 0x7f007f00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1e001e004a0011, extendPacket5 0x6000600010001, extendPacket5 0x410a410a10c21441⟩,
      ⟨extendPacket5 0xf000f00110045, extendPacket5 0x7000700040005, extendPacket5 0x3003300341412409⟩,
      ⟨extendPacket5 0x250025002a000a, extendPacket5 0xd000d0009001a, extendPacket5 0x2d002d0001861860⟩,
      ⟨extendPacket5 0x61006100710014, extendPacket5 0x210021000c001c, extendPacket5 0x4411441150052828⟩,
      ⟨extendPacket5 0x240024004a0011, extendPacket5 0x24002400010001, extendPacket5 0x1818181800000000⟩], [
      ⟨0, 1, extendPacket5 0x5a775a7700001050⟩,
      ⟨0, 2, extendPacket5 0x447744771044262d⟩,
      ⟨0, 3, extendPacket5 0x17681768199e1050⟩,
      ⟨0, 4, extendPacket5 0x1050⟩,
      ⟨0, 5, extendPacket5 0x4477447700000000⟩,
      ⟨1, 2, extendPacket5 0x20282028015209b1⟩,
      ⟨1, 3, extendPacket5 0x116911694b610000⟩,
      ⟨1, 4, extendPacket5 0x139⟩,
      ⟨1, 5, extendPacket5 0x1801180100000000⟩,
      ⟨2, 3, extendPacket5 0x28022802007f208a⟩,
      ⟨2, 4, extendPacket5 0x202c⟩,
      ⟨2, 5, extendPacket5 0x7f007f00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x4500450015001e, extendPacket5 0x5000500360006, extendPacket5 0x240924090909208a⟩,
      ⟨extendPacket5 0x1f001f002e00bc, extendPacket5 0x2f002f003b000c, extendPacket5 0x4b004b408c408c⟩,
      ⟨extendPacket5 0x2700270021001b, extendPacket5 0x570057003c001b, extendPacket5 0x303030350054803⟩,
      ⟨extendPacket5 0x2000200280005, extendPacket5 0x5a005a0050001d, extendPacket5 0x660066019802805⟩,
      ⟨extendPacket5 0x1300130015001e, extendPacket5 0x5b005b00360006, extendPacket5 0x2121212100000000⟩], [
      ⟨0, 1, extendPacket5 0xf690f694a4c42af⟩,
      ⟨0, 2, extendPacket5 0x9170917192c6225⟩,
      ⟨0, 3, extendPacket5 0x142014211a40146⟩,
      ⟨0, 4, extendPacket5 0x67e067e000042d0⟩,
      ⟨0, 5, extendPacket5 0x102b102b18cc0000⟩,
      ⟨0, 6, extendPacket5 0x67e067e18cc0000⟩,
      ⟨1, 2, extendPacket5 0x20282028435b09ce⟩,
      ⟨1, 3, extendPacket5 0x1420142007f208a⟩,
      ⟨1, 4, extendPacket5 0x142014200000146⟩,
      ⟨1, 5, extendPacket5 0x1943194301e00000⟩,
      ⟨1, 6, extendPacket5 0x7f007f01520000⟩,
      ⟨2, 3, extendPacket5 0x20282028007f208a⟩,
      ⟨2, 4, extendPacket5 0x2057205700002053⟩,
      ⟨2, 5, extendPacket5 0x82a082a00000000⟩,
      ⟨2, 6, extendPacket5 0x2656265600000000⟩,
      ⟨3, 4, extendPacket5 0x146⟩,
      ⟨3, 6, extendPacket5 0x601060100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1100110045002e, extendPacket5 0x100010006003e, extendPacket5 0x4141414124096006⟩,
      ⟨extendPacket5 0x4a004a00270022, extendPacket5 0x200020057004a, extendPacket5 0x10c210c203036006⟩,
      ⟨extendPacket5 0x7100710002002e, extendPacket5 0x900090059003e, extendPacket5 0x5005500522220000⟩,
      ⟨extendPacket5 0x2a002a001c002e, extendPacket5 0xa000a005a003e, extendPacket5 0x186018605280000⟩], [
      ⟨0, 1, extendPacket5 0x1054105420470968⟩,
      ⟨0, 2, extendPacket5 0x9170e50⟩,
      ⟨0, 3, extendPacket5 0x531f531f015201e0⟩,
      ⟨0, 4, extendPacket5 0x12d42d0⟩,
      ⟨0, 5, extendPacket5 0x5226⟩,
      ⟨1, 2, extendPacket5 0x2f2e00a6⟩,
      ⟨1, 3, extendPacket5 0x19f019f216a0000⟩,
      ⟨1, 4, extendPacket5 0x20380146⟩,
      ⟨1, 5, extendPacket5 0x18a7⟩,
      ⟨1, 6, extendPacket5 0x2639007f⟩,
      ⟨2, 3, extendPacket5 0xa6⟩,
      ⟨2, 4, extendPacket5 0x6012053⟩,
      ⟨2, 5, extendPacket5 0x2802⟩,
      ⟨2, 6, extendPacket5 0x6016424⟩,
      ⟨3, 4, extendPacket5 0x146⟩,
      ⟨3, 5, extendPacket5 0xa6⟩,
      ⟨3, 6, extendPacket5 0x601007f⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1c001c00040021, extendPacket5 0x5c005c00320039, extendPacket5 0x2a802a848305005⟩,
      ⟨extendPacket5 0xd000d000b002d, extendPacket5 0x5d005d0035004d, extendPacket5 0x2a802a848305005⟩], [
      ⟨0, 1, extendPacket5 0x6a7401e0⟩,
      ⟨0, 2, extendPacket5 0x4408440809681651⟩,
      ⟨0, 3, extendPacket5 0x1e0⟩,
      ⟨0, 4, extendPacket5 0xa200a2012d5259⟩,
      ⟨0, 5, extendPacket5 0x20384209⟩,
      ⟨0, 6, extendPacket5 0x427642760000102f⟩,
      ⟨1, 2, extendPacket5 0x427601e0⟩,
      ⟨1, 4, extendPacket5 0xb20000⟩,
      ⟨1, 5, extendPacket5 0xb21089⟩,
      ⟨2, 3, extendPacket5 0xa6⟩,
      ⟨2, 4, extendPacket5 0xb20000⟩,
      ⟨2, 5, extendPacket5 0xb20000⟩,
      ⟨2, 6, extendPacket5 0x4477447700004477⟩,
      ⟨3, 4, extendPacket5 0x146⟩,
      ⟨3, 5, extendPacket5 0xa6⟩,
      ⟨3, 6, extendPacket5 0x7f⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x120012007c0028, extendPacket5 0x72007200520050, extendPacket5 0x2222222202a84b00⟩,
      ⟨extendPacket5 0x30003000d0027, extendPacket5 0x730073005e0057, extendPacket5 0x2222222202a84b00⟩], [
      ⟨0, 1, extendPacket5 0xa200a200004d60⟩,
      ⟨0, 2, extendPacket5 0x6420642000000146⟩,
      ⟨0, 3, extendPacket5 0x18010000⟩,
      ⟨0, 4, extendPacket5 0xa200a200000000⟩,
      ⟨0, 6, extendPacket5 0x4276427600004276⟩,
      ⟨1, 2, extendPacket5 0x44080851⟩,
      ⟨1, 3, extendPacket5 0x83a0000⟩,
      ⟨1, 6, extendPacket5 0x44770601⟩,
      ⟨2, 3, extendPacket5 0x163a0000⟩,
      ⟨2, 4, extendPacket5 0xb20000⟩,
      ⟨2, 6, extendPacket5 0x4477447742764276⟩,
      ⟨3, 4, extendPacket5 0xb20000⟩,
      ⟨3, 6, extendPacket5 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xc000c00130018, extendPacket5 0x740074005d0068, extendPacket5 0x2a802a803032a80⟩,
      ⟨extendPacket5 0x1d001d00230009, extendPacket5 0x75007500650069, extendPacket5 0x2a802a803032a80⟩], [
      ⟨0, 1, extendPacket5 0x20f50888⟩,
      ⟨0, 2, extendPacket5 0x4408440800006424⟩,
      ⟨0, 3, extendPacket5 0x1520000⟩,
      ⟨0, 4, extendPacket5 0xa200a201520000⟩,
      ⟨0, 5, extendPacket5 0x20470000⟩,
      ⟨0, 6, extendPacket5 0x4276427600004276⟩,
      ⟨1, 3, extendPacket5 0x1520000⟩,
      ⟨1, 4, extendPacket5 0x1520000⟩,
      ⟨1, 5, extendPacket5 0x1e00000⟩,
      ⟨2, 3, extendPacket5 0x6010000⟩,
      ⟨2, 4, extendPacket5 0x6010000⟩,
      ⟨2, 5, extendPacket5 0x6010000⟩,
      ⟨2, 6, extendPacket5 0x4477447700004477⟩,
      ⟨3, 6, extendPacket5 0x6010000⟩,
      ⟨4, 6, extendPacket5 0x6010000⟩,
      ⟨5, 6, extendPacket5 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x29002900180006, extendPacket5 0x7900790068006e, extendPacket5 0xa140a142a800a0a⟩,
      ⟨extendPacket5 0x26002600090017, extendPacket5 0x7e007e006c006f, extendPacket5 0xa140a142a800a0a⟩], [
      ⟨0, 1, extendPacket5 0xe540e540000082e⟩,
      ⟨0, 2, extendPacket5 0x4276427608884408⟩,
      ⟨0, 3, extendPacket5 0x1054105400000000⟩,
      ⟨0, 5, extendPacket5 0x1054105400000000⟩,
      ⟨0, 6, extendPacket5 0x4276427600004276⟩,
      ⟨1, 2, extendPacket5 0x855085564300000⟩,
      ⟨1, 3, extendPacket5 0x193c193c00000000⟩,
      ⟨1, 5, extendPacket5 0x193c193c00000000⟩,
      ⟨1, 6, extendPacket5 0x601060144770000⟩,
      ⟨2, 3, extendPacket5 0x855085500000000⟩,
      ⟨2, 5, extendPacket5 0x855085500000000⟩,
      ⟨2, 6, extendPacket5 0x4276427642764477⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875
