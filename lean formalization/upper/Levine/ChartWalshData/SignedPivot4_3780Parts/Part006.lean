import Levine.ChartWalshData.SignedPivot4_3780Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3780 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3780 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 3780 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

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

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x22], 7, ![
    ⟨extendPacket3 0x91, extendPacket3 0x441⟩,
    ⟨extendPacket3 0xd4, extendPacket3 0x2c68⟩,
    ⟨extendPacket3 0x88, extendPacket3 0x2e80⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x5404⟩,
    ⟨extendPacket3 0x22, extendPacket3 0x6602⟩,
    ⟨extendPacket3 0xd0, extendPacket3 0x5410⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x5100⟩], [
    ⟨16, [
      ⟨extendPacket3 0x45, extendPacket3 0x3, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x5, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0x14, extendPacket3 0xa, extendPacket3 0x1860⟩,
      ⟨extendPacket3 0xd, extendPacket3 0xf, extendPacket3 0x1089⟩], [
      ⟨0, 1, extendPacket3 0x61⟩,
      ⟨0, 2, extendPacket3 0xc5e⟩,
      ⟨0, 3, extendPacket3 0x158b⟩,
      ⟨1, 2, extendPacket3 0x208a⟩,
      ⟨1, 3, extendPacket3 0x8e9⟩,
      ⟨2, 3, extendPacket3 0x158b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5c, extendPacket3 0x6, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x22, extendPacket3 0x1860⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x27, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x2d, extendPacket3 0xa41⟩], [
      ⟨0, 1, extendPacket3 0x49⟩,
      ⟨0, 2, extendPacket3 0xedc⟩,
      ⟨0, 3, extendPacket3 0x158b⟩,
      ⟨1, 2, extendPacket3 0xa22⟩,
      ⟨1, 3, extendPacket3 0x8c1⟩,
      ⟨1, 5, extendPacket3 0x28⟩,
      ⟨2, 3, extendPacket3 0x1709⟩,
      ⟨2, 5, extendPacket3 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x51, extendPacket3 0x9, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x41, extendPacket3 0x21, extendPacket3 0x5050⟩,
      ⟨extendPacket3 0x81, extendPacket3 0x29, extendPacket3 0x55⟩], [
      ⟨0, 3, extendPacket3 0x15c2⟩,
      ⟨0, 5, extendPacket3 0x158b⟩,
      ⟨3, 5, extendPacket3 0x549d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780
