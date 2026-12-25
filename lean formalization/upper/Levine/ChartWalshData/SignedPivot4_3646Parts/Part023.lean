import Levine.ChartWalshData.SignedPivot4_3646Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot4_3646

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x13001300350034, 0x7d007d005b005a], 6, ![
    ⟨extendPacket2 0x910091009100f1, extendPacket2 0x3141314131413221⟩,
    ⟨extendPacket2 0xec00ec00c200c2, extendPacket2 0x6098609801620162⟩,
    ⟨extendPacket2 0x7a007a00c800c8, extendPacket2 0x1a921a9218841884⟩,
    ⟨extendPacket2 0xc800c800b800b8, extendPacket2 0x188418841bf01bf0⟩,
    ⟨extendPacket2 0x60006000540054, extendPacket2 0x36003607b687b68⟩,
    ⟨extendPacket2 0x80008000800080, extendPacket2 0x6400640064006400⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1100110053000a, extendPacket2 0x21002100030006, extendPacket2 0x55005500300301e0⟩,
      ⟨extendPacket2 0x480048000d0049, extendPacket2 0x28002800150009, extendPacket2 0x4c804c8040a120c1⟩,
      ⟨extendPacket2 0xa400a4004200a5, extendPacket2 0x2a002a00220011, extendPacket2 0xc0c0c0c44224141⟩,
      ⟨extendPacket2 0xa300a300480042, extendPacket2 0x2d002d00240022, extendPacket2 0x505050534806060⟩,
      ⟨extendPacket2 0x4f004f0053000a, extendPacket2 0x2f002f00030006, extendPacket2 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket2 0x249d249d005b372c⟩,
      ⟨0, 2, extendPacket2 0x113c113c005b10b2⟩,
      ⟨0, 3, extendPacket2 0x1126112600ae342f⟩,
      ⟨0, 4, extendPacket2 0x70476001⟩,
      ⟨0, 5, extendPacket2 0x7006700600000000⟩,
      ⟨1, 2, extendPacket2 0x3c083c0810e811c9⟩,
      ⟨1, 3, extendPacket2 0x60956095028c0061⟩,
      ⟨1, 4, extendPacket2 0x46714751⟩,
      ⟨1, 5, extendPacket2 0x2413241324330061⟩,
      ⟨2, 3, extendPacket2 0x94009400001089⟩,
      ⟨2, 4, extendPacket2 0x54810000⟩,
      ⟨2, 5, extendPacket2 0x3414341434800000⟩,
      ⟨3, 5, extendPacket2 0x2409240900000000⟩,
      ⟨4, 5, extendPacket2 0x60016001⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1a001a00ec0043, extendPacket2 0x1400140018000f, extendPacket2 0x1860186060183003⟩,
      ⟨extendPacket2 0x440044001b0017, extendPacket2 0x1a001a0027001f, extendPacket2 0x285028504c804803⟩,
      ⟨extendPacket2 0x43004300a90048, extendPacket2 0x1d001d00290024, extendPacket2 0x3030303008917800⟩,
      ⟨extendPacket2 0x1a001a00450043, extendPacket2 0x1400140031000f, extendPacket2 0x24090000⟩], [
      ⟨0, 1, extendPacket2 0x24e624e634142468⟩,
      ⟨0, 2, extendPacket2 0x265026503480183a⟩,
      ⟨0, 3, extendPacket2 0x34803480249d2468⟩,
      ⟨0, 4, extendPacket2 0x2220222101d6001⟩,
      ⟨0, 5, extendPacket2 0x605a0000⟩,
      ⟨1, 2, extendPacket2 0x94009418011801⟩,
      ⟨1, 3, extendPacket2 0x2c812c81028c0000⟩,
      ⟨1, 4, extendPacket2 0x46104433⟩,
      ⟨1, 5, extendPacket2 0x24680000⟩,
      ⟨2, 3, extendPacket2 0x888088808881801⟩,
      ⟨2, 4, extendPacket2 0x548108b3⟩,
      ⟨2, 5, extendPacket2 0x24091801⟩,
      ⟨3, 4, extendPacket2 0x610061449c44a7⟩,
      ⟨3, 5, extendPacket2 0x3a0000⟩,
      ⟨4, 5, extendPacket2 0x44086001⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x700070011001d, extendPacket2 0x7000700210019, extendPacket2 0x4209420914411089⟩,
      ⟨extendPacket2 0x1d001d00160001, extendPacket2 0x1300130032002d, extendPacket2 0x42094209140a1441⟩,
      ⟨extendPacket2 0x70007001c001c, extendPacket2 0x7000700340034, extendPacket2 0x4c804c8⟩,
      ⟨extendPacket2 0x70007004f001d, extendPacket2 0x7000700370019, extendPacket2 0x4830000⟩], [
      ⟨0, 1, extendPacket2 0x10270000⟩,
      ⟨0, 2, extendPacket2 0x610061005b1089⟩,
      ⟨0, 3, extendPacket2 0xae344e⟩,
      ⟨0, 4, extendPacket2 0x2409240970472409⟩,
      ⟨0, 5, extendPacket2 0x605a2409⟩,
      ⟨1, 2, extendPacket2 0x44084408003a0000⟩,
      ⟨1, 3, extendPacket2 0x28c0061⟩,
      ⟨1, 4, extendPacket2 0x601b601b02180061⟩,
      ⟨1, 5, extendPacket2 0x610000⟩,
      ⟨2, 3, extendPacket2 0x1089⟩,
      ⟨2, 4, extendPacket2 0x2590259003a1089⟩,
      ⟨2, 5, extendPacket2 0x1089⟩,
      ⟨3, 4, extendPacket2 0xaf⟩,
      ⟨3, 5, extendPacket2 0x2409⟩,
      ⟨4, 5, extendPacket2 0x24332409⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa800a8000a00af, extendPacket2 0x18001800060017, extendPacket2 0x10a410a4094240a1⟩,
      ⟨extendPacket2 0xaf00af0007000b, extendPacket2 0x1f001f0013002b, extendPacket2 0x10a410a4094240a1⟩], [
      ⟨0, 1, extendPacket2 0x1066106610460000⟩,
      ⟨0, 2, extendPacket2 0x12441244191a1089⟩,
      ⟨0, 3, extendPacket2 0x8e008e00001089⟩,
      ⟨0, 4, extendPacket2 0x222022211066001⟩,
      ⟨0, 5, extendPacket2 0x7027⟩,
      ⟨1, 2, extendPacket2 0x10d20000⟩,
      ⟨1, 3, extendPacket2 0x940094028c0000⟩,
      ⟨1, 4, extendPacket2 0x61006102430000⟩,
      ⟨2, 3, extendPacket2 0x94009400001089⟩,
      ⟨2, 4, extendPacket2 0x61006118014433⟩,
      ⟨2, 5, extendPacket2 0x1089⟩,
      ⟨3, 4, extendPacket2 0x44a7⟩,
      ⟨4, 5, extendPacket2 0x6001⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3646
