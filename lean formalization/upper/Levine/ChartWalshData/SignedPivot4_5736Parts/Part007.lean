import Levine.ChartWalshData.SignedPivot4_5736Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5736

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

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x62], 7, ![
    ⟨extendPacket3 0xf1, extendPacket3 0x41⟩,
    ⟨extendPacket3 0x4, extendPacket3 0x7878⟩,
    ⟨extendPacket3 0xe8, extendPacket3 0x2a80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x14⟩,
    ⟨extendPacket3 0xa2, extendPacket3 0x2202⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x1400⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x4100⟩], [
    ⟨8, [
      ⟨extendPacket3 0x19, extendPacket3 0x5, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0x91, extendPacket3 0x21, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0x33, extendPacket3 0x31, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0xdb, extendPacket3 0x35, extendPacket3 0x483⟩], [
      ⟨0, 5, extendPacket3 0x49⟩,
      ⟨1, 2, extendPacket3 0x1441⟩,
      ⟨1, 5, extendPacket3 0x2802⟩,
      ⟨2, 4, extendPacket3 0x208a⟩,
      ⟨2, 5, extendPacket3 0x1c80⟩,
      ⟨4, 5, extendPacket3 0x1408⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x37, extendPacket3 0x33, extendPacket3 0x33⟩,
      ⟨extendPacket3 0xdf, extendPacket3 0x37, extendPacket3 0x33⟩], [
      ⟨0, 2, extendPacket3 0x49⟩,
      ⟨1, 2, extendPacket3 0x2275⟩,
      ⟨1, 4, extendPacket3 0x2a80⟩,
      ⟨2, 4, extendPacket3 0x2802⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 5736 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5736 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 5736 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5736
