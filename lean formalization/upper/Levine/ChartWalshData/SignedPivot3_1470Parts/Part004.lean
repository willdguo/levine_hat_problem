import Levine.ChartWalshData.SignedPivot3_1470Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1470 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 7 3 [0x710072004200110072007600720072, 0x12005c007c0072005d0048001d001c], 5, ![
    ⟨extendPacket0 0x40051001900040031002500310059, extendPacket0 0x78784d052a8178785005282950053285⟩,
    ⟨extendPacket0 0x680034003c00680034002200540054, extendPacket0 0x62807d2802a862807d28636260286028⟩,
    ⟨extendPacket0 0x210022002800310022001400420042, extendPacket0 0x505163627a8450056362782c7e627e62⟩,
    ⟨extendPacket0 0x520050003000420050003000380038, extendPacket0 0x7e36185005507e62185005507ad07ad0⟩,
    ⟨extendPacket0 0x600068004a00600068006800600060, extendPacket0 0x1d00628001e21d00628062801d001d00⟩], [
    ⟨8, [
      ⟨extendPacket0 0x21004a001900040005003000090001, extendPacket0 0x40014000100010003000800090019, extendPacket0 0x505001e02a8078002424055028055500⟩,
      ⟨extendPacket0 0x250051002500310046004a0005000c, extendPacket0 0x5000100030004000e00120013001a, extendPacket0 0x2828050528285005061801e0002d0198⟩,
      ⟨extendPacket0 0x800650076005d0009001200420016, extendPacket0 0x120003001200070019000a00040006, extendPacket0 0x7f80002d03480285005544222222140a⟩,
      ⟨extendPacket0 0xc00470062001b0022004d0016002e, extendPacket0 0x1300070014000e000400110006000e, extendPacket0 0x198004b006608a2222240a10a0a4092⟩,
      ⟨extendPacket0 0x52001b005e00220027004b00090001, extendPacket0 0x80015001600180007001f00090019, extendPacket0 0x606048301862222004b003300000000⟩,
      ⟨extendPacket0 0x73004a001900040005003000090001, extendPacket0 0xc0014000100010003000800090019, extendPacket0 0x660000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1a9801242aa80ba224ad02f7201f7112⟩,
      ⟨0, 2, extendPacket0 0x181a02d000007805104b40a158300000⟩,
      ⟨0, 3, extendPacket0 0x2b6100000000298000570075510d3108⟩,
      ⟨0, 4, extendPacket0 0x519b068b000000000005028200052588⟩,
      ⟨1, 2, extendPacket0 0x601a057a00a5220d363300526b2b4048⟩,
      ⟨1, 3, extendPacket0 0x2711000000000282045a45f160012049⟩,
      ⟨1, 4, extendPacket0 0x2208012102fa2208000041b3002a6529⟩,
      ⟨2, 3, extendPacket0 0x600000140002a02d0005218010593⟩,
      ⟨2, 4, extendPacket0 0x52000000000000000000001469⟩,
      ⟨3, 4, extendPacket0 0xc0800000000002a0052005200000052⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x560064000d0046004a00310076000d, extendPacket0 0x9000a000700090014000500160003, extendPacket0 0x60600781089061801e0500503484209⟩,
      ⟨extendPacket0 0x770072000c0059000c0006000c0042, extendPacket0 0xd000c000a0006001a000e001a0004, extendPacket0 0x1e22220198028502d0001e01e06600⟩,
      ⟨extendPacket0 0x45007e0029007700130014001f004f, extendPacket0 0x1500160009000d00050004000f0007, extendPacket0 0x2409208a0891001e11225028208a2409⟩,
      ⟨extendPacket0 0x2900690018001f007200230022000d, extendPacket0 0x160019000c000f000c000f00140003, extendPacket0 0x22110055198004831212003322220000⟩,
      ⟨extendPacket0 0x56005d000d0046004a00310076000d, extendPacket0 0x9001b000700090014000500160003, extendPacket0 0x285000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x42120005082f13a351b240f371386212⟩,
      ⟨0, 2, extendPacket0 0x40a10000180120bd5092100454720711⟩,
      ⟨0, 3, extendPacket0 0x2c99005200dd00000000007500c20000⟩,
      ⟨0, 4, extendPacket0 0x2c9902820078000000000000540a0000⟩,
      ⟨1, 2, extendPacket0 0x4209002a182b330650c0000d53624518⟩,
      ⟨1, 3, extendPacket0 0x220820d8019d07aa1033000020480000⟩,
      ⟨1, 4, extendPacket0 0x220822080000000003a20000602b0000⟩,
      ⟨2, 3, extendPacket0 0x52e028211cb052d02fa000d05ea0000⟩,
      ⟨2, 4, extendPacket0 0x2820078000002d00000116b0000⟩,
      ⟨3, 4, extendPacket0 0xc0802d00000000002d0000005c00000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x40001003c0008006100010065007a, extendPacket0 0x10009000200120009000d0003000c, extendPacket0 0x6018505002a82a8000551111002d04b0⟩,
      ⟨extendPacket0 0x490046004a0042004300150073001b, extendPacket0 0x6000e00100008000d000900050005, extendPacket0 0x2211061801e022220033090900660483⟩,
      ⟨extendPacket0 0x4d00220053002a007b002400270023, extendPacket0 0x700040011000a0015000c0007000d, extendPacket0 0x42094242030308a200661818004b0033⟩,
      ⟨extendPacket0 0x40016006f0008006100010065007a, extendPacket0 0x10006001300120009000d0003000c, extendPacket0 0x140a004b00000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x22081032020d22225092007811160000⟩,
      ⟨0, 2, extendPacket0 0x1b44a80000000050c5182b00050528⟩,
      ⟨0, 3, extendPacket0 0x44d001402e00104e005200000091⟩,
      ⟨0, 4, extendPacket0 0x2c82101c000000000000⟩,
      ⟨1, 2, extendPacket0 0x601a16930000000050c00138116b0000⟩,
      ⟨1, 3, extendPacket0 0x1018000002821061000000000000⟩,
      ⟨1, 4, extendPacket0 0x2fa02821033000000000000⟩,
      ⟨2, 3, extendPacket0 0x2d0000000000052000000000502⟩,
      ⟨2, 4, extendPacket0 0x52000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x1b000d0001000c00160007007a006c, extendPacket0 0xe0013000d001300060003000c000a, extendPacket0 0x483002d111102a8140a030304b00078⟩,
      ⟨extendPacket0 0x1f000c0015002e00770013004b0077, extendPacket0 0xf001a000b000b000f0007000d000f, extendPacket0 0x48300780909208a140a03034422001e⟩,
      ⟨extendPacket0 0x1b00730024007300160007002e007b, extendPacket0 0xe0005000e000c00060003000e0015, extendPacket0 0x66181822220000000040920066⟩,
      ⟨extendPacket0 0x1b00230001000c00160007007a006c, extendPacket0 0xe000d000d001300060003000c000a, extendPacket0 0x33000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x4090002f082f2222549a40ac5122201e⟩,
      ⟨0, 2, extendPacket0 0x6001000518010000509240a105020078⟩,
      ⟨0, 3, extendPacket0 0x50201590052002a000000000000201e⟩,
      ⟨0, 4, extendPacket0 0x50078002a000000000000201e⟩,
      ⟨1, 2, extendPacket0 0x601a0000182b220850c003ba1113002a⟩,
      ⟨1, 3, extendPacket0 0x159011202821469000000902063⟩,
      ⟨1, 4, extendPacket0 0x2820000000000002031⟩,
      ⟨2, 3, extendPacket0 0x520140002a002a000000000052⟩,
      ⟨2, 4, extendPacket0 0x7800000000000000000052⟩,
      ⟨3, 4, extendPacket0 0x52000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 1470 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1470 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 1470 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470
