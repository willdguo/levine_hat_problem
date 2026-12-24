import Levine.ChartWalshData.SignedPivot4_566Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_566

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 566 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_566


namespace Levine.ChartWalshPrice.SignedPivot4_566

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

end Levine.ChartWalshPrice.SignedPivot4_566


namespace Levine.ChartWalshPrice.SignedPivot4_566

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
    ⟨extendPacket1 0x31, extendPacket1 0x5501⟩,
    ⟨extendPacket1 0x24, extendPacket1 0x7828⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x4⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x110⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x140⟩,
    ⟨extendPacket1 0xb2, extendPacket1 0x6802⟩], [
    ⟨16, [
      ⟨extendPacket1 0x39, extendPacket1 0x5, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x71, extendPacket1 0x11, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x48, extendPacket1 0x14, extendPacket1 0x4c80⟩,
      ⟨extendPacket1 0x6c, extendPacket1 0x16, extendPacket1 0x618⟩,
      ⟨extendPacket1 0x45, extendPacket1 0x1b, extendPacket1 0x2409⟩], [
      ⟨0, 1, extendPacket1 0x95b⟩,
      ⟨0, 2, extendPacket1 0x43da⟩,
      ⟨0, 3, extendPacket1 0x481⟩,
      ⟨0, 4, extendPacket1 0x550⟩,
      ⟨1, 2, extendPacket1 0x220a⟩,
      ⟨1, 3, extendPacket1 0x208a⟩,
      ⟨1, 4, extendPacket1 0x29d1⟩,
      ⟨2, 4, extendPacket1 0x7d0⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x15, extendPacket1 0x3, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x7, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x19d2⟩,
      ⟨0, 2, extendPacket1 0x1d1⟩,
      ⟨1, 2, extendPacket1 0x88a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x5, extendPacket1 0xb, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x18, extendPacket1 0xc, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0xd, extendPacket1 0xf, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x19d2⟩,
      ⟨0, 2, extendPacket1 0x1d1⟩,
      ⟨1, 2, extendPacket1 0x88a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_566


namespace Levine.ChartWalshPrice.SignedPivot4_566

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 566 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 566 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_566
