import Levine.ChartWalshData.SignedPivot3_778Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x32, 0x34], 5, ![
    ⟨extendPacket1 0x71, extendPacket1 0xa41⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x16, extendPacket1 0x1e0a⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x170⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x5e64⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x2, extendPacket1 0x780⟩,
      ⟨extendPacket1 0x6f, extendPacket1 0x7, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x1f, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x2d2⟩,
      ⟨0, 2, extendPacket1 0x654⟩,
      ⟨0, 3, extendPacket1 0x323⟩,
      ⟨0, 4, extendPacket1 0x2b3⟩,
      ⟨1, 2, extendPacket1 0x791⟩,
      ⟨1, 3, extendPacket1 0x4e7⟩,
      ⟨1, 4, extendPacket1 0x4b2⟩,
      ⟨2, 3, extendPacket1 0x2e6⟩,
      ⟨2, 4, extendPacket1 0x2b3⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x71, extendPacket1 0x1, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x4, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0x6, extendPacket1 0x410a⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x19, extendPacket1 0x550⟩,
      ⟨extendPacket1 0x49, extendPacket1 0xb, extendPacket1 0x4411⟩], [
      ⟨0, 1, extendPacket1 0x4203⟩,
      ⟨0, 2, extendPacket1 0xa00⟩,
      ⟨0, 3, extendPacket1 0x1c5⟩,
      ⟨0, 4, extendPacket1 0x2d2⟩,
      ⟨1, 2, extendPacket1 0x411e⟩,
      ⟨1, 3, extendPacket1 0x4114⟩,
      ⟨1, 4, extendPacket1 0x601⟩,
      ⟨3, 4, extendPacket1 0x190⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x67, extendPacket1 0x5, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0x9, extendPacket1 0x1b, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x6e, extendPacket1 0x1e, extendPacket1 0x606⟩,
      ⟨extendPacket1 0x26, extendPacket1 0xc, extendPacket1 0x618⟩], [
      ⟨0, 1, extendPacket1 0x55⟩,
      ⟨0, 2, extendPacket1 0x5f⟩,
      ⟨0, 3, extendPacket1 0x55⟩,
      ⟨0, 4, extendPacket1 0x55⟩,
      ⟨1, 2, extendPacket1 0x317⟩,
      ⟨1, 3, extendPacket1 0x34⟩,
      ⟨1, 4, extendPacket1 0x522⟩,
      ⟨2, 3, extendPacket1 0x19a⟩,
      ⟨2, 4, extendPacket1 0x287⟩,
      ⟨3, 4, extendPacket1 0x190⟩]⟩]⟩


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
theorem packet1_ok : packet1.valid 3 778 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 778 ledger0.rates packet1 = true)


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
def block1 : Section.Block 3 778 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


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
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778
