import Levine.ChartWalshData.SignedPivot4_493Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 493 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 493 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 493 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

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

end Levine.ChartWalshPrice.SignedPivot4_493


namespace Levine.ChartWalshPrice.SignedPivot4_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x15], 7, ![
    ⟨extendPacket3 0x56, extendPacket3 0x1d0a⟩,
    ⟨extendPacket3 0xd1, extendPacket3 0x5301⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0xb4, extendPacket3 0x7d0c⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x310⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x320⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x540⟩], [
    ⟨16, [
      ⟨extendPacket3 0xe2, extendPacket3 0x9, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x25, extendPacket3 0x1a, extendPacket3 0x210c⟩,
      ⟨extendPacket3 0xfc, extendPacket3 0x1c, extendPacket3 0x198⟩,
      ⟨extendPacket3 0x2d, extendPacket3 0x1e, extendPacket3 0x408c⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x2a, extendPacket3 0x2d⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x3b, extendPacket3 0x33⟩], [
      ⟨0, 1, extendPacket3 0x43c3⟩,
      ⟨0, 2, extendPacket3 0x348⟩,
      ⟨0, 3, extendPacket3 0x2084⟩,
      ⟨0, 4, extendPacket3 0x117e⟩,
      ⟨0, 5, extendPacket3 0x1f7⟩,
      ⟨1, 2, extendPacket3 0x61f6⟩,
      ⟨1, 3, extendPacket3 0xe⟩,
      ⟨1, 4, extendPacket3 0x51f5⟩,
      ⟨2, 3, extendPacket3 0xe⟩,
      ⟨2, 4, extendPacket3 0x2173⟩,
      ⟨3, 5, extendPacket3 0xe⟩,
      ⟨4, 5, extendPacket3 0x1f7⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3b, extendPacket3 0xf, extendPacket3 0x4c80⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x11, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x15, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0x28, extendPacket3 0x34, extendPacket3 0x780⟩], [
      ⟨0, 1, extendPacket3 0xbc0⟩,
      ⟨0, 2, extendPacket3 0x886⟩,
      ⟨0, 3, extendPacket3 0xc40⟩,
      ⟨0, 4, extendPacket3 0x1801⟩,
      ⟨1, 2, extendPacket3 0x780⟩,
      ⟨1, 3, extendPacket3 0x4172⟩,
      ⟨1, 4, extendPacket3 0x5002⟩,
      ⟨1, 5, extendPacket3 0x346⟩,
      ⟨2, 3, extendPacket3 0x1f9⟩,
      ⟨2, 4, extendPacket3 0x4c6⟩,
      ⟨2, 5, extendPacket3 0x4c6⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x36, extendPacket3 0x21, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x34, extendPacket3 0x48, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0x3c, extendPacket3 0x4c, extendPacket3 0x348⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x52, extendPacket3 0x5500⟩], [
      ⟨0, 1, extendPacket3 0x15b8⟩,
      ⟨0, 2, extendPacket3 0x348⟩,
      ⟨0, 3, extendPacket3 0x971⟩,
      ⟨0, 4, extendPacket3 0x780⟩,
      ⟨0, 5, extendPacket3 0x1f81⟩,
      ⟨0, 6, extendPacket3 0x1d30⟩,
      ⟨1, 2, extendPacket3 0x346⟩,
      ⟨1, 3, extendPacket3 0x423a⟩,
      ⟨1, 4, extendPacket3 0x5002⟩,
      ⟨1, 5, extendPacket3 0x346⟩,
      ⟨2, 6, extendPacket3 0x346⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3e, extendPacket3 0x25, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x2e, extendPacket3 0x4209⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x43, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x408b⟩,
      ⟨0, 2, extendPacket3 0x346⟩,
      ⟨0, 3, extendPacket3 0x1f9⟩,
      ⟨0, 5, extendPacket3 0x1087⟩,
      ⟨0, 6, extendPacket3 0x1087⟩,
      ⟨1, 2, extendPacket3 0x677⟩,
      ⟨1, 3, extendPacket3 0x43c3⟩,
      ⟨1, 5, extendPacket3 0x13c1⟩,
      ⟨1, 6, extendPacket3 0x1707⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x19, extendPacket3 0x56, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x59, extendPacket3 0x2244⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x5d, extendPacket3 0x8c4⟩], [
      ⟨0, 1, extendPacket3 0xf08⟩,
      ⟨0, 2, extendPacket3 0x2084⟩,
      ⟨0, 3, extendPacket3 0x971⟩,
      ⟨1, 2, extendPacket3 0x23c2⟩,
      ⟨1, 3, extendPacket3 0x348⟩,
      ⟨1, 6, extendPacket3 0x780⟩,
      ⟨2, 3, extendPacket3 0x2084⟩,
      ⟨2, 6, extendPacket3 0x346⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x3300⟩,
      ⟨extendPacket3 0x33, extendPacket3 0xb, extendPacket3 0x3300⟩], [
      ⟨0, 1, extendPacket3 0x15b8⟩,
      ⟨0, 2, extendPacket3 0x3345⟩,
      ⟨0, 3, extendPacket3 0x1170⟩,
      ⟨1, 2, extendPacket3 0x2704⟩,
      ⟨1, 3, extendPacket3 0x348⟩,
      ⟨2, 3, extendPacket3 0x2173⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1b, extendPacket3 0x3f, extendPacket3 0x483⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x47, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x4c8⟩,
      ⟨0, 2, extendPacket3 0x217d⟩,
      ⟨0, 3, extendPacket3 0x2442⟩,
      ⟨0, 4, extendPacket3 0x1087⟩,
      ⟨0, 5, extendPacket3 0x1087⟩,
      ⟨0, 6, extendPacket3 0x15b6⟩,
      ⟨1, 3, extendPacket3 0x1f9⟩,
      ⟨1, 4, extendPacket3 0x1087⟩,
      ⟨1, 5, extendPacket3 0x1087⟩,
      ⟨1, 6, extendPacket3 0x1707⟩,
      ⟨2, 3, extendPacket3 0x1f9⟩,
      ⟨2, 4, extendPacket3 0x4c6⟩,
      ⟨2, 5, extendPacket3 0x4c6⟩,
      ⟨2, 6, extendPacket3 0x2b1⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2, extendPacket3 0x69, extendPacket3 0x66⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x6d, extendPacket3 0x66⟩], [
      ⟨0, 1, extendPacket3 0x780⟩,
      ⟨0, 2, extendPacket3 0xe⟩,
      ⟨0, 5, extendPacket3 0x780⟩,
      ⟨1, 6, extendPacket3 0x780⟩,
      ⟨2, 3, extendPacket3 0xe⟩,
      ⟨2, 5, extendPacket3 0x531⟩,
      ⟨2, 6, extendPacket3 0x346⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_493
