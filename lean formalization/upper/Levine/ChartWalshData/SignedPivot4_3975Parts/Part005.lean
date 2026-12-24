import Levine.ChartWalshData.SignedPivot4_3975Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3975 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3975


namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3975 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x3100160097003c00a500c800fb00b1], 7, ![
    ⟨extendPacket0 0xc20061005100b100f200f100b100e2, extendPacket0 0x20425231524114012032130114012026⟩,
    ⟨extendPacket0 0x3400f200c2006a0061002200340034, extendPacket0 0x7808203220421e825231660278087808⟩,
    ⟨extendPacket0 0x4800480048007c0048003400220048, extendPacket0 0x78807880788000887880780866027880⟩,
    ⟨extendPacket0 0x5100c0002000c0001000c000c000b1, extendPacket0 0x52414624006446240014462446241401⟩,
    ⟨extendPacket0 0x30003400340098003400d0009000d0, extendPacket0 0x70780878083eb07808463041304630⟩,
    ⟨extendPacket0 0x400040004000400040004800480040, extendPacket0 0x7000700070007000700788078800700⟩,
    ⟨extendPacket0 0xc000e000d000a800e000e000a000e0, extendPacket0 0x4624464046303ec04640464041404640⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3400a1001900a70048003400340034, extendPacket0 0x20009000500070004000400020002, extendPacket0 0x780014142a800a0a7800780078007800⟩,
      ⟨extendPacket0 0xbe00a7003400c0007100160022001d, extendPacket0 0x7001300100008000a00060004001e, extendPacket0 0x208a0a0a7800422450050a0a66001221⟩,
      ⟨extendPacket0 0xa7001d00110071000d00c000a70074, extendPacket0 0xb001500210009001e000800070022, extendPacket0 0xa0a12215500500502a842240a0a4b00⟩,
      ⟨extendPacket0 0x1900060079000d0018001300cd0013, extendPacket0 0xc001a002d000d002c000b00230029, extendPacket0 0x20c1001e212102a82a80300310892121⟩,
      ⟨extendPacket0 0x400080012002a00050005001b0034, extendPacket0 0x12002400420022003a000d002d0002, extendPacket0 0x30302d0022221980002d002d04830000⟩,
      ⟨extendPacket0 0x4c0013000b00030048003400340034, extendPacket0 0x16002b004700330004000400020002, extendPacket0 0x782121048303030000000000000000⟩,
      ⟨extendPacket0 0x1d00a1001900a70048003400340034, extendPacket0 0x1e0009000500070004000400020002, extendPacket0 0x42090000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x305023fb239b1b8d0000300318013031⟩,
      ⟨0, 2, extendPacket0 0x8db0013331200000034108910890000⟩,
      ⟨0, 3, extendPacket0 0x10da00271089460520a9003406011089⟩,
      ⟨0, 4, extendPacket0 0x20ed089b4856056300000000000023e8⟩,
      ⟨0, 5, extendPacket0 0x15cd5611130520a90000000023e8⟩,
      ⟨0, 6, extendPacket0 0x331000015ad00000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x408d281108cf0bde0bde6a8b72db0000⟩,
      ⟨1, 3, extendPacket0 0x600723cf0000153040ea620328022d53⟩,
      ⟨1, 4, extendPacket0 0x50040000284505631b57000000003602⟩,
      ⟨1, 5, extendPacket0 0x34526cc0852169f000010894b00⟩,
      ⟨1, 6, extendPacket0 0x23e800005500000000000000⟩,
      ⟨2, 3, extendPacket0 0xbde1d62307003b8180110bd208a1801⟩,
      ⟨2, 4, extendPacket0 0x341801180100001089000000000362⟩,
      ⟨2, 5, extendPacket0 0x1b4405100000108900000c8f0000⟩,
      ⟨2, 6, extendPacket0 0x108900005301000000000000⟩,
      ⟨3, 4, extendPacket0 0x30508af000000000017000000000601⟩,
      ⟨3, 5, extendPacket0 0x563036200000017000008880551⟩,
      ⟨3, 6, extendPacket0 0x36200000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x38c0888000000000601⟩,
      ⟨5, 6, extendPacket0 0x60100000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x80072004800cd003400220016001b, extendPacket0 0x24002a00040005001000020006000d, extendPacket0 0x780600678001089780066000a0a0483⟩,
      ⟨extendPacket0 0x1100740071001600790048001500cd, extendPacket0 0x28003000090006002e00200013000e, extendPacket0 0x414166005005140a2121780009091089⟩,
      ⟨extendPacket0 0xc0003c0014001b0074007900030006, extendPacket0 0x4000340018000b0030002900150013, extendPacket0 0x42240780282804834b002d000303140a⟩,
      ⟨extendPacket0 0x2000e000500cd0012007f0016001b, extendPacket0 0x41003e00390005004100370006000d, extendPacket0 0x660186002d00002222330000000000⟩,
      ⟨extendPacket0 0x1b0072004800cd007300220016001b, extendPacket0 0x4d002a00040005004300020006000d, extendPacket0 0x4830000000000003003000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1801606023dc13df13eb07000c8f208a⟩,
      ⟨0, 2, extendPacket0 0x8db2b546054058d282119000407208a⟩,
      ⟨0, 3, extendPacket0 0x13df566240ea060120a91188168810bb⟩,
      ⟨0, 4, extendPacket0 0x486210890000281511880000208a⟩,
      ⟨0, 5, extendPacket0 0x60106261089000020a9000000000000⟩,
      ⟨0, 6, extendPacket0 0x340000000000000034000000000000⟩,
      ⟨1, 2, extendPacket0 0x89b284500da484132540c8f208a⟩,
      ⟨1, 3, extendPacket0 0x485623e820f900da034124e832310dd9⟩,
      ⟨1, 4, extendPacket0 0x67280228450000181622e909ec208a⟩,
      ⟨1, 5, extendPacket0 0x48050345000000005301665500000000⟩,
      ⟨1, 6, extendPacket0 0x4831000003250000439f000000000000⟩,
      ⟨2, 3, extendPacket0 0x8db15cd180100000000180124b91d50⟩,
      ⟨2, 4, extendPacket0 0x180100000000000003620000⟩,
      ⟨2, 5, extendPacket0 0xb8d0000180100001b40000000000000⟩,
      ⟨2, 6, extendPacket0 0x8880000000000005301000000000000⟩,
      ⟨3, 4, extendPacket0 0x270047000000000000000015ea⟩,
      ⟨3, 5, extendPacket0 0x5570362003400000341000000000000⟩,
      ⟨3, 6, extendPacket0 0x530000000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x88800000341000000000000⟩,
      ⟨5, 6, extendPacket0 0x6010000000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7800c0000d0015001d00030071007a, extendPacket0 0x140008001d00350016001300090015, extendPacket0 0x2850422402a821211089330050050606⟩,
      ⟨extendPacket0 0x15007a001c007f000800150072003c, extendPacket0 0x3a000e003c003700240015001c0026, extendPacket0 0x2828060602a8212119802d0060060780⟩,
      ⟨extendPacket0 0x7e001b000d001500150006007f000e, extendPacket0 0x47000f001d00350032001e00370037, extendPacket0 0x6644220000000009091e0030030186⟩,
      ⟨extendPacket0 0x600c0000d0015001d00030071007a, extendPacket0 0x530008001d00350016001300090015, extendPacket0 0x1e0000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x10896302000006010000070064531807⟩,
      ⟨0, 2, extendPacket0 0x536302088800000000190004070888⟩,
      ⟨0, 3, extendPacket0 0x305005700000000000000000040715d8⟩,
      ⟨0, 4, extendPacket0 0x20be0000088800000000000004070000⟩,
      ⟨0, 5, extendPacket0 0x20d900000646165200000000040723ee⟩,
      ⟨0, 6, extendPacket0 0x20d90000052400000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x280200000000000040c92a5556560000⟩,
      ⟨1, 3, extendPacket0 0x8880034000000000000060132310000⟩,
      ⟨1, 4, extendPacket0 0x30500000000020641b40000050631e00⟩,
      ⟨1, 5, extendPacket0 0x88800000000150415c9000030033003⟩,
      ⟨1, 6, extendPacket0 0x208a0000000000005500000000000000⟩,
      ⟨2, 3, extendPacket0 0x27000000000000180104070000⟩,
      ⟨2, 4, extendPacket0 0x530000000000000888000006010888⟩,
      ⟨2, 5, extendPacket0 0x88800000bc9000004070000⟩,
      ⟨2, 6, extendPacket0 0x340000000000005301000000000000⟩,
      ⟨3, 4, extendPacket0 0x10ee0000000000000000000002061688⟩,
      ⟨3, 5, extendPacket0 0x7300000000000000001688⟩,
      ⟨4, 5, extendPacket0 0x670000088800000bc9000000000362⟩,
      ⟨4, 6, extendPacket0 0x340000000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3975


namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3975 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3975 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3975


namespace Levine.ChartWalshPrice.SignedPivot4_3975

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3975 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3975
