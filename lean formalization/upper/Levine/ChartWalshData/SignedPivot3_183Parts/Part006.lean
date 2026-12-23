import Levine.ChartWalshData.SignedPivot3_183Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_183

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 183 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_183


namespace Levine.ChartWalshPrice.SignedPivot3_183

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

end Levine.ChartWalshPrice.SignedPivot3_183


namespace Levine.ChartWalshPrice.SignedPivot3_183

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x43], 6, ![
    ⟨extendPacket3 0x51, extendPacket3 0x4341⟩,
    ⟨extendPacket3 0x24, extendPacket3 0x7928⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x4⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x150⟩,
    ⟨extendPacket3 0x72, extendPacket3 0x7122⟩], [
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x12, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x16, extendPacket3 0x618⟩], [
      ⟨0, 1, extendPacket3 0x2d0⟩,
      ⟨0, 4, extendPacket3 0x420a⟩,
      ⟨1, 2, extendPacket3 0x1d19⟩,
      ⟨1, 4, extendPacket3 0x5943⟩,
      ⟨2, 4, extendPacket3 0x51b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18, extendPacket3 0xc, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x1a, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x1e, extendPacket3 0x618⟩], [
      ⟨0, 1, extendPacket3 0x2d0⟩,
      ⟨0, 4, extendPacket3 0x420a⟩,
      ⟨1, 2, extendPacket3 0x1d19⟩,
      ⟨1, 4, extendPacket3 0x5943⟩,
      ⟨2, 4, extendPacket3 0x51b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf, extendPacket3 0x27, extendPacket3 0x483⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x35, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x281⟩,
      ⟨0, 4, extendPacket3 0x408b⟩,
      ⟨1, 2, extendPacket3 0x7b0⟩,
      ⟨1, 4, extendPacket3 0x40a1⟩,
      ⟨1, 5, extendPacket3 0x913⟩,
      ⟨2, 4, extendPacket3 0x480⟩,
      ⟨2, 5, extendPacket3 0x939⟩,
      ⟨4, 5, extendPacket3 0x2a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_183


namespace Levine.ChartWalshPrice.SignedPivot3_183

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 183 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 183 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_183
