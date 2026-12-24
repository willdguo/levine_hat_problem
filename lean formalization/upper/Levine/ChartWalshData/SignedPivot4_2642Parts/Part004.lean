import Levine.ChartWalshData.SignedPivot4_2642Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2642 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2642


namespace Levine.ChartWalshPrice.SignedPivot4_2642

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

end Levine.ChartWalshPrice.SignedPivot4_2642


namespace Levine.ChartWalshPrice.SignedPivot4_2642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x82], 7, ![
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0x54, extendPacket1 0x7d48⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x44⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x50⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x560⟩,
    ⟨extendPacket1 0xe2, extendPacket1 0x4902⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x5, extendPacket1 0x20c1⟩,
      ⟨extendPacket1 0x39, extendPacket1 0xd, extendPacket1 0x285⟩,
      ⟨extendPacket1 0x29, extendPacket1 0x15, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x9, extendPacket1 0x1d, extendPacket1 0x55⟩], [
      ⟨0, 1, extendPacket1 0x2802⟩,
      ⟨0, 2, extendPacket1 0x280⟩,
      ⟨1, 4, extendPacket1 0x921⟩,
      ⟨2, 3, extendPacket1 0x280⟩,
      ⟨2, 4, extendPacket1 0x1ab⟩,
      ⟨3, 4, extendPacket1 0x7d⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x11, extendPacket1 0x1, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x31, extendPacket1 0x9, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x11, extendPacket1 0x1111⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x19, extendPacket1 0x55⟩], [
      ⟨0, 3, extendPacket1 0x502⟩,
      ⟨0, 4, extendPacket1 0x1122⟩,
      ⟨3, 4, extendPacket1 0x7d⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x34, extendPacket1 0x22, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x23, extendPacket1 0x2828⟩], [
      ⟨0, 1, extendPacket1 0x2088⟩,
      ⟨0, 2, extendPacket1 0x95c⟩,
      ⟨0, 5, extendPacket1 0x1122⟩,
      ⟨1, 5, extendPacket1 0x1803⟩,
      ⟨2, 5, extendPacket1 0x95c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2642


namespace Levine.ChartWalshPrice.SignedPivot4_2642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2642 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2642 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2642
