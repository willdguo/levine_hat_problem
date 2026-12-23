import Levine.ChartWalshData.SignedPivot5_3182Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 3182 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 3182 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3182


namespace Levine.ChartWalshPrice.SignedPivot5_3182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3182


namespace Levine.ChartWalshPrice.SignedPivot5_3182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3182 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3182


namespace Levine.ChartWalshPrice.SignedPivot5_3182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3182 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x176, 0x199], 7, ![
    ⟨extendPacket0 0x16a, extendPacket0 0x7882⟩,
    ⟨extendPacket0 0x1f1, extendPacket0 0x3001⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x6504⟩,
    ⟨extendPacket0 0xd0, extendPacket0 0x510⟩,
    ⟨extendPacket0 0x7c, extendPacket0 0x688⟩,
    ⟨extendPacket0 0xe8, extendPacket0 0x7ac0⟩,
    ⟨extendPacket0 0x148, extendPacket0 0x1ea0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x31, extendPacket0 0x6, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x4b, extendPacket0 0xb, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0x16, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x37, extendPacket0 0x1b, extendPacket0 0x303⟩], [
      ⟨0, 2, extendPacket0 0x528⟩,
      ⟨0, 4, extendPacket0 0x282⟩,
      ⟨2, 3, extendPacket0 0x528⟩,
      ⟨2, 4, extendPacket0 0x396⟩,
      ⟨3, 4, extendPacket0 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3182
