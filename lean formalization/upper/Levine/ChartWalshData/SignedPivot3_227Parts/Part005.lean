import Levine.ChartWalshData.SignedPivot3_227Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x110042, 0x420074], 5, ![
    ⟨extendPacket1 0x240031, extendPacket1 0x7d285001⟩,
    ⟨extendPacket1 0x80008, extendPacket1 0x7f807f80⟩,
    ⟨extendPacket1 0x310030, extendPacket1 0x50010554⟩,
    ⟨extendPacket1 0x200024, extendPacket1 0x5507d28⟩,
    ⟨extendPacket1 0x620052, extendPacket1 0x72467712⟩], [
    ⟨16, [
      ⟨extendPacket1 0x80008, extendPacket1 0x20002, extendPacket1 0x78003300⟩,
      ⟨extendPacket1 0x40001, extendPacket1 0x90005, extendPacket1 0x18181111⟩,
      ⟨extendPacket1 0x620063, extendPacket1 0x100011, extendPacket1 0x60062211⟩,
      ⟨extendPacket1 0x6e0008, extendPacket1 0x1b0002, extendPacket1 0x1e0000⟩], [
      ⟨0, 1, extendPacket1 0x7b182208⟩,
      ⟨0, 2, extendPacket1 0x1113⟩,
      ⟨0, 3, extendPacket1 0x11410000⟩,
      ⟨0, 4, extendPacket1 0x634f109d⟩,
      ⟨1, 3, extendPacket1 0x9100000⟩,
      ⟨1, 4, extendPacket1 0x6330d⟩,
      ⟨2, 4, extendPacket1 0x198⟩,
      ⟨3, 4, extendPacket1 0x19e0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1d0009, extendPacket1 0x70007, extendPacket1 0x10890055⟩,
      ⟨extendPacket1 0x6a0015, extendPacket1 0x120009, extendPacket1 0x1860909⟩,
      ⟨extendPacket1 0x77001d, extendPacket1 0x15000b, extendPacket1 0x4b1089⟩,
      ⟨extendPacket1 0x5b006b, extendPacket1 0x160013, extendPacket1 0x11440891⟩,
      ⟨extendPacket1 0x1d005b, extendPacket1 0x70017, extendPacket1 0x1144⟩], [
      ⟨0, 1, extendPacket1 0x108b1105⟩,
      ⟨0, 2, extendPacket1 0x1113⟩,
      ⟨0, 4, extendPacket1 0x1ca109d⟩,
      ⟨1, 2, extendPacket1 0x108b0000⟩,
      ⟨1, 3, extendPacket1 0x198d⟩,
      ⟨1, 4, extendPacket1 0x1ca0888⟩,
      ⟨2, 3, extendPacket1 0x1ca0000⟩,
      ⟨2, 4, extendPacket1 0x10df01dc⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 227 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 227 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 227 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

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

end Levine.ChartWalshPrice.SignedPivot3_227
