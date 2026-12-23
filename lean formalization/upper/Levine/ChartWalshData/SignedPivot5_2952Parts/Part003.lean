import Levine.ChartWalshData.SignedPivot5_2952Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2952

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2952


namespace Levine.ChartWalshPrice.SignedPivot5_2952

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2952 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2952


namespace Levine.ChartWalshPrice.SignedPivot5_2952

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2952 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xdf], 8, ![
    ⟨extendPacket0 0x1f1, extendPacket0 0x2201⟩,
    ⟨extendPacket0 0xa2, extendPacket0 0x6402⟩,
    ⟨extendPacket0 0x134, extendPacket0 0xc08⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x7704⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x110⟩,
    ⟨extendPacket0 0x1e0, extendPacket0 0x7740⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x7420⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x980⟩], [
    ⟨16, [
      ⟨extendPacket0 0x67, extendPacket0 0x7, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x31, extendPacket0 0x9, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x56, extendPacket0 0xe, extendPacket0 0x1806⟩], [
      ⟨0, 1, extendPacket0 0x2067⟩,
      ⟨0, 2, extendPacket0 0xea3⟩,
      ⟨0, 3, extendPacket0 0x346d⟩,
      ⟨1, 2, extendPacket0 0x4c80⟩,
      ⟨1, 3, extendPacket0 0x75df⟩,
      ⟨1, 7, extendPacket0 0x95c⟩,
      ⟨2, 3, extendPacket0 0x1ec7⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2952


namespace Levine.ChartWalshPrice.SignedPivot5_2952

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2952 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2952 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2952
