import Levine.ChartWalshData.SignedPivot3_655Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x73, 0x2d], 5, ![
    ⟨extendPacket3 0x19, extendPacket3 0x2ac1⟩,
    ⟨extendPacket3 0x5c, extendPacket3 0x188⟩,
    ⟨extendPacket3 0x42, extendPacket3 0x6002⟩,
    ⟨extendPacket3 0x68, extendPacket3 0x7884⟩,
    ⟨extendPacket3 0x50, extendPacket3 0x670⟩], [
    ⟨8, [
      ⟨extendPacket3 0x50, extendPacket3 0x10, extendPacket3 0x660⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x12, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x13, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x14, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x6f, extendPacket3 0xf, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x64, extendPacket3 0x1a, extendPacket3 0x78⟩], [
      ⟨0, 2, extendPacket3 0x4217⟩,
      ⟨0, 3, extendPacket3 0x6001⟩,
      ⟨0, 4, extendPacket3 0x24cb⟩,
      ⟨1, 2, extendPacket3 0x208a⟩,
      ⟨1, 4, extendPacket3 0x4cc⟩,
      ⟨2, 3, extendPacket3 0x208a⟩,
      ⟨2, 4, extendPacket3 0x2066⟩,
      ⟨3, 4, extendPacket3 0x30⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x19, extendPacket3 0x1, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x6, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x7, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x68, extendPacket3 0x8, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x2d, extendPacket3 0xb, extendPacket3 0x1089⟩], [
      ⟨0, 1, extendPacket3 0x231e⟩,
      ⟨0, 2, extendPacket3 0x229b⟩,
      ⟨0, 3, extendPacket3 0x1801⟩,
      ⟨1, 2, extendPacket3 0x608c⟩,
      ⟨1, 3, extendPacket3 0x1089⟩,
      ⟨2, 3, extendPacket3 0x6001⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 655 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 655 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 655 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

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

end Levine.ChartWalshPrice.SignedPivot3_655
