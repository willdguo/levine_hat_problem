import Levine.ChartWalshData.SignedPivot4_3973Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 3973 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3973 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 3973 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 2 0

def packet8 : Section.Packet :=
  ⟨2, masks 8 2 [0x3c003e007800f7], 7, ![
    ⟨extendPacket8 0x19001900510011, extendPacket8 0x2ac12ac152415541⟩,
    ⟨extendPacket8 0x6a002200620022, extendPacket8 0x1e82660261026602⟩,
    ⟨extendPacket8 0x7c007c00340008, extendPacket8 0x88008878087f80⟩,
    ⟨extendPacket8 0xc000c0008000c0, extendPacket8 0x4604460441044604⟩,
    ⟨extendPacket8 0x98009800d00090, extendPacket8 0x3e903e9046104110⟩,
    ⟨extendPacket8 0x40004000480074, extendPacket8 0x700070078807f08⟩,
    ⟨extendPacket8 0xa800a800e000a0, extendPacket8 0x3ee03ee046604160⟩], [
    ⟨16, [
      ⟨extendPacket8 0x19003c00340008, extendPacket8 0x1002400040004, extendPacket8 0x20c1078078006180⟩,
      ⟨extendPacket8 0x8e00f1001900ec, extendPacket8 0x16006100210034, extendPacket8 0x208a12212a800198⟩,
      ⟨extendPacket8 0xfc000a002a0006, extendPacket8 0x2c006a0022003a, extendPacket8 0x408c19801980001e⟩,
      ⟨extendPacket8 0x180070007b000e, extendPacket8 0x3800700023003e, extendPacket8 0x618005504b006006⟩,
      ⟨extendPacket8 0x1000c00340008, extendPacket8 0x39007400040004, extendPacket8 0x55007800000000⟩,
      ⟨extendPacket8 0x72001500340008, extendPacket8 0x3a007500040004, extendPacket8 0x2112090900000000⟩], [
      ⟨0, 1, extendPacket8 0x26300e3043880000⟩,
      ⟨0, 2, extendPacket8 0x23060bbf28020000⟩,
      ⟨0, 3, extendPacket8 0x5570e3000004430⟩,
      ⟨0, 4, extendPacket8 0x25dd1e6100000000⟩,
      ⟨0, 5, extendPacket8 0x6db035608884430⟩,
      ⟨0, 6, extendPacket8 0x6b800000000⟩,
      ⟨1, 2, extendPacket8 0xbb060178340337⟩,
      ⟨1, 3, extendPacket8 0xbb000000000601⟩,
      ⟨1, 4, extendPacket8 0x2031168800006035⟩,
      ⟨1, 5, extendPacket8 0x337433168bd25bc⟩,
      ⟨1, 6, extendPacket8 0x60100000000⟩,
      ⟨2, 3, extendPacket8 0x40bf000000002204⟩,
      ⟨2, 4, extendPacket8 0x38c0337000001b9⟩,
      ⟨2, 5, extendPacket8 0xbb0000180101b9⟩,
      ⟨2, 6, extendPacket8 0x6100000000⟩,
      ⟨3, 4, extendPacket8 0x40041089000001b9⟩,
      ⟨3, 5, extendPacket8 0x4331000001b9⟩,
      ⟨4, 6, extendPacket8 0x6100000000⟩,
      ⟨5, 6, extendPacket8 0x35600000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x730019001e0019, extendPacket8 0x3000100260005, extendPacket8 0x14410a41208a0a41⟩,
      ⟨extendPacket8 0x160022001f0074, extendPacket8 0x60002003f0020, extendPacket8 0xa0a660004c84b00⟩,
      ⟨extendPacket8 0xf009e00e00017, extendPacket8 0x7000e0040003b, extendPacket8 0x4b208a06600303⟩,
      ⟨extendPacket8 0x2a001f00020012, extendPacket8 0x22001f004a0052, extendPacket8 0x198004c822224242⟩,
      ⟨extendPacket8 0x3c007b001e0019, extendPacket8 0x24002300260005, extendPacket8 0x780480300000000⟩], [
      ⟨0, 1, extendPacket8 0x13be4e57000046df⟩,
      ⟨0, 2, extendPacket8 0x8e923dc0ad80f51⟩,
      ⟨0, 3, extendPacket8 0x66000000601⟩,
      ⟨0, 4, extendPacket8 0x66006604167⟩,
      ⟨0, 5, extendPacket8 0xe3208310ad84707⟩,
      ⟨0, 6, extendPacket8 0x25040de⟩,
      ⟨1, 2, extendPacket8 0x601053628020601⟩,
      ⟨1, 3, extendPacket8 0x2632208a268b⟩,
      ⟨1, 4, extendPacket8 0x60106010000⟩,
      ⟨1, 5, extendPacket8 0x1504400628020536⟩,
      ⟨1, 6, extendPacket8 0x20eb028e⟩,
      ⟨2, 3, extendPacket8 0x8882133⟩,
      ⟨2, 4, extendPacket8 0x38e0e890000⟩,
      ⟨2, 5, extendPacket8 0x337000000000931⟩,
      ⟨3, 4, extendPacket8 0x6010000⟩,
      ⟨3, 5, extendPacket8 0x8880000⟩,
      ⟨3, 6, extendPacket8 0x610000⟩,
      ⟨4, 5, extendPacket8 0xe890000⟩,
      ⟨4, 6, extendPacket8 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xf1001e009e0022, extendPacket8 0x610026002e0002, extendPacket8 0x1221208a208a6600⟩,
      ⟨extendPacket8 0x7000fc00040072, extendPacket8 0x70002c0054001a, extendPacket8 0x330408c28286006⟩,
      ⟨extendPacket8 0x1a00710079007a, extendPacket8 0x7200490069001e, extendPacket8 0x198042240c210606⟩,
      ⟨extendPacket8 0xc0012001b0022, extendPacket8 0x740052006b0002, extendPacket8 0x198222204830000⟩,
      ⟨extendPacket8 0x15001e009e0022, extendPacket8 0x750026002e0002, extendPacket8 0x909000000000000⟩], [
      ⟨0, 1, extendPacket8 0x1e0045e840bf4430⟩,
      ⟨0, 2, extendPacket8 0xbbf230448560000⟩,
      ⟨0, 3, extendPacket8 0x53610e84430⟩,
      ⟨0, 4, extendPacket8 0x3ed256444ee0000⟩,
      ⟨0, 5, extendPacket8 0x38c000040de0000⟩,
      ⟨0, 6, extendPacket8 0x536263204300000⟩,
      ⟨1, 2, extendPacket8 0x40bf40bf0536⟩,
      ⟨1, 4, extendPacket8 0x1089038e6405678d⟩,
      ⟨1, 5, extendPacket8 0x38c203360350000⟩,
      ⟨1, 6, extendPacket8 0x4067208a0000⟩,
      ⟨2, 3, extendPacket8 0x38e388b2204⟩,
      ⟨2, 4, extendPacket8 0x337000008880000⟩,
      ⟨2, 5, extendPacket8 0x8880000⟩,
      ⟨2, 6, extendPacket8 0x8e90000⟩,
      ⟨3, 5, extendPacket8 0x400600000000⟩,
      ⟨3, 6, extendPacket8 0x33700610000⟩,
      ⟨4, 6, extendPacket8 0x61006100610000⟩,
      ⟨5, 6, extendPacket8 0x8e90000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x81001400070011, extendPacket8 0x11004c00070001, extendPacket8 0x14411860004b5500⟩,
      ⟨extendPacket8 0x7d000d00010071, extendPacket8 0x3d004d00190049, extendPacket8 0x5555502800555005⟩,
      ⟨extendPacket8 0xe004c00060079, extendPacket8 0x3e0054001e004d, extendPacket8 0x41140078001e0505⟩,
      ⟨extendPacket8 0x81007700070011, extendPacket8 0x11005700070001, extendPacket8 0x483000000000⟩], [
      ⟨0, 1, extendPacket8 0x2630085050570000⟩,
      ⟨0, 2, extendPacket8 0x61038e42ef0337⟩,
      ⟨0, 3, extendPacket8 0x46df0ee8505752b8⟩,
      ⟨0, 4, extendPacket8 0x5361ed850570000⟩,
      ⟨0, 5, extendPacket8 0x557000000000000⟩,
      ⟨0, 6, extendPacket8 0x5500⟩,
      ⟨1, 2, extendPacket8 0x1504000051300601⟩,
      ⟨1, 3, extendPacket8 0x568c433140bf0601⟩,
      ⟨1, 4, extendPacket8 0x2031433140bf0000⟩,
      ⟨1, 5, extendPacket8 0x1504000000000000⟩,
      ⟨1, 6, extendPacket8 0x6100000000⟩,
      ⟨2, 3, extendPacket8 0xb9118f0337⟩,
      ⟨2, 4, extendPacket8 0x38e12b80000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1700810081009e, extendPacket8 0x3f00110011002e, extendPacket8 0xa0a14411441208a⟩,
      ⟨extendPacket8 0x1b007a007a001a, extendPacket8 0x4b001a003a0056, extendPacket8 0x8a21414141408a2⟩,
      ⟨extendPacket8 0xd0001007d0005, extendPacket8 0x4d0039003d0069, extendPacket8 0x2a8005500552828⟩], [
      ⟨0, 1, extendPacket8 0x263000000000618c⟩,
      ⟨0, 2, extendPacket8 0xb0400004a670f30⟩,
      ⟨0, 3, extendPacket8 0x25dd42ef01d8⟩,
      ⟨0, 4, extendPacket8 0xb041030043004ee⟩,
      ⟨0, 5, extendPacket8 0xe3220eb1a5107b8⟩,
      ⟨0, 6, extendPacket8 0xb04000000004430⟩,
      ⟨1, 2, extendPacket8 0xbb000051302d34⟩,
      ⟨1, 3, extendPacket8 0x25056035208a⟩,
      ⟨1, 4, extendPacket8 0x208a10300430048f⟩,
      ⟨1, 5, extendPacket8 0xbb60350000048f⟩,
      ⟨1, 6, extendPacket8 0xbb0000000064ba⟩,
      ⟨2, 3, extendPacket8 0x310529bb⟩,
      ⟨2, 4, extendPacket8 0x38c000002310888⟩,
      ⟨2, 5, extendPacket8 0xbb000000000888⟩,
      ⟨2, 6, extendPacket8 0xbb0000000001b9⟩,
      ⟨3, 4, extendPacket8 0x108906010000⟩,
      ⟨3, 5, extendPacket8 0x400600000000⟩,
      ⟨3, 6, extendPacket8 0x61⟩,
      ⟨4, 5, extendPacket8 0xb906010000⟩,
      ⟨4, 6, extendPacket8 0x61⟩,
      ⟨5, 6, extendPacket8 0x1b9⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x71000600480003, extendPacket8 0x49001e00200053, extendPacket8 0x4224001e78000033⟩,
      ⟨extendPacket8 0x200070018000b, extendPacket8 0x4a002700380057, extendPacket8 0x4224004b78000033⟩,
      ⟨extendPacket8 0x71007d00480003, extendPacket8 0x49003d00200053, extendPacket8 0x5500000000⟩], [
      ⟨0, 1, extendPacket8 0x660055743884430⟩,
      ⟨0, 2, extendPacket8 0x38e00000557⟩,
      ⟨0, 3, extendPacket8 0x400403ef51300000⟩,
      ⟨0, 4, extendPacket8 0x6d900004106⟩,
      ⟨0, 6, extendPacket8 0x536000000000000⟩,
      ⟨1, 2, extendPacket8 0x536⟩,
      ⟨1, 3, extendPacket8 0x4004033700000000⟩,
      ⟨1, 4, extendPacket8 0x33762044388⟩,
      ⟨1, 5, extendPacket8 0x400600000000⟩,
      ⟨1, 6, extendPacket8 0x61000000000000⟩,
      ⟨2, 3, extendPacket8 0xb928020000⟩,
      ⟨2, 4, extendPacket8 0x38e18010337⟩,
      ⟨2, 5, extendPacket8 0xb900000000⟩,
      ⟨2, 6, extendPacket8 0x61⟩,
      ⟨3, 5, extendPacket8 0x400600000000⟩,
      ⟨4, 5, extendPacket8 0xb900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1400180005001f, extendPacket8 0x4c0038004d003f, extendPacket8 0x60604c80212104c8⟩,
      ⟨extendPacket8 0x7e000b0003001c, extendPacket8 0x4e00530053006c, extendPacket8 0x60604c80212104c8⟩], [
      ⟨0, 1, extendPacket8 0x26304bd851514430⟩,
      ⟨0, 2, extendPacket8 0x6101d8⟩,
      ⟨0, 3, extendPacket8 0x6ba088851510000⟩,
      ⟨0, 4, extendPacket8 0x6104ee⟩,
      ⟨0, 5, extendPacket8 0x2eba000001d8⟩,
      ⟨0, 6, extendPacket8 0x888000040de⟩,
      ⟨1, 2, extendPacket8 0x310501b9⟩,
      ⟨1, 3, extendPacket8 0x4388453041b90000⟩,
      ⟨1, 4, extendPacket8 0x218c0000⟩,
      ⟨1, 5, extendPacket8 0x6634000001b9⟩,
      ⟨1, 6, extendPacket8 0x61455100614451⟩,
      ⟨2, 3, extendPacket8 0x30030000⟩,
      ⟨2, 4, extendPacket8 0x28e⟩,
      ⟨2, 6, extendPacket8 0x6101d8⟩,
      ⟨3, 6, extendPacket8 0x610000⟩,
      ⟨4, 5, extendPacket8 0x28e⟩,
      ⟨4, 6, extendPacket8 0x610000⟩,
      ⟨5, 6, extendPacket8 0x1d8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973
