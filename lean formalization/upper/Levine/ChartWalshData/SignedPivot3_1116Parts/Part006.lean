import Levine.ChartWalshData.SignedPivot3_1116Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x62], 6, ![
    ⟨extendPacket3 0x61, extendPacket3 0x5041⟩,
    ⟨extendPacket3 0x74, extendPacket3 0x7d58⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x514⟩,
    ⟨extendPacket3 0x52, extendPacket3 0x6202⟩,
    ⟨extendPacket3 0x70, extendPacket3 0x520⟩], [
    ⟨16, [
      ⟨extendPacket3 0x15, extendPacket3 0x3, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x7f80⟩,
      ⟨extendPacket3 0x7c, extendPacket3 0x6, extendPacket3 0x2d0⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x9, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x14, extendPacket3 0xa, extendPacket3 0x4848⟩], [
      ⟨0, 1, extendPacket3 0x651d⟩,
      ⟨0, 2, extendPacket3 0x5002⟩,
      ⟨0, 3, extendPacket3 0x504b⟩,
      ⟨1, 2, extendPacket3 0x2fd5⟩,
      ⟨1, 3, extendPacket3 0x938⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x75, extendPacket3 0xb, extendPacket3 0x2805⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x25, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x26, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x2b, extendPacket3 0x2d⟩], [
      ⟨0, 1, extendPacket3 0x1ac⟩,
      ⟨0, 2, extendPacket3 0x282⟩,
      ⟨0, 5, extendPacket3 0x1e5⟩,
      ⟨1, 2, extendPacket3 0x2a9c⟩,
      ⟨1, 3, extendPacket3 0x208a⟩,
      ⟨1, 5, extendPacket3 0x20c3⟩,
      ⟨2, 3, extendPacket3 0x938⟩,
      ⟨2, 5, extendPacket3 0x924⟩,
      ⟨3, 5, extendPacket3 0x1ac⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1d, extendPacket3 0x7, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x9, extendPacket3 0xd, extendPacket3 0x891⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x22, extendPacket3 0x1818⟩], [
      ⟨0, 1, extendPacket3 0x181d⟩,
      ⟨0, 3, extendPacket3 0x49⟩,
      ⟨0, 5, extendPacket3 0x10c0⟩,
      ⟨1, 2, extendPacket3 0x19ad⟩,
      ⟨1, 3, extendPacket3 0x971⟩,
      ⟨1, 5, extendPacket3 0x8dd⟩,
      ⟨2, 3, extendPacket3 0x1b0⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x11, extendPacket3 0x21, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x18, extendPacket3 0x2c, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x2f, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x74, extendPacket3 0x2, extendPacket3 0x4848⟩], [
      ⟨0, 1, extendPacket3 0x504b⟩,
      ⟨0, 2, extendPacket3 0x1e5⟩,
      ⟨0, 3, extendPacket3 0x49⟩,
      ⟨0, 5, extendPacket3 0x40c2⟩,
      ⟨1, 2, extendPacket3 0x8dd⟩,
      ⟨1, 3, extendPacket3 0x49⟩,
      ⟨1, 5, extendPacket3 0x888⟩,
      ⟨2, 3, extendPacket3 0x938⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x69, extendPacket3 0x5, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x7d, extendPacket3 0xf, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x33, extendPacket3 0x11, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x26, extendPacket3 0x12, extendPacket3 0xa0a⟩], [
      ⟨0, 1, extendPacket3 0x19ad⟩,
      ⟨0, 2, extendPacket3 0x1125⟩,
      ⟨0, 3, extendPacket3 0x1089⟩,
      ⟨0, 4, extendPacket3 0x120b⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 3, extendPacket3 0x888⟩,
      ⟨1, 4, extendPacket3 0xa0a⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 4, extendPacket3 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x68, extendPacket3 0xc, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x47, extendPacket3 0x13, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x2e, extendPacket3 0x16, extendPacket3 0x208a⟩], [
      ⟨0, 1, extendPacket3 0x888⟩,
      ⟨0, 4, extendPacket3 0x282⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨1, 4, extendPacket3 0x2a80⟩,
      ⟨2, 3, extendPacket3 0x282⟩,
      ⟨2, 4, extendPacket3 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 1116 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1116 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 1116 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116
