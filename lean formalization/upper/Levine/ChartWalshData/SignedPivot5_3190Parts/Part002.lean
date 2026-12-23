import Levine.ChartWalshData.SignedPivot5_3190Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 3190 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 3190 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3190


namespace Levine.ChartWalshPrice.SignedPivot5_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3190


namespace Levine.ChartWalshPrice.SignedPivot5_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3190 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3190


namespace Levine.ChartWalshPrice.SignedPivot5_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3190 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x61, 0x1fa], 7, ![
    ⟨extendPacket0 0x7c, extendPacket0 0x688⟩,
    ⟨extendPacket0 0x6a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0x108, extendPacket0 0xf84⟩,
    ⟨extendPacket0 0x139, extendPacket0 0x5a81⟩,
    ⟨extendPacket0 0x110, extendPacket0 0x7010⟩,
    ⟨extendPacket0 0xe8, extendPacket0 0x7ac0⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x7420⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x3, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x31, extendPacket0 0xc, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0xd, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x17, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0x42c⟩,
      ⟨0, 2, extendPacket0 0xd6f⟩,
      ⟨0, 3, extendPacket0 0xc6b⟩,
      ⟨1, 2, extendPacket0 0x1177⟩,
      ⟨1, 3, extendPacket0 0x10bc⟩,
      ⟨1, 4, extendPacket0 0xcf⟩,
      ⟨2, 3, extendPacket0 0x104⟩,
      ⟨2, 4, extendPacket0 0x104⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3190
