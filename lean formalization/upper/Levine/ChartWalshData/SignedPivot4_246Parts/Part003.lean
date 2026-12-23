import Levine.ChartWalshData.SignedPivot4_246Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_246


namespace Levine.ChartWalshPrice.SignedPivot4_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 246 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_246


namespace Levine.ChartWalshPrice.SignedPivot4_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 246 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x24, 0x38], 6, ![
    ⟨extendPacket0 0x19, extendPacket0 0x2ad1⟩,
    ⟨extendPacket0 0x5a, extendPacket0 0x1ac2⟩,
    ⟨extendPacket0 0x98, extendPacket0 0x5a84⟩,
    ⟨extendPacket0 0x6c, extendPacket0 0x4c8⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x2620⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2500⟩], [
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x1, extendPacket0 0x891⟩,
      ⟨extendPacket0 0x6c, extendPacket0 0x8, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x36, extendPacket0 0xa, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x16, extendPacket0 0x660⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x17, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0x185b⟩,
      ⟨0, 2, extendPacket0 0x127b⟩,
      ⟨0, 3, extendPacket0 0xae4⟩,
      ⟨0, 4, extendPacket0 0x27d⟩,
      ⟨1, 2, extendPacket0 0x4b⟩,
      ⟨1, 3, extendPacket0 0x70f⟩,
      ⟨1, 4, extendPacket0 0x4b⟩,
      ⟨2, 3, extendPacket0 0x563⟩,
      ⟨3, 4, extendPacket0 0x744⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_246


namespace Levine.ChartWalshPrice.SignedPivot4_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 246 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 246 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_246
