import Levine.ChartWalshData.SignedPivot5_3544Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 3544 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 3544 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3544 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3544 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x1130077, 0x178006b], 7, ![
    ⟨extendPacket0 0xb101f9, extendPacket0 0x77015981⟩,
    ⟨extendPacket0 0x1bc01a2, extendPacket0 0x75881402⟩,
    ⟨extendPacket0 0x1a20080, extendPacket0 0x14022204⟩,
    ⟨extendPacket0 0x8001d8, extendPacket0 0x22040c90⟩,
    ⟨extendPacket0 0xc80180, extendPacket0 0x5ca07220⟩,
    ⟨extendPacket0 0xa800f4, extendPacket0 0x5dc05b08⟩,
    ⟨extendPacket0 0x1d801e0, extendPacket0 0xc907340⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e0021, extendPacket0 0x60009, extendPacket0 0x410a1111⟩,
      ⟨extendPacket0 0x310003, extendPacket0 0x9001b, extendPacket0 0x55001111⟩,
      ⟨extendPacket0 0x2f0021, extendPacket0 0xf0009, extendPacket0 0x140a0000⟩], [
      ⟨0, 1, extendPacket0 0x55c841b1⟩,
      ⟨0, 2, extendPacket0 0x50020000⟩,
      ⟨0, 3, extendPacket0 0x44120000⟩,
      ⟨0, 4, extendPacket0 0x149⟩,
      ⟨0, 6, extendPacket0 0x14e80000⟩,
      ⟨1, 2, extendPacket0 0x1b10000⟩,
      ⟨1, 3, extendPacket0 0x1490091⟩,
      ⟨1, 4, extendPacket0 0x5410⟩,
      ⟨2, 3, extendPacket0 0x47b0000⟩,
      ⟨2, 6, extendPacket0 0x14e80000⟩,
      ⟨3, 4, extendPacket0 0x412⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544
