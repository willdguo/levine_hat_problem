import Levine.ChartWalshData.SignedPivot4_3176Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3176 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3176 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x12], 7, ![
    ⟨extendPacket0 0x41, extendPacket0 0x5051⟩,
    ⟨extendPacket0 0xa4, extendPacket0 0x4018⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x4780⟩,
    ⟨extendPacket0 0x32, extendPacket0 0x6612⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x60⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x504⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x3800⟩], [
    ⟨16, [
      ⟨extendPacket0 0x84, extendPacket0 0x12, extendPacket0 0x78⟩,
      ⟨extendPacket0 0xc, extendPacket0 0x16, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x2f, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x31, extendPacket0 0x505⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x37, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x5891⟩,
      ⟨0, 2, extendPacket0 0x438d⟩,
      ⟨0, 3, extendPacket0 0x2f8⟩,
      ⟨0, 4, extendPacket0 0x7a⟩,
      ⟨1, 2, extendPacket0 0x440d⟩,
      ⟨1, 3, extendPacket0 0x2819⟩,
      ⟨1, 4, extendPacket0 0x1b⟩,
      ⟨1, 5, extendPacket0 0x184⟩,
      ⟨1, 6, extendPacket0 0x3003⟩,
      ⟨2, 3, extendPacket0 0x49d⟩,
      ⟨2, 4, extendPacket0 0x4e7⟩,
      ⟨2, 5, extendPacket0 0x184⟩,
      ⟨4, 5, extendPacket0 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2c, extendPacket0 0x6, extendPacket0 0x198⟩,
      ⟨extendPacket0 0xba, extendPacket0 0xc, extendPacket0 0x2112⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x208a⟩], [
      ⟨1, 2, extendPacket0 0x306⟩,
      ⟨1, 3, extendPacket0 0x2a9b⟩,
      ⟨2, 3, extendPacket0 0x184⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x88, extendPacket0 0x4, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x21, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0x27, extendPacket0 0x285⟩], [
      ⟨0, 1, extendPacket0 0x1801⟩,
      ⟨0, 2, extendPacket0 0x79b⟩,
      ⟨0, 5, extendPacket0 0x4090⟩,
      ⟨1, 2, extendPacket0 0x184⟩,
      ⟨1, 3, extendPacket0 0x2a80⟩,
      ⟨1, 5, extendPacket0 0x184⟩,
      ⟨1, 6, extendPacket0 0x3003⟩,
      ⟨2, 3, extendPacket0 0x519⟩,
      ⟨2, 5, extendPacket0 0x438d⟩,
      ⟨3, 5, extendPacket0 0x519⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x12, extendPacket0 0x18, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x44, extendPacket0 0x6600⟩], [
      ⟨0, 2, extendPacket0 0x4212⟩,
      ⟨0, 3, extendPacket0 0x5a08⟩,
      ⟨0, 4, extendPacket0 0x4090⟩,
      ⟨0, 6, extendPacket0 0x4090⟩,
      ⟨2, 3, extendPacket0 0x2e1d⟩,
      ⟨2, 4, extendPacket0 0x604⟩,
      ⟨2, 6, extendPacket0 0x604⟩,
      ⟨3, 4, extendPacket0 0x2819⟩,
      ⟨3, 6, extendPacket0 0x3018⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3176 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3176 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176
