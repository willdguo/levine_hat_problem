import Levine.ChartWalshData.SignedPivot3_1470Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x11], 6, ![
    ⟨extendPacket2 0x42, extendPacket2 0x7e62⟩,
    ⟨extendPacket2 0x4, extendPacket2 0x7878⟩,
    ⟨extendPacket2 0x68, extendPacket2 0x6280⟩,
    ⟨extendPacket2 0x71, extendPacket2 0x4801⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x1804⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x1d00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x4, extendPacket2 0x2, extendPacket2 0x5050⟩,
      ⟨extendPacket2 0x46, extendPacket2 0x3, extendPacket2 0x618⟩,
      ⟨extendPacket2 0x4a, extendPacket2 0x25, extendPacket2 0x1e0⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x26, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x28, extendPacket2 0x5500⟩], [
      ⟨0, 1, extendPacket2 0x7878⟩,
      ⟨0, 2, extendPacket2 0x6ec4⟩,
      ⟨0, 3, extendPacket2 0x138c⟩,
      ⟨0, 5, extendPacket2 0x5f40⟩,
      ⟨1, 2, extendPacket2 0x208a⟩,
      ⟨1, 5, extendPacket2 0xc0d⟩,
      ⟨2, 3, extendPacket2 0x4b06⟩,
      ⟨2, 5, extendPacket2 0x502⟩,
      ⟨3, 5, extendPacket2 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x19, extendPacket2 0xc, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x24, extendPacket2 0x2a80⟩], [
      ⟨0, 1, extendPacket2 0x2e05⟩,
      ⟨0, 2, extendPacket2 0x6924⟩,
      ⟨0, 3, extendPacket2 0x6b8c⟩,
      ⟨0, 5, extendPacket2 0x20a0⟩,
      ⟨1, 2, extendPacket2 0x2222⟩,
      ⟨1, 5, extendPacket2 0xc27⟩,
      ⟨2, 3, extendPacket2 0x4984⟩,
      ⟨2, 5, extendPacket2 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2, extendPacket2 0x11, extendPacket2 0x66⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x35, extendPacket2 0x66⟩], [
      ⟨0, 1, extendPacket2 0x2e05⟩,
      ⟨0, 2, extendPacket2 0x604b⟩,
      ⟨0, 3, extendPacket2 0x5a08⟩,
      ⟨0, 4, extendPacket2 0x4589⟩,
      ⟨0, 5, extendPacket2 0x4a⟩,
      ⟨1, 2, extendPacket2 0x2222⟩,
      ⟨1, 5, extendPacket2 0xc27⟩,
      ⟨2, 3, extendPacket2 0x4b06⟩,
      ⟨2, 4, extendPacket2 0x90f⟩,
      ⟨3, 4, extendPacket2 0x588a⟩,
      ⟨4, 5, extendPacket2 0xc0d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6, extendPacket2 0x13, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x37, extendPacket2 0x1e⟩], [
      ⟨0, 1, extendPacket2 0x2e05⟩,
      ⟨0, 2, extendPacket2 0x602b⟩,
      ⟨0, 3, extendPacket2 0x5a08⟩,
      ⟨0, 4, extendPacket2 0x4589⟩,
      ⟨0, 5, extendPacket2 0x2a⟩,
      ⟨1, 2, extendPacket2 0x223a⟩,
      ⟨1, 5, extendPacket2 0xc3f⟩,
      ⟨2, 3, extendPacket2 0x4b06⟩,
      ⟨2, 4, extendPacket2 0x90f⟩,
      ⟨3, 4, extendPacket2 0x588a⟩,
      ⟨4, 5, extendPacket2 0xc0d⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x42, extendPacket2 0x1, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0x5b, extendPacket2 0xd, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0xe, extendPacket2 0x40a1⟩], [
      ⟨0, 1, extendPacket2 0x6924⟩,
      ⟨0, 2, extendPacket2 0x2c87⟩,
      ⟨0, 3, extendPacket2 0xe8f⟩,
      ⟨1, 2, extendPacket2 0x20a0⟩,
      ⟨1, 3, extendPacket2 0x925⟩,
      ⟨2, 3, extendPacket2 0x4b06⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 1470 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1470 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 1470 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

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

end Levine.ChartWalshPrice.SignedPivot3_1470
