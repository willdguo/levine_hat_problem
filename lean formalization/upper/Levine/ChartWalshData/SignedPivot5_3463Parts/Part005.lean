import Levine.ChartWalshData.SignedPivot5_3463Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3463 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3463


namespace Levine.ChartWalshPrice.SignedPivot5_3463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3463 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xf1, 0x122, 0x58], 6, ![
    ⟨extendPacket0 0x54, extendPacket0 0x7948⟩,
    ⟨extendPacket0 0xd1, extendPacket0 0x5041⟩,
    ⟨extendPacket0 0xa2, extendPacket0 0x6206⟩,
    ⟨extendPacket0 0x1f0, extendPacket0 0x7d50⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x7a80⟩,
    ⟨extendPacket0 0x1a0, extendPacket0 0x7c60⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa2, extendPacket0 0x4, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x7, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0xc8, extendPacket0 0x10, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x3e, extendPacket0 0x15, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0x9a0⟩,
      ⟨0, 2, extendPacket0 0x4246⟩,
      ⟨0, 4, extendPacket0 0x9a0⟩,
      ⟨1, 2, extendPacket0 0x4240⟩,
      ⟨2, 4, extendPacket0 0x2a86⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3463


namespace Levine.ChartWalshPrice.SignedPivot5_3463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3463 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3463 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3463


namespace Levine.ChartWalshPrice.SignedPivot5_3463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3463 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3463
