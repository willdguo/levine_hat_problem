import Levine.ChartWalshData.SignedPivot4_1482Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1482 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1482 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1482 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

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

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x42, 0xf8], 6, ![
    ⟨extendPacket1 0x31, extendPacket1 0x5501⟩,
    ⟨extendPacket1 0xa4, extendPacket1 0x928⟩,
    ⟨extendPacket1 0x90, extendPacket1 0x7104⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x7150⟩,
    ⟨extendPacket1 0xf2, extendPacket1 0x1e22⟩,
    ⟨extendPacket1 0x88, extendPacket1 0xe80⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1, extendPacket1 0xd, extendPacket1 0x1414⟩,
      ⟨extendPacket1 0x29, extendPacket1 0x25, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x29, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x4b, extendPacket1 0x31, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x4f, extendPacket1 0x3b, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x15a3⟩,
      ⟨0, 2, extendPacket1 0x3003⟩,
      ⟨0, 3, extendPacket1 0x258a⟩,
      ⟨0, 4, extendPacket1 0x1120⟩,
      ⟨0, 5, extendPacket1 0x110a⟩,
      ⟨1, 2, extendPacket1 0x38a3⟩,
      ⟨1, 3, extendPacket1 0x1980⟩,
      ⟨1, 4, extendPacket1 0x483⟩,
      ⟨1, 5, extendPacket1 0x137⟩,
      ⟨2, 3, extendPacket1 0x2014⟩,
      ⟨2, 4, extendPacket1 0x25a0⟩,
      ⟨2, 5, extendPacket1 0x11d⟩,
      ⟨3, 4, extendPacket1 0x282⟩,
      ⟨3, 5, extendPacket1 0x39f⟩,
      ⟨4, 5, extendPacket1 0x4a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x31, extendPacket1 0x1, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x67, extendPacket1 0x13, extendPacket1 0x4209⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x23, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0x28, extendPacket1 0x28, extendPacket1 0x780⟩], [
      ⟨0, 1, extendPacket1 0x4122⟩,
      ⟨0, 2, extendPacket1 0x258a⟩,
      ⟨0, 3, extendPacket1 0x258a⟩,
      ⟨0, 4, extendPacket1 0x45a1⟩,
      ⟨0, 5, extendPacket1 0x1295⟩,
      ⟨1, 2, extendPacket1 0x1120⟩,
      ⟨1, 4, extendPacket1 0x11d⟩,
      ⟨1, 5, extendPacket1 0x39f⟩,
      ⟨2, 4, extendPacket1 0x4a9⟩,
      ⟨3, 5, extendPacket1 0x282⟩,
      ⟨4, 5, extendPacket1 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x5, extendPacket1 0x7, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x4, extendPacket1 0xa, extendPacket1 0x2828⟩], [
      ⟨0, 1, extendPacket1 0x19aa⟩,
      ⟨0, 2, extendPacket1 0x258a⟩,
      ⟨1, 2, extendPacket1 0x88a⟩,
      ⟨1, 3, extendPacket1 0x19aa⟩,
      ⟨2, 3, extendPacket1 0x2109⟩,
      ⟨2, 4, extendPacket1 0x4a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2c, extendPacket1 0x22, extendPacket1 0x780⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x24, extendPacket1 0x780⟩], [
      ⟨0, 1, extendPacket1 0x1494⟩,
      ⟨1, 2, extendPacket1 0x1120⟩,
      ⟨1, 5, extendPacket1 0x282⟩,
      ⟨2, 4, extendPacket1 0x4a9⟩,
      ⟨2, 5, extendPacket1 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482
