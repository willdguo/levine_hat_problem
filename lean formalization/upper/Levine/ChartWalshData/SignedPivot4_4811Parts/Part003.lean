import Levine.ChartWalshData.SignedPivot4_4811Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4811 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4811 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4811


namespace Levine.ChartWalshPrice.SignedPivot4_4811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4811


namespace Levine.ChartWalshPrice.SignedPivot4_4811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4811 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4811


namespace Levine.ChartWalshPrice.SignedPivot4_4811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4811 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x350035008a009e00120034009f00b9], 7, ![
    ⟨extendPacket0 0xd600d6001100d100e10065001100a2, extendPacket0 0x420a420a554109410811280955413f42⟩,
    ⟨extendPacket0 0xd100d1007400a2008400d600a20074, extendPacket0 0x94109417d483f422018420a3f427d48⟩,
    ⟨extendPacket0 0xc800c800a2007400c800c800740011, extendPacket0 0x238023803f427d48238023807d485541⟩,
    ⟨extendPacket0 0x9400940020002000520094002000e0, extendPacket0 0x200c200c014401446212200c01445d44⟩,
    ⟨extendPacket0 0x300030003000f00020003000f00030, extendPacket0 0x150015001505d50014401505d500150⟩,
    ⟨extendPacket0 0x800080004000400080008000400040, extendPacket0 0x58605860046004605860586004600460⟩,
    ⟨extendPacket0 0xc000c000c800c800c000c000c800c8, extendPacket0 0x5c005c00238023805c005c0023802380⟩], [
    ⟨16, [
      ⟨extendPacket0 0x190019001100210004001e00110011, extendPacket0 0x60006000100110022000600010004, extendPacket0 0x2a802a80144144112828618014411441⟩,
      ⟨extendPacket0 0x42004200310015001a004200060006, extendPacket0 0x9000900090035002c000a001e001b, extendPacket0 0x600660065005240919806006140a140a⟩,
      ⟨extendPacket0 0x8a008a0021001e000d008a00170017, extendPacket0 0xd000d001100460037000e001f001f, extendPacket0 0x18601864411618010890186004b004b⟩,
      ⟨extendPacket0 0x1400140001004c0013001e00110011, extendPacket0 0x280028001900540039000600010004, extendPacket0 0x78007800005501982121000000000000⟩,
      ⟨extendPacket0 0x130013001100210004001e00110011, extendPacket0 0x2b002b000100110022000600010004, extendPacket0 0x33003300000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x25502cab22081ec75730⟩,
      ⟨0, 2, extendPacket0 0x2820282000045bd019f2208145f5c23⟩,
      ⟨0, 3, extendPacket0 0x500200000c21208a11fb1420⟩,
      ⟨0, 4, extendPacket0 0x4422043a000000001c45136d⟩,
      ⟨0, 5, extendPacket0 0x52805280000004451420000000000000⟩,
      ⟨0, 6, extendPacket0 0x3620000⟩,
      ⟨1, 2, extendPacket0 0xdb00db0000046a0208a44220000007f⟩,
      ⟨1, 3, extendPacket0 0xdb00db000000000000064a806b90000⟩,
      ⟨1, 4, extendPacket0 0x208a000000000000⟩,
      ⟨1, 5, extendPacket0 0x19901990000025501420000000000000⟩,
      ⟨1, 6, extendPacket0 0x20f50000000000000362⟩,
      ⟨2, 3, extendPacket0 0x23972397000000002091019f00000871⟩,
      ⟨2, 4, extendPacket0 0x609201e000000000042f⟩,
      ⟨2, 5, extendPacket0 0x19f0c45000000000000⟩,
      ⟨2, 6, extendPacket0 0x437a0000000000000000⟩,
      ⟨3, 4, extendPacket0 0x7f00000000000000000000⟩,
      ⟨3, 5, extendPacket0 0x1420000000000000⟩,
      ⟨3, 6, extendPacket0 0x3620000⟩,
      ⟨4, 5, extendPacket0 0x1420000000000000⟩,
      ⟨4, 6, extendPacket0 0x19f0000000000000362⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x80008000140007004c00f8001e0042, extendPacket0 0x200020002a00070006001400460009, extendPacket0 0x1860186078004803019802d0410a6006⟩,
      ⟨extendPacket0 0xa000a00050001009a0017009a0002, extendPacket0 0x2d002d002b0019000c001b00520029, extendPacket0 0x94209420909500540920a4140920066⟩,
      ⟨extendPacket0 0xd000d001e0006001e0009004c0004, extendPacket0 0x2e002e0046001e000e001d00540032, extendPacket0 0x2a802a8410a1806410a089101986060⟩,
      ⟨extendPacket0 0x160016000f0007004c00f8001e0042, extendPacket0 0x410041004700070006001400460009, extendPacket0 0x140a140a300300000000000000000000⟩,
      ⟨extendPacket0 0x8000800140007004c00f8001e0042, extendPacket0 0x440044002a00070006001400460009, extendPacket0 0x7800780000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x442c442c216a145f00000c21000020f5⟩,
      ⟨0, 2, extendPacket0 0x211b211b1b6304450000028d41860000⟩,
      ⟨0, 3, extendPacket0 0x208a208a5429007f00000000000060f8⟩,
      ⟨0, 4, extendPacket0 0xc2100000070418624a5⟩,
      ⟨0, 5, extendPacket0 0x145f145f519d05da000000000000216a⟩,
      ⟨0, 6, extendPacket0 0xc2f0c2f531f00000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x282028260fc10650282031d007f0000⟩,
      ⟨1, 3, extendPacket0 0xdb00db0208a0c5e46bb000000004072⟩,
      ⟨1, 4, extendPacket0 0x4067000001e0007f4422⟩,
      ⟨1, 5, extendPacket0 0x5db25db2208a00000000000000004072⟩,
      ⟨1, 6, extendPacket0 0x19901990216a00000000000001e00000⟩,
      ⟨2, 3, extendPacket0 0x282028206a940670184028200000000⟩,
      ⟨2, 4, extendPacket0 0x406700000000007f0000⟩,
      ⟨2, 5, extendPacket0 0x2f302f30000000000000c5100000000⟩,
      ⟨2, 6, extendPacket0 0xea30ea3000000000000000001e00000⟩,
      ⟨3, 4, extendPacket0 0x7000000000⟩,
      ⟨3, 5, extendPacket0 0x710071000005da000000000000007f⟩,
      ⟨3, 6, extendPacket0 0x36200000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x1e0⟩,
      ⟨5, 6, extendPacket0 0x18011801000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf800f800e8001300e8008000140013, extendPacket0 0x1400140048002b00140020002c002d, extendPacket0 0x2d002d0224422222244186060602121⟩,
      ⟨extendPacket0 0x11001100f800140009000a00120015, extendPacket0 0x4200420050002c0015002e00320036, extendPacket0 0x1441144102d060602805094260602121⟩,
      ⟨extendPacket0 0xf000f000e00120017000300140013, extendPacket0 0x470047005e0032001b0033002c002d, extendPacket0 0x34803480209442420a41112200000000⟩,
      ⟨extendPacket0 0x21002100e8001300e8008000140013, extendPacket0 0x5200520048002b00140020002c002d, extendPacket0 0x44114411000000000000000000000000⟩,
      ⟨extendPacket0 0x2000200e8001300e8008000140013, extendPacket0 0x6900690048002b00140020002c002d, extendPacket0 0x66006600000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x46a046a001e0208a0c212e2600002115⟩,
      ⟨0, 2, extendPacket0 0x28c028c01e001e022130f3c4066400d⟩,
      ⟨0, 3, extendPacket0 0x46a046a0000000000c21000044226118⟩,
      ⟨0, 4, extendPacket0 0x46a046a0000000000064000040662545⟩,
      ⟨0, 5, extendPacket0 0x52805280000001e000001420000001e0⟩,
      ⟨0, 6, extendPacket0 0x3620000000000000000⟩,
      ⟨1, 2, extendPacket0 0x2fb62fb620f562100306211a20f50871⟩,
      ⟨1, 3, extendPacket0 0xdb00db0045402820000028224b10000⟩,
      ⟨1, 4, extendPacket0 0x191019120f5028201e0036260ec0000⟩,
      ⟨1, 5, extendPacket0 0xc500c50000001e00000142001e001e0⟩,
      ⟨1, 6, extendPacket0 0xc500c5001e000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x211b211b04544422031d031200000871⟩,
      ⟨2, 4, extendPacket0 0x191019102fd4067000003620000042f⟩,
      ⟨2, 5, extendPacket0 0x35443544000001e00c45000001e00000⟩,
      ⟨2, 6, extendPacket0 0xea30ea301e003620000000000000000⟩,
      ⟨3, 4, extendPacket0 0x7f000001e0000000000000⟩,
      ⟨3, 5, extendPacket0 0x5da00000c5101e001e0⟩,
      ⟨3, 6, extendPacket0 0xc210c21028200000000000000000000⟩,
      ⟨4, 5, extendPacket0 0xdc10dc1000000000000142001e001e0⟩,
      ⟨4, 6, extendPacket0 0xc500c50000000000000000000000000⟩,
      ⟨5, 6, extendPacket0 0xc500c50000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7000700040019000800160005001e, extendPacket0 0x300030032004100440042002d0043, extendPacket0 0x410a410a30480a411e001e0021216180⟩,
      ⟨extendPacket0 0x1e001e001f00180016000800030018, extendPacket0 0x50005005f0058004a004400330058, extendPacket0 0x410a410a30481e001e001e0021216180⟩,
      ⟨extendPacket0 0x700070004001f000800160005001e, extendPacket0 0x300030032005f00440042002d0043, extendPacket0 0x14410000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x46ae46ae216a10650000000041f920f5⟩,
      ⟨0, 2, extendPacket0 0xe000e528005a50c3a0c2e09850000⟩,
      ⟨0, 3, extendPacket0 0x1420081b0000000005db60f8⟩,
      ⟨0, 4, extendPacket0 0xc2100000000098524a5⟩,
      ⟨0, 5, extendPacket0 0x119405da0000000000000000⟩,
      ⟨0, 6, extendPacket0 0x1316036200000000000001e0⟩,
      ⟨1, 2, extendPacket0 0x362036260fc56c50306031d20f50000⟩,
      ⟨1, 3, extendPacket0 0x208a06b80000000024b14072⟩,
      ⟨1, 4, extendPacket0 0x42e501e001e060ec4422⟩,
      ⟨1, 5, extendPacket0 0x208a00001444145001e00000⟩,
      ⟨1, 6, extendPacket0 0x216a00000c210c21000001e0⟩,
      ⟨2, 3, extendPacket0 0x31d000000000000⟩,
      ⟨2, 5, extendPacket0 0x44534453000000001801180101e00000⟩,
      ⟨2, 6, extendPacket0 0x3620c210c2100000000⟩,
      ⟨3, 4, extendPacket0 0x1e0000000000000⟩,
      ⟨3, 5, extendPacket0 0x5cb05da1444000001e00000⟩,
      ⟨3, 6, extendPacket0 0xc210000000001e0⟩,
      ⟨4, 5, extendPacket0 0x1e00000⟩,
      ⟨4, 6, extendPacket0 0x1e0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4811
