import Levine.ChartWalshData.SignedPivot3_173Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 7 2 [0x39003800510055], 6, ![
    ⟨extendPacket4 0x5a003100520052, extendPacket4 0x982540176027602⟩,
    ⟨extendPacket4 0x6c005a00240031, extendPacket4 0x16c8098279285401⟩,
    ⟨extendPacket4 0x39006c00080008, extendPacket4 0x2b8116c87f807f80⟩,
    ⟨extendPacket4 0x18001800310050, extendPacket4 0x7f847f8454011064⟩,
    ⟨extendPacket4 0x28002800200020, extendPacket4 0x7ed07ed001500150⟩,
    ⟨extendPacket4 0x40004000500064, extendPacket4 0x1060106010646948⟩], [
    ⟨16, [
      ⟨extendPacket4 0x210019001d0013, extendPacket4 0xc0011000e001b, extendPacket4 0x5005285042092121⟩,
      ⟨extendPacket4 0x170044000c0007, extendPacket4 0xf001400160023, extendPacket4 0x303601806180909⟩,
      ⟨extendPacket4 0x11001e00110005, extendPacket4 0x1400160018002a, extendPacket4 0x5500410a44112828⟩,
      ⟨extendPacket4 0x6001a001d0013, extendPacket4 0x1b0022000e001b, extendPacket4 0x606094200000000⟩], [
      ⟨0, 1, extendPacket4 0x6014c8050040000⟩,
      ⟨0, 2, extendPacket4 0x9f505050040910⟩,
      ⟨0, 3, extendPacket4 0x385208a22080679⟩,
      ⟨0, 4, extendPacket4 0x1070078440837c8⟩,
      ⟨0, 5, extendPacket4 0x14580000360c⟩,
      ⟨1, 2, extendPacket4 0x3850deb11170000⟩,
      ⟨1, 3, extendPacket4 0x14c7000024090483⟩,
      ⟨1, 4, extendPacket4 0x1221098e01980483⟩,
      ⟨1, 5, extendPacket4 0x98e00000483⟩,
      ⟨2, 3, extendPacket4 0x41c6001051b0a0a⟩,
      ⟨2, 4, extendPacket4 0x8f0031a0346⟩,
      ⟨2, 5, extendPacket4 0x14c600000346⟩,
      ⟨3, 4, extendPacket4 0x406c0000051b10a3⟩,
      ⟨3, 5, extendPacket4 0x113b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x44001f00190002, extendPacket4 0x12000f001c0009, extendPacket4 0x6018004b02d00066⟩,
      ⟨extendPacket4 0x1e0001001f000a, extendPacket4 0x130019002f000d, extendPacket4 0x410a005504c80066⟩,
      ⟨extendPacket4 0x9000600060002, extendPacket4 0x1c001e00330009, extendPacket4 0x2850001e06180000⟩,
      ⟨extendPacket4 0x1a001f00190002, extendPacket4 0x21000f001c0009, extendPacket4 0x942000000000000⟩], [
      ⟨0, 1, extendPacket4 0xbea048307b50000⟩,
      ⟨0, 2, extendPacket4 0x888041d0799111f⟩,
      ⟨0, 3, extendPacket4 0x4a81009e36041259⟩,
      ⟨0, 4, extendPacket4 0x98f041d145801c4⟩,
      ⟨0, 5, extendPacket4 0x98f000012210000⟩,
      ⟨1, 2, extendPacket4 0x211207e101980000⟩,
      ⟨1, 3, extendPacket4 0x1143021c351e0000⟩,
      ⟨1, 4, extendPacket4 0x8f0009e113b0000⟩,
      ⟨1, 5, extendPacket4 0x1044000011430000⟩,
      ⟨2, 3, extendPacket4 0x208a01060000127d⟩,
      ⟨2, 4, extendPacket4 0x7804fb01980000⟩,
      ⟨2, 5, extendPacket4 0x1980000⟩,
      ⟨3, 4, extendPacket4 0x78000001980000⟩,
      ⟨3, 5, extendPacket4 0x10db000000000000⟩,
      ⟨4, 5, extendPacket4 0x780000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x15001d00080008, extendPacket4 0x26002500040004, extendPacket4 0x240942092d005500⟩,
      ⟨extendPacket4 0x2000200150011, extendPacket4 0x29002a000a0012, extendPacket4 0x242442242d005500⟩,
      ⟨extendPacket4 0xd000500080008, extendPacket4 0x2e002d00040004, extendPacket4 0x2d002d00000000⟩], [
      ⟨0, 1, extendPacket4 0x464440830054408⟩,
      ⟨0, 2, extendPacket4 0x2208523424094408⟩,
      ⟨0, 3, extendPacket4 0x21d4015140c0601⟩,
      ⟨0, 4, extendPacket4 0x560d⟩,
      ⟨0, 5, extendPacket4 0x78142000000000⟩,
      ⟨1, 2, extendPacket4 0x2576046509100000⟩,
      ⟨1, 3, extendPacket4 0x155f021c3d961458⟩,
      ⟨1, 4, extendPacket4 0x1c4⟩,
      ⟨1, 5, extendPacket4 0x10a3007800000000⟩,
      ⟨2, 3, extendPacket4 0x2015021c00001259⟩,
      ⟨2, 4, extendPacket4 0x346⟩,
      ⟨2, 5, extendPacket4 0x78142000000000⟩,
      ⟨3, 5, extendPacket4 0x10db000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf000300020019, extendPacket4 0x7003300210016, extendPacket4 0x3480300300660891⟩,
      ⟨extendPacket4 0x180004000a001b, extendPacket4 0x800340025001f, extendPacket4 0x3480780000660891⟩,
      ⟨extendPacket4 0xf001b00020019, extendPacket4 0x7003b00210016, extendPacket4 0x480300000000⟩], [
      ⟨0, 1, extendPacket4 0x17a558a001b41205⟩,
      ⟨0, 2, extendPacket4 0x220850b611170888⟩,
      ⟨0, 3, extendPacket4 0x600100001259⟩,
      ⟨0, 4, extendPacket4 0x120d005c⟩,
      ⟨0, 5, extendPacket4 0x30290000⟩,
      ⟨1, 2, extendPacket4 0x353209101117031a⟩,
      ⟨1, 3, extendPacket4 0x14202802000010db⟩,
      ⟨1, 4, extendPacket4 0x114301c4⟩,
      ⟨1, 5, extendPacket4 0x30510000⟩,
      ⟨2, 3, extendPacket4 0x208a211200000b92⟩,
      ⟨2, 4, extendPacket4 0x34e0000⟩,
      ⟨2, 5, extendPacket4 0x2c0000⟩,
      ⟨3, 4, extendPacket4 0x198⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x400070004000f, extendPacket4 0x32000700120027, extendPacket4 0x48304b004848140a⟩,
      ⟨extendPacket4 0xb001800170016, extendPacket4 0x350008002b0031, extendPacket4 0x48304b004848140a⟩], [
      ⟨0, 1, extendPacket4 0x3854d181d1c1686⟩,
      ⟨0, 2, extendPacket4 0x88846140000051b⟩,
      ⟨0, 3, extendPacket4 0x4209440850041259⟩,
      ⟨0, 4, extendPacket4 0x78000051c81742⟩,
      ⟨0, 5, extendPacket4 0x78000060010000⟩,
      ⟨1, 2, extendPacket4 0x5840f110000031a⟩,
      ⟨1, 3, extendPacket4 0x505009101d1c0000⟩,
      ⟨1, 4, extendPacket4 0x8170000182b01c4⟩,
      ⟨1, 5, extendPacket4 0x10a30000299a005c⟩,
      ⟨2, 3, extendPacket4 0x4408060100001259⟩,
      ⟨2, 4, extendPacket4 0x78000000000a0a⟩,
      ⟨2, 5, extendPacket4 0x7800000000005c⟩,
      ⟨3, 4, extendPacket4 0x1cc0000⟩,
      ⟨3, 5, extendPacket4 0x10db000000000000⟩,
      ⟨4, 5, extendPacket4 0x1e00888⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2c002c002c000d, extendPacket4 0x2200240006002e, extendPacket4 0x2a802a802a84224⟩,
      ⟨extendPacket4 0x1c001c000e0014, extendPacket4 0x3a003c00370038, extendPacket4 0x660066060180078⟩,
      ⟨extendPacket4 0x6c006c0013001c, extendPacket4 0x200040039003c, extendPacket4 0x4c804c800330618⟩,
      ⟨extendPacket4 0x2c002c001b0061, extendPacket4 0x220024003d000a, extendPacket4 0x4834444⟩,
      ⟨extendPacket4 0x2c002c0052000d, extendPacket4 0x2200240001002e, extendPacket4 0x66000000⟩], [
      ⟨0, 1, extendPacket4 0x720c1404⟩,
      ⟨0, 2, extendPacket4 0x62834408⟩,
      ⟨0, 3, extendPacket4 0x1458⟩,
      ⟨0, 4, extendPacket4 0x740d0601⟩,
      ⟨0, 5, extendPacket4 0x74214454⟩,
      ⟨1, 2, extendPacket4 0x1b4031a⟩,
      ⟨1, 3, extendPacket4 0x601000001b41420⟩,
      ⟨1, 4, extendPacket4 0x6010000113b01c4⟩,
      ⟨1, 5, extendPacket4 0x41c0000113b0000⟩,
      ⟨2, 3, extendPacket4 0x60104830024⟩,
      ⟨2, 4, extendPacket4 0x6010198005c⟩,
      ⟨2, 5, extendPacket4 0x41d0198005c⟩,
      ⟨3, 4, extendPacket4 0x19801e0⟩,
      ⟨3, 5, extendPacket4 0x780078000001c4⟩,
      ⟨4, 5, extendPacket4 0xe700e600000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 173 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 173 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 173 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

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

end Levine.ChartWalshPrice.SignedPivot3_173
