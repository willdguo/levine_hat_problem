import Levine.ChartWalshData.SignedPivot4_514Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 514 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 514 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 8 0 [0x85], 7, ![
    ⟨extendPacket8 0x52, extendPacket8 0x6522⟩,
    ⟨extendPacket8 0x91, extendPacket8 0x4801⟩,
    ⟨extendPacket8 0x8, extendPacket8 0x7f80⟩,
    ⟨extendPacket8 0x10, extendPacket8 0x4⟩,
    ⟨extendPacket8 0x20, extendPacket8 0x30⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x340⟩,
    ⟨extendPacket8 0x84, extendPacket8 0x6528⟩], [
    ⟨16, [
      ⟨extendPacket8 0xd1, extendPacket8 0x22, extendPacket8 0xa41⟩,
      ⟨extendPacket8 0xd9, extendPacket8 0x26, extendPacket8 0x20c1⟩,
      ⟨extendPacket8 0x2, extendPacket8 0x29, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0xa, extendPacket8 0x2d, extendPacket8 0x8a2⟩], [
      ⟨0, 1, extendPacket8 0x2140⟩,
      ⟨0, 2, extendPacket8 0x29fb⟩,
      ⟨0, 3, extendPacket8 0x6001⟩,
      ⟨0, 5, extendPacket8 0x780⟩,
      ⟨1, 2, extendPacket8 0xb8b⟩,
      ⟨1, 3, extendPacket8 0x480a⟩,
      ⟨2, 3, extendPacket8 0x2c0⟩,
      ⟨2, 5, extendPacket8 0x540⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xb1, extendPacket8 0x12, extendPacket8 0x4830⟩,
      ⟨extendPacket8 0x60, extendPacket8 0x30, extendPacket8 0x330⟩,
      ⟨extendPacket8 0x32, extendPacket8 0x31, extendPacket8 0x4242⟩,
      ⟨extendPacket8 0x3a, extendPacket8 0x35, extendPacket8 0x942⟩], [
      ⟨0, 2, extendPacket8 0x480a⟩,
      ⟨0, 5, extendPacket8 0x780⟩,
      ⟨1, 2, extendPacket8 0x480a⟩,
      ⟨1, 4, extendPacket8 0x3a⟩,
      ⟨1, 5, extendPacket8 0x480a⟩,
      ⟨2, 5, extendPacket8 0x540⟩,
      ⟨4, 5, extendPacket8 0x3a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x22, extendPacket8 0x39, extendPacket8 0x2442⟩,
      ⟨extendPacket8 0x2a, extendPacket8 0x3d, extendPacket8 0x942⟩,
      ⟨extendPacket8 0x15, extendPacket8 0x42, extendPacket8 0x2d00⟩], [
      ⟨0, 1, extendPacket8 0x25f0⟩,
      ⟨0, 2, extendPacket8 0x480a⟩,
      ⟨0, 3, extendPacket8 0x6541⟩,
      ⟨0, 4, extendPacket8 0x6541⟩,
      ⟨0, 5, extendPacket8 0x6001⟩,
      ⟨0, 6, extendPacket8 0x6541⟩,
      ⟨1, 2, extendPacket8 0x480a⟩,
      ⟨1, 3, extendPacket8 0x480a⟩,
      ⟨1, 4, extendPacket8 0x480a⟩,
      ⟨1, 5, extendPacket8 0x480a⟩,
      ⟨1, 6, extendPacket8 0x4830⟩,
      ⟨2, 5, extendPacket8 0x540⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x8, extendPacket8 0x4, extendPacket8 0x2d00⟩,
      ⟨extendPacket8 0xd3, extendPacket8 0xb, extendPacket8 0x2d00⟩], [
      ⟨0, 1, extendPacket8 0x6dc0⟩,
      ⟨0, 2, extendPacket8 0x6541⟩,
      ⟨0, 3, extendPacket8 0x6541⟩,
      ⟨1, 2, extendPacket8 0x480a⟩,
      ⟨1, 3, extendPacket8 0x480a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x18, extendPacket8 0xc, extendPacket8 0x5280⟩,
      ⟨extendPacket8 0xdb, extendPacket8 0xf, extendPacket8 0x5280⟩], [
      ⟨0, 1, extendPacket8 0x49c0⟩,
      ⟨0, 2, extendPacket8 0x1ac1⟩,
      ⟨1, 2, extendPacket8 0x138a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x28, extendPacket8 0x14, extendPacket8 0x6600⟩,
      ⟨extendPacket8 0x12, extendPacket8 0x21, extendPacket8 0x6600⟩], [
      ⟨0, 2, extendPacket8 0x6541⟩,
      ⟨0, 4, extendPacket8 0x6541⟩,
      ⟨0, 5, extendPacket8 0x6781⟩,
      ⟨2, 4, extendPacket8 0x30a⟩,
      ⟨2, 5, extendPacket8 0x30a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x38, extendPacket8 0x1c, extendPacket8 0x1980⟩,
      ⟨extendPacket8 0x1a, extendPacket8 0x25, extendPacket8 0x1980⟩], [
      ⟨0, 2, extendPacket8 0x1ac1⟩,
      ⟨0, 3, extendPacket8 0x4141⟩,
      ⟨0, 4, extendPacket8 0x4141⟩,
      ⟨0, 5, extendPacket8 0x4381⟩,
      ⟨1, 3, extendPacket8 0x480a⟩,
      ⟨1, 4, extendPacket8 0x480a⟩,
      ⟨1, 5, extendPacket8 0x480a⟩,
      ⟨2, 3, extendPacket8 0x1080⟩,
      ⟨2, 4, extendPacket8 0x1080⟩,
      ⟨2, 5, extendPacket8 0x1080⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514
