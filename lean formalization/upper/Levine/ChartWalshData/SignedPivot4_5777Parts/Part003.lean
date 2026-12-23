import Levine.ChartWalshData.SignedPivot4_5777Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5777 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5777 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5777 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5777 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x250096, 0x1b006a], 6, ![
    ⟨extendPacket0 0x690061, extendPacket0 0x2fc15041⟩,
    ⟨extendPacket0 0x520052, extendPacket0 0x62026202⟩,
    ⟨extendPacket0 0x800028, extendPacket0 0x18447ec4⟩,
    ⟨extendPacket0 0x3c003c, extendPacket0 0x6880688⟩,
    ⟨extendPacket0 0x400048, extendPacket0 0x4507bd0⟩,
    ⟨extendPacket0 0xd800d8, extendPacket0 0x63a063a0⟩], [
    ⟨16, [
      ⟨extendPacket0 0xc00014, extendPacket0 0x14000c, extendPacket0 0x14143048⟩,
      ⟨extendPacket0 0x7c0075, extendPacket0 0x18000d, extendPacket0 0x2d02805⟩,
      ⟨extendPacket0 0xa0001, extendPacket0 0x260015, extendPacket0 0x11441144⟩,
      ⟨extendPacket0 0x180015, extendPacket0 0x340019, extendPacket0 0x7800909⟩], [
      ⟨0, 1, extendPacket0 0x1742208⟩,
      ⟨0, 2, extendPacket0 0x282026b⟩,
      ⟨0, 3, extendPacket0 0x28210fc⟩,
      ⟨0, 4, extendPacket0 0x92410a9⟩,
      ⟨0, 5, extendPacket0 0x6ce0000⟩,
      ⟨1, 2, extendPacket0 0x10040000⟩,
      ⟨2, 3, extendPacket0 0xbc⟩,
      ⟨2, 4, extendPacket0 0x185409cd⟩,
      ⟨2, 5, extendPacket0 0x10040000⟩,
      ⟨3, 4, extendPacket0 0x55018c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7001b, extendPacket0 0xb0007, extendPacket0 0x42420483⟩,
      ⟨extendPacket0 0x12000f, extendPacket0 0x12000b, extendPacket0 0x42420483⟩], [
      ⟨0, 1, extendPacket0 0x4022425c⟩,
      ⟨0, 2, extendPacket0 0x4209⟩,
      ⟨0, 3, extendPacket0 0x6324037⟩,
      ⟨0, 4, extendPacket0 0x6ce0000⟩,
      ⟨1, 2, extendPacket0 0x4062⟩,
      ⟨1, 3, extendPacket0 0x40224037⟩,
      ⟨1, 4, extendPacket0 0x40220000⟩,
      ⟨2, 3, extendPacket0 0x4b0⟩,
      ⟨3, 4, extendPacket0 0x4e50000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777
