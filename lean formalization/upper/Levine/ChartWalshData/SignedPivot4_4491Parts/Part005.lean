import Levine.ChartWalshData.SignedPivot4_4491Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4491 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4491 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4491


namespace Levine.ChartWalshPrice.SignedPivot4_4491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4491 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4491


namespace Levine.ChartWalshPrice.SignedPivot4_4491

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

end Levine.ChartWalshPrice.SignedPivot4_4491


namespace Levine.ChartWalshPrice.SignedPivot4_4491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x19001900190019001f001b003a0032], 7, ![
    ⟨extendPacket2 0xba00ba00ba00ba0031003100310031, extendPacket2 0x20922092209220925401540154015401⟩,
    ⟨extendPacket2 0xa400a400a400a4007200a4006c0084, extendPacket2 0x41184118411841186112411800984058⟩,
    ⟨extendPacket2 0x31003100310031006c007200ba00c8, extendPacket2 0x54015401540154010098611220924180⟩,
    ⟨extendPacket2 0xd800d800d800d800d800d800d80052, extendPacket2 0x41944194419441944194419441946052⟩,
    ⟨extendPacket2 0x200020002000200020002000e80030, extendPacket2 0x1400140014001400140014040c00154⟩,
    ⟨extendPacket2 0x800080008000800080008000800080, extendPacket2 0x38203820382038203820382038203820⟩,
    ⟨extendPacket2 0xc000c000c000c000c000c000c000c0, extendPacket2 0x3e003e003e003e003e003e003e003e00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2f002f002f002f007200d800e700e7, extendPacket2 0x7000700070007000200080007000b, extendPacket2 0x24092409240924092112411424092409⟩,
      ⟨extendPacket2 0xc600c600c600c6001e001100d8001e, extendPacket2 0xb000b000b000b000600110008000e, extendPacket2 0x1e001e001e001e410a55004114410a⟩,
      ⟨extendPacket2 0xe900e900e900e9002f001f00620001, extendPacket2 0xc000c000c000c0007001f000c0011, extendPacket2 0x5050505050505053480144160060505⟩,
      ⟨extendPacket2 0xe600e600e600e6001100e3000e002e, extendPacket2 0x1b001b001b001b00110035000e001e, extendPacket2 0x21122112211221125500003301986006⟩,
      ⟨extendPacket2 0xe200e200e200e2004c000a000b00e7, extendPacket2 0x290029002900290014003c0025000b, extendPacket2 0x11221122112211220198006604830000⟩,
      ⟨extendPacket2 0x1a001a001a001a007200d800e700e7, extendPacket2 0x31003100310031000200080007000b, extendPacket2 0x11221122112211220000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x3744543154ab061f⟩,
      ⟨0, 2, extendPacket2 0x243d243d243d243d14b2360222220000⟩,
      ⟨0, 3, extendPacket2 0x236e236e236e236e523806010000243d⟩,
      ⟨0, 4, extendPacket2 0x223c223c223c223c1420014e00000785⟩,
      ⟨0, 5, extendPacket2 0x622d06010000⟩,
      ⟨1, 2, extendPacket2 0x74d074d074d074d623b000000d0001e⟩,
      ⟨1, 3, extendPacket2 0x14c014c014c014c62a9414101ca0000⟩,
      ⟨1, 4, extendPacket2 0x4019414140950184⟩,
      ⟨1, 5, extendPacket2 0x414130d30000⟩,
      ⟨2, 3, extendPacket2 0x61f061f061f061f0000001e2326223c⟩,
      ⟨2, 4, extendPacket2 0x8c00004095410f⟩,
      ⟨2, 5, extendPacket2 0x1e0000⟩,
      ⟨3, 4, extendPacket2 0x1e000023a6⟩,
      ⟨3, 5, extendPacket2 0x12211221122112213003123f00000000⟩,
      ⟨4, 5, extendPacket2 0x12211221122112210000014e00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e001e001e001e00d8007200e20062, extendPacket2 0x300030003000300080004002c0018, extendPacket2 0x410a410a410a410a4114211218066006⟩,
      ⟨extendPacket2 0xd800d800d800d800e900e7000a00e6, extendPacket2 0x800080008000800090007003c001a, extendPacket2 0x4114411441144114111130030186001e⟩,
      ⟨extendPacket2 0x6200620062006200c6002400c00004, extendPacket2 0x9000900090009000e002200400022, extendPacket2 0x6006600660066006001e18181e006018⟩,
      ⟨extendPacket2 0x2400240024002400ec001500180062, extendPacket2 0x220022002200220024002300480018, extendPacket2 0x60186018601860181818090907800000⟩,
      ⟨extendPacket2 0x1e001e001e001e001b007200e20062, extendPacket2 0x3000300030003002b0004002c0018, extendPacket2 0x4803000000000000⟩], [
      ⟨0, 1, extendPacket2 0x622f622f622f622f1367014e000052b4⟩,
      ⟨0, 2, extendPacket2 0x522c522c522c522c0000300300000000⟩,
      ⟨0, 3, extendPacket2 0x236e236e236e236e52380000000052b4⟩,
      ⟨0, 5, extendPacket2 0x301d301d301d301d1801180100000000⟩,
      ⟨1, 2, extendPacket2 0x1e237200004111⟩,
      ⟨1, 3, extendPacket2 0x152015201520152622500000000408b⟩,
      ⟨1, 4, extendPacket2 0x410f⟩,
      ⟨1, 5, extendPacket2 0x400d400d400d400d5806015000d07088⟩,
      ⟨1, 6, extendPacket2 0xd00000⟩,
      ⟨2, 3, extendPacket2 0x1e000041414111⟩,
      ⟨2, 4, extendPacket2 0x408b0000⟩,
      ⟨2, 5, extendPacket2 0x181f000018010000⟩,
      ⟨3, 4, extendPacket2 0x10423b8⟩,
      ⟨3, 5, extendPacket2 0x28020000191b301d⟩,
      ⟨3, 6, extendPacket2 0x71b0000⟩,
      ⟨5, 6, extendPacket2 0x18010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1100110011001100e600e900e9002f, extendPacket2 0x14001400140014001e00090009000f, extendPacket2 0x41414141414141412112050514140483⟩,
      ⟨extendPacket2 0xf000f000f000f00e3000e00d900e3, extendPacket2 0x170017001700170033000e00110029, extendPacket2 0x4b004b004b004b0c12018614410c21⟩,
      ⟨extendPacket2 0xb000b000b000b000a001b0001001a, extendPacket2 0x25002500250025003a002d0019002c, extendPacket2 0x480348034803480319800483005508a2⟩,
      ⟨extendPacket2 0x1500150015001500c000e900e9002f, extendPacket2 0x26002600260026004000090009000f, extendPacket2 0x9090909090909091e00000000000000⟩,
      ⟨extendPacket2 0x11001100110011001800e900e9002f, extendPacket2 0x14001400140014004800090009000f, extendPacket2 0x2a80000000000000⟩], [
      ⟨0, 1, extendPacket2 0x236e236e236e236e52265360000054b5⟩,
      ⟨0, 2, extendPacket2 0x522c522c522c522c0000061f000054ab⟩,
      ⟨0, 3, extendPacket2 0x461852b40601001e⟩,
      ⟨0, 4, extendPacket2 0x1520152015201521420000014200000⟩,
      ⟨0, 5, extendPacket2 0x181f181f181f181f1e00060100000c21⟩,
      ⟨0, 6, extendPacket2 0x1420000000000000⟩,
      ⟨1, 2, extendPacket2 0x23f6237200d04095⟩,
      ⟨1, 3, extendPacket2 0x623b409500d02222⟩,
      ⟨1, 4, extendPacket2 0x415f415f415f415f223c000000000000⟩,
      ⟨1, 5, extendPacket2 0x695d695d695d695d0146300300007096⟩,
      ⟨1, 6, extendPacket2 0x243d000000000000⟩,
      ⟨2, 3, extendPacket2 0x223c6279223c⟩,
      ⟨2, 4, extendPacket2 0x92000040950000⟩,
      ⟨2, 5, extendPacket2 0x92001e00007aa8⟩,
      ⟨2, 6, extendPacket2 0x92000000000000⟩,
      ⟨3, 4, extendPacket2 0xce0000⟩,
      ⟨3, 5, extendPacket2 0x300330993003001e⟩,
      ⟨3, 6, extendPacket2 0x601000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x42004200420042000f002e000f001f, extendPacket2 0x190019001900190017001e0017001f, extendPacket2 0x60066006600660063003208a30480483⟩,
      ⟨extendPacket2 0x4000400040004002a002a00ec002b, extendPacket2 0x32003200320032002a002c0022002d, extendPacket2 0x6018601860186018180608a230300483⟩,
      ⟨extendPacket2 0x2b002b002b002b000500040004001f, extendPacket2 0x35003500350035002d00320032001f, extendPacket2 0x330033003300332805282800780000⟩,
      ⟨extendPacket2 0xed00ed00ed00ed000f002e000f001f, extendPacket2 0x3e003e003e003e0017001e0017001f, extendPacket2 0x2d002d002d002d0000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x23702370237023704007000052aa54b5⟩,
      ⟨0, 2, extendPacket2 0x4013401340134013000052300000532e⟩,
      ⟨0, 3, extendPacket2 0x236e236e236e236e4007523000000000⟩,
      ⟨0, 4, extendPacket2 0x1221000000ce079b⟩,
      ⟨0, 5, extendPacket2 0x22222222222222221801000070460601⟩,
      ⟨1, 2, extendPacket2 0x123f123f123f123f0146400f22ec0184⟩,
      ⟨1, 3, extendPacket2 0x400d400d400d400d4007408b000062b7⟩,
      ⟨1, 4, extendPacket2 0x2222000040954111⟩,
      ⟨1, 5, extendPacket2 0x523252325232523228020a3e30cd7096⟩,
      ⟨2, 3, extendPacket2 0x123f123f123f123f014600000000632d⟩,
      ⟨2, 4, extendPacket2 0x1e22ec408b⟩,
      ⟨2, 5, extendPacket2 0x18013a23301d7088⟩,
      ⟨3, 4, extendPacket2 0x9a0000019a⟩,
      ⟨3, 5, extendPacket2 0x123f123f123f123f30033ab9405b001e⟩,
      ⟨4, 5, extendPacket2 0xa2012ef0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4491
