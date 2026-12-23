import Levine.ChartWalshData.SignedPivot4_684Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_684

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_684


namespace Levine.ChartWalshPrice.SignedPivot4_684

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 684 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_684


namespace Levine.ChartWalshPrice.SignedPivot4_684

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 684 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x71, 0xe], 6, ![
    ⟨extendPacket0 0x5a, extendPacket0 0x18c2⟩,
    ⟨extendPacket0 0x6c, extendPacket0 0x688⟩,
    ⟨extendPacket0 0xf1, extendPacket0 0x6a01⟩,
    ⟨extendPacket0 0xd0, extendPacket0 0x3f04⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x3f50⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x3e20⟩], [
    ⟨16, [
      ⟨extendPacket0 0x5a, extendPacket0 0x1, extendPacket0 0x10c2⟩,
      ⟨extendPacket0 0xc7, extendPacket0 0x7, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0xe, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x10ee⟩,
      ⟨0, 2, extendPacket0 0x12d3⟩,
      ⟨0, 3, extendPacket0 0x1281⟩,
      ⟨1, 2, extendPacket0 0xe36⟩,
      ⟨1, 3, extendPacket0 0xa0a⟩,
      ⟨2, 3, extendPacket0 0x601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_684


namespace Levine.ChartWalshPrice.SignedPivot4_684

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 684 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 684 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_684
