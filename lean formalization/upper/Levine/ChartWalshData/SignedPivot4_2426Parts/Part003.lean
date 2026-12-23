import Levine.ChartWalshData.SignedPivot4_2426Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2426 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2426 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2426 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426


namespace Levine.ChartWalshPrice.SignedPivot4_2426

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2426 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf4, 0x58], 6, ![
    ⟨extendPacket0 0x85, extendPacket0 0x909⟩,
    ⟨extendPacket0 0x1e, extendPacket0 0x618a⟩,
    ⟨extendPacket0 0xbc, extendPacket0 0x238c⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x310⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x7cc0⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x58a0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e, extendPacket0 0x2, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0xf3, extendPacket0 0x13, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x4f, extendPacket0 0x17, extendPacket0 0x34cb⟩], [
      ⟨0, 1, extendPacket0 0x29d6⟩,
      ⟨0, 2, extendPacket0 0x21b⟩,
      ⟨0, 3, extendPacket0 0x30c⟩,
      ⟨1, 2, extendPacket0 0x2252⟩,
      ⟨1, 3, extendPacket0 0x30c⟩,
      ⟨1, 4, extendPacket0 0x2827⟩,
      ⟨2, 4, extendPacket0 0x14c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x39, extendPacket0 0x5, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x7, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0x38, extendPacket0 0x18, extendPacket0 0x6180⟩], [
      ⟨0, 1, extendPacket0 0x613c⟩,
      ⟨0, 2, extendPacket0 0x3ea⟩,
      ⟨0, 3, extendPacket0 0x30c⟩,
      ⟨0, 4, extendPacket0 0x118⟩,
      ⟨1, 2, extendPacket0 0x62d9⟩,
      ⟨1, 3, extendPacket0 0x60cd⟩,
      ⟨1, 4, extendPacket0 0x68ac⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2426
