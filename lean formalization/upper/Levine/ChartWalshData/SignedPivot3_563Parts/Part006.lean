import Levine.ChartWalshData.SignedPivot3_563Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_563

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

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x620023, 0x6c002d], 5, ![
    ⟨extendPacket2 0x110071, extendPacket2 0x55417661⟩,
    ⟨extendPacket2 0x6c005c, extendPacket2 0x24d82588⟩,
    ⟨extendPacket2 0x100040, extendPacket2 0x142264⟩,
    ⟨extendPacket2 0x4a002a, extendPacket2 0x3b8218a2⟩,
    ⟨extendPacket2 0x600050, extendPacket2 0x23202270⟩], [
    ⟨8, [
      ⟨extendPacket2 0x11002a, extendPacket2 0x10008, extendPacket2 0x550008a2⟩,
      ⟨extendPacket2 0x1d0007, extendPacket2 0x13000b, extendPacket2 0x50280909⟩,
      ⟨extendPacket2 0x2a001b, extendPacket2 0x18000d, extendPacket2 0x8a20483⟩,
      ⟨extendPacket2 0x4a0076, extendPacket2 0x8000a, extendPacket2 0x19800528⟩,
      ⟨extendPacket2 0x26002a, extendPacket2 0xa0008, extendPacket2 0x140a0000⟩], [
      ⟨0, 1, extendPacket2 0x4408252b⟩,
      ⟨0, 2, extendPacket2 0x2423⟩,
      ⟨0, 3, extendPacket2 0x44008ea⟩,
      ⟨0, 4, extendPacket2 0x51680000⟩,
      ⟨1, 2, extendPacket2 0x20a0⟩,
      ⟨1, 3, extendPacket2 0x16a0835⟩,
      ⟨1, 4, extendPacket2 0x16a0000⟩,
      ⟨2, 3, extendPacket2 0x62⟩,
      ⟨3, 4, extendPacket2 0x9ab0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xc001c, extendPacket2 0x120006, extendPacket2 0x1980660⟩,
      ⟨extendPacket2 0x7d0071, extendPacket2 0x30001, extendPacket2 0x1980660⟩], [
      ⟨0, 1, extendPacket2 0x1c2654⟩,
      ⟨0, 2, extendPacket2 0x226a⟩,
      ⟨0, 3, extendPacket2 0x2a80000⟩,
      ⟨0, 4, extendPacket2 0x3480000⟩,
      ⟨1, 2, extendPacket2 0x2423⟩,
      ⟨1, 4, extendPacket2 0xdf0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 563 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 563 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563


namespace Levine.ChartWalshPrice.SignedPivot3_563

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 563 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_563
