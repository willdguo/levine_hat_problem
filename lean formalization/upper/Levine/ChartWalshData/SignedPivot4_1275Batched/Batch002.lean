import Levine.ChartWalshData.SignedPivot4_1275Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1275 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1275 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x8282aaaaaaa2, 0x400000040000000000000000000000000c4c4ccc4c8c8, 0x426600004262, 0x400000000000000000000000001000f0e0f050, 0x5a425a5a, 0x4000000000000000000000000000000001424382c3834, 0x96849216, 0x200d6006b00ad00, 0x2508245aa4580, 0x20012c423c42188, 0x400000040000000000000000000000002906609408960, 0x200048007a00470, 0x4000000000000000000000000200002042a558, 0x2000024022cc134, 0x400000000000000000000000000000002008469846014]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1275 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1275 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1275 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1275 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x25002500510051, 0x590059007400f6], 3, ![
    ⟨extendPacket0 0x2000200020006, extendPacket0 0x6666666666661e1e⟩,
    ⟨extendPacket0 0xd000d00080008, extendPacket0 0x52ad52ad7f807f80⟩,
    ⟨extendPacket0 0x15001500150013, extendPacket0 0x2d292d292d293337⟩], [
    ⟨16, [
      ⟨extendPacket0 0x170017000a001b, extendPacket0 0x5000500030006, extendPacket0 0x42424242198040a1⟩,
      ⟨extendPacket0 0x1800180015001d, extendPacket0 0x6000600040007, extendPacket0 0x4b004b00090940a1⟩,
      ⟨extendPacket0 0x1a001a001d001b, extendPacket0 0x7000700060006, extendPacket0 0x942094210890000⟩], [
      ⟨0, 1, extendPacket0 0x6a736a731cb86285⟩,
      ⟨0, 2, extendPacket0 0x9b509b507906a61⟩,
      ⟨1, 2, extendPacket0 0x203620361fad0a0c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2000200170013, extendPacket0 0x1000100050004, extendPacket0 0x60606060004b2121⟩,
      ⟨extendPacket0 0xd000d001f0015, extendPacket0 0x2000200070005, extendPacket0 0x50285028004b2121⟩,
      ⟨extendPacket0 0xf000f00170013, extendPacket0 0x3000300050004, extendPacket0 0x3048304800000000⟩], [
      ⟨0, 1, extendPacket0 0x50405040056a0345⟩,
      ⟨0, 2, extendPacket0 0xac00ac07906a61⟩,
      ⟨1, 2, extendPacket0 0x20362036063d0a0c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275
