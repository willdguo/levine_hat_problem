import Levine.ChartWalshData.SignedPivot5_325Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 325 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_325


namespace Levine.ChartWalshPrice.SignedPivot5_325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 325 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x21, 0xe2, 0x1f4], 6, ![
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x110, extendPacket0 0x1904⟩,
    ⟨extendPacket0 0x1b1, extendPacket0 0x4f41⟩,
    ⟨extendPacket0 0x52, extendPacket0 0x6602⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x360⟩,
    ⟨extendPacket0 0x1c4, extendPacket0 0x6218⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x1, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x1b9, extendPacket0 0x5, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x171, extendPacket0 0x14, extendPacket0 0xc21⟩,
      ⟨extendPacket0 0x92, extendPacket0 0x18, extendPacket0 0x6060⟩], [
      ⟨0, 2, extendPacket0 0x2ced⟩,
      ⟨0, 3, extendPacket0 0x6001⟩,
      ⟨0, 4, extendPacket0 0x6c07⟩,
      ⟨2, 4, extendPacket0 0x61⟩,
      ⟨3, 4, extendPacket0 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x52, extendPacket0 0x8, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x5a, extendPacket0 0x9, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x33, extendPacket0 0x1e, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x3b, extendPacket0 0x1f, extendPacket0 0x4c80⟩], [
      ⟨0, 1, extendPacket0 0x7c83⟩,
      ⟨0, 2, extendPacket0 0x6eac⟩,
      ⟨0, 4, extendPacket0 0x7f8d⟩,
      ⟨1, 2, extendPacket0 0x138a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_325


namespace Levine.ChartWalshPrice.SignedPivot5_325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 325 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 325 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_325


namespace Levine.ChartWalshPrice.SignedPivot5_325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 325 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_325
