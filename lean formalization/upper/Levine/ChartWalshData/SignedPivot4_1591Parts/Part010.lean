import Levine.ChartWalshData.SignedPivot4_1591Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1591 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1591 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1591 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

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

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 8 1 [0x640046], 7, ![
    ⟨extendPacket5 0x710031, extendPacket5 0x5f115501⟩,
    ⟨extendPacket5 0xf200f2, extendPacket5 0x5f025f02⟩,
    ⟨extendPacket5 0x80008, extendPacket5 0x7f807f80⟩,
    ⟨extendPacket5 0x100010, extendPacket5 0x40004⟩,
    ⟨extendPacket5 0xa40020, extendPacket5 0x4b080050⟩,
    ⟨extendPacket5 0x6000c4, extendPacket5 0xa404148⟩,
    ⟨extendPacket5 0x800080, extendPacket5 0x33203320⟩], [
    ⟨16, [
      ⟨extendPacket5 0x270031, extendPacket5 0x130001, extendPacket5 0x3035500⟩,
      ⟨extendPacket5 0x2f0011, extendPacket5 0x170011, extendPacket5 0x4834141⟩,
      ⟨extendPacket5 0x260019, extendPacket5 0x3a0015, extendPacket5 0x60620c1⟩,
      ⟨extendPacket5 0x2e002f, extendPacket5 0x3e0037, extendPacket5 0x186140a⟩,
      ⟨extendPacket5 0x25000e, extendPacket5 0x79003e, extendPacket5 0x2d208a⟩,
      ⟨extendPacket5 0x2d0031, extendPacket5 0x7d0001, extendPacket5 0x2d0000⟩], [
      ⟨0, 1, extendPacket5 0x1682⟩,
      ⟨0, 2, extendPacket5 0x25883789⟩,
      ⟨0, 3, extendPacket5 0x6680000⟩,
      ⟨0, 4, extendPacket5 0x14205500⟩,
      ⟨0, 5, extendPacket5 0x5281108⟩,
      ⟨0, 6, extendPacket5 0x26c80000⟩,
      ⟨1, 2, extendPacket5 0x20a0⟩,
      ⟨1, 3, extendPacket5 0x1ab⟩,
      ⟨1, 5, extendPacket5 0x621⟩,
      ⟨2, 3, extendPacket5 0x1ab20a0⟩,
      ⟨2, 4, extendPacket5 0x5280000⟩,
      ⟨2, 5, extendPacket5 0x1ab23f1⟩,
      ⟨2, 6, extendPacket5 0x5280000⟩,
      ⟨3, 5, extendPacket5 0x1ab⟩,
      ⟨4, 6, extendPacket5 0x19c30000⟩,
      ⟨5, 6, extendPacket5 0xb8b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x10008, extendPacket5 0x290004, extendPacket5 0x551e00⟩,
      ⟨extendPacket5 0x900f5, extendPacket5 0x2d0021, extendPacket5 0x551441⟩,
      ⟨extendPacket5 0x20007, extendPacket5 0x6a0023, extendPacket5 0x66004b⟩,
      ⟨extendPacket5 0xa0026, extendPacket5 0x6e002a, extendPacket5 0x660a0a⟩], [
      ⟨0, 1, extendPacket5 0x1ab⟩,
      ⟨0, 2, extendPacket5 0x111420⟩,
      ⟨0, 5, extendPacket5 0x1108⟩,
      ⟨1, 2, extendPacket5 0x210b0a20⟩,
      ⟨1, 3, extendPacket5 0xb8b⟩,
      ⟨1, 5, extendPacket5 0xf50⟩,
      ⟨1, 6, extendPacket5 0x25880000⟩,
      ⟨2, 6, extendPacket5 0x5280000⟩,
      ⟨3, 5, extendPacket5 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x80039, extendPacket5 0x40005, extendPacket5 0x2a802a80⟩,
      ⟨extendPacket5 0x240018, extendPacket5 0x50000c, extendPacket5 0x28281e00⟩,
      ⟨extendPacket5 0x2c000f, extendPacket5 0x540027, extendPacket5 0x2a8140a⟩,
      ⟨extendPacket5 0x8002e, extendPacket5 0x4002e, extendPacket5 0x208a⟩], [
      ⟨0, 1, extendPacket5 0x1ca2⟩,
      ⟨0, 2, extendPacket5 0x96020a0⟩,
      ⟨0, 3, extendPacket5 0x1420⟩,
      ⟨0, 4, extendPacket5 0x1e000000⟩,
      ⟨0, 5, extendPacket5 0x1108⟩,
      ⟨0, 6, extendPacket5 0x3404382⟩,
      ⟨1, 2, extendPacket5 0x20a0⟩,
      ⟨1, 3, extendPacket5 0xb8b⟩,
      ⟨1, 5, extendPacket5 0x621⟩,
      ⟨2, 3, extendPacket5 0x20a0⟩,
      ⟨2, 4, extendPacket5 0x25880000⟩,
      ⟨2, 5, extendPacket5 0x20a0⟩,
      ⟨2, 6, extendPacket5 0x20a00000⟩,
      ⟨3, 5, extendPacket5 0x1ab⟩,
      ⟨4, 6, extendPacket5 0x19c30000⟩,
      ⟨5, 6, extendPacket5 0x4382⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x180029, extendPacket5 0xc000d, extendPacket5 0x2a802a80⟩,
      ⟨extendPacket5 0x120028, extendPacket5 0x620014, extendPacket5 0x22221e00⟩,
      ⟨extendPacket5 0x1a001f, extendPacket5 0x66002f, extendPacket5 0x8a2140a⟩,
      ⟨extendPacket5 0x18001e, extendPacket5 0xc0036, extendPacket5 0x208a⟩], [
      ⟨0, 1, extendPacket5 0xa201ca2⟩,
      ⟨0, 2, extendPacket5 0x34020a0⟩,
      ⟨0, 3, extendPacket5 0xa201420⟩,
      ⟨0, 4, extendPacket5 0x1420⟩,
      ⟨0, 5, extendPacket5 0xa201108⟩,
      ⟨0, 6, extendPacket5 0xf084382⟩,
      ⟨1, 2, extendPacket5 0x1ab20a0⟩,
      ⟨1, 3, extendPacket5 0xb8b⟩,
      ⟨1, 4, extendPacket5 0xb8b⟩,
      ⟨1, 5, extendPacket5 0x621⟩,
      ⟨1, 6, extendPacket5 0x25880000⟩,
      ⟨2, 3, extendPacket5 0x20a020a0⟩,
      ⟨2, 4, extendPacket5 0x20a0⟩,
      ⟨2, 5, extendPacket5 0x20a020a0⟩,
      ⟨2, 6, extendPacket5 0x20a00000⟩,
      ⟨3, 5, extendPacket5 0x1ab⟩,
      ⟨4, 5, extendPacket5 0x1ab⟩,
      ⟨5, 6, extendPacket5 0x4382⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x30017, extendPacket5 0x43002b, extendPacket5 0x330a0a⟩,
      ⟨extendPacket5 0xb0016, extendPacket5 0x470032, extendPacket5 0x330a0a⟩], [
      ⟨0, 1, extendPacket5 0x882⟩,
      ⟨0, 2, extendPacket5 0x110000⟩,
      ⟨0, 5, extendPacket5 0x528⟩,
      ⟨0, 6, extendPacket5 0x4382⟩,
      ⟨1, 2, extendPacket5 0x210b0000⟩,
      ⟨1, 3, extendPacket5 0xb8b⟩,
      ⟨1, 4, extendPacket5 0xb8b⟩,
      ⟨1, 5, extendPacket5 0x621⟩,
      ⟨1, 6, extendPacket5 0x25880000⟩,
      ⟨2, 6, extendPacket5 0x5280000⟩,
      ⟨3, 5, extendPacket5 0x1ab⟩,
      ⟨4, 5, extendPacket5 0x1ab⟩,
      ⟨5, 6, extendPacket5 0x4382⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x130027, extendPacket5 0x4b0033, extendPacket5 0x330a0a⟩,
      ⟨extendPacket5 0x1b0006, extendPacket5 0x4f003a, extendPacket5 0x330a0a⟩], [
      ⟨0, 1, extendPacket5 0x882⟩,
      ⟨0, 2, extendPacket5 0x110000⟩,
      ⟨0, 5, extendPacket5 0x528⟩,
      ⟨0, 6, extendPacket5 0x4382⟩,
      ⟨1, 2, extendPacket5 0x210b0000⟩,
      ⟨1, 3, extendPacket5 0xb8b⟩,
      ⟨1, 5, extendPacket5 0x621⟩,
      ⟨1, 6, extendPacket5 0x25880000⟩,
      ⟨2, 6, extendPacket5 0x5280000⟩,
      ⟨3, 5, extendPacket5 0x1ab⟩,
      ⟨5, 6, extendPacket5 0x4382⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x560036, extendPacket5 0x120022, extendPacket5 0x140a0a0a⟩,
      ⟨extendPacket5 0x1100fd, extendPacket5 0x210025, extendPacket5 0x14410909⟩,
      ⟨extendPacket5 0x370037, extendPacket5 0x1b003b, extendPacket5 0xa0a0303⟩,
      ⟨extendPacket5 0xe30036, extendPacket5 0x230022, extendPacket5 0xa410000⟩], [
      ⟨0, 1, extendPacket5 0x16cb0b8b⟩,
      ⟨0, 2, extendPacket5 0x309⟩,
      ⟨0, 3, extendPacket5 0xa2001ab⟩,
      ⟨0, 4, extendPacket5 0xf0801ab⟩,
      ⟨0, 5, extendPacket5 0x1e000528⟩,
      ⟨0, 6, extendPacket5 0x3404382⟩,
      ⟨1, 2, extendPacket5 0x929⟩,
      ⟨1, 3, extendPacket5 0x1ab02a2⟩,
      ⟨1, 4, extendPacket5 0x2a2⟩,
      ⟨1, 5, extendPacket5 0x3400528⟩,
      ⟨2, 5, extendPacket5 0x309⟩,
      ⟨3, 4, extendPacket5 0x1ab0000⟩,
      ⟨4, 6, extendPacket5 0x19c30000⟩,
      ⟨5, 6, extendPacket5 0xb8b4382⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591
