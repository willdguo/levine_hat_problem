import Levine.ChartWalshData.SignedPivot3_672Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x53, 0x55], 5, ![
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x16, extendPacket1 0x1e0a⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x160⟩,
    ⟨extendPacket1 0x50, extendPacket1 0x2254⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x2, extendPacket1 0x780⟩,
      ⟨extendPacket1 0x7, extendPacket1 0x5, extendPacket1 0x303⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x7, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x1a1⟩,
      ⟨0, 2, extendPacket1 0x7a4⟩,
      ⟨1, 2, extendPacket1 0x286⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x11, extendPacket1 0x1, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x3, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x28, extendPacket1 0xa, extendPacket1 0x5280⟩,
      ⟨extendPacket1 0x27, extendPacket1 0xd, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x2f, extendPacket1 0xf, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x54e4⟩,
      ⟨0, 2, extendPacket1 0x4684⟩,
      ⟨0, 3, extendPacket1 0x1400⟩,
      ⟨1, 2, extendPacket1 0x882⟩,
      ⟨1, 3, extendPacket1 0xa04⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 672 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 672 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 672 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672
