import Levine.ChartWalshData.SignedPivot4_2471Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 2471 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2471 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 2471 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471


namespace Levine.ChartWalshPrice.SignedPivot4_2471

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xf3], 7, ![
    ⟨extendPacket3 0x11, extendPacket3 0x5541⟩,
    ⟨extendPacket3 0x34, extendPacket3 0x7828⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x5180⟩,
    ⟨extendPacket3 0xe2, extendPacket3 0x4822⟩,
    ⟨extendPacket3 0x30, extendPacket3 0x50⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x2d64⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x2e00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x11, extendPacket3 0x1, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x34, extendPacket3 0x2, extendPacket3 0x5028⟩,
      ⟨extendPacket3 0x25, extendPacket3 0x3, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0xc, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x3b, extendPacket3 0xd, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x4aab⟩,
      ⟨0, 2, extendPacket3 0x16d9⟩,
      ⟨0, 3, extendPacket3 0x62b⟩,
      ⟨1, 2, extendPacket3 0x1b02⟩,
      ⟨1, 3, extendPacket3 0xa20⟩,
      ⟨2, 5, extendPacket3 0x7b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x21, extendPacket3 0x11, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x13, extendPacket3 0xc21⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x1d, extendPacket3 0x4830⟩], [
      ⟨0, 1, extendPacket3 0x1727⟩,
      ⟨0, 2, extendPacket3 0x5002⟩,
      ⟨0, 3, extendPacket3 0x40f0⟩,
      ⟨1, 2, extendPacket3 0x1b02⟩,
      ⟨1, 3, extendPacket3 0xa20⟩,
      ⟨2, 4, extendPacket3 0x55⟩,
      ⟨2, 5, extendPacket3 0x7b⟩,
      ⟨3, 4, extendPacket3 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1e, extendPacket3 0xe, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0xf, extendPacket3 0xf, extendPacket3 0x208a⟩], [
      ⟨0, 1, extendPacket3 0x332e⟩,
      ⟨0, 2, extendPacket3 0x10dc⟩,
      ⟨0, 3, extendPacket3 0x2e⟩,
      ⟨1, 2, extendPacket3 0x1122⟩,
      ⟨2, 5, extendPacket3 0x7b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4, extendPacket3 0x12, extendPacket3 0x1860⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x1c, extendPacket3 0x1860⟩], [
      ⟨0, 1, extendPacket3 0x1d0⟩,
      ⟨0, 3, extendPacket3 0x10dc⟩,
      ⟨1, 2, extendPacket3 0x1b02⟩,
      ⟨1, 3, extendPacket3 0xa20⟩,
      ⟨2, 5, extendPacket3 0x7b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2e, extendPacket3 0x1e, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x3f, extendPacket3 0x1f, extendPacket3 0x208a⟩], [
      ⟨0, 1, extendPacket3 0x332e⟩,
      ⟨0, 2, extendPacket3 0x10dc⟩,
      ⟨0, 3, extendPacket3 0x2e⟩,
      ⟨1, 2, extendPacket3 0x1122⟩,
      ⟨2, 5, extendPacket3 0x7b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2471
