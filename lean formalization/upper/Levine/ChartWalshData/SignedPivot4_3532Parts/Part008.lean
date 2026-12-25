import Levine.ChartWalshData.SignedPivot4_3532Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3532 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 3532 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x91], 7, ![
    ⟨extendPacket3 0x22, extendPacket3 0x6602⟩,
    ⟨extendPacket3 0xf4, extendPacket3 0x7f28⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x71, extendPacket3 0x5401⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x124⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x140⟩,
    ⟨extendPacket3 0x90, extendPacket3 0x610⟩], [
    ⟨16, [
      ⟨extendPacket3 0x22, extendPacket3 0x1, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x68, extendPacket3 0x24, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x28, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x2c, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x31, extendPacket3 0x66⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x35, extendPacket3 0x66⟩], [
      ⟨0, 1, extendPacket3 0x1744⟩,
      ⟨0, 2, extendPacket3 0x6556⟩,
      ⟨0, 3, extendPacket3 0x3498⟩,
      ⟨0, 5, extendPacket3 0x6600⟩,
      ⟨1, 2, extendPacket3 0x1213⟩,
      ⟨1, 3, extendPacket3 0x1412⟩,
      ⟨2, 3, extendPacket3 0x49b⟩,
      ⟨2, 4, extendPacket3 0x2c⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x2d00⟩,
      ⟨extendPacket3 0x53, extendPacket3 0x9, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x62, extendPacket3 0x11, extendPacket3 0x606⟩,
      ⟨extendPacket3 0x96, extendPacket3 0x13, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x19, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x1d56⟩,
      ⟨0, 2, extendPacket3 0x2411⟩,
      ⟨0, 3, extendPacket3 0x3498⟩,
      ⟨0, 4, extendPacket3 0x29a⟩,
      ⟨1, 2, extendPacket3 0x944⟩,
      ⟨1, 3, extendPacket3 0x1744⟩,
      ⟨1, 4, extendPacket3 0x1b57⟩,
      ⟨3, 4, extendPacket3 0x49b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2a, extendPacket3 0x5, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x6a, extendPacket3 0x15, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x4a, extendPacket3 0x25, extendPacket3 0x10c2⟩,
      ⟨extendPacket3 0x9c, extendPacket3 0x26, extendPacket3 0x1e0⟩], [
      ⟨0, 1, extendPacket3 0x1e0⟩,
      ⟨0, 2, extendPacket3 0x1cc⟩,
      ⟨0, 4, extendPacket3 0x29a⟩,
      ⟨0, 5, extendPacket3 0x356⟩,
      ⟨1, 2, extendPacket3 0x1e0⟩,
      ⟨1, 4, extendPacket3 0xbf2⟩,
      ⟨1, 5, extendPacket3 0x13f3⟩,
      ⟨2, 4, extendPacket3 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6c, extendPacket3 0x46, extendPacket3 0x618⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x4e, extendPacket3 0x4209⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x57, extendPacket3 0x4092⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x7f, extendPacket3 0x483⟩], [
      ⟨0, 3, extendPacket3 0x408b⟩,
      ⟨0, 4, extendPacket3 0x4211⟩,
      ⟨0, 5, extendPacket3 0x29a⟩,
      ⟨0, 6, extendPacket3 0x2411⟩,
      ⟨1, 3, extendPacket3 0x1cc⟩,
      ⟨1, 6, extendPacket3 0x3003⟩,
      ⟨2, 3, extendPacket3 0x1cc⟩,
      ⟨2, 5, extendPacket3 0x29a⟩,
      ⟨3, 4, extendPacket3 0x49b⟩,
      ⟨3, 5, extendPacket3 0x49b⟩,
      ⟨3, 6, extendPacket3 0x1688⟩,
      ⟨4, 6, extendPacket3 0x29a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1b, extendPacket3 0x1d, extendPacket3 0xc21⟩,
      ⟨extendPacket3 0x64, extendPacket3 0x42, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x4a, extendPacket3 0x2409⟩], [
      ⟨0, 1, extendPacket3 0x8a4⟩,
      ⟨0, 3, extendPacket3 0x2411⟩,
      ⟨1, 2, extendPacket3 0x944⟩,
      ⟨1, 3, extendPacket3 0xf69⟩,
      ⟨1, 4, extendPacket3 0xbf2⟩,
      ⟨1, 6, extendPacket3 0x8a4⟩,
      ⟨2, 3, extendPacket3 0x557⟩,
      ⟨2, 4, extendPacket3 0x37a⟩,
      ⟨3, 4, extendPacket3 0x49b⟩,
      ⟨3, 6, extendPacket3 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6, extendPacket3 0x53, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x62, extendPacket3 0x1818⟩], [
      ⟨0, 1, extendPacket3 0x888⟩,
      ⟨0, 3, extendPacket3 0x1688⟩,
      ⟨0, 6, extendPacket3 0x2411⟩,
      ⟨1, 4, extendPacket3 0x1a9b⟩,
      ⟨1, 5, extendPacket3 0x1a9b⟩,
      ⟨1, 6, extendPacket3 0x3003⟩,
      ⟨3, 6, extendPacket3 0x1688⟩,
      ⟨4, 6, extendPacket3 0x29a⟩,
      ⟨5, 6, extendPacket3 0x29a⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xc, extendPacket3 0x66, extendPacket3 0x618⟩,
      ⟨extendPacket3 0x66, extendPacket3 0x73, extendPacket3 0x1e1e⟩,
      ⟨extendPacket3 0x6e, extendPacket3 0x77, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0xf4, extendPacket3 0x2, extendPacket3 0x7800⟩], [
      ⟨0, 1, extendPacket3 0x19cd⟩,
      ⟨0, 2, extendPacket3 0x6556⟩,
      ⟨0, 4, extendPacket3 0x6600⟩,
      ⟨0, 5, extendPacket3 0x6001⟩,
      ⟨0, 6, extendPacket3 0x4211⟩,
      ⟨1, 2, extendPacket3 0x2c⟩,
      ⟨1, 4, extendPacket3 0x1a9b⟩,
      ⟨1, 5, extendPacket3 0x1801⟩,
      ⟨1, 6, extendPacket3 0x3947⟩,
      ⟨2, 4, extendPacket3 0x2c⟩,
      ⟨2, 6, extendPacket3 0x356⟩,
      ⟨4, 6, extendPacket3 0x29a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532
