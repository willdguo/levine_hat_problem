import Levine.ChartWalshData.SignedPivot4_1577Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1577

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1577


namespace Levine.ChartWalshPrice.SignedPivot4_1577

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1577 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1577


namespace Levine.ChartWalshPrice.SignedPivot4_1577

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1577 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x76, 0x38], 6, ![
    ⟨extendPacket0 0x31, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x72, extendPacket0 0x6c22⟩,
    ⟨extendPacket0 0x58, extendPacket0 0x7594⟩,
    ⟨extendPacket0 0xac, extendPacket0 0x11a8⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x75c0⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x69, extendPacket0 0x5, extendPacket0 0x2094⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x6, extendPacket0 0x1122⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x7, extendPacket0 0x33⟩,
      ⟨extendPacket0 0x59, extendPacket0 0x11, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x15, extendPacket0 0x1144⟩], [
      ⟨0, 1, extendPacket0 0x1267⟩,
      ⟨0, 2, extendPacket0 0x68b⟩,
      ⟨0, 4, extendPacket0 0x158b⟩,
      ⟨1, 2, extendPacket0 0x2758⟩,
      ⟨1, 4, extendPacket0 0x2601⟩,
      ⟨2, 4, extendPacket0 0xcc⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1577


namespace Levine.ChartWalshPrice.SignedPivot4_1577

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1577 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1577 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1577
