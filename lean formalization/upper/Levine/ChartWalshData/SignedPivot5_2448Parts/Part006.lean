import Levine.ChartWalshData.SignedPivot5_2448Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_2448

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

end Levine.ChartWalshPrice.SignedPivot5_2448


namespace Levine.ChartWalshPrice.SignedPivot5_2448

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x24, 0x138], 7, ![
    ⟨extendPacket1 0x111, extendPacket1 0x1141⟩,
    ⟨extendPacket1 0x1d2, extendPacket1 0x142⟩,
    ⟨extendPacket1 0x98, extendPacket1 0x5d84⟩,
    ⟨extendPacket1 0x164, extendPacket1 0x3d08⟩,
    ⟨extendPacket1 0x188, extendPacket1 0x1990⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x2200⟩,
    ⟨extendPacket1 0x1c8, extendPacket1 0x18a0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2e, extendPacket1 0xe, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x15, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x2f, extendPacket1 0x1b, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x11f⟩,
      ⟨0, 2, extendPacket1 0x508d⟩,
      ⟨0, 3, extendPacket1 0x3235⟩,
      ⟨0, 4, extendPacket1 0x1e8⟩,
      ⟨1, 2, extendPacket1 0x5126⟩,
      ⟨1, 4, extendPacket1 0x43⟩,
      ⟨2, 3, extendPacket1 0x63a7⟩,
      ⟨2, 4, extendPacket1 0x4004⟩,
      ⟨3, 4, extendPacket1 0x23a3⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2448


namespace Levine.ChartWalshPrice.SignedPivot5_2448

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2448 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2448 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2448


namespace Levine.ChartWalshPrice.SignedPivot5_2448

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2448 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2448
