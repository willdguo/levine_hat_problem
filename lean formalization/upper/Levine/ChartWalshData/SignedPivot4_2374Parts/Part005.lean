import Levine.ChartWalshData.SignedPivot4_2374Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2374

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 2374 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2374


namespace Levine.ChartWalshPrice.SignedPivot4_2374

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

end Levine.ChartWalshPrice.SignedPivot4_2374


namespace Levine.ChartWalshPrice.SignedPivot4_2374

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x32], 7, ![
    ⟨extendPacket2 0x71, extendPacket2 0x5605⟩,
    ⟨extendPacket2 0xf4, extendPacket2 0x5208⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x7c80⟩,
    ⟨extendPacket2 0xe2, extendPacket2 0x4c02⟩,
    ⟨extendPacket2 0x30, extendPacket2 0x50⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x300⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x2a20⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2f, extendPacket2 0xf, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x15, extendPacket2 0x285⟩,
      ⟨extendPacket2 0x31, extendPacket2 0x21, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x24, extendPacket2 0x3300⟩], [
      ⟨0, 2, extendPacket2 0x3c0d⟩,
      ⟨0, 3, extendPacket2 0x1ca8⟩,
      ⟨0, 4, extendPacket2 0x7af⟩,
      ⟨0, 5, extendPacket2 0x13a5⟩,
      ⟨1, 2, extendPacket2 0x3783⟩,
      ⟨2, 3, extendPacket2 0x20a0⟩,
      ⟨2, 4, extendPacket2 0x483⟩,
      ⟨2, 5, extendPacket2 0x270a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x48, extendPacket2 0x4, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0x39, extendPacket2 0x5, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x16, extendPacket2 0xa, extendPacket2 0x1e00⟩], [
      ⟨0, 1, extendPacket2 0x13a0⟩,
      ⟨0, 2, extendPacket2 0x3ba2⟩,
      ⟨0, 3, extendPacket2 0x13a0⟩,
      ⟨1, 2, extendPacket2 0xc21⟩,
      ⟨2, 3, extendPacket2 0xc21⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x26, extendPacket2 0x1a, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0x1f, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0x2e, extendPacket2 0x208a⟩], [
      ⟨0, 2, extendPacket2 0x3ba2⟩,
      ⟨0, 3, extendPacket2 0x1ca8⟩,
      ⟨0, 4, extendPacket2 0x7aa⟩,
      ⟨0, 5, extendPacket2 0x140a⟩,
      ⟨1, 2, extendPacket2 0x329⟩,
      ⟨1, 4, extendPacket2 0x329⟩,
      ⟨1, 5, extendPacket2 0x1089⟩,
      ⟨2, 3, extendPacket2 0x140a⟩,
      ⟨2, 4, extendPacket2 0x20a0⟩,
      ⟨2, 5, extendPacket2 0x20a0⟩,
      ⟨3, 4, extendPacket2 0x483⟩,
      ⟨3, 5, extendPacket2 0x483⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2374


namespace Levine.ChartWalshPrice.SignedPivot4_2374

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 2374 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2374 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2374
