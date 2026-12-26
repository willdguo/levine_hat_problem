import Levine.ChartWalshData.SignedPivot5_2545Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2545

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2545 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2545 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2545

namespace Levine.ChartWalshPrice.SignedPivot5_2545

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x8280002, 0x8080000, 0x0, 0x9000, 0x8081008, 0x8381008, 0x109002, 0xc000000, 0x4280002, 0xc0000, 0x8040000, 0xc000000, 0x4088008, 0x3c8008, 0x8140002]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2545

namespace Levine.ChartWalshPrice.SignedPivot5_2545

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2545 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2545 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2545

namespace Levine.ChartWalshPrice.SignedPivot5_2545

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2545

namespace Levine.ChartWalshPrice.SignedPivot5_2545

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2545 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2545

namespace Levine.ChartWalshPrice.SignedPivot5_2545

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2545 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x11201120000001c], 3, ![
    ⟨extendPacket0 0x1000100010001, extendPacket0 0x5555555555555555⟩,
    ⟨extendPacket0 0x8000800d80002, extendPacket0 0x7f807f8069946666⟩,
    ⟨extendPacket0 0x1200120015000c, extendPacket0 0x666266622d2907f8⟩], [
    ⟨16, [
      ⟨extendPacket0 0x12001200010003, extendPacket0 0x4000400010003, extendPacket0 0x6600660041413030⟩,
      ⟨extendPacket0 0x1300130015000c, extendPacket0 0x5000500040004, extendPacket0 0x3333333321210078⟩,
      ⟨extendPacket0 0x1a001a0014000f, extendPacket0 0x6000600050007, extendPacket0 0x1980198060603048⟩,
      ⟨extendPacket0 0x1b001b00010003, extendPacket0 0x7000700010003, extendPacket0 0x4cb34cb300000000⟩], [
      ⟨0, 1, extendPacket0 0x79d379d30f080780⟩,
      ⟨0, 2, extendPacket0 0x78007806a73767e⟩,
      ⟨1, 2, extendPacket0 0x57a057a05506d7c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2545
