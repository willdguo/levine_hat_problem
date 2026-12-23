import Levine.ChartWalshData.SignedPivot4_4296Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4296 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4296 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4296 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4296 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x62006200610077002200e400a40037, 0x7c007c005e0069007c00ba00ba0069], 6, ![
    ⟨extendPacket0 0x190019008a00aa00190019001900aa, extendPacket0 0x2ac12ac1098208c22ac12ac12ac108c2⟩,
    ⟨extendPacket0 0x94009400940019009400aa00aa0019, extendPacket0 0x6808680868082ac1680808c208c22ac1⟩,
    ⟨extendPacket0 0x600060006800600048006800400048, extendPacket0 0x50405047a8405047bc47a8404447bc4⟩,
    ⟨extendPacket0 0xaa00aa0039009400aa009400940094, extendPacket0 0x8c208c22b81680808c2680868086808⟩,
    ⟨extendPacket0 0x780078007000580050007000580070, extendPacket0 0x7a907a9005107bd0045005107bd00510⟩,
    ⟨extendPacket0 0xe000e000e800e000c800c800e000c8, extendPacket0 0x156015606ae015606ba06ba015606ba0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x19001900fc001900190071001900c5, extendPacket0 0x1000100060002000100050001000e, extendPacket0 0xa410a41120c0a412a8050050a412805⟩,
      ⟨extendPacket0 0x270027005100ca005100c300cd00c3, extendPacket0 0xb000b000c000500050013000d0013, extendPacket0 0x42094209500508c45005211202852112⟩,
      ⟨extendPacket0 0xca00ca00fa002700c5001800410021, extendPacket0 0xc000c0011000b0007001400110016, extendPacket0 0x18601860c124209210c780011114411⟩,
      ⟨extendPacket0 0x610061001800410027000100180006, extendPacket0 0x11001100140012000b00150014001d, extendPacket0 0x505050504b0011114209111119800606⟩,
      ⟨extendPacket0 0x1800180006002100180026000100c8, extendPacket0 0x140014001700160014001e00150020, extendPacket0 0x19801980061850051980180600554b00⟩,
      ⟨extendPacket0 0x26002600c300cc00190071001900c5, extendPacket0 0x1e001e00190018000100050001000e, extendPacket0 0x1e001e030301980000000000000000⟩], [
      ⟨0, 1, extendPacket0 0xa690a6908880a79627328020000208a⟩,
      ⟨0, 2, extendPacket0 0x88801d479a9206e0a0a0b3e⟩,
      ⟨0, 3, extendPacket0 0xa690a69099b40f80225484002f50047⟩,
      ⟨0, 4, extendPacket0 0x8780878000000e0088800a719880410⟩,
      ⟨0, 5, extendPacket0 0x10c010c0000001d40000000000000888⟩,
      ⟨1, 2, extendPacket0 0x93f093f10040147415f104700006224⟩,
      ⟨1, 3, extendPacket0 0x4803480348a44209402c004300002a27⟩,
      ⟨1, 4, extendPacket0 0x40184018443c4018000001300000276b⟩,
      ⟨1, 5, extendPacket0 0x1470147000000000000000000000282⟩,
      ⟨2, 3, extendPacket0 0x139548030000100400770173⟩,
      ⟨2, 4, extendPacket0 0x1114111406921467112051bf1177415f⟩,
      ⟨2, 5, extendPacket0 0x4118⟩,
      ⟨3, 4, extendPacket0 0x93009300a7415f0000000000000524⟩,
      ⟨3, 5, extendPacket0 0x1d401d4000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x4c40000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x10001001e000600c4001900cc0019, extendPacket0 0x1500150003001d0012000100180002, extendPacket0 0x50505050410a140a48480a4101980a41⟩,
      ⟨extendPacket0 0xcb00cb0027001f000100c200260027, extendPacket0 0x190019000b001f00150006001e000b, extendPacket0 0x89108914803140a44444242001e0a0a⟩,
      ⟨extendPacket0 0x14001400c5000600fa0027000a001f, extendPacket0 0x260026000e001d0018000b0026001f, extendPacket0 0x48484848090900000c1248030186004b⟩,
      ⟨extendPacket0 0xd000d001e00060026001900cc0019, extendPacket0 0x2700270003001d001e000100180002, extendPacket0 0x1089108900000000001e000000000000⟩], [
      ⟨0, 1, extendPacket0 0x81b081b08882802000008cb22ec2845⟩,
      ⟨0, 2, extendPacket0 0x81b081b00000000402c4ac208880a0a⟩,
      ⟨0, 3, extendPacket0 0x20192019011328710000004300e42845⟩,
      ⟨0, 4, extendPacket0 0x504b504b0000000004e0000000e4082f⟩,
      ⟨0, 5, extendPacket0 0x10531053000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x8880510402c02820000406b⟩,
      ⟨1, 3, extendPacket0 0x28612861402c0868082f0043206e4a61⟩,
      ⟨1, 4, extendPacket0 0x58a058a0000011040057000003560047⟩,
      ⟨1, 5, extendPacket0 0x48034803000000000000000000930000⟩,
      ⟨2, 3, extendPacket0 0x113000000574803086c0868⟩,
      ⟨2, 4, extendPacket0 0x930093000000000410000000770000⟩,
      ⟨2, 5, extendPacket0 0x1470000⟩,
      ⟨3, 4, extendPacket0 0xf000f00000000004e000000147082f⟩,
      ⟨4, 5, extendPacket0 0x10c010c0000000000000000001470000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296
