import Levine.ChartWalshData.SignedPivot3_89Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_89

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 89 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_89


namespace Levine.ChartWalshPrice.SignedPivot3_89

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

end Levine.ChartWalshPrice.SignedPivot3_89


namespace Levine.ChartWalshPrice.SignedPivot3_89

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
    ⟨extendPacket3 0x31, extendPacket3 0x5501⟩,
    ⟨extendPacket3 0x12, extendPacket3 0x6662⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x4⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x50⟩,
    ⟨extendPacket3 0x44, extendPacket3 0x6f68⟩], [
    ⟨16, [
      ⟨extendPacket3 0x31, extendPacket3 0x1, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x2, extendPacket3 0x4242⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x6, extendPacket3 0x10c2⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x9, extendPacket3 0x505⟩,
      ⟨extendPacket3 0x2, extendPacket3 0xa, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x29, extendPacket3 0xd, extendPacket3 0x285⟩,
      ⟨extendPacket3 0xa, extendPacket3 0xe, extendPacket3 0x66⟩], [
      ⟨0, 1, extendPacket3 0x5280⟩,
      ⟨0, 2, extendPacket3 0x1081⟩,
      ⟨1, 2, extendPacket3 0x2a0⟩,
      ⟨1, 3, extendPacket3 0x601⟩,
      ⟨2, 3, extendPacket3 0x189⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x23, extendPacket3 0x3, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x2b, extendPacket3 0x7, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x788⟩,
      ⟨0, 2, extendPacket3 0x189⟩,
      ⟨1, 2, extendPacket3 0x28a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18, extendPacket3 0xc, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x11, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x15, extendPacket3 0x891⟩], [
      ⟨0, 1, extendPacket3 0x788⟩,
      ⟨0, 2, extendPacket3 0x1f81⟩,
      ⟨0, 3, extendPacket3 0x1108⟩,
      ⟨0, 4, extendPacket3 0x1108⟩,
      ⟨1, 2, extendPacket3 0x558⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 4, extendPacket3 0x8d2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_89


namespace Levine.ChartWalshPrice.SignedPivot3_89

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 89 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 89 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_89
