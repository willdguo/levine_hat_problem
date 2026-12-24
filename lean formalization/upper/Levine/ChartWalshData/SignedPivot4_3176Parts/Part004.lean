import Levine.ChartWalshData.SignedPivot4_3176Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3176 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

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

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x54], 7, ![
    ⟨extendPacket1 0xe5, extendPacket1 0x1049⟩,
    ⟨extendPacket1 0x96, extendPacket1 0x260a⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x4780⟩,
    ⟨extendPacket1 0xb4, extendPacket1 0x400c⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x60⟩,
    ⟨extendPacket1 0x50, extendPacket1 0x510⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x3800⟩], [
    ⟨16, [
      ⟨extendPacket1 0x88, extendPacket1 0x4, extendPacket1 0x780⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0x6, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x22, extendPacket1 0xa, extendPacket1 0x6600⟩], [
      ⟨1, 2, extendPacket1 0x2f8d⟩,
      ⟨1, 3, extendPacket1 0x2c90⟩,
      ⟨2, 3, extendPacket1 0x4209⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2, extendPacket1 0x1a, extendPacket1 0x66⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x29, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x3, extendPacket1 0x33, extendPacket1 0x33⟩], [
      ⟨0, 1, extendPacket1 0x2e3⟩,
      ⟨0, 2, extendPacket1 0x4206⟩,
      ⟨0, 3, extendPacket1 0x40e5⟩,
      ⟨0, 4, extendPacket1 0x61⟩,
      ⟨1, 2, extendPacket1 0x4114⟩,
      ⟨1, 3, extendPacket1 0x4206⟩,
      ⟨1, 4, extendPacket1 0x28d⟩,
      ⟨1, 5, extendPacket1 0x19f⟩,
      ⟨2, 3, extendPacket1 0x312⟩,
      ⟨2, 4, extendPacket1 0x312⟩,
      ⟨3, 4, extendPacket1 0x6e⟩,
      ⟨3, 5, extendPacket1 0x19f⟩,
      ⟨4, 5, extendPacket1 0x1f1⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1f, extendPacket1 0x2f, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x35, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x1801⟩,
      ⟨0, 3, extendPacket1 0x1801⟩,
      ⟨0, 4, extendPacket1 0x1801⟩,
      ⟨1, 2, extendPacket1 0x4084⟩,
      ⟨1, 3, extendPacket1 0x4209⟩,
      ⟨1, 4, extendPacket1 0x28d⟩,
      ⟨2, 3, extendPacket1 0x282⟩,
      ⟨2, 4, extendPacket1 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176


namespace Levine.ChartWalshPrice.SignedPivot4_3176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3176 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3176 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3176
