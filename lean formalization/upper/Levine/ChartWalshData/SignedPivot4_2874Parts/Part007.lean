import Levine.ChartWalshData.SignedPivot4_2874Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2874 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2874 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 2874 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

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

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x25, 0x59], 6, ![
    ⟨extendPacket2 0x82, extendPacket2 0x2242⟩,
    ⟨extendPacket2 0x31, extendPacket2 0x5521⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x4424⟩,
    ⟨extendPacket2 0x74, extendPacket2 0x7928⟩,
    ⟨extendPacket2 0x50, extendPacket2 0x130⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x3a80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x45, extendPacket2 0xa, extendPacket2 0x2409⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x18, extendPacket2 0x1818⟩,
      ⟨extendPacket2 0x26, extendPacket2 0x1d, extendPacket2 0x618⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x1f, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0xc8, extendPacket2 0x20, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x4a, extendPacket2 0x21, extendPacket2 0x10c2⟩], [
      ⟨0, 1, extendPacket2 0x14f3⟩,
      ⟨0, 2, extendPacket2 0x224a⟩,
      ⟨0, 3, extendPacket2 0x2ac2⟩,
      ⟨0, 4, extendPacket2 0x2277⟩,
      ⟨0, 5, extendPacket2 0x2ac2⟩,
      ⟨1, 2, extendPacket2 0x521⟩,
      ⟨1, 3, extendPacket2 0x24b2⟩,
      ⟨1, 4, extendPacket2 0x405⟩,
      ⟨2, 3, extendPacket2 0x24b2⟩,
      ⟨2, 4, extendPacket2 0x119⟩,
      ⟨3, 4, extendPacket2 0x388b⟩,
      ⟨3, 5, extendPacket2 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2, extendPacket2 0x5, extendPacket2 0x2424⟩,
      ⟨extendPacket2 0x61, extendPacket2 0x12, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0xd0, extendPacket2 0x14, extendPacket2 0x4114⟩,
      ⟨extendPacket2 0x15, extendPacket2 0x1a, extendPacket2 0x2121⟩], [
      ⟨0, 1, extendPacket2 0x2630⟩,
      ⟨0, 2, extendPacket2 0x3d⟩,
      ⟨0, 3, extendPacket2 0x2235⟩,
      ⟨1, 2, extendPacket2 0x4408⟩,
      ⟨1, 3, extendPacket2 0x1595⟩,
      ⟨1, 4, extendPacket2 0x10b4⟩,
      ⟨1, 5, extendPacket2 0x1236⟩,
      ⟨2, 3, extendPacket2 0x24b2⟩,
      ⟨2, 4, extendPacket2 0x51c⟩,
      ⟨3, 4, extendPacket2 0x3003⟩,
      ⟨3, 5, extendPacket2 0x1236⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xf, extendPacket2 0x2b, extendPacket2 0x1089⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x31, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x33, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0xf6, extendPacket2 0x9, extendPacket2 0x410a⟩], [
      ⟨0, 1, extendPacket2 0x282⟩,
      ⟨0, 3, extendPacket2 0x2802⟩,
      ⟨0, 4, extendPacket2 0x282⟩,
      ⟨0, 5, extendPacket2 0x2802⟩,
      ⟨1, 3, extendPacket2 0x5d2d⟩,
      ⟨1, 4, extendPacket2 0x55a5⟩,
      ⟨1, 5, extendPacket2 0x4396⟩,
      ⟨2, 3, extendPacket2 0x521⟩,
      ⟨2, 4, extendPacket2 0x521⟩,
      ⟨3, 5, extendPacket2 0x208a⟩,
      ⟨4, 5, extendPacket2 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x18, extendPacket2 0x34, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x29, extendPacket2 0x36, extendPacket2 0x285⟩,
      ⟨extendPacket2 0x33, extendPacket2 0x7, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x76, extendPacket2 0xd, extendPacket2 0x1806⟩], [
      ⟨0, 1, extendPacket2 0x3127⟩,
      ⟨0, 2, extendPacket2 0x3d⟩,
      ⟨0, 3, extendPacket2 0x2802⟩,
      ⟨0, 4, extendPacket2 0x2208⟩,
      ⟨0, 5, extendPacket2 0x2208⟩,
      ⟨1, 2, extendPacket2 0x124⟩,
      ⟨1, 3, extendPacket2 0x3406⟩,
      ⟨1, 4, extendPacket2 0x11ad⟩,
      ⟨1, 5, extendPacket2 0x11ad⟩,
      ⟨2, 3, extendPacket2 0x405⟩,
      ⟨2, 4, extendPacket2 0x124⟩,
      ⟨2, 5, extendPacket2 0x3d⟩,
      ⟨3, 4, extendPacket2 0x2802⟩,
      ⟨3, 5, extendPacket2 0x2802⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xd, extendPacket2 0x2e, extendPacket2 0x5028⟩,
      ⟨extendPacket2 0x74, extendPacket2 0x8, extendPacket2 0x5028⟩], [
      ⟨0, 1, extendPacket2 0x2208⟩,
      ⟨1, 2, extendPacket2 0x51a0⟩,
      ⟨1, 3, extendPacket2 0x208a⟩,
      ⟨1, 5, extendPacket2 0x5206⟩,
      ⟨2, 3, extendPacket2 0x119⟩,
      ⟨3, 5, extendPacket2 0x3d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874
