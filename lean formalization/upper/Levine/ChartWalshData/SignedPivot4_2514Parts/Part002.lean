import Levine.ChartWalshData.SignedPivot4_2514Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2514


namespace Levine.ChartWalshPrice.SignedPivot4_2514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2514 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2514


namespace Levine.ChartWalshPrice.SignedPivot4_2514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2514 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf6, 0x18], 6, ![
    ⟨extendPacket0 0xf9, extendPacket0 0x2481⟩,
    ⟨extendPacket0 0x22, extendPacket0 0x6622⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0xe04⟩,
    ⟨extendPacket0 0x98, extendPacket0 0x7490⟩,
    ⟨extendPacket0 0x7c, extendPacket0 0x2a8⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0xb40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x22, extendPacket0 0x2, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x39, extendPacket0 0x5, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x7, extendPacket0 0x4c80⟩], [
      ⟨0, 1, extendPacket0 0x6098⟩,
      ⟨0, 2, extendPacket0 0x264a⟩,
      ⟨1, 2, extendPacket0 0x4a18⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x43, extendPacket0 0xb, extendPacket0 0x33⟩,
      ⟨extendPacket0 0x45, extendPacket0 0x15, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x1e, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x417⟩,
      ⟨0, 2, extendPacket0 0x249d⟩,
      ⟨0, 3, extendPacket0 0x99⟩,
      ⟨0, 4, extendPacket0 0x99⟩,
      ⟨1, 2, extendPacket0 0x242e⟩,
      ⟨1, 3, extendPacket0 0x264⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2d7⟩,
      ⟨3, 4, extendPacket0 0x99⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2514


namespace Levine.ChartWalshPrice.SignedPivot4_2514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2514 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2514
