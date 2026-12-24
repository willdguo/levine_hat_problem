import Levine.ChartWalshData.SignedPivot4_4721Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4721


namespace Levine.ChartWalshPrice.SignedPivot4_4721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4721 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4721


namespace Levine.ChartWalshPrice.SignedPivot4_4721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4721 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf6, 0x78], 6, ![
    ⟨extendPacket0 0x31, extendPacket0 0x5401⟩,
    ⟨extendPacket0 0x82, extendPacket0 0x2262⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x1744⟩,
    ⟨extendPacket0 0xb4, extendPacket0 0x3d28⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x1610⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x2d80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x7, extendPacket0 0xb, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x15, extendPacket0 0x55⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x1e, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x4db⟩,
      ⟨0, 2, extendPacket0 0x557⟩,
      ⟨0, 3, extendPacket0 0x49d⟩,
      ⟨0, 4, extendPacket0 0x49d⟩,
      ⟨0, 5, extendPacket0 0x150c⟩,
      ⟨1, 2, extendPacket0 0x6e7⟩,
      ⟨1, 3, extendPacket0 0x250⟩,
      ⟨1, 4, extendPacket0 0x27a⟩,
      ⟨2, 3, extendPacket0 0xc3f⟩,
      ⟨2, 4, extendPacket0 0x68b⟩,
      ⟨2, 5, extendPacket0 0x1c08⟩,
      ⟨3, 4, extendPacket0 0x23c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc8, extendPacket0 0x20, extendPacket0 0x2d00⟩,
      ⟨extendPacket0 0xf9, extendPacket0 0x21, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x27, extendPacket0 0x4c80⟩], [
      ⟨0, 1, extendPacket0 0x643c⟩,
      ⟨0, 2, extendPacket0 0x4510⟩,
      ⟨0, 3, extendPacket0 0x8a2⟩,
      ⟨1, 3, extendPacket0 0x904⟩,
      ⟨1, 5, extendPacket0 0x18c⟩,
      ⟨2, 5, extendPacket0 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4721


namespace Levine.ChartWalshPrice.SignedPivot4_4721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4721 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4721 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4721
