import Levine.ChartWalshData.SignedPivot4_3742Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3742


namespace Levine.ChartWalshPrice.SignedPivot4_3742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3742 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3742


namespace Levine.ChartWalshPrice.SignedPivot4_3742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3742 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xd2], 7, ![
    ⟨extendPacket0 0x51, extendPacket0 0x5041⟩,
    ⟨extendPacket0 0x74, extendPacket0 0x7d08⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6302⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x5d44⟩,
    ⟨extendPacket0 0xb0, extendPacket0 0x5850⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x5d20⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x16, extendPacket0 0xa, extendPacket0 0x1e00⟩], [
      ⟨1, 2, extendPacket0 0x1d03⟩,
      ⟨1, 3, extendPacket0 0x1f81⟩,
      ⟨2, 3, extendPacket0 0x32c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x47, extendPacket0 0xb, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x4f, extendPacket0 0xf, extendPacket0 0x4b⟩], [
      ⟨0, 2, extendPacket0 0x55⟩,
      ⟨1, 2, extendPacket0 0x32c⟩,
      ⟨1, 3, extendPacket0 0x780⟩,
      ⟨2, 3, extendPacket0 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb1, extendPacket0 0x11, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x31, extendPacket0 0x505⟩], [
      ⟨0, 1, extendPacket0 0x1854⟩,
      ⟨0, 5, extendPacket0 0x1801⟩,
      ⟨1, 5, extendPacket0 0x1444⟩,
      ⟨4, 5, extendPacket0 0x1ae⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3742


namespace Levine.ChartWalshPrice.SignedPivot4_3742

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3742 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3742 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3742
