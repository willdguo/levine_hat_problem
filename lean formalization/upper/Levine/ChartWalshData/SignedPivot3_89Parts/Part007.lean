import Levine.ChartWalshData.SignedPivot3_89Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_89

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 89 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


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
theorem paid3 : Section.Scores.paid block3 = true :=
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
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x28], 6, ![
    ⟨extendPacket4 0x39, extendPacket4 0x2a81⟩,
    ⟨extendPacket4 0x7a, extendPacket4 0xea2⟩,
    ⟨extendPacket4 0x2c, extendPacket4 0x7a8⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1710⟩,
    ⟨extendPacket4 0x68, extendPacket4 0x68c0⟩], [
    ⟨16, [
      ⟨extendPacket4 0x39, extendPacket4 0x1, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x2c, extendPacket4 0x4, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x5, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x13, extendPacket4 0x2121⟩], [
      ⟨0, 1, extendPacket4 0x2041⟩,
      ⟨0, 2, extendPacket4 0x1f9⟩,
      ⟨0, 4, extendPacket4 0x2389⟩,
      ⟨1, 2, extendPacket4 0x971⟩,
      ⟨1, 4, extendPacket4 0xe1⟩,
      ⟨2, 4, extendPacket4 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x29, extendPacket4 0x9, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x5, extendPacket4 0xd, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x16, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x17, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0xa93⟩,
      ⟨0, 2, extendPacket4 0x2bca⟩,
      ⟨0, 3, extendPacket4 0xa93⟩,
      ⟨0, 4, extendPacket4 0xb8b⟩,
      ⟨1, 2, extendPacket4 0x118⟩,
      ⟨1, 3, extendPacket4 0x430⟩,
      ⟨1, 4, extendPacket4 0x528⟩,
      ⟨2, 3, extendPacket4 0x2a⟩,
      ⟨2, 4, extendPacket4 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2a, extendPacket4 0x1a, extendPacket4 0x1122⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x1b, extendPacket4 0x330⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x1e, extendPacket4 0x1212⟩], [
      ⟨0, 2, extendPacket4 0xa72⟩,
      ⟨0, 4, extendPacket4 0x118⟩,
      ⟨1, 2, extendPacket4 0x843⟩,
      ⟨2, 4, extendPacket4 0x1010⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x12, extendPacket4 0x22, extendPacket4 0x4422⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x23, extendPacket4 0x4422⟩], [
      ⟨0, 1, extendPacket4 0x24ba⟩,
      ⟨0, 5, extendPacket4 0x4290⟩,
      ⟨1, 5, extendPacket4 0x2291⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7, extendPacket4 0x27, extendPacket4 0x4242⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x2a, extendPacket4 0x4242⟩], [
      ⟨0, 1, extendPacket4 0x2a⟩,
      ⟨0, 2, extendPacket4 0xa72⟩,
      ⟨0, 3, extendPacket4 0x2d0⟩,
      ⟨0, 5, extendPacket4 0x4040⟩,
      ⟨1, 2, extendPacket4 0x843⟩,
      ⟨1, 3, extendPacket4 0xcb⟩,
      ⟨2, 5, extendPacket4 0x4040⟩,
      ⟨3, 5, extendPacket4 0x4040⟩]⟩]⟩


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
theorem packet4_ok : packet4.valid 3 89 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 89 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_89
