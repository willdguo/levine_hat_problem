import Levine.ChartWalshData.SignedPivot4_3838Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3838 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3838 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3838 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xa3], 7, ![
    ⟨extendPacket2 0x71, extendPacket2 0x5001⟩,
    ⟨extendPacket2 0x54, extendPacket2 0x7d48⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0xe0, extendPacket2 0x5d44⟩,
    ⟨extendPacket2 0x22, extendPacket2 0x6602⟩,
    ⟨extendPacket2 0xf0, extendPacket2 0x5d50⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x5860⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2a, extendPacket2 0x14, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0xa0, extendPacket2 0x40, extendPacket2 0x1860⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x66, extendPacket2 0x2d0⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x71, extendPacket2 0x330⟩], [
      ⟨0, 2, extendPacket2 0x31e⟩,
      ⟨0, 5, extendPacket2 0x7c⟩,
      ⟨0, 6, extendPacket2 0x7c⟩,
      ⟨1, 2, extendPacket2 0x15c3⟩,
      ⟨1, 4, extendPacket2 0x1f81⟩,
      ⟨1, 5, extendPacket2 0x2116⟩,
      ⟨1, 6, extendPacket2 0x10c1⟩,
      ⟨2, 4, extendPacket2 0x780⟩,
      ⟨2, 5, extendPacket2 0x20f6⟩,
      ⟨2, 6, extendPacket2 0x8c0⟩,
      ⟨4, 5, extendPacket2 0x7c⟩,
      ⟨4, 6, extendPacket2 0x7c⟩,
      ⟨5, 6, extendPacket2 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x2d00⟩,
      ⟨extendPacket2 0xf4, extendPacket2 0x42, extendPacket2 0x528⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x4a, extendPacket2 0x2828⟩], [
      ⟨1, 2, extendPacket2 0x2d34⟩,
      ⟨1, 3, extendPacket2 0x284a⟩,
      ⟨1, 6, extendPacket2 0x2cd4⟩,
      ⟨3, 6, extendPacket2 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x18, extendPacket2 0x2c, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x59, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x5d, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x5500⟩,
      ⟨0, 2, extendPacket2 0x10bd⟩,
      ⟨0, 4, extendPacket2 0x5280⟩,
      ⟨1, 2, extendPacket2 0x1121⟩,
      ⟨1, 4, extendPacket2 0x5500⟩,
      ⟨1, 5, extendPacket2 0x502⟩,
      ⟨1, 6, extendPacket2 0x502⟩,
      ⟨2, 4, extendPacket2 0x282⟩,
      ⟨2, 5, extendPacket2 0x282⟩,
      ⟨2, 6, extendPacket2 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf8, extendPacket2 0x24, extendPacket2 0x2d0⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x4e, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x62, extendPacket2 0x78⟩], [
      ⟨1, 2, extendPacket2 0xbde⟩,
      ⟨1, 3, extendPacket2 0x216a⟩,
      ⟨1, 5, extendPacket2 0x7c⟩,
      ⟨1, 6, extendPacket2 0x8c0⟩,
      ⟨2, 3, extendPacket2 0x23e8⟩,
      ⟨2, 5, extendPacket2 0x2fe⟩,
      ⟨2, 6, extendPacket2 0xba2⟩,
      ⟨3, 6, extendPacket2 0x1e0⟩,
      ⟨5, 6, extendPacket2 0x7c⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7, extendPacket2 0x13, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0xf, extendPacket2 0x17, extendPacket2 0x4b⟩], [
      ⟨0, 1, extendPacket2 0x5002⟩,
      ⟨0, 2, extendPacket2 0x123f⟩,
      ⟨0, 4, extendPacket2 0x5280⟩,
      ⟨1, 2, extendPacket2 0x145f⟩,
      ⟨1, 4, extendPacket2 0x5500⟩,
      ⟨2, 4, extendPacket2 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x17, extendPacket2 0x3b, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0x3f, extendPacket2 0x4b⟩], [
      ⟨0, 1, extendPacket2 0x5002⟩,
      ⟨0, 2, extendPacket2 0x123f⟩,
      ⟨0, 4, extendPacket2 0x5280⟩,
      ⟨1, 2, extendPacket2 0x145f⟩,
      ⟨1, 4, extendPacket2 0x5500⟩,
      ⟨2, 4, extendPacket2 0x502⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xb, extendPacket2 0x75, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x54, extendPacket2 0x2, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x53, extendPacket2 0x11, extendPacket2 0x3003⟩], [
      ⟨0, 1, extendPacket2 0x7834⟩,
      ⟨0, 2, extendPacket2 0x423d⟩,
      ⟨0, 4, extendPacket2 0x5280⟩,
      ⟨0, 5, extendPacket2 0x40c3⟩,
      ⟨0, 6, extendPacket2 0x40c3⟩,
      ⟨1, 2, extendPacket2 0x502⟩,
      ⟨1, 4, extendPacket2 0x2d34⟩,
      ⟨1, 5, extendPacket2 0x920⟩,
      ⟨2, 4, extendPacket2 0x502⟩,
      ⟨2, 5, extendPacket2 0x362⟩,
      ⟨2, 6, extendPacket2 0xa42⟩,
      ⟨4, 5, extendPacket2 0x282⟩,
      ⟨4, 6, extendPacket2 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x25, extendPacket2 0x3, extendPacket2 0x909⟩,
      ⟨extendPacket2 0xcd, extendPacket2 0xf, extendPacket2 0x909⟩], [
      ⟨0, 1, extendPacket2 0x1e0⟩,
      ⟨0, 2, extendPacket2 0x1121⟩,
      ⟨0, 3, extendPacket2 0x10c1⟩,
      ⟨1, 2, extendPacket2 0x187d⟩,
      ⟨1, 3, extendPacket2 0x388b⟩,
      ⟨2, 3, extendPacket2 0x216a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838
