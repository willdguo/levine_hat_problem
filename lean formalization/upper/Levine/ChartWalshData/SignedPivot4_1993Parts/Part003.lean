import Levine.ChartWalshData.SignedPivot4_1993Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1993 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1993 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1993


namespace Levine.ChartWalshPrice.SignedPivot4_1993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1993


namespace Levine.ChartWalshPrice.SignedPivot4_1993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1993 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1993


namespace Levine.ChartWalshPrice.SignedPivot4_1993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1993 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x740082, 0xfa0074], 6, ![
    ⟨extendPacket0 0x510051, extendPacket0 0x54015401⟩,
    ⟨extendPacket0 0x6a0008, extendPacket0 0x18827f80⟩,
    ⟨extendPacket0 0xe80060, extendPacket0 0x70a40164⟩,
    ⟨extendPacket0 0x300030, extendPacket0 0x300030⟩,
    ⟨extendPacket0 0x7c0074, extendPacket0 0x6887908⟩,
    ⟨extendPacket0 0x8800e2, extendPacket0 0x71c06942⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3b0008, extendPacket0 0x30002, extendPacket0 0x4835500⟩,
      ⟨extendPacket0 0x2d0031, extendPacket0 0x110005, extendPacket0 0x10895500⟩,
      ⟨extendPacket0 0x160008, extendPacket0 0x120002, extendPacket0 0x140a0000⟩], [
      ⟨0, 1, extendPacket0 0x10471408⟩,
      ⟨0, 2, extendPacket0 0x51ca⟩,
      ⟨0, 4, extendPacket0 0x4090000⟩,
      ⟨0, 5, extendPacket0 0x444c⟩,
      ⟨1, 2, extendPacket0 0x549⟩,
      ⟨1, 4, extendPacket0 0xce0000⟩,
      ⟨1, 5, extendPacket0 0x444c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1993
