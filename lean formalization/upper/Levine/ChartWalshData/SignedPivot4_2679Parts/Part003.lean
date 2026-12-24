import Levine.ChartWalshData.SignedPivot4_2679Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2679

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2679


namespace Levine.ChartWalshPrice.SignedPivot4_2679

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2679 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2679


namespace Levine.ChartWalshPrice.SignedPivot4_2679

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2679 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf2, 0x29], 6, ![
    ⟨extendPacket0 0x3c, extendPacket0 0x7a8⟩,
    ⟨extendPacket0 0xf1, extendPacket0 0x4901⟩,
    ⟨extendPacket0 0x2a, extendPacket0 0x19a2⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x610⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x79c0⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1c04⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2a, extendPacket0 0x4, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x5, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x1c, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0x1d, extendPacket0 0x208a⟩], [
      ⟨0, 3, extendPacket0 0x7af⟩,
      ⟨0, 4, extendPacket0 0x22b8⟩,
      ⟨0, 5, extendPacket0 0xe43⟩,
      ⟨1, 3, extendPacket0 0x90c⟩,
      ⟨3, 5, extendPacket0 0xe43⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3c, extendPacket0 0x1, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x38, extendPacket0 0x18, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x19, extendPacket0 0x2828⟩], [
      ⟨0, 3, extendPacket0 0x7af⟩,
      ⟨0, 4, extendPacket0 0x22b8⟩,
      ⟨0, 5, extendPacket0 0xe43⟩,
      ⟨1, 3, extendPacket0 0x90c⟩,
      ⟨3, 5, extendPacket0 0xe43⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2679


namespace Levine.ChartWalshPrice.SignedPivot4_2679

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2679 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2679 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2679
