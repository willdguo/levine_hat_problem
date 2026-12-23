import Levine.ChartWalshData.SignedPivot4_4342Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4342 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4342 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4342 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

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

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x4f], 7, ![
    ⟨extendPacket3 0xd1, extendPacket3 0x3101⟩,
    ⟨extendPacket3 0x42, extendPacket3 0x6222⟩,
    ⟨extendPacket3 0x54, extendPacket3 0x7c28⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x6004⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x140⟩,
    ⟨extendPacket3 0x90, extendPacket3 0x6010⟩,
    ⟨extendPacket3 0xe8, extendPacket3 0x1a80⟩], [
    ⟨16, [
      ⟨extendPacket3 0x16, extendPacket3 0x6, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x5, extendPacket3 0xd, extendPacket3 0x528⟩,
      ⟨extendPacket3 0x41, extendPacket3 0x21, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x23, extendPacket3 0x33⟩], [
      ⟨0, 1, extendPacket3 0x602b⟩,
      ⟨0, 2, extendPacket3 0x15ea⟩,
      ⟨0, 3, extendPacket3 0x11c8⟩,
      ⟨0, 5, extendPacket3 0x6140⟩,
      ⟨1, 2, extendPacket3 0x14ab⟩,
      ⟨1, 5, extendPacket3 0x201f⟩,
      ⟨2, 3, extendPacket3 0x14ab⟩,
      ⟨2, 5, extendPacket3 0x10a3⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x25, extendPacket3 0x1d, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x2e, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x47, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x6283⟩,
      ⟨0, 2, extendPacket3 0x408⟩,
      ⟨0, 3, extendPacket3 0x6001⟩,
      ⟨0, 4, extendPacket3 0x201f⟩,
      ⟨0, 6, extendPacket3 0x120b⟩,
      ⟨1, 2, extendPacket3 0x408⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨1, 5, extendPacket3 0x2a⟩,
      ⟨1, 6, extendPacket3 0x201f⟩,
      ⟨2, 3, extendPacket3 0x10a3⟩,
      ⟨2, 4, extendPacket3 0x408⟩,
      ⟨2, 5, extendPacket3 0x14ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x42, extendPacket3 0x2, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x13, extendPacket3 0xb, extendPacket3 0x2222⟩], [
      ⟨0, 1, extendPacket3 0x42b6⟩,
      ⟨0, 3, extendPacket3 0x7088⟩,
      ⟨1, 3, extendPacket3 0x282⟩,
      ⟨2, 3, extendPacket3 0x10a3⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342
