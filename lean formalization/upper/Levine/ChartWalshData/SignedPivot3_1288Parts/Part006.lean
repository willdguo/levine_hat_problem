import Levine.ChartWalshData.SignedPivot3_1288Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x44], 6, ![
    ⟨extendPacket2 0x11, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0x22, extendPacket2 0x6742⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x124⟩,
    ⟨extendPacket2 0x30, extendPacket2 0x170⟩,
    ⟨extendPacket2 0x54, extendPacket2 0x5008⟩], [
    ⟨16, [
      ⟨extendPacket2 0x3, extendPacket2 0x13, extendPacket2 0x33⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x17, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x139c⟩,
      ⟨0, 2, extendPacket2 0x315⟩,
      ⟨1, 2, extendPacket2 0x111e⟩,
      ⟨2, 4, extendPacket2 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1, extendPacket2 0x19, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x1d, extendPacket2 0x55⟩], [
      ⟨0, 1, extendPacket2 0x139c⟩,
      ⟨0, 2, extendPacket2 0x315⟩,
      ⟨1, 2, extendPacket2 0x114c⟩,
      ⟨2, 3, extendPacket2 0x34⟩,
      ⟨2, 4, extendPacket2 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x19, extendPacket2 0x5, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0x6, extendPacket2 0x10c2⟩,
      ⟨extendPacket2 0x2, extendPacket2 0xa, extendPacket2 0x4242⟩,
      ⟨extendPacket2 0x31, extendPacket2 0x9, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x39, extendPacket2 0xd, extendPacket2 0x2805⟩], [
      ⟨0, 1, extendPacket2 0x43cc⟩,
      ⟨0, 2, extendPacket2 0x1089⟩,
      ⟨0, 3, extendPacket2 0x112a⟩,
      ⟨0, 4, extendPacket2 0x66⟩,
      ⟨1, 2, extendPacket2 0x13ce⟩,
      ⟨1, 3, extendPacket2 0x2252⟩,
      ⟨2, 3, extendPacket2 0x917⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x11, extendPacket2 0x1, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0xa, extendPacket2 0xe, extendPacket2 0x10c2⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x2, extendPacket2 0x4242⟩,
      ⟨extendPacket2 0x13, extendPacket2 0xb, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0xf, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x46d8⟩,
      ⟨0, 2, extendPacket2 0x159d⟩,
      ⟨0, 3, extendPacket2 0x112a⟩,
      ⟨0, 4, extendPacket2 0x66⟩,
      ⟨1, 2, extendPacket2 0x114c⟩,
      ⟨1, 3, extendPacket2 0x653⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x12, extendPacket2 0x12, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0x38, extendPacket2 0x14, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x16, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0x23, extendPacket2 0x1b, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x1f, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x61cc⟩,
      ⟨0, 2, extendPacket2 0x5481⟩,
      ⟨0, 3, extendPacket2 0x112a⟩,
      ⟨0, 4, extendPacket2 0x66⟩,
      ⟨1, 2, extendPacket2 0x391c⟩,
      ⟨1, 3, extendPacket2 0x2401⟩,
      ⟨2, 3, extendPacket2 0x1a3⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x33, extendPacket2 0x3, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x3b, extendPacket2 0x7, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x7080⟩,
      ⟨0, 2, extendPacket2 0x1809⟩,
      ⟨1, 2, extendPacket2 0x2802⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x28, extendPacket2 0xc, extendPacket2 0x4c80⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x11, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0x29, extendPacket2 0x15, extendPacket2 0x891⟩], [
      ⟨0, 1, extendPacket2 0x2d0⟩,
      ⟨0, 2, extendPacket2 0x4f9d⟩,
      ⟨0, 3, extendPacket2 0x4128⟩,
      ⟨0, 4, extendPacket2 0x446e⟩,
      ⟨1, 3, extendPacket2 0x601⟩,
      ⟨2, 3, extendPacket2 0xba1⟩,
      ⟨2, 4, extendPacket2 0x8b4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 1288 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1288 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 1288 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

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

end Levine.ChartWalshPrice.SignedPivot3_1288
