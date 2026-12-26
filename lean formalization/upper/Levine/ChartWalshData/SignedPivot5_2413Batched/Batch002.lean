import Levine.ChartWalshData.SignedPivot5_2413Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2413

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2413 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2413 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2413

namespace Levine.ChartWalshPrice.SignedPivot5_2413

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x80000020000002000000000000000000000000000000000000800008282aa28aaaa, 0x44c8000000000000000000000000000000040000400000000000000000000000000000000000000000000400000000400000040000000008000080c48ccccccc, 0x10980000000000000000000000000000000000000001000000000000000000040010000000010000000004000000004000000400000000000000024600006666, 0x50d0001000000000000000000000000000000000400000000000000000000000001000000020000000000010000000000000100000000000000080d0b060f070, 0x480010000000000000000000000000000000000000100000000000000000800000000000000000000000010000000000000100000000000000000000a5a5858, 0x418001000000000000000000000000000040000000000000000000000000000000200000001000000000000000000000000000000000000000000143c2c3c38, 0x480100000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000084969614, 0x140001000000000000000000000000000000000040000000000000000000080000000000000000000000040000000000000000000000000002008a00af00bd00, 0x25000100000000000000000000000000000000000010000000000000000000000100000000100000000040000000000000000000000000000020082112a15a8, 0x2c8010000000000000000000000000000040000000000000000000000000004000000000000000000000000000000400000100000000000020002c421cc33cc, 0x44900010000000000000000000000000000000000000000000000000000000000002000000200000000000000000004000001000000000000002884698661964, 0x80000020000000100000000000000000000000004000000000002000ad00f700f70, 0x428000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000800028052a55aa55a, 0x21000000000000000000000000000000004000040000000000000000000000400100000002000000000001000000000000000000000000802008214003cc33c, 0x14480000000000000000000000000000000000000001000000000000000000000000000000000000000000100000000000000000000000000002089629966116]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2413

namespace Levine.ChartWalshPrice.SignedPivot5_2413

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2413 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2413 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2413

namespace Levine.ChartWalshPrice.SignedPivot5_2413

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2413

namespace Levine.ChartWalshPrice.SignedPivot5_2413

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2413 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2413

namespace Levine.ChartWalshPrice.SignedPivot5_2413

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2413 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x7d0033, 0x165], 3, ![
    ⟨extendPacket0 0x20087, extendPacket0 0x6666535b⟩,
    ⟨extendPacket0 0x18701fc, extendPacket0 0x177b5aac⟩,
    ⟨extendPacket0 0x1c801d5, extendPacket0 0x22807029⟩], [
    ⟨8, [
      ⟨extendPacket0 0x4f0152, extendPacket0 0x60005, extendPacket0 0x10892112⟩,
      ⟨extendPacket0 0x4d00ae, extendPacket0 0x70007, extendPacket0 0x10892112⟩], [
      ⟨0, 1, extendPacket0 0x3a091132⟩,
      ⟨0, 2, extendPacket0 0xef11aa4⟩,
      ⟨1, 2, extendPacket0 0x26643352⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2413
