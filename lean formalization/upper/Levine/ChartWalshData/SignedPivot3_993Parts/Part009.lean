import Levine.ChartWalshData.SignedPivot3_993Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x110034], 6, ![
    ⟨extendPacket5 0x420031, extendPacket5 0x7e025001⟩,
    ⟨extendPacket5 0x240042, extendPacket5 0x7d387e02⟩,
    ⟨extendPacket5 0x80008, extendPacket5 0x7f807f80⟩,
    ⟨extendPacket5 0x310040, extendPacket5 0x50011864⟩,
    ⟨extendPacket5 0x200054, extendPacket5 0x5406008⟩,
    ⟨extendPacket5 0x600070, extendPacket5 0x1d241d30⟩], [
    ⟨16, [
      ⟨extendPacket5 0x60002, extendPacket5 0x23000a, extendPacket5 0x1e0066⟩,
      ⟨extendPacket5 0xe000a, extendPacket5 0x27000e, extendPacket5 0x1e0066⟩], [
      ⟨0, 1, extendPacket5 0x7800000⟩,
      ⟨0, 2, extendPacket5 0x5020000⟩,
      ⟨1, 2, extendPacket5 0x6780906⟩,
      ⟨1, 3, extendPacket5 0xa20⟩,
      ⟨1, 5, extendPacket5 0x1a4⟩,
      ⟨2, 3, extendPacket5 0xa64⟩,
      ⟨2, 5, extendPacket5 0x2c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x20001, extendPacket5 0x310029, extendPacket5 0x660055⟩,
      ⟨extendPacket5 0xa0009, extendPacket5 0x35002d, extendPacket5 0x660055⟩], [
      ⟨0, 1, extendPacket5 0xa14⟩,
      ⟨0, 2, extendPacket5 0x5021215⟩,
      ⟨0, 3, extendPacket5 0x588a⟩,
      ⟨0, 4, extendPacket5 0x7800000⟩,
      ⟨1, 2, extendPacket5 0x5021801⟩,
      ⟨1, 3, extendPacket5 0x5a08⟩,
      ⟨1, 4, extendPacket5 0x5020000⟩,
      ⟨2, 3, extendPacket5 0xa64⟩,
      ⟨2, 4, extendPacket5 0x34e0000⟩,
      ⟨2, 5, extendPacket5 0x2c0034⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x150033, extendPacket5 0xa000b, extendPacket5 0x5280066⟩,
      ⟨extendPacket5 0x11003b, extendPacket5 0x18000f, extendPacket5 0x41410066⟩,
      ⟨extendPacket5 0x190033, extendPacket5 0x1c000b, extendPacket5 0x20c10000⟩,
      ⟨extendPacket5 0x440033, extendPacket5 0x22000b, extendPacket5 0x60180000⟩,
      ⟨extendPacket5 0x1b0033, extendPacket5 0x2d000b, extendPacket5 0x4830000⟩,
      ⟨extendPacket5 0x5f0033, extendPacket5 0xf000b, extendPacket5 0x330000⟩], [
      ⟨0, 1, extendPacket5 0x77160000⟩,
      ⟨0, 2, extendPacket5 0x31c90000⟩,
      ⟨0, 3, extendPacket5 0x74400000⟩,
      ⟨0, 4, extendPacket5 0x60010000⟩,
      ⟨0, 5, extendPacket5 0x70a20000⟩,
      ⟨1, 2, extendPacket5 0x6540906⟩,
      ⟨1, 3, extendPacket5 0x15b90a20⟩,
      ⟨1, 5, extendPacket5 0x51a01a4⟩,
      ⟨2, 3, extendPacket5 0x11430a64⟩,
      ⟨2, 4, extendPacket5 0x1cc0000⟩,
      ⟨2, 5, extendPacket5 0x1e00000⟩,
      ⟨3, 5, extendPacket5 0x10a30000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x400008, extendPacket5 0x300004, extendPacket5 0x18604b00⟩,
      ⟨extendPacket5 0x1f006d, extendPacket5 0x3f0015, extendPacket5 0x10c24b00⟩,
      ⟨extendPacket5 0x420008, extendPacket5 0x10004, extendPacket5 0x1e000000⟩,
      ⟨extendPacket5 0x390008, extendPacket5 0xc0004, extendPacket5 0x7800000⟩,
      ⟨extendPacket5 0x600008, extendPacket5 0x200004, extendPacket5 0x9240000⟩,
      ⟨extendPacket5 0x2a0008, extendPacket5 0x250004, extendPacket5 0x18060000⟩], [
      ⟨0, 1, extendPacket5 0x16c3281c⟩,
      ⟨0, 2, extendPacket5 0xbc00312⟩,
      ⟨0, 3, extendPacket5 0x2820000⟩,
      ⟨0, 4, extendPacket5 0x9427096⟩,
      ⟨0, 5, extendPacket5 0x48050000⟩,
      ⟨1, 2, extendPacket5 0x7800000⟩,
      ⟨1, 3, extendPacket5 0x4e20000⟩,
      ⟨1, 4, extendPacket5 0x1e01801⟩,
      ⟨2, 4, extendPacket5 0x1cc0312⟩,
      ⟨2, 5, extendPacket5 0x1cc0000⟩,
      ⟨3, 4, extendPacket5 0x1cc0000⟩,
      ⟨3, 5, extendPacket5 0x50280000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x80048, extendPacket5 0x4000c, extendPacket5 0x19804224⟩,
      ⟨extendPacket5 0x2c0067, extendPacket5 0x6001b, extendPacket5 0x2a84224⟩,
      ⟨extendPacket5 0x40048, extendPacket5 0x12000c, extendPacket5 0x18180000⟩,
      ⟨extendPacket5 0x660048, extendPacket5 0x3000c, extendPacket5 0x3300000⟩], [
      ⟨0, 1, extendPacket5 0x1fb57214⟩,
      ⟨0, 2, extendPacket5 0x1e4d501c⟩,
      ⟨0, 3, extendPacket5 0x34⟩,
      ⟨0, 4, extendPacket5 0x18017096⟩,
      ⟨1, 2, extendPacket5 0x7ac1215⟩,
      ⟨1, 3, extendPacket5 0x34⟩,
      ⟨1, 4, extendPacket5 0x181215⟩,
      ⟨2, 3, extendPacket5 0x34⟩,
      ⟨3, 4, extendPacket5 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1d0025, extendPacket5 0xe0019, extendPacket5 0x2a8002d⟩,
      ⟨extendPacket5 0xc002d, extendPacket5 0x16001d, extendPacket5 0x198002d⟩,
      ⟨extendPacket5 0x130025, extendPacket5 0x290019, extendPacket5 0x3030000⟩,
      ⟨extendPacket5 0x570025, extendPacket5 0xb0019, extendPacket5 0x330000⟩], [
      ⟨0, 1, extendPacket5 0x16f77214⟩,
      ⟨0, 2, extendPacket5 0x64c1215⟩,
      ⟨0, 4, extendPacket5 0x7807096⟩,
      ⟨0, 5, extendPacket5 0x16c30000⟩,
      ⟨1, 2, extendPacket5 0x536301d⟩,
      ⟨1, 3, extendPacket5 0x10bb0000⟩,
      ⟨1, 4, extendPacket5 0x51a7214⟩,
      ⟨1, 5, extendPacket5 0x5020000⟩,
      ⟨2, 3, extendPacket5 0x1cc0034⟩,
      ⟨2, 4, extendPacket5 0x2822208⟩,
      ⟨3, 5, extendPacket5 0x10a30000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x170056, extendPacket5 0x3b001a, extendPacket5 0x4b000066⟩,
      ⟨extendPacket5 0x62005e, extendPacket5 0x11001e, extendPacket5 0x4b000066⟩], [
      ⟨0, 1, extendPacket5 0x4e650000⟩,
      ⟨0, 3, extendPacket5 0x5a080000⟩,
      ⟨0, 5, extendPacket5 0x1e610000⟩,
      ⟨1, 2, extendPacket5 0x906⟩,
      ⟨1, 3, extendPacket5 0x1e00a20⟩,
      ⟨1, 5, extendPacket5 0x50201a4⟩,
      ⟨2, 3, extendPacket5 0xa64⟩,
      ⟨3, 5, extendPacket5 0x50280000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 993 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 993 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 993 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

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

end Levine.ChartWalshPrice.SignedPivot3_993
