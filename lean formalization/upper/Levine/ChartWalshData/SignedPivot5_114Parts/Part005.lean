import Levine.ChartWalshData.SignedPivot5_114Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_114

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 114 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_114


namespace Levine.ChartWalshPrice.SignedPivot5_114

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 114 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x21, 0x196, 0x158], 6, ![
    ⟨extendPacket0 0x52, extendPacket0 0x6622⟩,
    ⟨extendPacket0 0x110, extendPacket0 0x6a24⟩,
    ⟨extendPacket0 0xf1, extendPacket0 0x5421⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x6b40⟩,
    ⟨extendPacket0 0x144, extendPacket0 0x1218⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x1480⟩], [
    ⟨16, [
      ⟨extendPacket0 0x82, extendPacket0 0xb, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x13, extendPacket0 0x606⟩], [
      ⟨0, 1, extendPacket0 0xce0⟩,
      ⟨0, 2, extendPacket0 0x12e0⟩,
      ⟨0, 3, extendPacket0 0xeae⟩,
      ⟨0, 4, extendPacket0 0x1663⟩,
      ⟨1, 2, extendPacket0 0x6ea⟩,
      ⟨1, 3, extendPacket0 0x27⟩,
      ⟨1, 4, extendPacket0 0x27⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_114


namespace Levine.ChartWalshPrice.SignedPivot5_114

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 114 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 114 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_114


namespace Levine.ChartWalshPrice.SignedPivot5_114

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 114 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_114
