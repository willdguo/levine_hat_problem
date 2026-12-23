import Levine.ChartWalshData.SignedPivot4_488Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 488 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 488 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 488 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488


namespace Levine.ChartWalshPrice.SignedPivot4_488

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket5 0x91, extendPacket5 0x4401⟩,
    ⟨extendPacket5 0xf2, extendPacket5 0x7402⟩,
    ⟨extendPacket5 0x24, extendPacket5 0x7848⟩,
    ⟨extendPacket5 0x48, extendPacket5 0x7c80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x4⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x1250⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x300⟩,
    ⟨extendPacket5 0xe0, extendPacket5 0x1260⟩], [
    ⟨16, [
      ⟨extendPacket5 0x24, extendPacket5 0x4, extendPacket5 0x4848⟩,
      ⟨extendPacket5 0x48, extendPacket5 0x8, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0xf, extendPacket5 0xf, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0x51, extendPacket5 0x21, extendPacket5 0x4411⟩,
      ⟨extendPacket5 0x32, extendPacket5 0x22, extendPacket5 0x4242⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x26, extendPacket5 0x1212⟩], [
      ⟨0, 1, extendPacket5 0x1439⟩,
      ⟨0, 2, extendPacket5 0x4fb⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨0, 5, extendPacket5 0x4fb⟩,
      ⟨1, 2, extendPacket5 0x5c3a⟩,
      ⟨1, 3, extendPacket5 0x1cb1⟩,
      ⟨1, 5, extendPacket5 0x78⟩,
      ⟨2, 3, extendPacket5 0x888⟩,
      ⟨2, 5, extendPacket5 0x13f2⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3b, extendPacket5 0x1b, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x47, extendPacket5 0x942⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x48, extendPacket5 0x1980⟩,
      ⟨extendPacket5 0x35, extendPacket5 0x65, extendPacket5 0x909⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x71, extendPacket5 0x550⟩,
      ⟨extendPacket5 0x46, extendPacket5 0x76, extendPacket5 0x1818⟩], [
      ⟨0, 1, extendPacket5 0x1439⟩,
      ⟨0, 2, extendPacket5 0x1439⟩,
      ⟨0, 3, extendPacket5 0x483⟩,
      ⟨0, 4, extendPacket5 0x483⟩,
      ⟨0, 5, extendPacket5 0x7b3⟩,
      ⟨0, 6, extendPacket5 0x7b3⟩,
      ⟨1, 2, extendPacket5 0x10ba⟩,
      ⟨1, 3, extendPacket5 0x10ba⟩,
      ⟨1, 4, extendPacket5 0x10ba⟩,
      ⟨1, 5, extendPacket5 0x3378⟩,
      ⟨1, 6, extendPacket5 0x7b3⟩,
      ⟨2, 3, extendPacket5 0xc73⟩,
      ⟨2, 4, extendPacket5 0x888⟩,
      ⟨2, 5, extendPacket5 0x20f2⟩,
      ⟨3, 4, extendPacket5 0x483⟩,
      ⟨3, 5, extendPacket5 0x348⟩,
      ⟨3, 6, extendPacket5 0x7b3⟩,
      ⟨4, 5, extendPacket5 0x348⟩,
      ⟨4, 6, extendPacket5 0x330⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x6c, extendPacket5 0xc, extendPacket5 0x4c8⟩,
      ⟨extendPacket5 0x1f, extendPacket5 0x1f, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0x3d, extendPacket5 0x2d, extendPacket5 0x4209⟩,
      ⟨extendPacket5 0x41, extendPacket5 0x31, extendPacket5 0x5050⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x36, extendPacket5 0x618⟩], [
      ⟨0, 1, extendPacket5 0x1439⟩,
      ⟨0, 2, extendPacket5 0x5c42⟩,
      ⟨0, 3, extendPacket5 0x4c80⟩,
      ⟨0, 4, extendPacket5 0x408b⟩,
      ⟨0, 5, extendPacket5 0x7b3⟩,
      ⟨1, 2, extendPacket5 0x8f0⟩,
      ⟨1, 3, extendPacket5 0x888⟩,
      ⟨1, 5, extendPacket5 0x3378⟩,
      ⟨2, 3, extendPacket5 0x1439⟩,
      ⟨2, 5, extendPacket5 0x20f2⟩,
      ⟨3, 4, extendPacket5 0x483⟩,
      ⟨3, 5, extendPacket5 0x348⟩,
      ⟨4, 5, extendPacket5 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2b, extendPacket5 0xb, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0x34, extendPacket5 0x14, extendPacket5 0x4848⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x32, extendPacket5 0x6600⟩,
      ⟨extendPacket5 0x9, extendPacket5 0x39, extendPacket5 0x2d0⟩,
      ⟨extendPacket5 0x4e, extendPacket5 0x3e, extendPacket5 0x6018⟩], [
      ⟨0, 1, extendPacket5 0x4408⟩,
      ⟨0, 2, extendPacket5 0x8f0⟩,
      ⟨0, 4, extendPacket5 0x4408⟩,
      ⟨0, 5, extendPacket5 0x330⟩,
      ⟨1, 2, extendPacket5 0x2409⟩,
      ⟨1, 3, extendPacket5 0x2c81⟩,
      ⟨1, 4, extendPacket5 0x1439⟩,
      ⟨1, 5, extendPacket5 0x330⟩,
      ⟨2, 3, extendPacket5 0xc0b⟩,
      ⟨2, 4, extendPacket5 0x1832⟩,
      ⟨2, 5, extendPacket5 0x78⟩,
      ⟨3, 4, extendPacket5 0x483⟩,
      ⟨3, 5, extendPacket5 0x7cb⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x58, extendPacket5 0x18, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0x2d, extendPacket5 0x3d, extendPacket5 0x5280⟩,
      ⟨extendPacket5 0x23, extendPacket5 0x43, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x11, extendPacket5 0x61, extendPacket5 0x1111⟩,
      ⟨extendPacket5 0x56, extendPacket5 0x66, extendPacket5 0xc12⟩], [
      ⟨0, 1, extendPacket5 0x408b⟩,
      ⟨0, 2, extendPacket5 0x8f0⟩,
      ⟨0, 3, extendPacket5 0x888⟩,
      ⟨0, 5, extendPacket5 0x40f3⟩,
      ⟨1, 2, extendPacket5 0x5c42⟩,
      ⟨1, 3, extendPacket5 0x1439⟩,
      ⟨1, 4, extendPacket5 0x1439⟩,
      ⟨1, 5, extendPacket5 0x20f2⟩,
      ⟨1, 6, extendPacket5 0x1709⟩,
      ⟨2, 3, extendPacket5 0x8f0⟩,
      ⟨2, 4, extendPacket5 0x8f0⟩,
      ⟨2, 5, extendPacket5 0x2b32⟩,
      ⟨2, 6, extendPacket5 0x8f0⟩,
      ⟨3, 5, extendPacket5 0x7cb⟩,
      ⟨4, 5, extendPacket5 0x348⟩,
      ⟨5, 6, extendPacket5 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x47, extendPacket5 0x7, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x29, extendPacket5 0x891⟩,
      ⟨extendPacket5 0x5e, extendPacket5 0x2e, extendPacket5 0x4092⟩], [
      ⟨0, 1, extendPacket5 0x408b⟩,
      ⟨0, 2, extendPacket5 0x40f3⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨0, 5, extendPacket5 0x40f3⟩,
      ⟨1, 2, extendPacket5 0x4c80⟩,
      ⟨1, 3, extendPacket5 0x10ba⟩,
      ⟨1, 5, extendPacket5 0x10ba⟩,
      ⟨2, 3, extendPacket5 0x1cb1⟩,
      ⟨2, 5, extendPacket5 0x1832⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x57, extendPacket5 0x17, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x59, extendPacket5 0x69, extendPacket5 0x891⟩,
      ⟨extendPacket5 0x1e, extendPacket5 0x6e, extendPacket5 0x4092⟩], [
      ⟨0, 1, extendPacket5 0x408b⟩,
      ⟨0, 2, extendPacket5 0x40f3⟩,
      ⟨0, 3, extendPacket5 0x408b⟩,
      ⟨0, 4, extendPacket5 0x408b⟩,
      ⟨0, 5, extendPacket5 0x40f3⟩,
      ⟨0, 6, extendPacket5 0x408b⟩,
      ⟨1, 2, extendPacket5 0x4c80⟩,
      ⟨1, 3, extendPacket5 0x10ba⟩,
      ⟨1, 4, extendPacket5 0x10ba⟩,
      ⟨1, 5, extendPacket5 0x10ba⟩,
      ⟨1, 6, extendPacket5 0x10ba⟩,
      ⟨2, 3, extendPacket5 0x1cb1⟩,
      ⟨2, 4, extendPacket5 0x1832⟩,
      ⟨2, 5, extendPacket5 0x1832⟩,
      ⟨2, 6, extendPacket5 0x1832⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_488
