import Levine.ChartWalshData.SignedPivot5_2556Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2556

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2556 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2556


namespace Levine.ChartWalshPrice.SignedPivot5_2556

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2556 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x1d3, 0x16c], 7, ![
    ⟨extendPacket0 0x1b1, extendPacket0 0x3001⟩,
    ⟨extendPacket0 0xc4, extendPacket0 0x7e48⟩,
    ⟨extendPacket0 0xf2, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x1a0, extendPacket0 0x6550⟩,
    ⟨extendPacket0 0x130, extendPacket0 0x6044⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x660⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x1a80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x175, extendPacket0 0x3, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x9, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x27, extendPacket0 0xf, extendPacket0 0x4b00⟩], [
      ⟨0, 1, extendPacket0 0x6001⟩,
      ⟨0, 2, extendPacket0 0x7088⟩,
      ⟨0, 3, extendPacket0 0x1089⟩,
      ⟨1, 2, extendPacket0 0x7ad4⟩,
      ⟨1, 3, extendPacket0 0x1bc5⟩,
      ⟨2, 3, extendPacket0 0x16c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x81, extendPacket0 0x11, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x1d3, extendPacket0 0x1d, extendPacket0 0x5005⟩], [
      ⟨0, 1, extendPacket0 0x4062⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x1089⟩,
      ⟨0, 4, extendPacket0 0x30ea⟩,
      ⟨1, 2, extendPacket0 0x70f4⟩,
      ⟨1, 3, extendPacket0 0x4062⟩,
      ⟨1, 4, extendPacket0 0x34d2⟩,
      ⟨2, 4, extendPacket0 0x7c⟩,
      ⟨3, 4, extendPacket0 0x444⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2556


namespace Levine.ChartWalshPrice.SignedPivot5_2556

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2556 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2556 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2556


namespace Levine.ChartWalshPrice.SignedPivot5_2556

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2556 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2556
