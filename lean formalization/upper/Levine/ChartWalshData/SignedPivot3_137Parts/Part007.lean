import Levine.ChartWalshData.SignedPivot3_137Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x41], 6, ![
    ⟨extendPacket3 0x12, extendPacket3 0x6662⟩,
    ⟨extendPacket3 0x24, extendPacket3 0x7808⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x4⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x70⟩,
    ⟨extendPacket3 0x51, extendPacket3 0x4461⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2, extendPacket3 0x9, extendPacket3 0x66⟩,
      ⟨extendPacket3 0xa, extendPacket3 0xd, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x1b, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x1f, extendPacket3 0x1e⟩], [
      ⟨0, 1, extendPacket3 0x2a80⟩,
      ⟨0, 2, extendPacket3 0x2851⟩,
      ⟨1, 2, extendPacket3 0x2208⟩,
      ⟨2, 4, extendPacket3 0x33⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x13, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x17, extendPacket3 0x208a⟩], [
      ⟨0, 1, extendPacket3 0x2a80⟩,
      ⟨0, 2, extendPacket3 0x282⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 4, extendPacket3 0x2802⟩,
      ⟨2, 4, extendPacket3 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4, extendPacket3 0x12, extendPacket3 0x78⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x16, extendPacket3 0x78⟩], [
      ⟨0, 1, extendPacket3 0x2a80⟩,
      ⟨0, 2, extendPacket3 0x2851⟩,
      ⟨1, 2, extendPacket3 0x2208⟩,
      ⟨2, 4, extendPacket3 0x33⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x14, extendPacket3 0x1a, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x1e, extendPacket3 0x78⟩], [
      ⟨0, 1, extendPacket3 0x2a80⟩,
      ⟨0, 2, extendPacket3 0x2851⟩,
      ⟨1, 2, extendPacket3 0x2208⟩,
      ⟨2, 4, extendPacket3 0x33⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 137 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 137 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 137 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_137


namespace Levine.ChartWalshPrice.SignedPivot3_137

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

end Levine.ChartWalshPrice.SignedPivot3_137
