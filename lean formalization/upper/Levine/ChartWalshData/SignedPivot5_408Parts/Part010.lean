import Levine.ChartWalshData.SignedPivot5_408Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_408

namespace Levine.ChartWalshPrice.SignedPivot5_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x113, 0x54], 7, ![
    ⟨extendPacket1 0xf1, extendPacket1 0x5001⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x52, extendPacket1 0x6602⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x10⟩,
    ⟨extendPacket1 0x64, extendPacket1 0x7808⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x520⟩,
    ⟨extendPacket1 0x150, extendPacket1 0x1144⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x2, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x36, extendPacket1 0x14, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x3e, extendPacket1 0x16, extendPacket1 0x208a⟩], [
      ⟨1, 2, extendPacket1 0x282⟩,
      ⟨1, 4, extendPacket1 0x888⟩,
      ⟨2, 4, extendPacket1 0x2a80⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x28, extendPacket1 0xa, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x1c, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0x1e, extendPacket1 0x208a⟩], [
      ⟨1, 2, extendPacket1 0x282⟩,
      ⟨1, 4, extendPacket1 0x888⟩,
      ⟨2, 4, extendPacket1 0x2a80⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_408

namespace Levine.ChartWalshPrice.SignedPivot5_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 408 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 408 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_408
