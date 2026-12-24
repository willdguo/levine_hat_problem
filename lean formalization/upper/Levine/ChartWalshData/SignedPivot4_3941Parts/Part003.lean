import Levine.ChartWalshData.SignedPivot4_3941Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3941


namespace Levine.ChartWalshPrice.SignedPivot4_3941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3941 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3941


namespace Levine.ChartWalshPrice.SignedPivot4_3941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3941 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x23001d003e009800a2002f00ae00bb], 7, ![
    ⟨extendPacket0 0xf1002200f100f100f100f100f100f1, extendPacket0 0x58016602580158015801580158015801⟩,
    ⟨extendPacket0 0x9400f10022002200a4002200220034, extendPacket0 0x72485801660266027238660266027808⟩,
    ⟨extendPacket0 0x480034007c007c0048003400340022, extendPacket0 0x78807808008800887880780878086602⟩,
    ⟨extendPacket0 0x800080008000c80010008000c800c8, extendPacket0 0xa240a240a2472a400140a2472a472a4⟩,
    ⟨extendPacket0 0x2200d800d800900022009000d80090, extendPacket0 0x660272b072b00a3066020a3072b00a30⟩,
    ⟨extendPacket0 0x400040004000400040004000400040, extendPacket0 0x7000700070007000700070007000700⟩,
    ⟨extendPacket0 0x9000a000e800e800a000e800a000a0, extendPacket0 0xa300a4072c072c00a4072c00a400a40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x48001600220022001d002200220022, extendPacket0 0x40005000200020007000200020004, extendPacket0 0x78001e006600660002a8660066006600⟩,
      ⟨extendPacket0 0x71001d000d00a900a9003400340077, extendPacket0 0x90016000d0019000d000400040017, extendPacket0 0x1221528002a820942094780078004803⟩,
      ⟨extendPacket0 0x14007a00770006000d0071000b007a, extendPacket0 0xa00190017001e000f00090013001c, extendPacket0 0x282814144422001e002d12214c800606⟩,
      ⟨extendPacket0 0x2200a900a9003c00220077001d0079, extendPacket0 0x10001a001900240010001700150029, extendPacket0 0x660020942094078066000c2152802805⟩,
      ⟨extendPacket0 0xb600740006001e0077002200220022, extendPacket0 0x120024001e00260013000200020004, extendPacket0 0x140a7800001e410a4411000000000000⟩,
      ⟨extendPacket0 0xf001600220022001d002200220022, extendPacket0 0x170005000200020007000200020004, extendPacket0 0x30030000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1397684c6d0623101b022d554d546001⟩,
      ⟨0, 2, extendPacket0 0x781d665500d80000300330034856135b⟩,
      ⟨0, 3, extendPacket0 0x8a16655035603ae08c1132b03620b0f⟩,
      ⟨0, 4, extendPacket0 0x408b251800d80034458908291860400f⟩,
      ⟨0, 5, extendPacket0 0x600100005002000000000000100d⟩,
      ⟨1, 2, extendPacket0 0x1b025002458945453b94665560012857⟩,
      ⟨1, 3, extendPacket0 0x332953542857262620be000000a02863⟩,
      ⟨1, 4, extendPacket0 0x61c485666b920726655066006602863⟩,
      ⟨1, 5, extendPacket0 0x1854000005020000000000002857⟩,
      ⟨2, 3, extendPacket0 0x362035603ae08c1036203c2150f⟩,
      ⟨2, 4, extendPacket0 0x31e00a400d800f8000000000000250c⟩,
      ⟨2, 5, extendPacket0 0xcc0000000000000000⟩,
      ⟨3, 4, extendPacket0 0xb8b036200000000036200000b0f⟩,
      ⟨3, 5, extendPacket0 0x1611000000000000100d⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b00220071001b0015001600160016, extendPacket0 0x1d00010009000b0023000600060006, extendPacket0 0x4422660042240c212d00140a0a0a0a0a⟩,
      ⟨extendPacket0 0x7e0034000b001d00080006001b000d, extendPacket0 0x1e0004001300150024001e000b000b, extendPacket0 0x44227800442212212d00001e08a24209⟩,
      ⟨extendPacket0 0x1b0071007a007a00150005000d001b, extendPacket0 0x1d000a001a001a0023002d000d000d, extendPacket0 0x122106061e000000050502a84803⟩,
      ⟨extendPacket0 0x1b000b0071001b0015000300160016, extendPacket0 0x1d00130009000b0023003300060006, extendPacket0 0xc21000000000000111100000000⟩], [
      ⟨0, 1, extendPacket0 0x4b000e194e02161138c22d55734a0859⟩,
      ⟨0, 2, extendPacket0 0x600100001045184830036848135b⟩,
      ⟨0, 3, extendPacket0 0x32a0000003410710000081d00000000⟩,
      ⟨0, 4, extendPacket0 0x5020660486208250648581f00000000⟩,
      ⟨0, 5, extendPacket0 0x34a500200000000⟩,
      ⟨1, 2, extendPacket0 0x18540000000030030000401f400f⟩,
      ⟨1, 3, extendPacket0 0x8a110194e36000000000d1f13eb0859⟩,
      ⟨1, 4, extendPacket0 0x502084d000006600000404b00000000⟩,
      ⟨1, 5, extendPacket0 0x502454900000000⟩,
      ⟨2, 3, extendPacket0 0x36200000b4b08e9135b⟩,
      ⟨2, 4, extendPacket0 0x648081d00000000⟩,
      ⟨2, 5, extendPacket0 0x34a035600000000⟩,
      ⟨3, 4, extendPacket0 0x3620b6703620000035600000000⟩,
      ⟨3, 5, extendPacket0 0x35600000000⟩,
      ⟨4, 5, extendPacket0 0x35600000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x800c0001300790005007400060074, extendPacket0 0x240028002b0029002b0024001e0022, extendPacket0 0x2d000924212121212d0033001e002d00⟩,
      ⟨extendPacket0 0x790013001500030018001300740015, extendPacket0 0x2d002b00350033002c002b00240033, extendPacket0 0x2d002121212121212d00330033002d00⟩,
      ⟨extendPacket0 0x80005001300790005007400790074, extendPacket0 0x24002e002b0029002b002400290022, extendPacket0 0x280500000000000000002d000000⟩], [
      ⟨0, 1, extendPacket0 0x23942b014305431138c270483d484856⟩,
      ⟨0, 2, extendPacket0 0x2b01405300001848500248566e0c⟩,
      ⟨0, 3, extendPacket0 0x1b020660433143110000500253600000⟩,
      ⟨0, 4, extendPacket0 0x61c0000406740470648000018600000⟩,
      ⟨0, 5, extendPacket0 0x31e434d48565002034a4b001b020356⟩,
      ⟨1, 2, extendPacket0 0x2857600100003003600166554b00⟩,
      ⟨1, 3, extendPacket0 0x30030034666166610000600166610362⟩,
      ⟨1, 4, extendPacket0 0x600160010000000006602863⟩,
      ⟨1, 5, extendPacket0 0x4b00430543110502431d06540000⟩,
      ⟨2, 3, extendPacket0 0x356036200000000000000000660⟩,
      ⟨2, 4, extendPacket0 0x648000000000660⟩,
      ⟨2, 5, extendPacket0 0x3560000034a035603560000⟩,
      ⟨3, 4, extendPacket0 0x36203620000000000000000⟩,
      ⟨3, 5, extendPacket0 0x5020e190d33157300000b4b05020660⟩,
      ⟨4, 5, extendPacket0 0x36203620000000000000362⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3941


namespace Levine.ChartWalshPrice.SignedPivot4_3941

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3941 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3941 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3941
