import Levine.ChartWalshData.SignedPivot4_1588Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1588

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

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x6, 0x18], 6, ![
    ⟨extendPacket2 0x39, extendPacket2 0x2a81⟩,
    ⟨extendPacket2 0x5e, extendPacket2 0x6b8a⟩,
    ⟨extendPacket2 0x18, extendPacket2 0x7f84⟩,
    ⟨extendPacket2 0x40, extendPacket2 0xa10⟩,
    ⟨extendPacket2 0x60, extendPacket2 0xa40⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x2720⟩], [
    ⟨16, [
      ⟨extendPacket2 0x67, extendPacket2 0x3, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0x18, extendPacket2 0x4, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x5, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0xa, extendPacket2 0x4092⟩,
      ⟨extendPacket2 0x27, extendPacket2 0xb, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x6, extendPacket2 0xe, extendPacket2 0x1e⟩], [
      ⟨0, 1, extendPacket2 0x41ad⟩,
      ⟨0, 2, extendPacket2 0x585⟩,
      ⟨0, 3, extendPacket2 0x87⟩,
      ⟨0, 5, extendPacket2 0x3d6⟩,
      ⟨1, 2, extendPacket2 0x42e⟩,
      ⟨1, 3, extendPacket2 0x412a⟩,
      ⟨1, 5, extendPacket2 0x6d4⟩,
      ⟨2, 3, extendPacket2 0x277⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x39, extendPacket2 0x1, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x26, extendPacket2 0x16, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0x17, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x19, extendPacket2 0x19, extendPacket2 0x2850⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x1d, extendPacket2 0x55⟩], [
      ⟨0, 1, extendPacket2 0x87⟩,
      ⟨0, 2, extendPacket2 0x6d4⟩,
      ⟨0, 3, extendPacket2 0x2a07⟩,
      ⟨0, 4, extendPacket2 0x2a80⟩,
      ⟨0, 5, extendPacket2 0x8d0⟩,
      ⟨1, 2, extendPacket2 0x424⟩,
      ⟨1, 4, extendPacket2 0x1a1⟩,
      ⟨1, 5, extendPacket2 0x6d4⟩,
      ⟨2, 3, extendPacket2 0x277⟩,
      ⟨2, 4, extendPacket2 0x2f0⟩,
      ⟨4, 5, extendPacket2 0xb06⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1588 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1588 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1588


namespace Levine.ChartWalshPrice.SignedPivot4_1588

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1588 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1588
