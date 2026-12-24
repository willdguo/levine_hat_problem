import Levine.ChartWalshData.SignedPivot4_3004Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3004 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3004 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x71, 0x5e], 6, ![
    ⟨extendPacket0 0xe2, extendPacket0 0x7002⟩,
    ⟨extendPacket0 0x5c, extendPacket0 0x4e8⟩,
    ⟨extendPacket0 0x19, extendPacket0 0x2ac1⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x7ce4⟩,
    ⟨extendPacket0 0xd0, extendPacket0 0x1610⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1500⟩], [
    ⟨16, [
      ⟨extendPacket0 0x5c, extendPacket0 0x2, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x4, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0xe, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0x15, extendPacket0 0xc12⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x1b, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x251b⟩,
      ⟨0, 2, extendPacket0 0x2802⟩,
      ⟨0, 3, extendPacket0 0x2007⟩,
      ⟨1, 2, extendPacket0 0x2ad3⟩,
      ⟨1, 3, extendPacket0 0x888⟩,
      ⟨1, 4, extendPacket0 0x57d⟩,
      ⟨2, 3, extendPacket0 0x2007⟩,
      ⟨2, 4, extendPacket0 0xd54⟩,
      ⟨3, 4, extendPacket0 0x23d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004


namespace Levine.ChartWalshPrice.SignedPivot4_3004

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3004 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3004 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3004
