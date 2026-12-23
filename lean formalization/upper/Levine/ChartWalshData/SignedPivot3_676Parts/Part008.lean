import Levine.ChartWalshData.SignedPivot3_676Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x28], 6, ![
    ⟨extendPacket4 0x11, extendPacket4 0x5541⟩,
    ⟨extendPacket4 0x6a, extendPacket4 0x3c82⟩,
    ⟨extendPacket4 0x7c, extendPacket4 0x2288⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x2404⟩,
    ⟨extendPacket4 0x28, extendPacket4 0x7ee0⟩,
    ⟨extendPacket4 0x50, extendPacket4 0x2410⟩], [
    ⟨16, [
      ⟨extendPacket4 0x2a, extendPacket4 0xa, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x56, extendPacket4 0xe, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x42, extendPacket4 0x12, extendPacket4 0x4242⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x1c, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x1d, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x57, extendPacket4 0x27, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x740b⟩,
      ⟨0, 2, extendPacket4 0x5454⟩,
      ⟨0, 3, extendPacket4 0x705d⟩,
      ⟨0, 4, extendPacket4 0x1475⟩,
      ⟨0, 5, extendPacket4 0x61⟩,
      ⟨1, 2, extendPacket4 0xaa0⟩,
      ⟨1, 3, extendPacket4 0x1414⟩,
      ⟨1, 4, extendPacket4 0x282⟩,
      ⟨1, 5, extendPacket4 0xaa⟩,
      ⟨2, 3, extendPacket4 0x61f⟩,
      ⟨2, 4, extendPacket4 0x282⟩,
      ⟨2, 5, extendPacket4 0xaa⟩,
      ⟨3, 4, extendPacket4 0x456⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x11, extendPacket4 0x1, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x6, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x7, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x53, extendPacket4 0x13, extendPacket4 0x1221⟩,
      ⟨extendPacket4 0x54, extendPacket4 0x14, extendPacket4 0x5028⟩], [
      ⟨0, 1, extendPacket4 0x536⟩,
      ⟨0, 2, extendPacket4 0x4517⟩,
      ⟨0, 4, extendPacket4 0x4021⟩,
      ⟨1, 2, extendPacket4 0x228⟩,
      ⟨1, 4, extendPacket4 0x228⟩,
      ⟨2, 4, extendPacket4 0x228⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x51, extendPacket4 0x9, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x1a, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x1b, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x549f⟩,
      ⟨0, 3, extendPacket4 0x307c⟩,
      ⟨0, 4, extendPacket4 0x549f⟩,
      ⟨1, 3, extendPacket4 0x1414⟩,
      ⟨3, 4, extendPacket4 0x456⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 676 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 676 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 676 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676


namespace Levine.ChartWalshPrice.SignedPivot3_676

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_676
