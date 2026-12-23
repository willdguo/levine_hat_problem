import Levine.ChartWalshData.SignedPivot3_778Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x72], 6, ![
    ⟨extendPacket3 0x31, extendPacket3 0x5425⟩,
    ⟨extendPacket3 0x54, extendPacket3 0x2608⟩,
    ⟨extendPacket3 0x68, extendPacket3 0x2080⟩,
    ⟨extendPacket3 0x42, extendPacket3 0x3802⟩,
    ⟨extendPacket3 0x50, extendPacket3 0x5e70⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x5f00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x65, extendPacket3 0x3, extendPacket3 0x120c⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x7, extendPacket3 0x285⟩,
      ⟨extendPacket3 0x16, extendPacket3 0xa, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0xd, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x519⟩,
      ⟨0, 2, extendPacket3 0x51c⟩,
      ⟨0, 3, extendPacket3 0x1113⟩,
      ⟨1, 2, extendPacket3 0x2392⟩,
      ⟨1, 3, extendPacket3 0x208a⟩,
      ⟨2, 3, extendPacket3 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x61, extendPacket3 0x11, extendPacket3 0x55⟩,
      ⟨extendPacket3 0x6c, extendPacket3 0x16, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x23, extendPacket3 0x2d⟩], [
      ⟨0, 1, extendPacket3 0x123f⟩,
      ⟨0, 2, extendPacket3 0x528⟩,
      ⟨0, 4, extendPacket3 0x57d⟩,
      ⟨0, 5, extendPacket3 0x635⟩,
      ⟨1, 2, extendPacket3 0x519⟩,
      ⟨1, 3, extendPacket3 0x1801⟩,
      ⟨1, 4, extendPacket3 0x578⟩,
      ⟨1, 5, extendPacket3 0xc0b⟩,
      ⟨2, 4, extendPacket3 0x50⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x9, extendPacket3 0x15, extendPacket3 0x285⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x24, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x6d, extendPacket3 0x27, extendPacket3 0x505⟩], [
      ⟨0, 1, extendPacket3 0x25a7⟩,
      ⟨0, 2, extendPacket3 0x208a⟩,
      ⟨0, 4, extendPacket3 0x5⟩,
      ⟨0, 5, extendPacket3 0x31d⟩,
      ⟨1, 4, extendPacket3 0x23a3⟩,
      ⟨1, 5, extendPacket3 0x2392⟩,
      ⟨2, 4, extendPacket3 0x208a⟩,
      ⟨2, 5, extendPacket3 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4, extendPacket3 0x12, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x18, extendPacket3 0x6060⟩], [
      ⟨0, 1, extendPacket3 0x5002⟩,
      ⟨0, 3, extendPacket3 0x4408⟩,
      ⟨1, 3, extendPacket3 0x3480⟩,
      ⟨1, 4, extendPacket3 0x61⟩,
      ⟨3, 4, extendPacket3 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 778 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 778 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 778 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778
