import Levine.ChartWalshData.SignedPivot5_2867Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2867

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2867 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2867


namespace Levine.ChartWalshPrice.SignedPivot5_2867

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2867 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x152, 0x164, 0x28], 6, ![
    ⟨extendPacket0 0x139, extendPacket0 0x3aa1⟩,
    ⟨extendPacket0 0x6a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0x140, extendPacket0 0x1104⟩,
    ⟨extendPacket0 0x1b8, extendPacket0 0x6bb0⟩,
    ⟨extendPacket0 0x114, extendPacket0 0x6828⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x1540⟩], [
    ⟨16, [
      ⟨extendPacket0 0x13, extendPacket0 0x7, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x81, extendPacket0 0x9, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x1d2, extendPacket0 0xa, extendPacket0 0x2112⟩], [
      ⟨0, 1, extendPacket0 0x93⟩,
      ⟨0, 2, extendPacket0 0x2019⟩,
      ⟨0, 3, extendPacket0 0x3199⟩,
      ⟨1, 2, extendPacket0 0x1113⟩,
      ⟨1, 3, extendPacket0 0x93⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2867


namespace Levine.ChartWalshPrice.SignedPivot5_2867

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2867 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2867 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2867


namespace Levine.ChartWalshPrice.SignedPivot5_2867

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2867 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2867
