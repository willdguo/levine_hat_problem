import Levine.ChartWalshData.SignedPivot5_2976Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2976 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2976 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2976 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2976 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x53005301e1006101e101d301d30053, 0x1e501e5005401b201b201b501950195], 7, ![
    ⟨extendPacket0 0x41004100d201140124001100110011, extendPacket0 0x54515451655240484018554155415541⟩,
    ⟨extendPacket0 0x1880188018801880188018801880188, extendPacket0 0x45804580458045804580458045804580⟩,
    ⟨extendPacket0 0xb200b20070008200b201c201c201c2, extendPacket0 0x641264120154644264125d625d625d62⟩,
    ⟨extendPacket0 0x700070002101510041016000200020, extendPacket0 0x154015455116c615451396400440044⟩,
    ⟨extendPacket0 0x1740174014401600070005400540054, extendPacket0 0x41084108415839640154796879687968⟩,
    ⟨extendPacket0 0x1200120012001100120011001100170, extendPacket0 0x38603860386038303860383038303970⟩,
    ⟨extendPacket0 0x1800180018001800180018001800180, extendPacket0 0x3a003a003a003a003a003a003a003a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x41004100f3009c00ac004a004a004a, extendPacket0 0x10001000900030003000600060006, extendPacket0 0x44114411300304c8019808a208a208a2⟩,
      ⟨extendPacket0 0xf300f300510082013a005b005b005b, extendPacket0 0x50005000c00040006000700070007, extendPacket0 0x3003300314412442211208a208a208a2⟩,
      ⟨extendPacket0 0x13a013a00cc0045001e004a004a004a, extendPacket0 0x60006001200090007000600060006, extendPacket0 0x2112211204c82828208a000000000000⟩,
      ⟨extendPacket0 0x310031001e005b00ac004a004a004a, extendPacket0 0x900090013000e0003000600060006, extendPacket0 0x55005500208a08a20000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x518051826cf04cc050701c001c401c4⟩,
      ⟨0, 2, extendPacket0 0x349734970071665026be0a1e0a1a0a1a⟩,
      ⟨0, 3, extendPacket0 0x52aa52aa349f4e280000053200000000⟩,
      ⟨0, 4, extendPacket0 0x26cf00000000000005320522⟩,
      ⟨1, 2, extendPacket0 0x273a273a000045c30184007100750065⟩,
      ⟨1, 3, extendPacket0 0x518051800004ae40000053200000000⟩,
      ⟨1, 4, extendPacket0 0x5320522⟩,
      ⟨2, 3, extendPacket0 0x16d328020000000000000000⟩,
      ⟨2, 4, extendPacket0 0x1b10000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976
