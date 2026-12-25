import Levine.ChartWalshData.SignedPivot4_737Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_737

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 4 737 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 737 ledger0.rates packet8 = true)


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
def block8 : Section.Block 4 737 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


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
theorem paid8 : Section.Scores.paid block8 = true :=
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
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [0xab], 7, ![
    ⟨extendPacket9 0x31, extendPacket9 0x5501⟩,
    ⟨extendPacket9 0xa4, extendPacket9 0x6008⟩,
    ⟨extendPacket9 0x72, extendPacket9 0x6702⟩,
    ⟨extendPacket9 0x10, extendPacket9 0x4⟩,
    ⟨extendPacket9 0xc8, extendPacket9 0x6690⟩,
    ⟨extendPacket9 0x88, extendPacket9 0x67a0⟩,
    ⟨extendPacket9 0xe0, extendPacket9 0x1940⟩], [
    ⟨16, [
      ⟨extendPacket9 0x31, extendPacket9 0x1, extendPacket9 0x5500⟩,
      ⟨extendPacket9 0x2f, extendPacket9 0x17, extendPacket9 0x140a⟩,
      ⟨extendPacket9 0x1d, extendPacket9 0x23, extendPacket9 0x4209⟩,
      ⟨extendPacket9 0x3, extendPacket9 0x35, extendPacket9 0x303⟩], [
      ⟨0, 1, extendPacket9 0x1511⟩,
      ⟨0, 2, extendPacket9 0x5449⟩,
      ⟨0, 4, extendPacket9 0x5449⟩,
      ⟨1, 2, extendPacket9 0x436a⟩,
      ⟨1, 4, extendPacket9 0x408b⟩,
      ⟨1, 5, extendPacket9 0x408b⟩,
      ⟨2, 4, extendPacket9 0x3e1⟩,
      ⟨2, 5, extendPacket9 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x21, extendPacket9 0x9, extendPacket9 0x505⟩,
      ⟨extendPacket9 0xe, extendPacket9 0x1e, extendPacket9 0x186⟩,
      ⟨extendPacket9 0xd, extendPacket9 0x2b, extendPacket9 0x285⟩,
      ⟨extendPacket9 0x22, extendPacket9 0x3c, extendPacket9 0x606⟩], [
      ⟨0, 1, extendPacket9 0x163⟩,
      ⟨0, 2, extendPacket9 0x550⟩,
      ⟨0, 4, extendPacket9 0x762⟩,
      ⟨0, 5, extendPacket9 0x483⟩,
      ⟨1, 2, extendPacket9 0x232⟩,
      ⟨2, 5, extendPacket9 0x282⟩,
      ⟨4, 5, extendPacket9 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x6c, extendPacket9 0x12, extendPacket9 0x618⟩,
      ⟨extendPacket9 0x1e, extendPacket9 0x16, extendPacket9 0x198⟩,
      ⟨extendPacket9 0x2c, extendPacket9 0x22, extendPacket9 0x780⟩], [
      ⟨0, 1, extendPacket9 0x6162⟩,
      ⟨0, 2, extendPacket9 0x6350⟩,
      ⟨0, 4, extendPacket9 0x762⟩,
      ⟨0, 5, extendPacket9 0x550⟩,
      ⟨1, 2, extendPacket9 0x4158⟩,
      ⟨2, 4, extendPacket9 0xb0⟩,
      ⟨4, 5, extendPacket9 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x13, extendPacket9 0x3d, extendPacket9 0x303⟩,
      ⟨extendPacket9 0x7, extendPacket9 0x47, extendPacket9 0x303⟩], [
      ⟨0, 1, extendPacket9 0x163⟩,
      ⟨0, 2, extendPacket9 0x1310⟩,
      ⟨0, 3, extendPacket9 0x163⟩,
      ⟨0, 4, extendPacket9 0x3e1⟩,
      ⟨0, 5, extendPacket9 0x1d3⟩,
      ⟨0, 6, extendPacket9 0x433⟩,
      ⟨1, 2, extendPacket9 0x232⟩,
      ⟨2, 3, extendPacket9 0x232⟩,
      ⟨2, 4, extendPacket9 0x282⟩,
      ⟨2, 5, extendPacket9 0x282⟩,
      ⟨2, 6, extendPacket9 0x1723⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x26, extendPacket9 0x4e, extendPacket9 0xa0a⟩,
      ⟨extendPacket9 0x17, extendPacket9 0x4f, extendPacket9 0xa0a⟩], [
      ⟨0, 1, extendPacket9 0x203a⟩,
      ⟨0, 2, extendPacket9 0x332a⟩,
      ⟨0, 6, extendPacket9 0xd10⟩,
      ⟨2, 6, extendPacket9 0x1511⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x28, extendPacket9 0x50, extendPacket9 0x2a80⟩,
      ⟨extendPacket9 0x19, extendPacket9 0x51, extendPacket9 0x2a80⟩], [
      ⟨0, 2, extendPacket9 0x3118⟩,
      ⟨0, 4, extendPacket9 0x282⟩,
      ⟨0, 6, extendPacket9 0xd10⟩,
      ⟨2, 6, extendPacket9 0x1511⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x1a, extendPacket9 0x64, extendPacket9 0x8a2⟩,
      ⟨extendPacket9 0x2b, extendPacket9 0x65, extendPacket9 0x8a2⟩], [
      ⟨0, 2, extendPacket9 0x1122⟩,
      ⟨0, 5, extendPacket9 0xb0⟩,
      ⟨0, 6, extendPacket9 0xd10⟩,
      ⟨2, 6, extendPacket9 0x1511⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_737
