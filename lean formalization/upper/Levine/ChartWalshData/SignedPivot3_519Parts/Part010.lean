import Levine.ChartWalshData.SignedPivot3_519Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_519


namespace Levine.ChartWalshPrice.SignedPivot3_519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x43], 6, ![
    ⟨extendPacket6 0x51, extendPacket6 0x5121⟩,
    ⟨extendPacket6 0x34, extendPacket6 0x7928⟩,
    ⟨extendPacket6 0x8, extendPacket6 0x7f80⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x144⟩,
    ⟨extendPacket6 0x30, extendPacket6 0x150⟩,
    ⟨extendPacket6 0x62, extendPacket6 0x6342⟩], [
    ⟨16, [
      ⟨extendPacket6 0x8, extendPacket6 0x4, extendPacket6 0x780⟩,
      ⟨extendPacket6 0x3c, extendPacket6 0x6, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0xe, extendPacket6 0x528⟩], [
      ⟨0, 2, extendPacket6 0x334⟩,
      ⟨0, 3, extendPacket6 0x1e0⟩,
      ⟨0, 5, extendPacket6 0x2d4⟩,
      ⟨1, 2, extendPacket6 0x7b4⟩,
      ⟨1, 3, extendPacket6 0x888⟩,
      ⟨2, 3, extendPacket6 0xc08⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xc, extendPacket6 0x16, extendPacket6 0x780⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x1c, extendPacket6 0x780⟩], [
      ⟨0, 2, extendPacket6 0x334⟩,
      ⟨0, 3, extendPacket6 0x1e0⟩,
      ⟨0, 5, extendPacket6 0x2d4⟩,
      ⟨1, 2, extendPacket6 0x7b4⟩,
      ⟨1, 3, extendPacket6 0x8a1⟩,
      ⟨2, 3, extendPacket6 0xe8a⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x14, extendPacket6 0xa, extendPacket6 0x4848⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x23, extendPacket6 0x4848⟩], [
      ⟨0, 1, extendPacket6 0x888⟩,
      ⟨0, 3, extendPacket6 0x4142⟩,
      ⟨0, 5, extendPacket6 0x4114⟩,
      ⟨1, 3, extendPacket6 0x888⟩,
      ⟨1, 5, extendPacket6 0x888⟩,
      ⟨3, 5, extendPacket6 0x1c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xf, extendPacket6 0x27, extendPacket6 0x483⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0x2d, extendPacket6 0x483⟩], [
      ⟨0, 1, extendPacket6 0x917⟩,
      ⟨0, 2, extendPacket6 0xa0a⟩,
      ⟨0, 3, extendPacket6 0x1c9⟩,
      ⟨0, 5, extendPacket6 0x2d4⟩,
      ⟨1, 2, extendPacket6 0x480⟩,
      ⟨1, 3, extendPacket6 0x941⟩,
      ⟨1, 5, extendPacket6 0x56⟩,
      ⟨2, 3, extendPacket6 0xe8a⟩,
      ⟨3, 5, extendPacket6 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_519


namespace Levine.ChartWalshPrice.SignedPivot3_519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 519 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 519 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_519


namespace Levine.ChartWalshPrice.SignedPivot3_519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 519 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_519
