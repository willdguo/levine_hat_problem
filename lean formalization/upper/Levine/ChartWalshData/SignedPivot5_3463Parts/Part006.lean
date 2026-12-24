import Levine.ChartWalshData.SignedPivot5_3463Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_3463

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

end Levine.ChartWalshPrice.SignedPivot5_3463


namespace Levine.ChartWalshPrice.SignedPivot5_3463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0xf1, 0x112], 7, ![
    ⟨extendPacket1 0x194, extendPacket1 0x448⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x7a80⟩,
    ⟨extendPacket1 0x1d1, extendPacket1 0x2841⟩,
    ⟨extendPacket1 0x1a2, extendPacket1 0x1a06⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x460⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x500⟩,
    ⟨extendPacket1 0x130, extendPacket1 0x7850⟩], [
    ⟨16, [
      ⟨extendPacket1 0xc8, extendPacket1 0x2, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x45, extendPacket1 0x5, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0x171, extendPacket1 0x14, extendPacket1 0xc21⟩,
      ⟨extendPacket1 0x2d, extendPacket1 0x17, extendPacket1 0x5028⟩], [
      ⟨0, 1, extendPacket1 0x7879⟩,
      ⟨0, 2, extendPacket1 0x893⟩,
      ⟨0, 4, extendPacket1 0x528⟩,
      ⟨1, 2, extendPacket1 0x7800⟩,
      ⟨1, 4, extendPacket1 0x507b⟩,
      ⟨2, 4, extendPacket1 0x893⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x36, extendPacket1 0x9, extendPacket1 0x606⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x22, extendPacket1 0x780⟩,
      ⟨extendPacket1 0x3e, extendPacket1 0x2b, extendPacket1 0x186⟩], [
      ⟨0, 1, extendPacket1 0x7d3⟩,
      ⟨0, 5, extendPacket1 0x551⟩,
      ⟨1, 2, extendPacket1 0xa68⟩,
      ⟨1, 3, extendPacket1 0x2a86⟩,
      ⟨1, 5, extendPacket1 0xa11⟩,
      ⟨2, 3, extendPacket1 0x2a80⟩,
      ⟨2, 5, extendPacket1 0x8ea⟩,
      ⟨3, 5, extendPacket1 0x52e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3463


namespace Levine.ChartWalshPrice.SignedPivot5_3463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3463 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3463 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3463


namespace Levine.ChartWalshPrice.SignedPivot5_3463

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 3463 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3463
