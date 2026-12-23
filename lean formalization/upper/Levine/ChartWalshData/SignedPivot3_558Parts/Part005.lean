import Levine.ChartWalshData.SignedPivot3_558Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x72, 0x74], 5, ![
    ⟨extendPacket1 0x51, extendPacket1 0x7761⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x16, extendPacket1 0x1e0a⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x150⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x2364⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x2, extendPacket1 0x780⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x1d, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x1f, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x8d7⟩,
      ⟨0, 2, extendPacket1 0xd94⟩,
      ⟨0, 3, extendPacket1 0x604⟩,
      ⟨0, 4, extendPacket1 0x312⟩,
      ⟨1, 2, extendPacket1 0x287⟩,
      ⟨1, 3, extendPacket1 0x1c0⟩,
      ⟨1, 4, extendPacket1 0x483⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x16, extendPacket1 0x4, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x31, extendPacket1 0x11, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x9, extendPacket1 0x1b, extendPacket1 0x285⟩,
      ⟨extendPacket1 0x47, extendPacket1 0x5, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x4f, extendPacket1 0x7, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x516⟩,
      ⟨0, 2, extendPacket1 0x5880⟩,
      ⟨0, 3, extendPacket1 0x25⟩,
      ⟨0, 4, extendPacket1 0x5310⟩,
      ⟨1, 2, extendPacket1 0x287⟩,
      ⟨1, 3, extendPacket1 0x287⟩,
      ⟨1, 4, extendPacket1 0x195⟩,
      ⟨3, 4, extendPacket1 0x25⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 558 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 558 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 558 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_558


namespace Levine.ChartWalshPrice.SignedPivot3_558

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

end Levine.ChartWalshPrice.SignedPivot3_558
