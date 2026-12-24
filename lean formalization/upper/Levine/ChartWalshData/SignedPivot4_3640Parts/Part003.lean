import Levine.ChartWalshData.SignedPivot4_3640Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3640 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3640 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3640


namespace Levine.ChartWalshPrice.SignedPivot4_3640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3640


namespace Levine.ChartWalshPrice.SignedPivot4_3640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3640 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3640


namespace Levine.ChartWalshPrice.SignedPivot4_3640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3640 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x35, 0x5a], 6, ![
    ⟨extendPacket0 0x19, extendPacket0 0x2ac1⟩,
    ⟨extendPacket0 0xc2, extendPacket0 0x3162⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x2884⟩,
    ⟨extendPacket0 0xb8, extendPacket0 0x2bf0⟩,
    ⟨extendPacket0 0x54, extendPacket0 0x7b68⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x5400⟩], [
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x1, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x6, extendPacket0 0x942⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x7, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x2bcf⟩,
      ⟨0, 2, extendPacket0 0x2a1b⟩,
      ⟨1, 2, extendPacket0 0x20d1⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4d, extendPacket0 0x11, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x42, extendPacket0 0x22, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x32, extendPacket0 0x140a⟩], [
      ⟨0, 1, extendPacket0 0x1430⟩,
      ⟨0, 4, extendPacket0 0x4408⟩,
      ⟨1, 4, extendPacket0 0x3a⟩,
      ⟨1, 5, extendPacket0 0x5038⟩,
      ⟨4, 5, extendPacket0 0x4408⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3640
