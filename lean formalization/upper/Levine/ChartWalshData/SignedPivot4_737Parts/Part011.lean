import Levine.ChartWalshData.SignedPivot4_737Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 737 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 737 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 737 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737


namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0xe2], 7, ![
    ⟨extendPacket6 0xd1, extendPacket6 0x4c41⟩,
    ⟨extendPacket6 0xa4, extendPacket6 0x6008⟩,
    ⟨extendPacket6 0x8, extendPacket6 0x7f80⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x4⟩,
    ⟨extendPacket6 0x92, extendPacket6 0x7e42⟩,
    ⟨extendPacket6 0x60, extendPacket6 0x160⟩,
    ⟨extendPacket6 0xc0, extendPacket6 0x1910⟩], [
    ⟨16, [
      ⟨extendPacket6 0x8, extendPacket6 0x4, extendPacket6 0x3300⟩,
      ⟨extendPacket6 0x43, extendPacket6 0x11, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x26, extendPacket6 0x1a, extendPacket6 0xa0a⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x23, extendPacket6 0x909⟩], [
      ⟨0, 1, extendPacket6 0x408b⟩,
      ⟨0, 2, extendPacket6 0x7140⟩,
      ⟨0, 3, extendPacket6 0x4cf8⟩,
      ⟨0, 4, extendPacket6 0x893⟩,
      ⟨0, 5, extendPacket6 0x4c9b⟩,
      ⟨1, 2, extendPacket6 0x6333⟩,
      ⟨1, 3, extendPacket6 0x408b⟩,
      ⟨1, 4, extendPacket6 0x208a⟩,
      ⟨1, 5, extendPacket6 0x408b⟩,
      ⟨2, 3, extendPacket6 0x601⟩,
      ⟨2, 4, extendPacket6 0x1210⟩,
      ⟨2, 5, extendPacket6 0x550⟩,
      ⟨3, 4, extendPacket6 0x63⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2e, extendPacket6 0x1e, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x2b, extendPacket6 0x2121⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x2f, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x23, extendPacket6 0x31, extendPacket6 0x303⟩], [
      ⟨0, 1, extendPacket6 0x408b⟩,
      ⟨0, 2, extendPacket6 0x61d2⟩,
      ⟨0, 3, extendPacket6 0x63⟩,
      ⟨0, 4, extendPacket6 0x63⟩,
      ⟨0, 5, extendPacket6 0x550⟩,
      ⟨1, 2, extendPacket6 0x6333⟩,
      ⟨1, 4, extendPacket6 0x208a⟩,
      ⟨1, 5, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0x332⟩,
      ⟨2, 4, extendPacket6 0x282⟩,
      ⟨2, 5, extendPacket6 0x4e0⟩,
      ⟨3, 4, extendPacket6 0x63⟩,
      ⟨4, 5, extendPacket6 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2b, extendPacket6 0x35, extendPacket6 0x483⟩,
      ⟨extendPacket6 0x11, extendPacket6 0x41, extendPacket6 0x550⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x45, extendPacket6 0x2d0⟩,
      ⟨extendPacket6 0x27, extendPacket6 0x53, extendPacket6 0x303⟩], [
      ⟨0, 1, extendPacket6 0x63⟩,
      ⟨0, 2, extendPacket6 0xc73⟩,
      ⟨0, 4, extendPacket6 0x4e0⟩,
      ⟨0, 5, extendPacket6 0x1d3⟩,
      ⟨0, 6, extendPacket6 0xdc3⟩,
      ⟨1, 2, extendPacket6 0x332⟩,
      ⟨1, 4, extendPacket6 0x63⟩,
      ⟨2, 4, extendPacket6 0x282⟩,
      ⟨2, 5, extendPacket6 0x483⟩,
      ⟨2, 6, extendPacket6 0x893⟩,
      ⟨4, 5, extendPacket6 0x1d3⟩,
      ⟨4, 6, extendPacket6 0x63⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1, extendPacket6 0x49, extendPacket6 0x1441⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x4d, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0x2f, extendPacket6 0x57, extendPacket6 0x3480⟩], [
      ⟨0, 1, extendPacket6 0x6482⟩,
      ⟨0, 2, extendPacket6 0x2409⟩,
      ⟨0, 3, extendPacket6 0x4408⟩,
      ⟨0, 4, extendPacket6 0x4408⟩,
      ⟨1, 2, extendPacket6 0x1092⟩,
      ⟨1, 3, extendPacket6 0x6001⟩,
      ⟨1, 4, extendPacket6 0x6001⟩,
      ⟨2, 3, extendPacket6 0x1092⟩,
      ⟨2, 4, extendPacket6 0x10f1⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x18, extendPacket6 0xc, extendPacket6 0x5280⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x27, extendPacket6 0x5280⟩], [
      ⟨0, 1, extendPacket6 0x6482⟩,
      ⟨0, 2, extendPacket6 0x329a⟩,
      ⟨0, 3, extendPacket6 0x4408⟩,
      ⟨0, 5, extendPacket6 0x4408⟩,
      ⟨1, 2, extendPacket6 0x1693⟩,
      ⟨2, 3, extendPacket6 0x1693⟩,
      ⟨2, 5, extendPacket6 0x1693⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0xa0, extendPacket6 0x60, extendPacket6 0x1860⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x6a, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0x22, extendPacket6 0x78, extendPacket6 0x4224⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0x7c, extendPacket6 0x10a4⟩,
      ⟨extendPacket6 0xc1, extendPacket6 0x9, extendPacket6 0x4444⟩,
      ⟨extendPacket6 0x65, extendPacket6 0xb, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0xc9, extendPacket6 0xd, extendPacket6 0x285⟩], [
      ⟨0, 1, extendPacket6 0x2cf9⟩,
      ⟨0, 2, extendPacket6 0x7b1⟩,
      ⟨0, 3, extendPacket6 0xc10⟩,
      ⟨0, 4, extendPacket6 0x4408⟩,
      ⟨0, 5, extendPacket6 0x4158⟩,
      ⟨0, 6, extendPacket6 0x40e8⟩,
      ⟨1, 5, extendPacket6 0x20e9⟩,
      ⟨1, 6, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0x1411⟩,
      ⟨2, 4, extendPacket6 0x16f0⟩,
      ⟨2, 5, extendPacket6 0x2e1⟩,
      ⟨2, 6, extendPacket6 0x282⟩,
      ⟨3, 5, extendPacket6 0x63⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x4, extendPacket6 0x62, extendPacket6 0x6018⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0x6e, extendPacket6 0x618⟩,
      ⟨extendPacket6 0x75, extendPacket6 0x3, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x7d, extendPacket6 0x7, extendPacket6 0x4209⟩], [
      ⟨0, 2, extendPacket6 0x6f23⟩,
      ⟨0, 3, extendPacket6 0x4408⟩,
      ⟨0, 6, extendPacket6 0xda0⟩,
      ⟨1, 3, extendPacket6 0x408b⟩,
      ⟨1, 5, extendPacket6 0x6001⟩,
      ⟨1, 6, extendPacket6 0x6001⟩,
      ⟨2, 3, extendPacket6 0x332⟩,
      ⟨2, 5, extendPacket6 0x601⟩,
      ⟨2, 6, extendPacket6 0xa11⟩,
      ⟨3, 6, extendPacket6 0x1b0⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x6c, extendPacket6 0x46, extendPacket6 0x618⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x66, extendPacket6 0x198⟩,
      ⟨extendPacket6 0xac, extendPacket6 0x6, extendPacket6 0x780⟩], [
      ⟨0, 5, extendPacket6 0x4408⟩,
      ⟨0, 6, extendPacket6 0x4e0⟩,
      ⟨1, 5, extendPacket6 0x408b⟩,
      ⟨2, 5, extendPacket6 0x483⟩,
      ⟨2, 6, extendPacket6 0x282⟩,
      ⟨5, 6, extendPacket6 0x1d3⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737
