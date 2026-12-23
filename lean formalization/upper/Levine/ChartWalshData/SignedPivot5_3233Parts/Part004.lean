import Levine.ChartWalshData.SignedPivot5_3233Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3233 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3233


namespace Levine.ChartWalshPrice.SignedPivot5_3233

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

end Levine.ChartWalshPrice.SignedPivot5_3233


namespace Levine.ChartWalshPrice.SignedPivot5_3233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x1f], 8, ![
    ⟨extendPacket1 0x171, extendPacket1 0x2401⟩,
    ⟨extendPacket1 0x6a, extendPacket1 0x1882⟩,
    ⟨extendPacket1 0x1b4, extendPacket1 0xe08⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x604⟩,
    ⟨extendPacket1 0x158, extendPacket1 0xe90⟩,
    ⟨extendPacket1 0x180, extendPacket1 0x7620⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x640⟩,
    ⟨extendPacket1 0x1c0, extendPacket1 0x7700⟩], [
    ⟨16, [
      ⟨extendPacket1 0x45, extendPacket1 0xd, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0x2f, extendPacket1 0xf, extendPacket1 0x3480⟩,
      ⟨extendPacket1 0x29, extendPacket1 0x11, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x86, extendPacket1 0x16, extendPacket1 0x1818⟩], [
      ⟨0, 1, extendPacket1 0x3d64⟩,
      ⟨0, 2, extendPacket1 0x57d⟩,
      ⟨0, 3, extendPacket1 0x2121⟩,
      ⟨0, 4, extendPacket1 0x57d⟩,
      ⟨1, 2, extendPacket1 0x888⟩,
      ⟨1, 3, extendPacket1 0x888⟩,
      ⟨1, 4, extendPacket1 0x11b0⟩,
      ⟨2, 3, extendPacket1 0x81a⟩,
      ⟨2, 4, extendPacket1 0x57d⟩,
      ⟨3, 5, extendPacket1 0x3003⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3233


namespace Levine.ChartWalshPrice.SignedPivot5_3233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3233 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3233 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3233
