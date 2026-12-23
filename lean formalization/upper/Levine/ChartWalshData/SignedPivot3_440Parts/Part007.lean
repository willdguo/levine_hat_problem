import Levine.ChartWalshData.SignedPivot3_440Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 440 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 440 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 440 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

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

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x21, 0x1c], 5, ![
    ⟨extendPacket2 0x5a, extendPacket2 0x1f92⟩,
    ⟨extendPacket2 0x4c, extendPacket2 0x198⟩,
    ⟨extendPacket2 0x18, extendPacket2 0x7f94⟩,
    ⟨extendPacket2 0x39, extendPacket2 0x2b81⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x660⟩], [
    ⟨4, [
      ⟨extendPacket2 0xe, extendPacket2 0x7, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x40, extendPacket2 0x10, extendPacket2 0x660⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x11, extendPacket2 0x1e0⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x12, extendPacket2 0x2a8⟩,
      ⟨extendPacket2 0x23, extendPacket2 0x19, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x6d, extendPacket2 0xe, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x70e⟩,
      ⟨0, 2, extendPacket2 0x5a6⟩,
      ⟨0, 3, extendPacket2 0x10f⟩,
      ⟨0, 4, extendPacket2 0x5c6⟩,
      ⟨1, 2, extendPacket2 0x239⟩,
      ⟨1, 3, extendPacket2 0x91⟩,
      ⟨1, 4, extendPacket2 0x239⟩,
      ⟨2, 3, extendPacket2 0x8f⟩,
      ⟨3, 4, extendPacket2 0x4a9⟩]⟩,
    ⟨4, [
      ⟨extendPacket2 0x16, extendPacket2 0x3, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x18, extendPacket2 0x4, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x42, extendPacket2 0x5, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x21, extendPacket2 0xc, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x7b, extendPacket2 0xd, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x1e00⟩,
      ⟨0, 2, extendPacket2 0x3e05⟩,
      ⟨0, 3, extendPacket2 0x181f⟩,
      ⟨2, 3, extendPacket2 0x1e⟩]⟩,
    ⟨4, [
      ⟨extendPacket2 0x4c, extendPacket2 0x2, extendPacket2 0x198⟩,
      ⟨extendPacket2 0x75, extendPacket2 0xa, extendPacket2 0x2211⟩,
      ⟨extendPacket2 0x35, extendPacket2 0x1a, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0x6f, extendPacket2 0x1b, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x3b, extendPacket2 0x1d, extendPacket2 0x8a2⟩], [
      ⟨0, 1, extendPacket2 0x807⟩,
      ⟨0, 2, extendPacket2 0x2aaa⟩,
      ⟨0, 3, extendPacket2 0x2715⟩,
      ⟨0, 4, extendPacket2 0x3b9⟩,
      ⟨1, 3, extendPacket2 0x2a8⟩,
      ⟨1, 4, extendPacket2 0x239⟩,
      ⟨2, 4, extendPacket2 0x2222⟩,
      ⟨3, 4, extendPacket2 0x601⟩]⟩,
    ⟨4, [
      ⟨extendPacket2 0x2, extendPacket2 0x15, extendPacket2 0x4224⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x16, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x39, extendPacket2 0x8, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x58, extendPacket2 0x14, extendPacket2 0x10a4⟩], [
      ⟨0, 1, extendPacket2 0x1801⟩,
      ⟨0, 2, extendPacket2 0x4a24⟩,
      ⟨0, 3, extendPacket2 0xa20⟩,
      ⟨0, 4, extendPacket2 0xab1⟩,
      ⟨1, 2, extendPacket2 0x6001⟩,
      ⟨2, 3, extendPacket2 0x208a⟩,
      ⟨2, 4, extendPacket2 0x201b⟩]⟩,
    ⟨4, [
      ⟨extendPacket2 0x5a, extendPacket2 0x1, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x63, extendPacket2 0x9, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0xb, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x79, extendPacket2 0x18, extendPacket2 0x2d00⟩], [
      ⟨0, 1, extendPacket2 0x426⟩,
      ⟨0, 3, extendPacket2 0x3f14⟩,
      ⟨0, 4, extendPacket2 0xf98⟩,
      ⟨1, 3, extendPacket2 0x91⟩,
      ⟨2, 4, extendPacket2 0x201b⟩,
      ⟨3, 4, extendPacket2 0x68e⟩]⟩,
    ⟨4, [
      ⟨extendPacket2 0x37, extendPacket2 0xf, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x61, extendPacket2 0x1c, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x2d, extendPacket2 0x1e, extendPacket2 0x120c⟩,
      ⟨extendPacket2 0x77, extendPacket2 0x1f, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x1089⟩,
      ⟨0, 2, extendPacket2 0x6001⟩,
      ⟨0, 3, extendPacket2 0x2695⟩,
      ⟨0, 4, extendPacket2 0x896⟩,
      ⟨1, 2, extendPacket2 0x4004⟩,
      ⟨1, 3, extendPacket2 0x91⟩,
      ⟨1, 4, extendPacket2 0x1e⟩,
      ⟨3, 4, extendPacket2 0x68e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440
