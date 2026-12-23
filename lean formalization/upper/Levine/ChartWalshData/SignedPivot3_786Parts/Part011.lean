import Levine.ChartWalshData.SignedPivot3_786Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 1 0

def packet7 : Section.Packet :=
  ⟨1, masks 7 1 [0x7b000e], 6, ![
    ⟨extendPacket7 0x710071, extendPacket7 0x3e413e41⟩,
    ⟨extendPacket7 0x54002a, extendPacket7 0x12081882⟩,
    ⟨extendPacket7 0x42003c, extendPacket7 0xc020688⟩,
    ⟨extendPacket7 0x280040, extendPacket7 0x7ee46a64⟩,
    ⟨extendPacket7 0x500050, extendPacket7 0x6a706a70⟩,
    ⟨extendPacket7 0x600060, extendPacket7 0x6b006b00⟩], [
    ⟨16, [
      ⟨extendPacket7 0x160067, extendPacket7 0x60007, extendPacket7 0xa0a004b⟩,
      ⟨extendPacket7 0x590007, extendPacket7 0x90027, extendPacket7 0x40a10303⟩,
      ⟨extendPacket7 0x1b000a, extendPacket7 0xd002a, extendPacket7 0x4c8001e0⟩,
      ⟨extendPacket7 0x12001c, extendPacket7 0x14002c, extendPacket7 0x222202a8⟩,
      ⟨extendPacket7 0x150067, extendPacket7 0x330007, extendPacket7 0x24090000⟩], [
      ⟨0, 1, extendPacket7 0x225d0000⟩,
      ⟨0, 2, extendPacket7 0x2f180a0a⟩,
      ⟨0, 3, extendPacket7 0xd710942⟩,
      ⟨0, 4, extendPacket7 0xd450000⟩,
      ⟨0, 5, extendPacket7 0x260f0917⟩,
      ⟨1, 2, extendPacket7 0x71a099d⟩,
      ⟨1, 3, extendPacket7 0x6109a9⟩,
      ⟨1, 4, extendPacket7 0x3290000⟩,
      ⟨1, 5, extendPacket7 0xa0a0a0a⟩,
      ⟨2, 3, extendPacket7 0x419000eb⟩,
      ⟨2, 4, extendPacket7 0x9230000⟩,
      ⟨2, 5, extendPacket7 0x31d⟩,
      ⟨3, 4, extendPacket7 0x610000⟩,
      ⟨3, 5, extendPacket7 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x670016, extendPacket7 0x70006, extendPacket7 0x4b0a0a⟩,
      ⟨extendPacket7 0x7001b, extendPacket7 0x27000b, extendPacket7 0x30308a2⟩,
      ⟨extendPacket7 0x1c000d, extendPacket7 0x2a000d, extendPacket7 0x2a802a8⟩,
      ⟨extendPacket7 0xa0016, extendPacket7 0x2c0006, extendPacket7 0x660000⟩,
      ⟨extendPacket7 0xe0016, extendPacket7 0x3e0006, extendPacket7 0x1860000⟩], [
      ⟨0, 1, extendPacket7 0xe5803c2⟩,
      ⟨0, 2, extendPacket7 0x9c8⟩,
      ⟨0, 3, extendPacket7 0x3480a0a⟩,
      ⟨0, 4, extendPacket7 0x140a0000⟩,
      ⟨0, 5, extendPacket7 0x74f0000⟩,
      ⟨1, 2, extendPacket7 0x71a008a⟩,
      ⟨1, 3, extendPacket7 0x31d00eb⟩,
      ⟨1, 4, extendPacket7 0x13240000⟩,
      ⟨1, 5, extendPacket7 0xa0a0000⟩,
      ⟨2, 3, extendPacket7 0xb000eb⟩,
      ⟨2, 4, extendPacket7 0x4070000⟩,
      ⟨2, 5, extendPacket7 0x4070000⟩,
      ⟨3, 4, extendPacket7 0x840000⟩,
      ⟨3, 5, extendPacket7 0x3290000⟩,
      ⟨4, 5, extendPacket7 0x3290000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xd000b, extendPacket7 0xb0013, extendPacket7 0x2d40a1⟩,
      ⟨extendPacket7 0x4001d, extendPacket7 0x120015, extendPacket7 0x7840a1⟩,
      ⟨extendPacket7 0x9000b, extendPacket7 0x190013, extendPacket7 0x550000⟩], [
      ⟨0, 1, extendPacket7 0x31d031d⟩,
      ⟨0, 2, extendPacket7 0x917⟩,
      ⟨0, 3, extendPacket7 0x3480000⟩,
      ⟨0, 4, extendPacket7 0x10390000⟩,
      ⟨1, 2, extendPacket7 0xa80⟩,
      ⟨1, 3, extendPacket7 0x37c4120⟩,
      ⟨1, 4, extendPacket7 0x10390000⟩,
      ⟨2, 3, extendPacket7 0x4120⟩,
      ⟨3, 4, extendPacket7 0x340000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1f001a, extendPacket7 0x1f0032, extendPacket7 0x300301e0⟩,
      ⟨extendPacket7 0x3000c, extendPacket7 0x350034, extendPacket7 0x300301e0⟩], [
      ⟨0, 1, extendPacket7 0x36570a80⟩,
      ⟨0, 2, extendPacket7 0xd100a80⟩,
      ⟨0, 3, extendPacket7 0x740b0000⟩,
      ⟨0, 4, extendPacket7 0x1e000000⟩,
      ⟨0, 5, extendPacket7 0x740b0a0a⟩,
      ⟨1, 2, extendPacket7 0x4070a80⟩,
      ⟨1, 3, extendPacket7 0x610061⟩,
      ⟨1, 4, extendPacket7 0x13240000⟩,
      ⟨1, 5, extendPacket7 0x99d⟩,
      ⟨2, 3, extendPacket7 0x4330061⟩,
      ⟨2, 4, extendPacket7 0xd240000⟩,
      ⟨2, 5, extendPacket7 0x4070397⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x110011, extendPacket7 0x210021, extendPacket7 0x55005500⟩,
      ⟨extendPacket7 0x180017, extendPacket7 0x38003f, extendPacket7 0x7800303⟩,
      ⟨extendPacket7 0x330040, extendPacket7 0x50008, extendPacket7 0x30034224⟩,
      ⟨extendPacket7 0x6a0031, extendPacket7 0xc0009, extendPacket7 0x60065005⟩,
      ⟨extendPacket7 0x4f0056, extendPacket7 0xf000e, extendPacket7 0x2854422⟩], [
      ⟨0, 1, extendPacket7 0x550483⟩,
      ⟨0, 2, extendPacket7 0x17420483⟩,
      ⟨0, 3, extendPacket7 0x21a54c3e⟩,
      ⟨0, 4, extendPacket7 0x13240923⟩,
      ⟨0, 5, extendPacket7 0x514c5603⟩,
      ⟨1, 3, extendPacket7 0xe55800⟩,
      ⟨1, 4, extendPacket7 0x13240923⟩,
      ⟨1, 5, extendPacket7 0x397⟩,
      ⟨2, 3, extendPacket7 0x45c24120⟩,
      ⟨2, 5, extendPacket7 0x397⟩,
      ⟨3, 4, extendPacket7 0x4830000⟩,
      ⟨3, 5, extendPacket7 0x41f14120⟩,
      ⟨4, 5, extendPacket7 0x3290329⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x3e0006, extendPacket7 0xe001e, extendPacket7 0x6006140a⟩,
      ⟨extendPacket7 0x50005b, extendPacket7 0x100003, extendPacket7 0x60600483⟩,
      ⟨extendPacket7 0x63004d, extendPacket7 0x150005, extendPacket7 0x331089⟩,
      ⟨extendPacket7 0x5d0006, extendPacket7 0x1b001e, extendPacket7 0x550000⟩], [
      ⟨0, 1, extendPacket7 0x25471003⟩,
      ⟨0, 2, extendPacket7 0x25470409⟩,
      ⟨0, 3, extendPacket7 0x2547140a⟩,
      ⟨0, 4, extendPacket7 0x2526140a⟩,
      ⟨1, 2, extendPacket7 0x407008a⟩,
      ⟨1, 3, extendPacket7 0x4120008a⟩,
      ⟨1, 4, extendPacket7 0x34008a⟩,
      ⟨2, 3, extendPacket7 0x4546008a⟩,
      ⟨2, 4, extendPacket7 0x433008a⟩,
      ⟨3, 4, extendPacket7 0x41140000⟩]⟩]⟩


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
theorem packet7_ok : packet7.valid 3 786 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 786 ledger0.rates packet7 = true)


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
def block7 : Section.Block 3 786 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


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
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786
