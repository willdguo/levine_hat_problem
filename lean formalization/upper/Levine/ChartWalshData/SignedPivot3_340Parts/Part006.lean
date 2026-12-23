import Levine.ChartWalshData.SignedPivot3_340Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_340

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 340 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_340


namespace Levine.ChartWalshPrice.SignedPivot3_340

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

end Levine.ChartWalshPrice.SignedPivot3_340


namespace Levine.ChartWalshPrice.SignedPivot3_340

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x44], 6, ![
    ⟨extendPacket3 0x11, extendPacket3 0x5541⟩,
    ⟨extendPacket3 0x32, extendPacket3 0x6612⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x14⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x60⟩,
    ⟨extendPacket3 0x64, extendPacket3 0x6f18⟩], [
    ⟨16, [
      ⟨extendPacket3 0x11, extendPacket3 0x1, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x5, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x9, extendPacket3 0x505⟩,
      ⟨extendPacket3 0x22, extendPacket3 0xa, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x9, extendPacket3 0xd, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x6188⟩,
      ⟨0, 2, extendPacket3 0x660⟩,
      ⟨0, 3, extendPacket3 0x4400⟩,
      ⟨1, 2, extendPacket3 0x271c⟩,
      ⟨1, 3, extendPacket3 0x2401⟩,
      ⟨2, 3, extendPacket3 0x197⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x23, extendPacket3 0x3, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x2b, extendPacket3 0x7, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x788⟩,
      ⟨0, 2, extendPacket3 0x189⟩,
      ⟨1, 2, extendPacket3 0x28a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18, extendPacket3 0xc, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x12, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x16, extendPacket3 0x8a2⟩], [
      ⟨0, 1, extendPacket3 0x788⟩,
      ⟨0, 2, extendPacket3 0x660⟩,
      ⟨1, 2, extendPacket3 0x2f8a⟩,
      ⟨1, 3, extendPacket3 0x2200⟩,
      ⟨1, 4, extendPacket3 0x2200⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 4, extendPacket3 0x8e9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_340


namespace Levine.ChartWalshPrice.SignedPivot3_340

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 340 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 340 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_340
