import Levine.ChartWalshData.SignedPivot3_370Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x76], 6, ![
    ⟨extendPacket6 0x51, extendPacket6 0x5061⟩,
    ⟨extendPacket6 0x22, extendPacket6 0x6602⟩,
    ⟨extendPacket6 0x8, extendPacket6 0x7f80⟩,
    ⟨extendPacket6 0x60, extendPacket6 0x544⟩,
    ⟨extendPacket6 0x30, extendPacket6 0x70⟩,
    ⟨extendPacket6 0x74, extendPacket6 0x7d28⟩], [
    ⟨16, [
      ⟨extendPacket6 0x7c, extendPacket6 0x24, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x28, extendPacket6 0x1860⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x31, extendPacket6 0x909⟩,
      ⟨extendPacket6 0x4c, extendPacket6 0x34, extendPacket6 0x2d0⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x35, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x3e, extendPacket6 0x198⟩], [
      ⟨0, 2, extendPacket6 0x198d⟩,
      ⟨0, 3, extendPacket6 0x51e2⟩,
      ⟨0, 4, extendPacket6 0x506e⟩,
      ⟨0, 5, extendPacket6 0x1e0⟩,
      ⟨1, 2, extendPacket6 0x18c⟩,
      ⟨1, 3, extendPacket6 0x4209⟩,
      ⟨1, 4, extendPacket6 0x4230⟩,
      ⟨1, 5, extendPacket6 0x39⟩,
      ⟨2, 3, extendPacket6 0xbd3⟩,
      ⟨2, 4, extendPacket6 0x888⟩,
      ⟨2, 5, extendPacket6 0x39⟩,
      ⟨3, 4, extendPacket6 0x39⟩,
      ⟨3, 5, extendPacket6 0x39⟩,
      ⟨4, 5, extendPacket6 0x6c⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x22, extendPacket6 0x2, extendPacket6 0x6600⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0x6, extendPacket6 0x1980⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x12, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x16, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x19, extendPacket6 0x5500⟩], [
      ⟨0, 1, extendPacket6 0x16d0⟩,
      ⟨0, 2, extendPacket6 0x5360⟩,
      ⟨0, 3, extendPacket6 0x5002⟩,
      ⟨0, 4, extendPacket6 0x5002⟩,
      ⟨1, 2, extendPacket6 0x4107⟩,
      ⟨1, 3, extendPacket6 0x659⟩,
      ⟨1, 4, extendPacket6 0x2404⟩,
      ⟨2, 3, extendPacket6 0x35b⟩,
      ⟨2, 4, extendPacket6 0xb86⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x8, extendPacket6 0x4, extendPacket6 0x780⟩,
      ⟨extendPacket6 0x13, extendPacket6 0xb, extendPacket6 0x303⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0xf, extendPacket6 0x483⟩], [
      ⟨0, 1, extendPacket6 0x16d0⟩,
      ⟨0, 2, extendPacket6 0x1d9⟩,
      ⟨1, 2, extendPacket6 0x1387⟩,
      ⟨1, 3, extendPacket6 0x659⟩,
      ⟨2, 3, extendPacket6 0x1d9⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x9, extendPacket6 0x1d, extendPacket6 0x2d0⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0x2c, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x3a, extendPacket6 0x618⟩], [
      ⟨0, 2, extendPacket6 0x282⟩,
      ⟨0, 3, extendPacket6 0x1e0⟩,
      ⟨0, 4, extendPacket6 0x40b2⟩,
      ⟨0, 5, extendPacket6 0x1e0⟩,
      ⟨1, 2, extendPacket6 0x60c⟩,
      ⟨1, 4, extendPacket6 0x443c⟩,
      ⟨1, 5, extendPacket6 0x39⟩,
      ⟨2, 4, extendPacket6 0x1b5⟩,
      ⟨2, 5, extendPacket6 0x2bb⟩,
      ⟨3, 4, extendPacket6 0x1e0⟩,
      ⟨4, 5, extendPacket6 0x39⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x7, extendPacket6 0x23, extendPacket6 0x4b⟩,
      ⟨extendPacket6 0xf, extendPacket6 0x27, extendPacket6 0x4b⟩], [
      ⟨0, 1, extendPacket6 0x5280⟩,
      ⟨0, 2, extendPacket6 0x4265⟩,
      ⟨1, 2, extendPacket6 0x5002⟩,
      ⟨2, 5, extendPacket6 0x39⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x45, extendPacket6 0x29, extendPacket6 0x2805⟩,
      ⟨extendPacket6 0x31, extendPacket6 0x9, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x42, extendPacket6 0xa, extendPacket6 0x6006⟩,
      ⟨extendPacket6 0x4a, extendPacket6 0xe, extendPacket6 0x1806⟩], [
      ⟨0, 1, extendPacket6 0x32b8⟩,
      ⟨0, 2, extendPacket6 0x5a64⟩,
      ⟨0, 5, extendPacket6 0x55⟩,
      ⟨1, 2, extendPacket6 0x4803⟩,
      ⟨1, 5, extendPacket6 0x2231⟩,
      ⟨2, 3, extendPacket6 0x55⟩,
      ⟨2, 5, extendPacket6 0xa33⟩,
      ⟨3, 5, extendPacket6 0x55⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 370 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 370 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 370 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370
