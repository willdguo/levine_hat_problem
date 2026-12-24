import Levine.ChartWalshData.SignedPivot4_5089Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5089 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5089 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 5089 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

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

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x2a], 7, ![
    ⟨extendPacket3 0xd1, extendPacket3 0x4b01⟩,
    ⟨extendPacket3 0xbc, extendPacket3 0x12a8⟩,
    ⟨extendPacket3 0xa2, extendPacket3 0x7322⟩,
    ⟨extendPacket3 0xe8, extendPacket3 0x6084⟩,
    ⟨extendPacket3 0xf8, extendPacket3 0x6090⟩,
    ⟨extendPacket3 0x40, extendPacket3 0xa40⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket3 0x50, extendPacket3 0x38, extendPacket3 0xa14⟩,
      ⟨extendPacket3 0x81, extendPacket3 0x39, extendPacket3 0x4114⟩,
      ⟨extendPacket3 0x3c, extendPacket3 0x42, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x53, extendPacket3 0x528⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x55, extendPacket3 0x4c80⟩], [
      ⟨0, 1, extendPacket3 0x348⟩,
      ⟨0, 2, extendPacket3 0x487c⟩,
      ⟨0, 3, extendPacket3 0x4b1e⟩,
      ⟨0, 4, extendPacket3 0x9c⟩,
      ⟨0, 5, extendPacket3 0x4b1e⟩,
      ⟨0, 6, extendPacket3 0x4b1e⟩,
      ⟨1, 2, extendPacket3 0x3480⟩,
      ⟨1, 4, extendPacket3 0x22eb⟩,
      ⟨1, 6, extendPacket3 0x1420⟩,
      ⟨2, 6, extendPacket3 0x1420⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd1, extendPacket3 0x1, extendPacket3 0x4b00⟩,
      ⟨extendPacket3 0xbc, extendPacket3 0x2, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x2a, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x2c, extendPacket3 0x1e0⟩], [
      ⟨0, 1, extendPacket3 0x42c0⟩,
      ⟨0, 2, extendPacket3 0x348⟩,
      ⟨0, 3, extendPacket3 0x4b82⟩,
      ⟨0, 5, extendPacket3 0x4b1e⟩,
      ⟨1, 2, extendPacket3 0x20a0⟩,
      ⟨1, 3, extendPacket3 0x22eb⟩,
      ⟨1, 5, extendPacket3 0x8dd⟩,
      ⟨2, 5, extendPacket3 0x261⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x91, extendPacket3 0x21, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x8f, extendPacket3 0x27, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x4b, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x4d, extendPacket3 0x4803⟩], [
      ⟨0, 1, extendPacket3 0x9f4⟩,
      ⟨0, 2, extendPacket3 0x487c⟩,
      ⟨0, 3, extendPacket3 0x4188⟩,
      ⟨0, 5, extendPacket3 0x4114⟩,
      ⟨0, 6, extendPacket3 0x4114⟩,
      ⟨1, 2, extendPacket3 0x24b⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨1, 5, extendPacket3 0x24b⟩,
      ⟨1, 6, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x2a⟩,
      ⟨2, 5, extendPacket3 0x24b⟩,
      ⟨2, 6, extendPacket3 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1e, extendPacket3 0x6, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0x85, extendPacket3 0xb, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x8b, extendPacket3 0x15, extendPacket3 0x4803⟩], [
      ⟨0, 1, extendPacket3 0x4aab⟩,
      ⟨0, 2, extendPacket3 0xb23⟩,
      ⟨0, 3, extendPacket3 0xb09⟩,
      ⟨0, 4, extendPacket3 0x4a81⟩,
      ⟨1, 2, extendPacket3 0x24b⟩,
      ⟨1, 3, extendPacket3 0x24b⟩,
      ⟨1, 4, extendPacket3 0x261⟩,
      ⟨2, 4, extendPacket3 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xe, extendPacket3 0x1e, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x32, extendPacket3 0x5028⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x34, extendPacket3 0x1122⟩], [
      ⟨0, 1, extendPacket3 0x3d4⟩,
      ⟨0, 2, extendPacket3 0x425c⟩,
      ⟨0, 3, extendPacket3 0x4188⟩,
      ⟨0, 5, extendPacket3 0x4114⟩,
      ⟨1, 2, extendPacket3 0x166b⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨1, 5, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x2a⟩,
      ⟨2, 5, extendPacket3 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8e, extendPacket3 0x5e, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x8a, extendPacket3 0x6c, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x84, extendPacket3 0x72, extendPacket3 0x78⟩], [
      ⟨1, 2, extendPacket3 0x22eb⟩,
      ⟨1, 3, extendPacket3 0x2fd⟩,
      ⟨1, 4, extendPacket3 0x22c1⟩,
      ⟨1, 5, extendPacket3 0x24b⟩,
      ⟨2, 4, extendPacket3 0xb6⟩,
      ⟨2, 5, extendPacket3 0x24b⟩,
      ⟨3, 4, extendPacket3 0x9c⟩,
      ⟨3, 5, extendPacket3 0x2d7⟩,
      ⟨4, 5, extendPacket3 0x2d7⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x90, extendPacket3 0x58, extendPacket3 0x1414⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x79, extendPacket3 0x5050⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x7f, extendPacket3 0x4c8⟩,
      ⟨extendPacket3 0x27, extendPacket3 0xf, extendPacket3 0x4209⟩,
      ⟨extendPacket3 0xdf, extendPacket3 0x1f, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x42c0⟩,
      ⟨0, 2, extendPacket3 0x425c⟩,
      ⟨0, 3, extendPacket3 0x9c⟩,
      ⟨0, 4, extendPacket3 0x4017⟩,
      ⟨0, 5, extendPacket3 0x4114⟩,
      ⟨0, 6, extendPacket3 0x5656⟩,
      ⟨1, 2, extendPacket3 0x3480⟩,
      ⟨1, 3, extendPacket3 0x2016⟩,
      ⟨1, 4, extendPacket3 0x24b⟩,
      ⟨1, 5, extendPacket3 0x24b⟩,
      ⟨1, 6, extendPacket3 0x166b⟩,
      ⟨2, 3, extendPacket3 0x9c⟩,
      ⟨2, 5, extendPacket3 0x348⟩,
      ⟨2, 6, extendPacket3 0x1420⟩,
      ⟨3, 6, extendPacket3 0x9c⟩,
      ⟨4, 5, extendPacket3 0x9c⟩,
      ⟨5, 6, extendPacket3 0x140a⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x11, extendPacket3 0x61, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x67, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0xa2, extendPacket3 0x4, extendPacket3 0x1122⟩,
      ⟨extendPacket3 0x44, extendPacket3 0x12, extendPacket3 0x5028⟩], [
      ⟨0, 1, extendPacket3 0x408b⟩,
      ⟨0, 2, extendPacket3 0x103⟩,
      ⟨0, 4, extendPacket3 0x42c0⟩,
      ⟨0, 5, extendPacket3 0x4114⟩,
      ⟨0, 6, extendPacket3 0x4114⟩,
      ⟨1, 2, extendPacket3 0x166b⟩,
      ⟨1, 4, extendPacket3 0x166b⟩,
      ⟨1, 5, extendPacket3 0x24b⟩,
      ⟨1, 6, extendPacket3 0x2a⟩,
      ⟨2, 5, extendPacket3 0x24b⟩,
      ⟨2, 6, extendPacket3 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x6d, extendPacket3 0x3, extendPacket3 0x40a1⟩,
      ⟨extendPacket3 0x39, extendPacket3 0x9, extendPacket3 0x285⟩,
      ⟨extendPacket3 0x54, extendPacket3 0xa, extendPacket3 0x4224⟩], [
      ⟨0, 1, extendPacket3 0x261⟩,
      ⟨0, 3, extendPacket3 0x4017⟩,
      ⟨1, 3, extendPacket3 0xb6⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089
