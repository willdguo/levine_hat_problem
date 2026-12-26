import Levine.ChartWalshData.SignedPivot4_1224Batched.Batch003

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1224 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1224 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1224 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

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

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x44], 7, ![
    ⟨extendPacket3 0x31, extendPacket3 0x5501⟩,
    ⟨extendPacket3 0xb2, extendPacket3 0x4402⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x4⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x50⟩,
    ⟨extendPacket3 0xe4, extendPacket3 0x5c08⟩,
    ⟨extendPacket3 0xa0, extendPacket3 0x2260⟩], [
    ⟨16, [
      ⟨extendPacket3 0x31, extendPacket3 0x1, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x11, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x15, extendPacket3 0x891⟩,
      ⟨extendPacket3 0x23, extendPacket3 0x43, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x46, extendPacket3 0x8a2⟩], [
      ⟨0, 1, extendPacket3 0x50a⟩,
      ⟨0, 2, extendPacket3 0x68a3⟩,
      ⟨0, 4, extendPacket3 0x1108⟩,
      ⟨0, 6, extendPacket3 0x2a0⟩,
      ⟨1, 2, extendPacket3 0x2f82⟩,
      ⟨2, 4, extendPacket3 0x8f8⟩,
      ⟨2, 6, extendPacket3 0x2af8⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x39, extendPacket3 0x5, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x9, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x19, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x1d, extendPacket3 0x891⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x42, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x2b, extendPacket3 0x47, extendPacket3 0x4422⟩], [
      ⟨0, 1, extendPacket3 0x410a⟩,
      ⟨0, 2, extendPacket3 0x602b⟩,
      ⟨0, 3, extendPacket3 0x4400⟩,
      ⟨0, 4, extendPacket3 0x1108⟩,
      ⟨0, 6, extendPacket3 0x46a0⟩,
      ⟨1, 2, extendPacket3 0x270a⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 4, extendPacket3 0x8f8⟩,
      ⟨2, 6, extendPacket3 0x2270⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18, extendPacket3 0xc, extendPacket3 0x2d00⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x4a, extendPacket3 0x2442⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x4e, extendPacket3 0x1e0⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x53, extendPacket3 0x33⟩,
      ⟨extendPacket3 0xb9, extendPacket3 0x55, extendPacket3 0x891⟩], [
      ⟨0, 1, extendPacket3 0x48b⟩,
      ⟨0, 2, extendPacket3 0xea3⟩,
      ⟨0, 3, extendPacket3 0x50a⟩,
      ⟨0, 4, extendPacket3 0x50a⟩,
      ⟨0, 6, extendPacket3 0x7aa⟩,
      ⟨1, 2, extendPacket3 0x2381⟩,
      ⟨1, 3, extendPacket3 0x48b⟩,
      ⟨1, 4, extendPacket3 0x4fb⟩,
      ⟨1, 6, extendPacket3 0x2d0⟩,
      ⟨2, 3, extendPacket3 0xba9⟩,
      ⟨2, 4, extendPacket3 0xbd9⟩,
      ⟨2, 6, extendPacket3 0x2828⟩,
      ⟨3, 6, extendPacket3 0x2a0⟩,
      ⟨4, 6, extendPacket3 0x2a0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1224 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1224 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224

namespace Levine.ChartWalshPrice.SignedPivot4_1224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1224 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1224
