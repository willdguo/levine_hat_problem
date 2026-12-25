import Levine.ChartWalshData.SignedPivot5_3823Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3823

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3823 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3823


namespace Levine.ChartWalshPrice.SignedPivot5_3823

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3823 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x26, 0x3b], 7, ![
    ⟨extendPacket0 0x151, extendPacket0 0x41⟩,
    ⟨extendPacket0 0x1e2, extendPacket0 0x3822⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x5004⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7828⟩,
    ⟨extendPacket0 0x198, extendPacket0 0x2490⟩,
    ⟨extendPacket0 0x140, extendPacket0 0x5500⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x5e00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x34, extendPacket0 0x8, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x17a, extendPacket0 0x16, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x1f, extendPacket0 0x3480⟩], [
      ⟨0, 1, extendPacket0 0x3314⟩,
      ⟨0, 4, extendPacket0 0x780⟩,
      ⟨1, 2, extendPacket0 0x2a10⟩,
      ⟨1, 3, extendPacket0 0x1904⟩,
      ⟨1, 4, extendPacket0 0x2d00⟩,
      ⟨1, 5, extendPacket0 0x441c⟩,
      ⟨2, 3, extendPacket0 0x5002⟩,
      ⟨2, 4, extendPacket0 0x5002⟩,
      ⟨3, 4, extendPacket0 0x780⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3823


namespace Levine.ChartWalshPrice.SignedPivot5_3823

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3823 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3823 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3823


namespace Levine.ChartWalshPrice.SignedPivot5_3823

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3823 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3823
