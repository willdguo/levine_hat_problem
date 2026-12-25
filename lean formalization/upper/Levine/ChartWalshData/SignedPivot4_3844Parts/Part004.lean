import Levine.ChartWalshData.SignedPivot4_3844Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3844 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3844 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x71, 0x44], 6, ![
    ⟨extendPacket0 0x82, extendPacket0 0x462⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5541⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x70⟩,
    ⟨extendPacket0 0x54, extendPacket0 0x7d48⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x6204⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x21, extendPacket0 0x6600⟩], [
      ⟨0, 1, extendPacket0 0x6655⟩,
      ⟨0, 5, extendPacket0 0x4d0⟩,
      ⟨1, 2, extendPacket0 0x4252⟩,
      ⟨1, 5, extendPacket0 0x2208⟩,
      ⟨2, 5, extendPacket0 0x4252⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3844 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3844 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844


namespace Levine.ChartWalshPrice.SignedPivot4_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3844 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3844
