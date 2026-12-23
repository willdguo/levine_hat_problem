import Levine.ChartWalshData.SignedPivot5_2279Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2279 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2279 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2279 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2279 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xb1, 0x136, 0x1fa], 6, ![
    ⟨extendPacket0 0x132, extendPacket0 0x3622⟩,
    ⟨extendPacket0 0xf1, extendPacket0 0x5001⟩,
    ⟨extendPacket0 0x198, extendPacket0 0x2ba4⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7eb0⟩,
    ⟨extendPacket0 0xec, extendPacket0 0x2a8⟩,
    ⟨extendPacket0 0x1e0, extendPacket0 0x5540⟩], [
    ⟨16, [
      ⟨extendPacket0 0x17a, extendPacket0 0x9, extendPacket0 0x4092⟩,
      ⟨extendPacket0 0xec, extendPacket0 0x10, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x12, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0xc1, extendPacket0 0x2e, extendPacket0 0x55⟩,
      ⟨extendPacket0 0x1f3, extendPacket0 0x2f, extendPacket0 0x66⟩], [
      ⟨0, 1, extendPacket0 0x5222⟩,
      ⟨0, 2, extendPacket0 0x143f⟩,
      ⟨0, 3, extendPacket0 0x9c⟩,
      ⟨0, 5, extendPacket0 0x1053⟩,
      ⟨1, 2, extendPacket0 0x1129⟩,
      ⟨1, 3, extendPacket0 0x4051⟩,
      ⟨1, 4, extendPacket0 0x406f⟩,
      ⟨1, 5, extendPacket0 0x1117⟩,
      ⟨2, 3, extendPacket0 0x4f0⟩,
      ⟨2, 4, extendPacket0 0xa2⟩,
      ⟨3, 5, extendPacket0 0x3e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d0, extendPacket0 0xc, extendPacket0 0x1414⟩,
      ⟨extendPacket0 0x121, extendPacket0 0xe, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x13, extendPacket0 0xf, extendPacket0 0x1111⟩], [
      ⟨0, 1, extendPacket0 0x1401⟩,
      ⟨0, 2, extendPacket0 0x1d8⟩,
      ⟨0, 3, extendPacket0 0x9c⟩,
      ⟨1, 2, extendPacket0 0x3e⟩,
      ⟨1, 3, extendPacket0 0x3e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2279
