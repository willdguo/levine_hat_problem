import Levine.ChartWalshData.SignedPivot4_2692Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2692

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2692


namespace Levine.ChartWalshPrice.SignedPivot4_2692

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2692 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2692


namespace Levine.ChartWalshPrice.SignedPivot4_2692

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2692 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x18], 7, ![
    ⟨extendPacket0 0x19, extendPacket0 0x2ac1⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0xfc, extendPacket0 0x1888⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x44⟩,
    ⟨extendPacket0 0xb8, extendPacket0 0x66d0⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x620⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1900⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa1, extendPacket0 0x11, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x22, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0x3b, extendPacket0 0x23, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x34, extendPacket0 0x4830⟩], [
      ⟨0, 1, extendPacket0 0x4b7f⟩,
      ⟨0, 2, extendPacket0 0x2bb2⟩,
      ⟨0, 4, extendPacket0 0x44bb⟩,
      ⟨0, 5, extendPacket0 0x2013⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 4, extendPacket0 0x465⟩,
      ⟨1, 5, extendPacket0 0x6230⟩,
      ⟨2, 4, extendPacket0 0x990⟩,
      ⟨2, 5, extendPacket0 0x231⟩,
      ⟨4, 5, extendPacket0 0x430⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x1, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x26, extendPacket0 0x16, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x3f, extendPacket0 0x17, extendPacket0 0x3480⟩], [
      ⟨0, 1, extendPacket0 0x6ba0⟩,
      ⟨0, 2, extendPacket0 0x3a76⟩,
      ⟨0, 4, extendPacket0 0x6600⟩,
      ⟨2, 4, extendPacket0 0x9c5⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x39, extendPacket0 0x9, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x1e, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x1f, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x42ef⟩,
      ⟨0, 2, extendPacket0 0x231⟩,
      ⟨0, 3, extendPacket0 0xcc⟩,
      ⟨0, 4, extendPacket0 0x4f4f⟩,
      ⟨1, 3, extendPacket0 0x55⟩,
      ⟨2, 3, extendPacket0 0x55⟩,
      ⟨2, 4, extendPacket0 0x9c5⟩,
      ⟨3, 4, extendPacket0 0xcc⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2692


namespace Levine.ChartWalshPrice.SignedPivot4_2692

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2692 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2692 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2692
