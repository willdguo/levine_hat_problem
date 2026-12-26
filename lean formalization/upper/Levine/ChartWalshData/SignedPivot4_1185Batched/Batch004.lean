import Levine.ChartWalshData.SignedPivot4_1185Batched.Batch003

namespace Levine.ChartWalshPrice.SignedPivot4_1185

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

end Levine.ChartWalshPrice.SignedPivot4_1185

namespace Levine.ChartWalshPrice.SignedPivot4_1185

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xa4], 3, ![
    ⟨extendPacket2 0x1, extendPacket2 0x5555⟩,
    ⟨extendPacket2 0x2, extendPacket2 0x6666⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x3, extendPacket2 0x3, extendPacket2 0x3300⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x5, extendPacket2 0x2a80⟩], [
      ⟨0, 1, extendPacket2 0x1e00⟩,
      ⟨0, 2, extendPacket2 0x1fc2⟩,
      ⟨1, 2, extendPacket2 0x2749⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xa, extendPacket2 0x6, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x7, extendPacket2 0x8a2⟩], [
      ⟨0, 1, extendPacket2 0x6922⟩,
      ⟨0, 2, extendPacket2 0x68ca⟩,
      ⟨1, 2, extendPacket2 0x4149⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1185

namespace Levine.ChartWalshPrice.SignedPivot4_1185

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1185 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1185 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1185

namespace Levine.ChartWalshPrice.SignedPivot4_1185

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1185 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1185

namespace Levine.ChartWalshPrice.SignedPivot4_1185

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

end Levine.ChartWalshPrice.SignedPivot4_1185

namespace Levine.ChartWalshPrice.SignedPivot4_1185

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0xaa], 7, ![
    ⟨extendPacket3 0x79, extendPacket3 0x2c81⟩,
    ⟨extendPacket3 0x6c, extendPacket3 0x1a8⟩,
    ⟨extendPacket3 0xba, extendPacket3 0xa2⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x4⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x6090⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x600⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x1940⟩], [
    ⟨16, [
      ⟨extendPacket3 0x5, extendPacket3 0xb, extendPacket3 0x2805⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x16, extendPacket3 0x6018⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x1e, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x39, extendPacket3 0x21, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x29, extendPacket3 0x29, extendPacket3 0x285⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x3c, extendPacket3 0x6006⟩], [
      ⟨0, 1, extendPacket3 0x28e1⟩,
      ⟨0, 2, extendPacket3 0x8f0⟩,
      ⟨0, 3, extendPacket3 0xe40⟩,
      ⟨0, 5, extendPacket3 0x841⟩,
      ⟨1, 2, extendPacket3 0x1d3⟩,
      ⟨1, 3, extendPacket3 0x9b⟩,
      ⟨1, 4, extendPacket3 0x6001⟩,
      ⟨1, 5, extendPacket3 0xb1⟩,
      ⟨2, 5, extendPacket3 0x2a⟩,
      ⟨2, 6, extendPacket3 0x909⟩,
      ⟨3, 4, extendPacket3 0x4010⟩,
      ⟨3, 5, extendPacket3 0x601⟩,
      ⟨4, 5, extendPacket3 0x408b⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x15, extendPacket3 0x3, extendPacket3 0xc21⟩,
      ⟨extendPacket3 0xb1, extendPacket3 0x11, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x15, extendPacket3 0x33⟩,
      ⟨extendPacket3 0x27, extendPacket3 0x37, extendPacket3 0x4803⟩], [
      ⟨0, 1, extendPacket3 0x2610⟩,
      ⟨0, 4, extendPacket3 0x601⟩,
      ⟨0, 5, extendPacket3 0x841⟩,
      ⟨1, 2, extendPacket3 0x162⟩,
      ⟨1, 4, extendPacket3 0x6163⟩,
      ⟨1, 5, extendPacket3 0xb1⟩,
      ⟨2, 4, extendPacket3 0x4010⟩,
      ⟨2, 5, extendPacket3 0x2a⟩,
      ⟨2, 6, extendPacket3 0x909⟩,
      ⟨4, 5, extendPacket3 0x408b⟩,
      ⟨4, 6, extendPacket3 0x909⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1185
