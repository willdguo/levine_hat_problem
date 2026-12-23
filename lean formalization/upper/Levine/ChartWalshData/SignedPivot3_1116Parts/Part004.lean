import Levine.ChartWalshData.SignedPivot3_1116Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x62, 0x14], 5, ![
    ⟨extendPacket1 0x61, extendPacket1 0x5041⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x514⟩,
    ⟨extendPacket1 0x22, extendPacket1 0x6722⟩,
    ⟨extendPacket1 0x74, extendPacket1 0x7d58⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x2, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x5, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x15, extendPacket1 0x11, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x14, extendPacket1 0x14, extendPacket1 0x4848⟩], [
      ⟨0, 1, extendPacket1 0x4d4a⟩,
      ⟨0, 2, extendPacket1 0x504b⟩,
      ⟨0, 4, extendPacket1 0x504b⟩,
      ⟨1, 2, extendPacket1 0xc1a⟩,
      ⟨1, 4, extendPacket1 0x1152⟩,
      ⟨2, 4, extendPacket1 0x49⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x9, extendPacket1 0x7, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0xa, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x13, extendPacket1 0x4209⟩,
      ⟨extendPacket1 0x1c, extendPacket1 0x16, extendPacket1 0x4c8⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x8, extendPacket1 0x4422⟩], [
      ⟨0, 1, extendPacket1 0x1848⟩,
      ⟨0, 2, extendPacket1 0x49⟩,
      ⟨0, 4, extendPacket1 0x504b⟩,
      ⟨1, 2, extendPacket1 0xe98⟩,
      ⟨1, 3, extendPacket1 0x4caf⟩,
      ⟨1, 4, extendPacket1 0x16d0⟩,
      ⟨2, 4, extendPacket1 0x49⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x43, extendPacket1 0x9, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x4b, extendPacket1 0xb, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x74, extendPacket1 0x10, extendPacket1 0x7800⟩], [
      ⟨0, 1, extendPacket1 0x6907⟩,
      ⟨0, 3, extendPacket1 0x518c⟩,
      ⟨0, 4, extendPacket1 0x5002⟩,
      ⟨1, 3, extendPacket1 0x2802⟩,
      ⟨1, 4, extendPacket1 0x2802⟩]⟩]⟩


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
theorem packet1_ok : packet1.valid 3 1116 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1116 ledger0.rates packet1 = true)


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
def block1 : Section.Block 3 1116 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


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
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116
