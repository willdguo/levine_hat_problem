import Levine.ChartWalshData.SignedPivot4_4678Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4678 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4678 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4678 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4678 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x760071, 0x7800f4], 6, ![
    ⟨extendPacket0 0x310062, extendPacket0 0x54017322⟩,
    ⟨extendPacket0 0xca0008, extendPacket0 0x29827f80⟩,
    ⟨extendPacket0 0x600091, extendPacket0 0x15447121⟩,
    ⟨extendPacket0 0xfc0060, extendPacket0 0x36c81544⟩,
    ⟨extendPacket0 0x500050, extendPacket0 0x14101410⟩,
    ⟨extendPacket0 0x8000d4, extendPacket0 0x24604808⟩], [
    ⟨16, [
      ⟨extendPacket0 0x70008, extendPacket0 0xb0002, extendPacket0 0x4b6600⟩,
      ⟨extendPacket0 0x10002, extendPacket0 0x150009, extendPacket0 0x556600⟩,
      ⟨extendPacket0 0x60008, extendPacket0 0x1e0002, extendPacket0 0x1e0000⟩], [
      ⟨0, 1, extendPacket0 0x53b630d⟩,
      ⟨0, 2, extendPacket0 0x5570000⟩,
      ⟨0, 3, extendPacket0 0x43d6799⟩,
      ⟨0, 4, extendPacket0 0x43d0000⟩,
      ⟨0, 5, extendPacket0 0x144c0000⟩,
      ⟨1, 2, extendPacket0 0x20460000⟩,
      ⟨1, 3, extendPacket0 0x513⟩,
      ⟨1, 4, extendPacket0 0x53b0000⟩,
      ⟨2, 3, extendPacket0 0x6c0000⟩,
      ⟨2, 4, extendPacket0 0x16a0000⟩,
      ⟨2, 5, extendPacket0 0x340a0000⟩,
      ⟨3, 4, extendPacket0 0x43d0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678
