import Levine.ChartWalshData.SignedPivot5_3036Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3036


namespace Levine.ChartWalshPrice.SignedPivot5_3036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3036 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3036


namespace Levine.ChartWalshPrice.SignedPivot5_3036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3036 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xee], 8, ![
    ⟨extendPacket0 0x71, extendPacket0 0x5401⟩,
    ⟨extendPacket0 0x122, extendPacket0 0x4402⟩,
    ⟨extendPacket0 0x134, extendPacket0 0x5a08⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x2504⟩,
    ⟨extendPacket0 0x1d0, extendPacket0 0x2510⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x140⟩,
    ⟨extendPacket0 0x100, extendPacket0 0x2220⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x5b80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x67, extendPacket0 0x7, extendPacket0 0xa0a⟩], [
      ⟨0, 1, extendPacket0 0x5002⟩,
      ⟨0, 2, extendPacket0 0x4ebc⟩,
      ⟨1, 2, extendPacket0 0x5415⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3036


namespace Levine.ChartWalshPrice.SignedPivot5_3036

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3036 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3036 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3036
