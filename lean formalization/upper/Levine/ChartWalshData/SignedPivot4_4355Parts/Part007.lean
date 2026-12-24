import Levine.ChartWalshData.SignedPivot4_4355Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4355 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4355 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4355 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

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

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xc4], 7, ![
    ⟨extendPacket3 0x31, extendPacket3 0x5401⟩,
    ⟨extendPacket3 0xe2, extendPacket3 0x1902⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x7e24⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x140⟩,
    ⟨extendPacket3 0x54, extendPacket3 0x7c28⟩,
    ⟨extendPacket3 0xd0, extendPacket3 0x7e30⟩], [
    ⟨16, [
      ⟨extendPacket3 0x11, extendPacket3 0x11, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x15, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x1a, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x1e, extendPacket3 0x1e0⟩], [
      ⟨0, 1, extendPacket3 0x4400⟩,
      ⟨0, 2, extendPacket3 0x31c1⟩,
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x37c8⟩,
      ⟨1, 3, extendPacket3 0x13c9⟩,
      ⟨2, 3, extendPacket3 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x22, extendPacket3 0xa, extendPacket3 0x606⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0xe, extendPacket3 0x1806⟩], [
      ⟨0, 2, extendPacket3 0x1402⟩,
      ⟨0, 3, extendPacket3 0x1402⟩,
      ⟨1, 2, extendPacket3 0x1402⟩,
      ⟨1, 3, extendPacket3 0xbc8⟩,
      ⟨2, 3, extendPacket3 0x356⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x13, extendPacket3 0xb, extendPacket3 0x1221⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0xf, extendPacket3 0x40a1⟩,
      ⟨extendPacket3 0x28, extendPacket3 0x14, extendPacket3 0x5280⟩], [
      ⟨0, 1, extendPacket3 0x51c0⟩,
      ⟨0, 2, extendPacket3 0x13c9⟩,
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨0, 4, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x294⟩,
      ⟨2, 3, extendPacket3 0x2a8⟩,
      ⟨2, 4, extendPacket3 0x294⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18, extendPacket3 0x4c, extendPacket3 0x6180⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x52, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x56, extendPacket3 0x1e0⟩], [
      ⟨0, 1, extendPacket3 0x4400⟩,
      ⟨0, 2, extendPacket3 0x5002⟩,
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨0, 4, extendPacket3 0x4400⟩,
      ⟨1, 2, extendPacket3 0x37c8⟩,
      ⟨1, 3, extendPacket3 0x13c9⟩,
      ⟨2, 3, extendPacket3 0x20a0⟩,
      ⟨2, 4, extendPacket3 0x25c3⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3, extendPacket3 0x43, extendPacket3 0x33⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x47, extendPacket3 0x33⟩], [
      ⟨0, 1, extendPacket3 0x15c0⟩,
      ⟨0, 2, extendPacket3 0x115d⟩,
      ⟨1, 2, extendPacket3 0x1402⟩,
      ⟨2, 6, extendPacket3 0x3c⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x23, extendPacket3 0x53, extendPacket3 0x33⟩,
      ⟨extendPacket3 0x2b, extendPacket3 0x57, extendPacket3 0x33⟩], [
      ⟨0, 1, extendPacket3 0x15c0⟩,
      ⟨0, 2, extendPacket3 0x115d⟩,
      ⟨1, 2, extendPacket3 0x1402⟩,
      ⟨2, 6, extendPacket3 0x3c⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x65, extendPacket3 0x21, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x5c, extendPacket3 0x24, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x49, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x29, extendPacket3 0x4d, extendPacket3 0x285⟩,
      ⟨extendPacket3 0xd3, extendPacket3 0x3, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0xdb, extendPacket3 0x7, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x4400⟩,
      ⟨0, 2, extendPacket3 0x294⟩,
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨0, 5, extendPacket3 0x3c⟩,
      ⟨0, 6, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x360a⟩,
      ⟨1, 3, extendPacket3 0x2a8⟩,
      ⟨1, 5, extendPacket3 0x960⟩,
      ⟨2, 3, extendPacket3 0x294⟩,
      ⟨2, 5, extendPacket3 0x23ca⟩,
      ⟨2, 6, extendPacket3 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x1, extendPacket3 0x59, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x5d, extendPacket3 0x2805⟩,
      ⟨extendPacket3 0xf3, extendPacket3 0x13, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0xfb, extendPacket3 0x17, extendPacket3 0x3003⟩], [
      ⟨0, 1, extendPacket3 0x4400⟩,
      ⟨0, 2, extendPacket3 0x1402⟩,
      ⟨0, 3, extendPacket3 0x4400⟩,
      ⟨0, 6, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x2e0b⟩,
      ⟨1, 3, extendPacket3 0x1aa9⟩,
      ⟨1, 6, extendPacket3 0x960⟩,
      ⟨2, 3, extendPacket3 0x243d⟩,
      ⟨2, 6, extendPacket3 0x2162⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355
