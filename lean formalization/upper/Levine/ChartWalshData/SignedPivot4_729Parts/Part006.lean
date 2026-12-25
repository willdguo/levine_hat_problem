import Levine.ChartWalshData.SignedPivot4_729Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_729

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

end Levine.ChartWalshPrice.SignedPivot4_729


namespace Levine.ChartWalshPrice.SignedPivot4_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x71, 0xfe], 6, ![
    ⟨extendPacket1 0xd2, extendPacket1 0x7342⟩,
    ⟨extendPacket1 0xe4, extendPacket1 0x6d08⟩,
    ⟨extendPacket1 0x91, extendPacket1 0x4141⟩,
    ⟨extendPacket1 0xb8, extendPacket1 0x6bc4⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x160⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x6b90⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6a, extendPacket1 0x9, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x29, extendPacket1 0xc, extendPacket1 0x285⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0xf, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0x23, extendPacket1 0x15, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x15, extendPacket1 0x16, extendPacket1 0x909⟩], [
      ⟨0, 1, extendPacket1 0x113d⟩,
      ⟨0, 2, extendPacket1 0x320a⟩,
      ⟨0, 3, extendPacket1 0xa9e⟩,
      ⟨0, 4, extendPacket1 0x216⟩,
      ⟨1, 2, extendPacket1 0x2802⟩,
      ⟨1, 3, extendPacket1 0x888⟩,
      ⟨1, 4, extendPacket1 0x81c⟩,
      ⟨2, 3, extendPacket1 0x216⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x43, extendPacket1 0x5, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0xa, extendPacket1 0x19, extendPacket1 0x10c2⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x24, extendPacket1 0x20c1⟩], [
      ⟨0, 1, extendPacket1 0x944⟩,
      ⟨0, 2, extendPacket1 0x1273⟩,
      ⟨0, 3, extendPacket1 0x19d2⟩,
      ⟨0, 4, extendPacket1 0x3352⟩,
      ⟨0, 5, extendPacket1 0x2121⟩,
      ⟨1, 4, extendPacket1 0x2146⟩,
      ⟨2, 3, extendPacket1 0x282⟩,
      ⟨2, 5, extendPacket1 0x67⟩,
      ⟨3, 4, extendPacket1 0x282⟩,
      ⟨3, 5, extendPacket1 0x1ab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_729


namespace Levine.ChartWalshPrice.SignedPivot4_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 729 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 729 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_729


namespace Levine.ChartWalshPrice.SignedPivot4_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 729 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_729
