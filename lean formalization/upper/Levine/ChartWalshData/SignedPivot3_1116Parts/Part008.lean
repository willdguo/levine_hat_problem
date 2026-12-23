import Levine.ChartWalshData.SignedPivot3_1116Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x7c], 6, ![
    ⟨extendPacket5 0x61, extendPacket5 0x5041⟩,
    ⟨extendPacket5 0x52, extendPacket5 0x6202⟩,
    ⟨extendPacket5 0x3c, extendPacket5 0x688⟩,
    ⟨extendPacket5 0x28, extendPacket5 0x7ec4⟩,
    ⟨extendPacket5 0x48, extendPacket5 0x7bd0⟩,
    ⟨extendPacket5 0x78, extendPacket5 0x7aa0⟩], [
    ⟨16, [
      ⟨extendPacket5 0x14, extendPacket5 0xc, extendPacket5 0x3048⟩,
      ⟨extendPacket5 0x75, extendPacket5 0xd, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x15, extendPacket5 0x909⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x19, extendPacket5 0x1144⟩], [
      ⟨0, 1, extendPacket5 0x2208⟩,
      ⟨0, 2, extendPacket5 0x125e⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨0, 4, extendPacket5 0x50eb⟩,
      ⟨1, 3, extendPacket5 0x4209⟩,
      ⟨1, 4, extendPacket5 0x4209⟩,
      ⟨2, 3, extendPacket5 0x23e⟩,
      ⟨2, 4, extendPacket5 0x32e⟩,
      ⟨3, 4, extendPacket5 0x924⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xe, extendPacket5 0x1e, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x21, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x26, extendPacket5 0xa0a⟩], [
      ⟨0, 1, extendPacket5 0x2208⟩,
      ⟨0, 3, extendPacket5 0x888⟩,
      ⟨1, 2, extendPacket5 0x22b4⟩,
      ⟨1, 3, extendPacket5 0x28eb⟩,
      ⟨1, 4, extendPacket5 0x2063⟩,
      ⟨1, 5, extendPacket5 0x208a⟩,
      ⟨2, 3, extendPacket5 0xe9⟩,
      ⟨2, 4, extendPacket5 0xe9⟩,
      ⟨2, 5, extendPacket5 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1a, extendPacket5 0x12, extendPacket5 0x10c2⟩,
      ⟨extendPacket5 0x2, extendPacket5 0x2a, extendPacket5 0x4242⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x2d, extendPacket5 0x5280⟩], [
      ⟨0, 1, extendPacket5 0x523c⟩,
      ⟨0, 2, extendPacket5 0x5002⟩,
      ⟨0, 3, extendPacket5 0x1060⟩,
      ⟨0, 4, extendPacket5 0x1060⟩,
      ⟨0, 5, extendPacket5 0x10dc⟩,
      ⟨1, 3, extendPacket5 0x26b⟩,
      ⟨1, 4, extendPacket5 0x26b⟩,
      ⟨1, 5, extendPacket5 0x282⟩,
      ⟨2, 3, extendPacket5 0x282⟩,
      ⟨2, 4, extendPacket5 0x282⟩,
      ⟨2, 5, extendPacket5 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xf, extendPacket5 0x7, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0xb, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x425c⟩,
      ⟨0, 2, extendPacket5 0x42b5⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨1, 2, extendPacket5 0x4037⟩,
      ⟨1, 3, extendPacket5 0x4062⟩,
      ⟨2, 3, extendPacket5 0x4b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3, extendPacket5 0x33, extendPacket5 0x330⟩,
      ⟨extendPacket5 0xc, extendPacket5 0x34, extendPacket5 0x330⟩], [
      ⟨0, 2, extendPacket5 0x42e0⟩,
      ⟨0, 4, extendPacket5 0x110⟩,
      ⟨0, 5, extendPacket5 0xbc⟩,
      ⟨1, 2, extendPacket5 0x42b5⟩,
      ⟨1, 4, extendPacket5 0x110⟩,
      ⟨1, 5, extendPacket5 0xbc⟩,
      ⟨2, 3, extendPacket5 0x861⟩,
      ⟨2, 4, extendPacket5 0x110⟩,
      ⟨2, 5, extendPacket5 0x834⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x18, extendPacket5 0x38, extendPacket5 0x3300⟩,
      ⟨extendPacket5 0x17, extendPacket5 0x3f, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x33, extendPacket5 0x3, extendPacket5 0x3003⟩], [
      ⟨0, 1, extendPacket5 0x3268⟩,
      ⟨0, 2, extendPacket5 0x55⟩,
      ⟨0, 3, extendPacket5 0x1089⟩,
      ⟨0, 4, extendPacket5 0x1125⟩,
      ⟨0, 5, extendPacket5 0x1089⟩,
      ⟨1, 2, extendPacket5 0x282⟩,
      ⟨1, 3, extendPacket5 0x2063⟩,
      ⟨1, 4, extendPacket5 0x2126⟩,
      ⟨1, 5, extendPacket5 0x208a⟩,
      ⟨2, 4, extendPacket5 0x145⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x6e, extendPacket5 0x6, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x28, extendPacket5 0x8, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x46, extendPacket5 0xe, extendPacket5 0xa0a⟩], [
      ⟨1, 2, extendPacket5 0x22b4⟩,
      ⟨1, 3, extendPacket5 0x2802⟩,
      ⟨2, 3, extendPacket5 0x888⟩]⟩]⟩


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
theorem packet5_ok : packet5.valid 3 1116 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1116 ledger0.rates packet5 = true)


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
def block5 : Section.Block 3 1116 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116
