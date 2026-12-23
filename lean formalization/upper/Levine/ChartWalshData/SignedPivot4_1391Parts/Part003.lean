import Levine.ChartWalshData.SignedPivot4_1391Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1391

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1391


namespace Levine.ChartWalshPrice.SignedPivot4_1391

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1391 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1391


namespace Levine.ChartWalshPrice.SignedPivot4_1391

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1391 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x92, 0xbc], 6, ![
    ⟨extendPacket0 0xb9, extendPacket0 0x3881⟩,
    ⟨extendPacket0 0x24, extendPacket0 0x7828⟩,
    ⟨extendPacket0 0x72, extendPacket0 0x6122⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x710⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x78c0⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x1204⟩], [
    ⟨16, [
      ⟨extendPacket0 0x24, extendPacket0 0x2, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x9d, extendPacket0 0x3, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x14, extendPacket0 0x10c2⟩,
      ⟨extendPacket0 0x87, extendPacket0 0x17, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x78ee⟩,
      ⟨0, 2, extendPacket0 0x30c7⟩,
      ⟨0, 4, extendPacket0 0x18c5⟩,
      ⟨1, 2, extendPacket0 0x204b⟩,
      ⟨1, 4, extendPacket0 0x849⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1391


namespace Levine.ChartWalshPrice.SignedPivot4_1391

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1391 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1391 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1391
