import Levine.ChartWalshData.SignedPivot3_786Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x16], 6, ![
    ⟨extendPacket5 0x21, extendPacket5 0x5431⟩,
    ⟨extendPacket5 0x12, extendPacket5 0x6672⟩,
    ⟨extendPacket5 0x68, extendPacket5 0x1480⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x6a64⟩,
    ⟨extendPacket5 0x54, extendPacket5 0x1208⟩,
    ⟨extendPacket5 0x60, extendPacket5 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket5 0x12, extendPacket5 0x2, extendPacket5 0x2442⟩,
      ⟨extendPacket5 0x52, extendPacket5 0xa, extendPacket5 0xc12⟩,
      ⟨extendPacket5 0x9, extendPacket5 0xd, extendPacket5 0x2d0⟩,
      ⟨extendPacket5 0x60, extendPacket5 0x20, extendPacket5 0x4b00⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x24, extendPacket5 0x6180⟩], [
      ⟨0, 1, extendPacket5 0x1730⟩,
      ⟨0, 2, extendPacket5 0x4584⟩,
      ⟨0, 3, extendPacket5 0x72⟩,
      ⟨0, 5, extendPacket5 0x490⟩,
      ⟨1, 2, extendPacket5 0x3559⟩,
      ⟨1, 3, extendPacket5 0x72⟩,
      ⟨1, 5, extendPacket5 0x2811⟩,
      ⟨2, 3, extendPacket5 0x483⟩,
      ⟨2, 5, extendPacket5 0x78d⟩,
      ⟨3, 5, extendPacket5 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x49, extendPacket5 0x5, extendPacket5 0x40a1⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0xf, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x18, extendPacket5 0x2828⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x31, extendPacket5 0x2409⟩], [
      ⟨0, 1, extendPacket5 0x6328⟩,
      ⟨0, 2, extendPacket5 0x13⟩,
      ⟨0, 3, extendPacket5 0x4810⟩,
      ⟨0, 4, extendPacket5 0x78d⟩,
      ⟨0, 5, extendPacket5 0x483⟩,
      ⟨1, 2, extendPacket5 0x490⟩,
      ⟨1, 3, extendPacket5 0x2b38⟩,
      ⟨1, 5, extendPacket5 0x2208⟩,
      ⟨2, 3, extendPacket5 0xda0⟩,
      ⟨3, 4, extendPacket5 0x329⟩,
      ⟨4, 5, extendPacket5 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xf, extendPacket5 0x17, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x13, extendPacket5 0x2b, extendPacket5 0x3003⟩], [
      ⟨0, 1, extendPacket5 0x1704⟩,
      ⟨0, 2, extendPacket5 0x1419⟩,
      ⟨0, 3, extendPacket5 0x1089⟩,
      ⟨0, 4, extendPacket5 0x1387⟩,
      ⟨0, 5, extendPacket5 0x1089⟩,
      ⟨1, 2, extendPacket5 0x351f⟩,
      ⟨1, 3, extendPacket5 0x2802⟩,
      ⟨1, 4, extendPacket5 0x2106⟩,
      ⟨1, 5, extendPacket5 0x2802⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1a, extendPacket5 0x26, extendPacket5 0x10c2⟩,
      ⟨extendPacket5 0x1c, extendPacket5 0x3c, extendPacket5 0x2a8⟩,
      ⟨extendPacket5 0x3a, extendPacket5 0xe, extendPacket5 0x1806⟩,
      ⟨extendPacket5 0x46, extendPacket5 0x12, extendPacket5 0x6060⟩,
      ⟨extendPacket5 0x35, extendPacket5 0x19, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x27, extendPacket5 0x1b, extendPacket5 0x4209⟩], [
      ⟨0, 1, extendPacket5 0x31c9⟩,
      ⟨0, 2, extendPacket5 0x34⟩,
      ⟨0, 3, extendPacket5 0x5c5c⟩,
      ⟨0, 4, extendPacket5 0x7aa⟩,
      ⟨0, 5, extendPacket5 0x10ae⟩,
      ⟨1, 2, extendPacket5 0x10dc⟩,
      ⟨1, 3, extendPacket5 0x2836⟩,
      ⟨1, 4, extendPacket5 0x348⟩,
      ⟨1, 5, extendPacket5 0x46⟩,
      ⟨2, 3, extendPacket5 0xd87⟩,
      ⟨2, 4, extendPacket5 0x78d⟩,
      ⟨3, 4, extendPacket5 0x27⟩,
      ⟨4, 5, extendPacket5 0xa0a⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x67, extendPacket5 0x13, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x1d, extendPacket5 0x15, extendPacket5 0x5280⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x1a, extendPacket5 0x120c⟩,
      ⟨extendPacket5 0xe, extendPacket5 0x3e, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x5b, extendPacket5 0x7, extendPacket5 0x20c1⟩], [
      ⟨0, 1, extendPacket5 0x67ca⟩,
      ⟨0, 2, extendPacket5 0x142d⟩,
      ⟨0, 3, extendPacket5 0x51c8⟩,
      ⟨0, 4, extendPacket5 0x7b9⟩,
      ⟨0, 5, extendPacket5 0x422e⟩,
      ⟨1, 2, extendPacket5 0x7cb⟩,
      ⟨1, 3, extendPacket5 0x2802⟩,
      ⟨1, 4, extendPacket5 0x32d4⟩,
      ⟨1, 5, extendPacket5 0x2802⟩,
      ⟨2, 3, extendPacket5 0x27⟩,
      ⟨2, 4, extendPacket5 0x483⟩,
      ⟨3, 4, extendPacket5 0x329⟩,
      ⟨3, 5, extendPacket5 0x27⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1, extendPacket5 0x29, extendPacket5 0x1144⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x33, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x33, extendPacket5 0x3, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x40, extendPacket5 0x8, extendPacket5 0x2244⟩], [
      ⟨0, 1, extendPacket5 0x2208⟩,
      ⟨0, 3, extendPacket5 0x10dc⟩,
      ⟨0, 4, extendPacket5 0x27⟩,
      ⟨0, 5, extendPacket5 0x1089⟩,
      ⟨1, 3, extendPacket5 0x2811⟩,
      ⟨1, 4, extendPacket5 0x1387⟩,
      ⟨1, 5, extendPacket5 0x942⟩,
      ⟨3, 4, extendPacket5 0x923⟩,
      ⟨3, 5, extendPacket5 0x30e⟩,
      ⟨4, 5, extendPacket5 0x904⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x21, extendPacket5 0x1, extendPacket5 0x4411⟩,
      ⟨extendPacket5 0x61, extendPacket5 0x9, extendPacket5 0x2211⟩,
      ⟨extendPacket5 0x28, extendPacket5 0xc, extendPacket5 0x6600⟩], [
      ⟨0, 1, extendPacket5 0x3644⟩,
      ⟨0, 2, extendPacket5 0x4114⟩,
      ⟨0, 3, extendPacket5 0x45d1⟩,
      ⟨1, 2, extendPacket5 0x3611⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 786 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 786 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 786 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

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

end Levine.ChartWalshPrice.SignedPivot3_786
