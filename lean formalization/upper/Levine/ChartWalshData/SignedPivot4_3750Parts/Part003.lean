import Levine.ChartWalshData.SignedPivot4_3750Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3750

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3750 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3750 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3750


namespace Levine.ChartWalshPrice.SignedPivot4_3750

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3750


namespace Levine.ChartWalshPrice.SignedPivot4_3750

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3750 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3750


namespace Levine.ChartWalshPrice.SignedPivot4_3750

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3750 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xc5, 0x3a], 6, ![
    ⟨extendPacket0 0x71, extendPacket0 0x5021⟩,
    ⟨extendPacket0 0x22, extendPacket0 0x6602⟩,
    ⟨extendPacket0 0xe8, extendPacket0 0x70e4⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x70⟩,
    ⟨extendPacket0 0x5c, extendPacket0 0x2e8⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0xf00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x22, extendPacket0 0x2, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x99, extendPacket0 0x5, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x5c, extendPacket0 0x10, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x13, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x19, extendPacket0 0x40a1⟩], [
      ⟨0, 1, extendPacket0 0x2504⟩,
      ⟨0, 2, extendPacket0 0x408b⟩,
      ⟨0, 3, extendPacket0 0x5063⟩,
      ⟨0, 4, extendPacket0 0x405b⟩,
      ⟨1, 2, extendPacket0 0x60d1⟩,
      ⟨1, 4, extendPacket0 0x608⟩,
      ⟨2, 3, extendPacket0 0x1089⟩,
      ⟨2, 4, extendPacket0 0xd0⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x41, extendPacket0 0x9, extendPacket0 0x5050⟩,
      ⟨extendPacket0 0x12, extendPacket0 0xa, extendPacket0 0x4242⟩,
      ⟨extendPacket0 0xfa, extendPacket0 0xe, extendPacket0 0x1212⟩], [
      ⟨0, 1, extendPacket0 0x7004⟩,
      ⟨0, 2, extendPacket0 0x3062⟩,
      ⟨0, 3, extendPacket0 0x1038⟩,
      ⟨1, 2, extendPacket0 0x36b⟩,
      ⟨1, 3, extendPacket0 0x3d⟩,
      ⟨2, 3, extendPacket0 0x1038⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3750
