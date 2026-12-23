import Levine.ChartWalshData.SignedPivot3_1165Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x33, 0x3d], 5, ![
    ⟨extendPacket1 0x11, extendPacket1 0x5561⟩,
    ⟨extendPacket1 0x3c, extendPacket1 0x688⟩,
    ⟨extendPacket1 0x2a, extendPacket1 0x18a2⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x170⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x2844⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11, extendPacket1 0x1, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x4, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x6, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x7, extendPacket1 0x7, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x9, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0xc, extendPacket1 0xa, extendPacket1 0x78⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0xb, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x7fc⟩,
      ⟨0, 2, extendPacket1 0x1147⟩,
      ⟨0, 3, extendPacket1 0x545e⟩,
      ⟨1, 2, extendPacket1 0xcb6⟩,
      ⟨1, 3, extendPacket1 0x33⟩,
      ⟨2, 3, extendPacket1 0xec⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xb, extendPacket1 0xd, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x2d, extendPacket1 0x3, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0x26, extendPacket1 0xe, extendPacket1 0x140a⟩], [
      ⟨0, 1, extendPacket1 0x409⟩,
      ⟨0, 2, extendPacket1 0x1003⟩,
      ⟨0, 3, extendPacket1 0x1003⟩,
      ⟨1, 2, extendPacket1 0x8a⟩,
      ⟨1, 3, extendPacket1 0x8a⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1a, extendPacket1 0xc, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x51, extendPacket1 0x11, extendPacket1 0x924⟩,
      ⟨extendPacket1 0x6d, extendPacket1 0x13, extendPacket1 0x10a4⟩], [
      ⟨0, 1, extendPacket1 0x1056⟩,
      ⟨0, 2, extendPacket1 0x1da4⟩,
      ⟨0, 3, extendPacket1 0x1528⟩,
      ⟨0, 4, extendPacket1 0x1528⟩,
      ⟨1, 2, extendPacket1 0x4b0⟩,
      ⟨1, 3, extendPacket1 0x483⟩,
      ⟨1, 4, extendPacket1 0x4d6⟩,
      ⟨2, 3, extendPacket1 0x860⟩,
      ⟨2, 4, extendPacket1 0x860⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 1165 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1165 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 1165 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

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

end Levine.ChartWalshPrice.SignedPivot3_1165
