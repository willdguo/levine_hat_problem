import Levine.ChartWalshData.SignedPivot3_563Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_563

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

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x17, 0x78], 5, ![
    ⟨extendPacket3 0x19, extendPacket3 0x2ac1⟩,
    ⟨extendPacket3 0x7a, extendPacket3 0x3ad2⟩,
    ⟨extendPacket3 0x28, extendPacket3 0x7ec4⟩,
    ⟨extendPacket3 0x54, extendPacket3 0x5a08⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x2320⟩], [
    ⟨16, [
      ⟨extendPacket3 0x19, extendPacket3 0x1, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x6, extendPacket3 0xe, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0xf, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x13, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x2a80⟩,
      ⟨0, 2, extendPacket3 0xea3⟩,
      ⟨0, 3, extendPacket3 0x38a1⟩,
      ⟨0, 4, extendPacket3 0x2a07⟩,
      ⟨1, 2, extendPacket3 0x5002⟩,
      ⟨1, 3, extendPacket3 0x5002⟩,
      ⟨1, 4, extendPacket3 0x100e⟩,
      ⟨3, 4, extendPacket3 0x2a07⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x1c, extendPacket3 0x1c, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x1d, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x7a, extendPacket3 0x2, extendPacket3 0x2a80⟩], [
      ⟨0, 1, extendPacket3 0x2a80⟩,
      ⟨0, 2, extendPacket3 0x2a80⟩,
      ⟨0, 3, extendPacket3 0x888⟩,
      ⟨0, 4, extendPacket3 0x20a0⟩,
      ⟨3, 4, extendPacket3 0x2a07⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x31, extendPacket3 0x5, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x28, extendPacket3 0x4, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x4b, extendPacket3 0x7, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x1089⟩,
      ⟨0, 2, extendPacket3 0x5002⟩,
      ⟨0, 3, extendPacket3 0x1266⟩,
      ⟨1, 2, extendPacket3 0x400c⟩,
      ⟨1, 3, extendPacket3 0x4264⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 563 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 563 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 563 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563
