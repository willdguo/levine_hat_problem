import Levine.ChartWalshData.SignedPivot4_2786Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_2786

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

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x90043], 7, ![
    ⟨extendPacket2 0x6200d1, extendPacket2 0x6a020861⟩,
    ⟨extendPacket2 0x740034, extendPacket2 0x74087828⟩,
    ⟨extendPacket2 0x190088, extendPacket2 0x2ac12e80⟩,
    ⟨extendPacket2 0x200020, extendPacket2 0x440044⟩,
    ⟨extendPacket2 0x300030, extendPacket2 0x500050⟩,
    ⟨extendPacket2 0x400062, extendPacket2 0xc206a02⟩,
    ⟨extendPacket2 0x800080, extendPacket2 0x51005100⟩], [
    ⟨16, [
      ⟨extendPacket2 0x19003b, extendPacket2 0x40025, extendPacket2 0x2a800483⟩,
      ⟨extendPacket2 0xf000f, extendPacket2 0x70027, extendPacket2 0x34800483⟩,
      ⟨extendPacket2 0x36003b, extendPacket2 0xb0025, extendPacket2 0x6060000⟩,
      ⟨extendPacket2 0x26003b, extendPacket2 0x130025, extendPacket2 0x12120000⟩,
      ⟨extendPacket2 0x9003b, extendPacket2 0x1c0025, extendPacket2 0xa140000⟩], [
      ⟨0, 1, extendPacket2 0x2801⟩,
      ⟨0, 2, extendPacket2 0x61802828⟩,
      ⟨0, 3, extendPacket2 0x2a7e0000⟩,
      ⟨0, 4, extendPacket2 0x2a7e0000⟩,
      ⟨1, 2, extendPacket2 0x74a00ea0⟩,
      ⟨1, 3, extendPacket2 0x24760000⟩,
      ⟨1, 4, extendPacket2 0x31560000⟩,
      ⟨1, 5, extendPacket2 0x282⟩,
      ⟨2, 3, extendPacket2 0x2560000⟩,
      ⟨2, 4, extendPacket2 0x2560000⟩,
      ⟨3, 4, extendPacket2 0x550000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16001b, extendPacket2 0x3002d, extendPacket2 0xa0a0483⟩,
      ⟨extendPacket2 0x39002f, extendPacket2 0xc002f, extendPacket2 0x2850483⟩,
      ⟨extendPacket2 0x29001b, extendPacket2 0x14002d, extendPacket2 0x8910000⟩,
      ⟨extendPacket2 0x6001b, extendPacket2 0x1b002d, extendPacket2 0x1e0000⟩], [
      ⟨0, 1, extendPacket2 0xa202801⟩,
      ⟨0, 2, extendPacket2 0xa202828⟩,
      ⟨0, 3, extendPacket2 0x205e0000⟩,
      ⟨0, 4, extendPacket2 0x2a7e0000⟩,
      ⟨1, 2, extendPacket2 0xea0⟩,
      ⟨1, 3, extendPacket2 0x205e0000⟩,
      ⟨1, 4, extendPacket2 0x205e0000⟩,
      ⟨1, 5, extendPacket2 0x282⟩,
      ⟨2, 3, extendPacket2 0x2d70000⟩,
      ⟨2, 4, extendPacket2 0x2d70000⟩,
      ⟨3, 4, extendPacket2 0x550000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 2786 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2786 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 2786 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786
