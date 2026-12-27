import Levine.MiddleRankIndex
import Levine.LocalDoubleFrameSearch
import Levine.ChartWalshStarTail
import Levine.LocalDoubleFive
import Levine.ChartWalshStarPacked
import Levine.ChartWalshSymmetry
import Levine.LocalDoubleStackedSearch
import Levine.ChartWalshImageCases
import Levine.PolarBatchData
import Levine.PolarSectionScores
import Levine.ChartWalshTickets
import Levine.ChartWalshRotation
import Levine.ChartWalshIntervals
import Levine.Quotient.Archive.Dims4

namespace Levine.ChartWalshPrice.SignedPivot4_1995

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x100010008000800080008000100010000000800010001000100010008, 0xc8000000c8000000dc000000a4000000dc000000a4000000c8000000c800000100000000a8000000a4000000a4000000a4000000a40000005c000000c800000080000000c8000000b800000080000000b800000080000000c800000080000000b8000000b8000000800000008000000080000000800000008000000080000000a4000000c800000100000000a4000000dc000000c8000000c8000000a4000000dc000000a8000000c8000000a4000000a4000000c80000005c000000a4000000a4000000c8000000dc000000c800000100000000a4000000c8000000a4000000dc000000a8000000a4000000c8000000c8000000a40000005c000000a4000000ac000000ac000000a4000000a4000000a4000000a4000000ac000000ac00000100000000700000008800000088000000880000008800000070000000900000009c000000e4000000b8000000b8000000b8000000b8000000e40000009c000000e0000000b80000009c0000009c0000009c0000009c000000b8000000480000009c000000c0000000dc000000b8000000b8000000dc000000c00000009c000000e000000094000000c00000009c0000009c000000c0000000940000006c0000009c000000c0000000b8000000dc000000dc000000b8000000c00000009c000000e0000000940000009c000000c0000000c00000009c000000940000006c000000c8000000a4000000dc00000080000000b8000000a4000000a4000000c8000000b8000000dc000000a40000008000000080000000a4000000a400000080000000c8000000a4000000b8000000a4000000dc00000080000000a4000000c8000000b8000000dc00000080000000a4000000a400000080000000a400000080000000c800000080000000dc000000a4000000dc000000a400000080000000c8000000b8000000b8000000a4000000a4000000a4000000a40000008000000080000000c8000000c800000100000000c800000100000000c8000000c8000000c8000000a800000100000000c8000000c8000000c8000000c8000000c800000038000000e4000000c0000000dc000000b8000000b8000000dc000000c0000000e4000000e0000000dc000000c00000009c0000009c000000c0000000dc00000048000000e4000000c0000000b8000000dc000000dc000000b8000000c0000000e4000000e0000000dc0000009c000000c0000000c00000009c000000dc00000048000000e40000009c000000dc000000dc000000dc000000dc0000009c000000e4000000e0000000b8000000c0000000c0000000c0000000c0000000b800000048000000e4000000e400000100000001000000010000000100000000e4000000e4000000e000000100000000e4000000e4000000e4000000e40000010000000000⟩,
  ⟨0x1000100010001000000000000000000010001000100010000, 0x1c0000001c0000001c000000140000001c000000140000001c0000001c000000200000001800000018000000180000001800000018000000100000001800000018000000200000001800000010000000180000001000000020000000180000001c0000001c000000140000001400000014000000140000001400000014000000180000001c0000002400000018000000200000001c0000001c000000180000001c00000018000000200000001c0000001c000000200000000c00000014000000180000001c000000200000001c00000024000000180000001c000000180000001c000000180000001c00000020000000200000001c0000000c00000014000000180000001800000014000000140000001400000014000000180000001800000020000000100000001400000014000000140000001400000010000000100000001800000020000000180000001800000018000000180000002000000018000000200000001800000018000000180000001800000018000000180000000c000000180000001c000000200000001c0000001c000000200000001c000000180000002000000014000000200000001c0000001c00000020000000140000000c000000180000001c0000001c00000020000000200000001c0000001c0000001800000020000000140000001c00000020000000200000001c000000140000000c000000200000001c0000001c0000001000000018000000140000001c000000200000001c00000020000000180000001400000014000000180000001800000014000000200000001c00000018000000140000001c000000100000001c000000200000001c000000200000001400000018000000180000001400000018000000140000001c0000001400000020000000180000002000000018000000140000001c00000018000000180000001c0000001c0000001c0000001c00000010000000100000001c0000001c000000240000001c000000240000001c0000001c0000001c0000001800000020000000200000002000000020000000200000001800000008000000200000001c0000001c00000018000000180000001c0000001c00000020000000200000001c0000001c00000018000000180000001c0000001c0000000c000000200000001c000000180000001c0000001c000000180000001c00000020000000200000001c000000180000001c0000001c000000180000001c0000000c0000002000000018000000200000002000000020000000200000001800000020000000200000001800000020000000200000002000000020000000180000000800000020000000200000002400000024000000240000002400000020000000200000002000000020000000240000002400000024000000240000002000000000⟩,
  ⟨0x3000200010002000000000001000500020001000200030005, 0x5e0000005e000000640000004c00000064000000440000005e0000005e000000800000005400000052000000560000005a000000560000002c0000006400000042000000680000005e000000400000005a0000004000000066000000440000005c0000005c0000004400000042000000460000004800000040000000400000004a0000005e000000740000004800000060000000540000005e0000004a0000006c000000540000006200000052000000560000006600000030000000500000004e0000005e000000640000005c00000074000000440000005e0000004e000000700000005400000052000000660000006a000000560000002c000000540000005000000050000000480000004c0000004a0000004600000050000000500000008000000038000000460000004a0000004c000000480000003800000048000000480000006c00000056000000520000004e000000520000006c00000048000000700000005c000000520000004e00000052000000560000005c00000024000000480000005c00000066000000520000004e000000620000005c00000048000000700000004c000000620000004e00000052000000660000004c00000034000000480000005800000052000000620000005e0000004e000000580000004800000070000000480000004e0000005e0000006200000052000000480000003800000064000000560000006e000000380000005200000050000000540000006200000056000000700000005600000042000000460000005a000000540000003c000000680000005200000056000000540000006e00000034000000540000006a0000005e0000006c000000440000005600000058000000460000005000000040000000640000003a000000640000004a00000062000000440000003a000000640000005c0000005c0000005200000054000000580000005600000040000000400000005e0000005e000000780000005800000070000000580000005e0000005e00000054000000800000006600000062000000660000006a000000640000001c0000006c0000005c000000680000005400000050000000640000005c0000006c00000070000000700000006400000050000000540000006800000070000000200000006c0000005800000054000000640000006000000050000000580000006c000000700000006c000000500000006000000064000000540000006c000000240000006c0000004800000064000000640000006000000060000000480000006c000000700000005c000000600000006000000064000000640000005c000000240000006c0000006c000000780000007400000070000000740000006c0000006c0000007000000080000000740000007000000074000000780000008000000000⟩,
  ⟨0x1b001f001b0013000c00000000001400070007000300070024, 0x2a8000002a00000030c00000224000002dc00000224000002a8000002d00000036000000238000002440000023c000002440000022c00000158000002c8000001d0000002d0000002a8000001bc000002a0000001a8000002d0000001e00000028800000298000001e0000001d0000001f0000001c0000001e0000001d000000228000002a00000038c00000224000002dc000002a4000002a800000250000002e000000238000002c40000023c00000244000002ac000001580000024800000220000002a000000304000002a40000035c0000021c000002a800000248000002d8000002380000023c000002bc000002c4000002240000016000000240000002800000025000000254000002340000023c0000024c0000026800000268000003a000000168000001ec000001fc000001f4000001f4000001a8000001f800000220000003100000028c0000028c0000027c0000026c000003400000022000000310000002700000022c0000023c0000022c0000022c000002b00000010000000220000002880000030c0000028400000274000002ec000002b80000022000000320000001e8000002ac0000023400000224000002ac000002280000017800000220000002900000028c0000030c000002fc0000026c000002c00000022000000318000001f00000022c000002bc000002ac0000022c0000023000000170000002b80000024800000320000001b4000002740000022000000250000002d000000288000002e800000268000001b8000001c00000025000000248000001d8000002d0000002600000027c00000248000003300000018c00000260000002e00000029800000318000001e00000025000000270000001d000000260000001d0000002c8000001b00000030c00000234000002f400000224000001c8000002d00000027000000258000002540000023c000002440000024c000001c8000001d8000002a0000002b00000037c000002bc0000037c0000028c000002d0000002b00000024000000360000002cc000002bc000002bc000002bc000002d0000000d00000031000000288000002fc0000028400000274000002dc000002b80000031000000310000002d8000002ac0000022400000214000002ac000003180000010800000310000002900000027c0000030c000002fc0000025c000002c00000031000000310000002e00000022c000002ac0000029c0000022c00000320000001000000031000000208000002fc00000304000002f4000002dc00000238000003100000031000000258000002ac000002a400000294000002ac000002980000010800000310000003100000037c0000038c0000037c0000035c000003400000031000000310000003600000032c0000032c0000031c0000032c000003a000000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 1995 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 1995 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x51, fill 0x5401⟩,
  ⟨fill 0x62, fill 0x6702⟩,
  ⟨fill 0x74, fill 0x7908⟩], [
  ⟨0, 1, fill 0x51fc⟩,
  ⟨0, 2, fill 0x45f6⟩,
  ⟨1, 2, fill 0x5481⟩]⟩

private theorem noGraph : casesByBlock.test 4 1995 0 blocks = true := by kernel_check_true

private def blockGate (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem blockGate_ok : Pivot.Spaces.Safe 4 1995 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

open LocalDoubleCut.Polar.Batch

private def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x38000000380000003800000028000000380000002800000038000000380000004000000030000000300000003000000030000000300000001800000030000000280000003800000030000000200000003000000020000000380000002800000030000000300000002800000028000000280000002800000020000000200000003000000038000000400000002800000038000000300000003800000030000000380000003000000038000000300000003000000038000000180000002800000030000000380000003800000030000000400000002800000038000000300000003800000030000000300000003800000038000000300000001800000028000000300000003000000028000000280000002800000028000000300000003000000040000000200000002800000028000000280000002800000020000000200000003000000040000000300000003000000030000000300000004000000030000000400000003000000030000000300000003000000030000000300000001000000030000000380000003800000030000000300000003800000038000000300000004000000028000000380000003000000030000000380000002800000018000000300000003800000030000000380000003800000030000000380000003000000040000000280000003000000038000000380000003000000028000000180000003800000030000000380000002000000030000000280000003000000038000000300000003800000030000000280000002800000030000000280000002000000038000000300000003000000028000000380000002000000030000000380000003000000038000000280000003000000030000000280000002800000020000000380000002800000038000000280000003800000028000000280000003800000030000000300000003000000030000000300000003000000020000000200000003800000038000000400000003000000040000000300000003800000038000000300000004000000038000000380000003800000038000000300000001000000040000000380000003800000030000000300000003800000038000000400000004000000038000000380000003000000030000000380000003800000010000000400000003800000030000000380000003800000030000000380000004000000040000000380000003000000038000000380000003000000038000000100000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

private def planes0 : List ℕ := [0x0, 0x0, 0x0, 0xff02c33c5aa7669b3c3c000066675a5ba55a9966ff00c33c66665a5a3c3c0000, 0xeb7f6ac0cffef3fec300bd7fff3dff3debe4ebd8a9fcd7bf7e7f7e7f7e7f0000, 0xff7dffffdffdf7fdff7fbd7eff7eff7effffffffffffd7be7e7e7e7e7e7e0000, 0x8000002000080000804280008000800000000000002840818081808180fffe]

private theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 1995) exterior0 = true :=
  by kernel_check_true

private theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

private def rate0_0 : Section.Common := Section.Common.byCols 4 8 ![0x0, 0x400400004000040000, 0x400400000000000000, 0x1000400000000000000000, 0x400000004000000000, 0x1000000000000000040000, 0x0, 0x0, 0x0, 0x4000040000, 0x0, 0x1000000400000000000000, 0x400004000000000, 0x1000000000000000040000, 0x0]

private theorem rate0_0_ok : Section.Common.valid 4 1995 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1995 exterior0 rate0_0 = true)

private def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x2aa80000000200000000000088280028802808082000, 0x4000000000004000000488800400000000000000000c84c444cc4444c4c4440, 0x62240000000000000000000044644024000000006440, 0x20200040000000000000000050501050503050505050, 0x400000000000000000000000000000000000000000050580000105800005050, 0x400000000000000000000000000000014180000000014141410, 0x40000000200000000000000001410140414001410, 0x4000000220000000000000000000000df005300d5005d007500, 0xa80000000200000000000000004528112815085400, 0x228c004000000000000000001304034c114411483144, 0x400000000000000000000000000000000000000000099041124912418440044, 0x400000000000400000008200040000000000000000003300750003004500550, 0x5100118045805500450, 0x4024000000000000000000004230031c402441104104, 0x68000000000200000000000001100014000401144014]

private theorem rate0_1_ok : Section.Common.valid 4 1995 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1995 exterior0 rate0_1 = true)

private def rates0 : Section.Rates := [rate0_0, rate0_1]

private theorem rates0_ok : rates0.all (Section.Common.valid 4 1995 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl

private def ledger0 : Section.Ledger 4 1995 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

private def extendPacket0 := widen 8 0 0

private def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xe1, 0x74, 0x1a], 5, ![
    ⟨extendPacket0 0x6a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x164⟩,
    ⟨extendPacket0 0x59, extendPacket0 0x2b81⟩,
    ⟨extendPacket0 0x7c, extendPacket0 0x688⟩,
    ⟨extendPacket0 0xd8, extendPacket0 0x6ad0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x33, extendPacket0 0x5, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x39, extendPacket0 0x6, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x25, extendPacket0 0xc, extendPacket0 0x2d00⟩,
      ⟨extendPacket0 0x4f, extendPacket0 0xd, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x888⟩,
      ⟨0, 2, extendPacket0 0x31c⟩,
      ⟨0, 3, extendPacket0 0x493⟩,
      ⟨1, 2, extendPacket0 0x2208⟩,
      ⟨2, 3, extendPacket0 0x2907⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa, extendPacket0 0x3, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x9, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x1c, extendPacket0 0xa, extendPacket0 0x2a8⟩], [
      ⟨0, 1, extendPacket0 0x932⟩,
      ⟨0, 2, extendPacket0 0x31c⟩,
      ⟨0, 3, extendPacket0 0x9b⟩,
      ⟨1, 2, extendPacket0 0x282⟩,
      ⟨1, 3, extendPacket0 0x1ba⟩,
      ⟨2, 3, extendPacket0 0x916⟩]⟩]⟩

private theorem packet0_ok : packet0.valid 4 1995 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1995 ledger0.rates packet0 = true)

private def block0 : Section.Block 4 1995 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

private theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

private def extendPacket1 := widen 8 2 0

private def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x81008100810061, 0x52005200fa00ee], 6, ![
    ⟨extendPacket1 0x740074007c006a, extendPacket1 0x7908790806881882⟩,
    ⟨extendPacket1 0x80008006a007c, extendPacket1 0x7f807f8018820688⟩,
    ⟨extendPacket1 0x62006200280088, extendPacket1 0x670267027fa46b84⟩,
    ⟨extendPacket1 0x20002000300059, extendPacket1 0x24002400302b81⟩,
    ⟨extendPacket1 0x70007000480098, extendPacket1 0x17001707ec06b90⟩,
    ⟨extendPacket1 0xf100f100f100e8, extendPacket1 0x4021402140216ae0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x4a004a004c0016, extendPacket1 0xe000e00090003, extendPacket1 0x10a410a406181e00⟩,
      ⟨extendPacket1 0x4000400480033, extendPacket1 0x11001100100009, extendPacket1 0x5050505052803003⟩,
      ⟨extendPacket1 0x1200120034004f, extendPacket1 0x1400140011000b, extendPacket1 0x4422442248480483⟩,
      ⟨extendPacket1 0x2c002c00040049, extendPacket1 0x1b001b0019001c, extendPacket1 0x2d002d018182a80⟩,
      ⟨extendPacket1 0x320032002c0016, extendPacket1 0x1c001c001d0003, extendPacket1 0x606060604c80000⟩], [
      ⟨0, 1, extendPacket1 0x1390139018001ab7⟩,
      ⟨0, 2, extendPacket1 0x59115911440929a8⟩,
      ⟨0, 3, extendPacket1 0x11121112024c1920⟩,
      ⟨0, 4, extendPacket1 0x180018000e880888⟩,
      ⟨1, 2, extendPacket1 0xb900b9000000282⟩,
      ⟨1, 3, extendPacket1 0x52d052d18000635⟩,
      ⟨1, 4, extendPacket1 0x8d808d800000282⟩,
      ⟨2, 3, extendPacket1 0x19a019a00000000⟩,
      ⟨2, 4, extendPacket1 0xfb208a⟩,
      ⟨3, 4, extendPacket1 0x1ff01ff00fb0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x80008002800ad, extendPacket1 0x200020004000e, extendPacket1 0x2a802a8007804209⟩,
      ⟨extendPacket1 0x160016004200ab, extendPacket1 0x5000500060019, extendPacket1 0xa0a0a0a06064803⟩,
      ⟨extendPacket1 0x1e001e003e000a, extendPacket1 0x7000700070025, extendPacket1 0x208a208a018608a2⟩,
      ⟨extendPacket1 0x800080028001c, extendPacket1 0x2000200040026, extendPacket1 0x2a8⟩], [
      ⟨0, 1, extendPacket1 0x888088804820ab5⟩,
      ⟨0, 2, extendPacket1 0x2a802a8001044b2b⟩,
      ⟨0, 3, extendPacket1 0x837⟩,
      ⟨0, 4, extendPacket1 0x922⟩,
      ⟨0, 5, extendPacket1 0x837⟩,
      ⟨1, 2, extendPacket1 0x282028203484803⟩,
      ⟨1, 3, extendPacket1 0x23d⟩,
      ⟨1, 5, extendPacket1 0x23d⟩,
      ⟨2, 3, extendPacket1 0x408b⟩,
      ⟨2, 4, extendPacket1 0x408b⟩,
      ⟨3, 4, extendPacket1 0x408b⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x28002800180025, extendPacket1 0xa000a000c000a, extendPacket1 0x780078061802d00⟩,
      ⟨extendPacket1 0x420042000e00a7, extendPacket1 0xc000c000f002b, extendPacket1 0x606060661800303⟩,
      ⟨extendPacket1 0x3e003e00180039, extendPacket1 0xf000f000c002c, extendPacket1 0x186018600002a80⟩,
      ⟨extendPacket1 0x2800280018002f, extendPacket1 0xa000a000c002f, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x28202820ac40635⟩,
      ⟨0, 2, extendPacket1 0x282028269430922⟩,
      ⟨0, 3, extendPacket1 0x35003500000000⟩,
      ⟨0, 4, extendPacket1 0x927092700000000⟩,
      ⟨0, 5, extendPacket1 0x888⟩,
      ⟨1, 2, extendPacket1 0x79a079a63492600⟩,
      ⟨1, 3, extendPacket1 0x35003500000000⟩,
      ⟨1, 4, extendPacket1 0x927092700000000⟩,
      ⟨1, 5, extendPacket1 0xc80⟩,
      ⟨2, 3, extendPacket1 0x408b⟩,
      ⟨2, 5, extendPacket1 0x208a⟩,
      ⟨3, 5, extendPacket1 0x419e⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x360036001c0006, extendPacket1 0xd000d00150017, extendPacket1 0xa0a0a0a01e01414⟩,
      ⟨extendPacket1 0xc000c000a0023, extendPacket1 0x1300130016001d, extendPacket1 0x2a802a801e01111⟩,
      ⟨extendPacket1 0x1a001a001c0035, extendPacket1 0x1600160015001e, extendPacket1 0x8a208a200000505⟩], [
      ⟨0, 1, extendPacket1 0x88808880ac414b5⟩,
      ⟨0, 2, extendPacket1 0x19a019a01310115⟩,
      ⟨0, 3, extendPacket1 0x8880888000010bd⟩,
      ⟨0, 4, extendPacket1 0x1af01af08460000⟩,
      ⟨1, 2, extendPacket1 0x282028201310000⟩,
      ⟨1, 3, extendPacket1 0x3180318000004b7⟩,
      ⟨1, 4, extendPacket1 0xa0a0a0a024c0115⟩,
      ⟨2, 3, extendPacket1 0x19a019a00004034⟩,
      ⟨2, 4, extendPacket1 0x1af01af00000000⟩,
      ⟨3, 4, extendPacket1 0x4034⟩]⟩]⟩

private theorem packet1_ok : packet1.valid 4 1995 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1995 ledger0.rates packet1 = true)

private def block1 : Section.Block 4 1995 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

private theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

private def extendPacket2 := widen 8 2 0

private def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x81008500810083, 0x6e00eb00d200f5], 6, ![
    ⟨extendPacket2 0x6a00f1007400b1, extendPacket2 0x1882402179084161⟩,
    ⟨extendPacket2 0x7c006a00080008, extendPacket2 0x68818827f807f80⟩,
    ⟨extendPacket2 0x28002800620060, extendPacket2 0x7fa47fa467020164⟩,
    ⟨extendPacket2 0x38003800200030, extendPacket2 0x7fb07fb000240030⟩,
    ⟨extendPacket2 0x48004800700074, extendPacket2 0x7ec07ec001707908⟩,
    ⟨extendPacket2 0xf100d400b100c2, extendPacket2 0x40216d2841617322⟩], [
    ⟨16, [
      ⟨extendPacket2 0x340025004a0081, extendPacket2 0x120021000e0009, extendPacket2 0x7800240910a44141⟩,
      ⟨extendPacket2 0xc000d000400a5, extendPacket2 0x1a002500110015, extendPacket2 0x19802855050210c⟩,
      ⟨extendPacket2 0x320096001200ad, extendPacket2 0x1d002600140017, extendPacket2 0x60060a0a44224209⟩,
      ⟨extendPacket2 0x240045002c00a2, extendPacket2 0x1e0035001b0024, extendPacket2 0x1818280502d02244⟩,
      ⟨extendPacket2 0x4e002f00320081, extendPacket2 0x1f0037001c0009, extendPacket2 0x208a048306060000⟩,
      ⟨extendPacket2 0xa50025004a0081, extendPacket2 0x260021000e0009, extendPacket2 0x210c000000000000⟩], [
      ⟨0, 1, extendPacket2 0xde08631391633b⟩,
      ⟨0, 2, extendPacket2 0x585543c359100045⟩,
      ⟨0, 3, extendPacket2 0x1800000011134141⟩,
      ⟨0, 4, extendPacket2 0x40b618004133⟩,
      ⟨0, 5, extendPacket2 0x11c00000000⟩,
      ⟨1, 2, extendPacket2 0x68bc0ce90b914133⟩,
      ⟨1, 3, extendPacket2 0xeb0000052c0000⟩,
      ⟨1, 4, extendPacket2 0x8880a0a08d92208⟩,
      ⟨1, 5, extendPacket2 0xde088800002208⟩,
      ⟨2, 3, extendPacket2 0x419f0000019b0000⟩,
      ⟨2, 4, extendPacket2 0x219e64b600000037⟩,
      ⟨2, 5, extendPacket2 0x219e088800000045⟩,
      ⟨3, 4, extendPacket2 0x1ff0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x440048000800ca, extendPacket2 0xa001000020022, extendPacket2 0x50281e002a8008a2⟩,
      ⟨extendPacket2 0x6001a00160043, extendPacket2 0xf001a00050029, extendPacket2 0xa0a19800a0a0033⟩,
      ⟨extendPacket2 0x2200a9001e00fa, extendPacket2 0x11001d0007002a, extendPacket2 0x42420285208a0c12⟩,
      ⟨extendPacket2 0xa00350008004b, extendPacket2 0x15002d0002002b, extendPacket2 0x1860050500000483⟩], [
      ⟨0, 1, extendPacket2 0x120a0000088804b7⟩,
      ⟨0, 2, extendPacket2 0x500346682a800000⟩,
      ⟨0, 3, extendPacket2 0x18eb0000000001b8⟩,
      ⟨0, 4, extendPacket2 0x1a82408b00000000⟩,
      ⟨0, 5, extendPacket2 0x12100000000⟩,
      ⟨1, 2, extendPacket2 0x4a6a09a902820000⟩,
      ⟨1, 3, extendPacket2 0x2821808000008bf⟩,
      ⟨1, 4, extendPacket2 0x282000000000000⟩,
      ⟨1, 5, extendPacket2 0x8b500000037⟩,
      ⟨2, 3, extendPacket2 0x4060060800000000⟩,
      ⟨2, 4, extendPacket2 0x4060451d00000000⟩,
      ⟨2, 5, extendPacket2 0xdf500000000⟩,
      ⟨3, 5, extendPacket2 0x18f⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x28002800280008, extendPacket2 0x40004000a0002, extendPacket2 0x780078007802a80⟩,
      ⟨extendPacket2 0x42004200420014, extendPacket2 0x50006000c0014, extendPacket2 0x606060606062828⟩,
      ⟨extendPacket2 0x3e000a003e001c, extendPacket2 0x70016000f0016, extendPacket2 0x1860186018602a8⟩], [
      ⟨0, 1, extendPacket2 0x482000002820930⟩,
      ⟨0, 2, extendPacket2 0x348000002820000⟩,
      ⟨0, 3, extendPacket2 0x350000⟩,
      ⟨0, 4, extendPacket2 0x9260930⟩,
      ⟨1, 2, extendPacket2 0x1140540079b2a80⟩,
      ⟨1, 3, extendPacket2 0x350000⟩,
      ⟨1, 4, extendPacket2 0x2820926298d⟩,
      ⟨2, 4, extendPacket2 0x11c00000000⟩,
      ⟨4, 5, extendPacket2 0x2b5⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16003800360038, extendPacket2 0x30008000d000a, extendPacket2 0xa0a07800a0a1e00⟩,
      ⟨extendPacket2 0x3800a3000c0044, extendPacket2 0x8000b00130018, extendPacket2 0x2a80030302a81818⟩,
      ⟨extendPacket2 0x2e004f001a004c, extendPacket2 0xb00230016001a, extendPacket2 0x208a048308a20618⟩], [
      ⟨0, 1, extendPacket2 0xad4000008880930⟩,
      ⟨0, 2, extendPacket2 0x20610608019b0000⟩,
      ⟨0, 3, extendPacket2 0x86300eb08880000⟩,
      ⟨0, 4, extendPacket2 0x1ae0930⟩,
      ⟨0, 5, extendPacket2 0x12100000000⟩,
      ⟨1, 2, extendPacket2 0x2061072902820000⟩,
      ⟨1, 3, extendPacket2 0x26900eb03190037⟩,
      ⟨1, 4, extendPacket2 0xa0a1d0d⟩,
      ⟨1, 5, extendPacket2 0xd600000000⟩,
      ⟨2, 3, extendPacket2 0x461019b0000⟩,
      ⟨2, 4, extendPacket2 0x1ae0000⟩,
      ⟨2, 5, extendPacket2 0x46100000000⟩,
      ⟨4, 5, extendPacket2 0x2b5⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4800220046002c, extendPacket2 0x100012001d001e, extendPacket2 0x1e006600001e0780⟩,
      ⟨extendPacket2 0x1c0032004e0013, extendPacket2 0x16001e001f0025, extendPacket2 0x7800606001e0303⟩,
      ⟨extendPacket2 0x1a00ae0046001b, extendPacket2 0x19002e001d0027, extendPacket2 0x1980600600000483⟩], [
      ⟨0, 1, extendPacket2 0xad4000003190ebd⟩,
      ⟨0, 2, extendPacket2 0x34800000b910000⟩,
      ⟨0, 3, extendPacket2 0x1800406000000000⟩,
      ⟨0, 4, extendPacket2 0x930⟩,
      ⟨0, 5, extendPacket2 0x406000000000⟩,
      ⟨1, 2, extendPacket2 0xf420ae109130000⟩,
      ⟨1, 3, extendPacket2 0x35078d⟩,
      ⟨1, 4, extendPacket2 0x28200350480⟩,
      ⟨1, 5, extendPacket2 0x863000007ba⟩,
      ⟨2, 3, extendPacket2 0x1ca266900000000⟩,
      ⟨2, 4, extendPacket2 0x64b600000000⟩,
      ⟨2, 5, extendPacket2 0x2cb500000000⟩,
      ⟨4, 5, extendPacket2 0x4b7000002b5⟩]⟩]⟩

private theorem packet2_ok : packet2.valid 4 1995 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1995 ledger0.rates packet2 = true)

private def block2 : Section.Block 4 1995 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩

private theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true

private def extendPacket3 := widen 8 0 0

private def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x81, 0x7a], 6, ![
    ⟨extendPacket3 0x7c, extendPacket3 0x688⟩,
    ⟨extendPacket3 0x6a, extendPacket3 0x1882⟩,
    ⟨extendPacket3 0x28, extendPacket3 0x7fa4⟩,
    ⟨extendPacket3 0x30, extendPacket3 0x30⟩,
    ⟨extendPacket3 0x48, extendPacket3 0x7ec0⟩,
    ⟨extendPacket3 0xf9, extendPacket3 0x3fa1⟩], [
    ⟨16, [
      ⟨extendPacket3 0x4c, extendPacket3 0x9, extendPacket3 0x618⟩,
      ⟨extendPacket3 0x48, extendPacket3 0x10, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x34, extendPacket3 0x11, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x19, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x2c, extendPacket3 0x1d, extendPacket3 0x4c8⟩], [
      ⟨0, 1, extendPacket3 0x1800⟩,
      ⟨0, 2, extendPacket3 0x4409⟩,
      ⟨0, 3, extendPacket3 0x24d⟩,
      ⟨0, 4, extendPacket3 0xe88⟩,
      ⟨1, 3, extendPacket3 0x1800⟩,
      ⟨2, 4, extendPacket3 0xfa⟩,
      ⟨3, 4, extendPacket3 0xfa⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x28, extendPacket3 0x4, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x42, extendPacket3 0x6, extendPacket3 0x606⟩,
      ⟨extendPacket3 0x3e, extendPacket3 0x7, extendPacket3 0x186⟩], [
      ⟨0, 1, extendPacket3 0x482⟩,
      ⟨0, 2, extendPacket3 0x105⟩,
      ⟨1, 2, extendPacket3 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18, extendPacket3 0xc, extendPacket3 0x6180⟩,
      ⟨extendPacket3 0xe, extendPacket3 0xf, extendPacket3 0x6180⟩], [
      ⟨0, 1, extendPacket3 0xac5⟩,
      ⟨0, 2, extendPacket3 0x6943⟩,
      ⟨1, 2, extendPacket3 0x6349⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1c, extendPacket3 0x15, extendPacket3 0x1e0⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x16, extendPacket3 0x1e0⟩], [
      ⟨0, 1, extendPacket3 0xac5⟩,
      ⟨0, 2, extendPacket3 0x130⟩,
      ⟨0, 4, extendPacket3 0x847⟩,
      ⟨1, 2, extendPacket3 0x130⟩,
      ⟨1, 4, extendPacket3 0x24d⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x26, extendPacket3 0xb, extendPacket3 0x1212⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x1a, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x3a, extendPacket3 0x1e, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x46, extendPacket3 0x1f, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x54, extendPacket3 0x5, extendPacket3 0x2828⟩], [
      ⟨0, 1, extendPacket3 0x1a4d⟩,
      ⟨0, 2, extendPacket3 0x2837⟩,
      ⟨0, 3, extendPacket3 0xcf⟩,
      ⟨0, 4, extendPacket3 0xa0a⟩,
      ⟨1, 2, extendPacket3 0x30f8⟩,
      ⟨1, 3, extendPacket3 0x888⟩,
      ⟨1, 4, extendPacket3 0x1a82⟩,
      ⟨2, 3, extendPacket3 0x2070⟩,
      ⟨2, 4, extendPacket3 0x208a⟩,
      ⟨3, 4, extendPacket3 0x35⟩]⟩]⟩

private theorem packet3_ok : packet3.valid 4 1995 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1995 ledger0.rates packet3 = true)

private def block3 : Section.Block 4 1995 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩

private theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true

private def extendPacket4 := widen 8 0 0

private def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x81], 7, ![
    ⟨extendPacket4 0x62, extendPacket4 0x6702⟩,
    ⟨extendPacket4 0x74, extendPacket4 0x7908⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x24⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x30⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x140⟩,
    ⟨extendPacket4 0xf1, extendPacket4 0x4021⟩], [
    ⟨16, [
      ⟨extendPacket4 0x44, extendPacket4 0x12, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x1c, extendPacket4 0x3300⟩,
      ⟨extendPacket4 0x34, extendPacket4 0x22, extendPacket4 0x4848⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x2d, extendPacket4 0x1e0⟩,
      ⟨extendPacket4 0x1c, extendPacket4 0x2e, extendPacket4 0x2a8⟩], [
      ⟨0, 1, extendPacket4 0x6bc1⟩,
      ⟨0, 2, extendPacket4 0x29c8⟩,
      ⟨0, 3, extendPacket4 0x2140⟩,
      ⟨0, 4, extendPacket4 0x4209⟩,
      ⟨0, 5, extendPacket4 0x4141⟩,
      ⟨0, 6, extendPacket4 0x4174⟩,
      ⟨1, 2, extendPacket4 0x1088⟩,
      ⟨1, 3, extendPacket4 0x1088⟩,
      ⟨1, 4, extendPacket4 0x942⟩,
      ⟨1, 5, extendPacket4 0x942⟩,
      ⟨1, 6, extendPacket4 0x4174⟩,
      ⟨2, 5, extendPacket4 0x348⟩,
      ⟨3, 5, extendPacket4 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x22, extendPacket4 0x21, extendPacket4 0x4242⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x24, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x32, extendPacket4 0x78⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x35, extendPacket4 0x10c2⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x36, extendPacket4 0x78⟩], [
      ⟨0, 1, extendPacket4 0x13c0⟩,
      ⟨0, 2, extendPacket4 0x43c3⟩,
      ⟨0, 4, extendPacket4 0x1ca⟩,
      ⟨1, 2, extendPacket4 0x348⟩,
      ⟨1, 4, extendPacket4 0x1142⟩,
      ⟨2, 4, extendPacket4 0x1ff⟩,
      ⟨4, 5, extendPacket4 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2, extendPacket4 0x29, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x2a, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x32, extendPacket4 0x39, extendPacket4 0x606⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x3a, extendPacket4 0x1818⟩,
      ⟨extendPacket4 0x46, extendPacket4 0x3b, extendPacket4 0x1e⟩], [
      ⟨0, 1, extendPacket4 0x208a⟩,
      ⟨0, 4, extendPacket4 0x635⟩,
      ⟨0, 6, extendPacket4 0x4174⟩,
      ⟨1, 3, extendPacket4 0x35⟩,
      ⟨1, 4, extendPacket4 0x1800⟩,
      ⟨1, 6, extendPacket4 0x4174⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3a, extendPacket4 0x3d, extendPacket4 0x942⟩,
      ⟨extendPacket4 0x2c, extendPacket4 0x3e, extendPacket4 0x348⟩,
      ⟨extendPacket4 0x4e, extendPacket4 0x3f, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0xa5, extendPacket4 0x4a, extendPacket4 0x2805⟩,
      ⟨extendPacket4 0xad, extendPacket4 0x4e, extendPacket4 0x285⟩], [
      ⟨0, 1, extendPacket4 0x1ca⟩,
      ⟨0, 2, extendPacket4 0x29c8⟩,
      ⟨0, 4, extendPacket4 0x2208⟩,
      ⟨0, 5, extendPacket4 0x2140⟩,
      ⟨0, 6, extendPacket4 0x2208⟩,
      ⟨1, 2, extendPacket4 0x942⟩,
      ⟨1, 4, extendPacket4 0x942⟩,
      ⟨1, 5, extendPacket4 0x942⟩,
      ⟨1, 6, extendPacket4 0x942⟩,
      ⟨2, 3, extendPacket4 0x35⟩,
      ⟨2, 4, extendPacket4 0x1ca⟩,
      ⟨2, 5, extendPacket4 0x282⟩,
      ⟨2, 6, extendPacket4 0x1ff⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4a, extendPacket4 0xd, extendPacket4 0x10a4⟩,
      ⟨extendPacket4 0x26, extendPacket4 0x13, extendPacket4 0x1212⟩,
      ⟨extendPacket4 0x4c, extendPacket4 0x16, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x1f, extendPacket4 0x1e⟩], [
      ⟨0, 1, extendPacket4 0x348⟩,
      ⟨0, 2, extendPacket4 0x43c3⟩,
      ⟨0, 3, extendPacket4 0x1ca⟩,
      ⟨0, 6, extendPacket4 0x4174⟩,
      ⟨1, 2, extendPacket4 0x13c0⟩,
      ⟨1, 3, extendPacket4 0x10bd⟩,
      ⟨1, 4, extendPacket4 0x1142⟩,
      ⟨2, 3, extendPacket4 0x1ca⟩,
      ⟨2, 4, extendPacket4 0x1ff⟩,
      ⟨2, 6, extendPacket4 0x4174⟩,
      ⟨3, 4, extendPacket4 0x35⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x16, extendPacket4 0x3, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x4, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x7, extendPacket4 0x208a⟩], [
      ⟨0, 1, extendPacket4 0x2a80⟩,
      ⟨0, 2, extendPacket4 0x282⟩,
      ⟨1, 2, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x42, extendPacket4 0x9, extendPacket4 0x606⟩,
      ⟨extendPacket4 0x28, extendPacket4 0xc, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x3e, extendPacket4 0xf, extendPacket4 0x186⟩], [
      ⟨0, 1, extendPacket4 0x43c3⟩,
      ⟨0, 2, extendPacket4 0x468b⟩,
      ⟨1, 2, extendPacket4 0x282⟩,
      ⟨1, 3, extendPacket4 0x35⟩,
      ⟨1, 6, extendPacket4 0x4174⟩,
      ⟨2, 3, extendPacket4 0x35⟩,
      ⟨2, 6, extendPacket4 0x4174⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x36, extendPacket4 0xb, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x38, extendPacket4 0x14, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x17, extendPacket4 0x208a⟩], [
      ⟨0, 1, extendPacket4 0x2a80⟩,
      ⟨0, 2, extendPacket4 0x282⟩,
      ⟨0, 3, extendPacket4 0x282⟩,
      ⟨0, 4, extendPacket4 0x282⟩,
      ⟨1, 2, extendPacket4 0x888⟩,
      ⟨1, 3, extendPacket4 0x888⟩,
      ⟨1, 4, extendPacket4 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6, extendPacket4 0x1b, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0x25, extendPacket4 0x10c2⟩,
      ⟨extendPacket4 0x3c, extendPacket4 0x26, extendPacket4 0x4c8⟩], [
      ⟨0, 1, extendPacket4 0x1ca⟩,
      ⟨0, 2, extendPacket4 0x482⟩,
      ⟨0, 3, extendPacket4 0x482⟩,
      ⟨0, 4, extendPacket4 0x482⟩,
      ⟨0, 5, extendPacket4 0x25c2⟩,
      ⟨1, 2, extendPacket4 0x1088⟩,
      ⟨1, 3, extendPacket4 0x1088⟩,
      ⟨1, 4, extendPacket4 0x1088⟩,
      ⟨1, 5, extendPacket4 0x31c8⟩]⟩]⟩

private theorem packet4_ok : packet4.valid 4 1995 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1995 ledger0.rates packet4 = true)

private def block4 : Section.Block 4 1995 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩

private theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true

private def packets : List (Section.Scores.Priced 4 1995) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩]

private def signedGate := Section.Scores.guard packets

private theorem signedGate_ok : Pivot.Spaces.Safe 4 1995 signedGate :=
  Section.Scores.safe patterns4 packets

private def route := Pivot.Spaces.alternate blockGate signedGate

private theorem route_ok : Pivot.Spaces.Safe 4 1995 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

private def tickets : Array (Pivot.Ticket 4 1995) := #[]

private def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

private def guard := prices

private theorem guard_ok : Pivot.Spaces.Safe 4 1995 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 1995) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 1995 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun j => match j with
      | 8 => 32772
      | _ => 0

private def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr2 : ℕ → ℕ := fun _ => 0

private def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr3 : ℕ → ℕ := fun _ => 0

private def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr6 : ℕ → ℕ := fun _ => 0

private def scheme7 : Scheme 4 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr7 : ℕ → ℕ := fun _ => 0

private def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr8 : ℕ → ℕ := fun _ => 0

private def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr11 : ℕ → ℕ := fun _ => 0

private def scheme14 : Scheme 4 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr14 : ℕ → ℕ := fun _ => 0

private def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr16 : ℕ → ℕ := fun j => match j with
      | 88 => 8212
      | 216 => 16396
      | _ => 0

private def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr18 : ℕ → ℕ := fun _ => 0

private def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr19 : ℕ → ℕ := fun j => match j with
      | 248 => 16388
      | _ => 0

private def scheme20 : Scheme 8 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr20 : ℕ → ℕ := fun _ => 0

private def scheme22 : Scheme 8 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr22 : ℕ → ℕ := fun _ => 0

private def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr23 : ℕ → ℕ := fun _ => 0

private def scheme24 : Scheme 8 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr24 : ℕ → ℕ := fun _ => 0

private def scheme26 : Scheme 8 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr26 : ℕ → ℕ := fun _ => 0

private def scheme27 : Scheme 8 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr27 : ℕ → ℕ := fun _ => 0

private def scheme28 : Scheme 8 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr28 : ℕ → ℕ := fun j => match j with
      | 120 => 24580
      | 248 => 8204
      | _ => 0

private def scheme36 : Scheme 8 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr36 : ℕ → ℕ := fun _ => 0

private def scheme38 : Scheme 8 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr38 : ℕ → ℕ := fun _ => 0

private def scheme39 : Scheme 8 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr39 : ℕ → ℕ := fun _ => 0

private def scheme40 : Scheme 8 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr40 : ℕ → ℕ := fun _ => 0

private def scheme41 : Scheme 8 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr41 : ℕ → ℕ := fun j => match j with
      | 232 => 16404
      | _ => 0

private def scheme50 : Scheme 8 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr50 : ℕ → ℕ := fun j => match j with
      | 104 => 16412
      | 110 => 16413
      | 230 => 8196
      | 232 => 8197
      | _ => 0

private def scheme51 : Scheme 12 := ⟨[1, 2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr51 : ℕ → ℕ := fun _ => 0

private def scheme52 : Scheme 12 := ⟨[1, 2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr52 : ℕ → ℕ := fun _ => 0

private def scheme54 : Scheme 12 := ⟨[1, 6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr54 : ℕ → ℕ := fun _ => 0

private def scheme55 : Scheme 12 := ⟨[2, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr55 : ℕ → ℕ := fun _ => 0

private def scheme56 : Scheme 12 := ⟨[2, 5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr56 : ℕ → ℕ := fun _ => 0

private def scheme58 : Scheme 12 := ⟨[3, 5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr58 : ℕ → ℕ := fun _ => 0

private def scheme63 : Scheme 12 := ⟨[1, 6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr63 : ℕ → ℕ := fun _ => 0

private def scheme64 : Scheme 12 := ⟨[1, 4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr64 : ℕ → ℕ := fun j => match j with
      | 382 => 4
      | _ => 0

private def five64 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 11, 0, 1, 2, 4, 0, 4, 0, 8, 0, 8, 0, 0], ![false, true, true, false, false, true, true, true, true, false, false, true, true, false, false], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(12, 4), (4, 2), (4, 1)]⟩
private def entry64 : Sparse.Entry 12 := ⟨scheme64, [3], addr64⟩
private def five63 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 11, 0, 1, 2, 4, 0, 4, 0, 8, 0, 8, 0, 0], ![false, true, true, true, true, false, false, false, false, true, true, true, true, false, false], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(12, 4), (10, 4)]⟩
private def entry63 : Sparse.Entry 12 := ⟨scheme63, [0], addr63⟩
private def five58 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 11, 0, 1, 2, 4, 0, 4, 0, 8, 0, 8, 0, 0], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(8, 4), (14, 4), (11, 4)]⟩
private def entry58 : Sparse.Entry 12 := ⟨scheme58, [0, 1, 2, 3], addr58⟩
private def five56 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 11, 0, 1, 2, 4, 0, 4, 0, 8, 0, 8, 0, 0], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(12, 4), (8, 3)]⟩
private def entry56 : Sparse.Entry 12 := ⟨scheme56, [0], addr56⟩
private def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 11, 0, 1, 2, 4, 0, 4, 0, 8, 0, 8, 0, 0], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(12, 4)]⟩
private def entry55 : Sparse.Entry 12 := ⟨scheme55, [0], addr55⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 11, 0, 1, 2, 4, 0, 4, 0, 8, 0, 8, 0, 0], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(8, 4), (10, 1), (14, 4)]⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [0], addr54⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 11, 0, 1, 2, 4, 0, 4, 0, 8, 0, 8, 0, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(12, 4), (10, 2)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 11, 0, 1, 2, 4, 0, 4, 0, 8, 0, 8, 0, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(12, 4), (10, 4)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames50 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [0], [0], [], []], ⟨![0, 11, 0, 8, 9, 1, 7, 3, 7, 8, 0, 11, 3, 0, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 12], ![[], [1], [1], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [0], [0], [1], [1], [], []], ⟨![0, 8, 3, 1, 0, 11, 13, 9, 13, 1, 9, 8, 0, 0, 0], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![5, 10], ![[], [0, 1], [0, 1], [1], [1], [0], [0], [0], [0], [1], [1], [0, 1], [0, 1], [], []], ⟨![0, 10, 1, 8, 9, 0, 6, 2, 6, 8, 0, 10, 2, 0, 0], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry50 : Sparse.Entry 8 := ⟨scheme50, [1, 0], addr50⟩

private def frames41 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 12], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [1], [0, 1], [0], [], [0, 1], [1], [], [0]], ⟨![0, 8, 3, 0, 1, 10, 12, 8, 12, 0, 8, 8, 0, 0, 0], ![⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 12], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [1], [0], [0, 1], [], [0], [1], [], [0, 1]], ⟨![12, 4, 3, 12, 1, 10, 0, 8, 0, 12, 8, 4, 0, 0, 12], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [1], [0, 1], [0], [], [0, 1], [1], [], [0]], ⟨![0, 11, 0, 0, 1, 9, 15, 11, 15, 0, 8, 11, 3, 0, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry41 : Sparse.Entry 8 := ⟨scheme41, [3, 1], addr41⟩

private def frames40 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [0, 1], [0], [], [1], [0, 1], [0], [], [1]], ⟨![8, 3, 0, 0, 9, 1, 15, 3, 15, 0, 0, 3, 3, 0, 8], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 6], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0]], ⟨![1, 5, 15, 0, 0, 7, 0, 5, 0, 0, 9, 5, 12, 0, 1], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0]], ⟨![0, 11, 0, 0, 1, 9, 15, 11, 15, 0, 8, 11, 3, 0, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry40 : Sparse.Entry 8 := ⟨scheme40, [1], addr40⟩

private def frames39 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0, 1], [], [0], [1], [1], [0], [], [0, 1]], ⟨![3, 8, 0, 11, 9, 1, 4, 3, 4, 11, 0, 8, 3, 0, 3], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0], [], [0, 1], [1], [1], [0, 1], [], [0]], ⟨![0, 1, 10, 1, 0, 2, 4, 0, 4, 1, 9, 1, 9, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 12], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [0, 1], [], [1], [0], [0], [1], [], [0, 1]], ⟨![9, 1, 3, 8, 0, 11, 4, 9, 4, 8, 9, 1, 0, 0, 9], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [0], [], [1], [0, 1], [0, 1], [1], [], [0]], ⟨![0, 11, 0, 11, 10, 2, 4, 0, 4, 11, 3, 11, 3, 0, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry39 : Sparse.Entry 8 := ⟨scheme39, [1, 0], addr39⟩

private def frames38 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 10], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [], [0]], ⟨![4, 12, 3, 12, 9, 2, 0, 0, 0, 12, 0, 12, 0, 0, 4], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 10], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [], [0]], ⟨![0, 8, 3, 8, 9, 2, 4, 0, 4, 8, 0, 8, 0, 0, 0], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry38 : Sparse.Entry 8 := ⟨scheme38, [1, 0], addr38⟩

private def frames36 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 2], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0], [], [1], [0, 1]], ⟨![0, 11, 0, 11, 10, 2, 4, 11, 15, 0, 8, 0, 8, 11, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 6], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0], [0, 1], [1], [], [1], [], [0], [0, 1]], ⟨![4, 5, 10, 5, 0, 2, 0, 1, 1, 4, 8, 4, 8, 1, 5], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0], [], [1], [0, 1]], ⟨![0, 1, 10, 1, 0, 2, 4, 1, 5, 0, 8, 0, 8, 1, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 6], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0], [0, 1], [1], [], [1], [], [0], [0, 1]], ⟨![4, 15, 0, 15, 10, 2, 0, 11, 11, 4, 8, 4, 8, 11, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry36 : Sparse.Entry 8 := ⟨scheme36, [0], addr36⟩

private def frames28 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [0], [0], [], [], [1], [1], [0, 1], [0, 1]], ⟨![0, 11, 0, 3, 2, 10, 12, 11, 15, 0, 8, 8, 0, 3, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![12, 14], ![[], [0, 1], [0, 1], [1], [1], [0], [0], [0, 1], [0, 1], [], [], [0], [0], [1], [1]], ⟨![0, 8, 3, 0, 1, 10, 12, 8, 12, 0, 8, 8, 0, 0, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 6], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [1], [1], [0], [0]], ⟨![0, 5, 14, 1, 0, 6, 0, 5, 1, 0, 8, 4, 12, 1, 1], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry28 : Sparse.Entry 8 := ⟨scheme28, [0], addr28⟩

private def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![11, 0, 0, 8, 2, 10, 7, 11, 4, 11, 8, 3, 0, 3, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 6], ![[0, 1], [], [0, 1], [0], [1], [0], [1], [0, 1], [], [0, 1], [], [1], [0], [1], [0]], ⟨![6, 0, 13, 2, 5, 0, 0, 6, 4, 6, 8, 4, 10, 4, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 12], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 11, 8, 9, 10, 12, 0, 4, 0, 8, 8, 0, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry27 : Sparse.Entry 8 := ⟨scheme27, [0], addr27⟩

private def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 12], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [], [0, 1], [0, 1], [], [0], [1], [1], [0]], ⟨![12, 12, 11, 4, 9, 10, 0, 0, 8, 12, 8, 4, 0, 8, 4], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 11, 1, 0, 3, 5, 0, 4, 0, 8, 1, 9, 1, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 11, 2, 3, 0, 6, 0, 4, 0, 8, 2, 10, 2, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry26 : Sparse.Entry 8 := ⟨scheme26, [0, 2], addr26⟩

private def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![11, 0, 0, 3, 9, 1, 12, 0, 15, 0, 3, 3, 0, 3, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 12], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 11, 8, 9, 10, 12, 0, 4, 0, 8, 8, 0, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 8], ![[1], [], [1], [0, 1], [0], [0, 1], [0], [], [1], [], [1], [0, 1], [0], [0, 1], [0]], ⟨![4, 0, 15, 5, 0, 7, 5, 0, 0, 0, 12, 5, 9, 5, 1], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry24 : Sparse.Entry 8 := ⟨scheme24, [1], addr24⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 11, 0, 8, 9, 1, 7, 0, 4, 11, 3, 8, 0, 3, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 10], ![[], [1], [1], [0], [0], [0, 1], [0, 1], [], [], [1], [1], [0], [0], [0, 1], [0, 1]], ⟨![0, 8, 3, 1, 0, 11, 13, 0, 4, 8, 0, 1, 9, 9, 9], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 10], ![[], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0], [0]], ⟨![0, 8, 3, 10, 11, 0, 6, 0, 4, 8, 0, 10, 2, 2, 2], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[], [0], [0], [0], [0], [], [], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1]], ⟨![0, 11, 0, 11, 10, 2, 4, 3, 7, 8, 0, 8, 0, 3, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 10], ![[], [0], [0], [0], [0], [], [], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 10, 1, 0, 2, 4, 9, 13, 8, 0, 8, 0, 9, 9], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![8, 10], ![[], [0, 1], [0, 1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [1], [1], [0], [0]], ⟨![0, 12, 7, 12, 13, 2, 4, 4, 0, 8, 0, 8, 0, 4, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry22 : Sparse.Entry 8 := ⟨scheme22, [0], addr22⟩

private def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 10], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![1, 1, 11, 0, 0, 3, 4, 8, 13, 9, 0, 8, 1, 9, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![8, 10], ![[0, 1], [0, 1], [], [], [0, 1], [0, 1], [], [1], [0], [0], [1], [1], [0], [0], [1]], ⟨![12, 12, 11, 0, 13, 14, 4, 8, 0, 4, 0, 8, 12, 4, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![5, 14], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![2, 2, 11, 0, 3, 0, 4, 0, 6, 2, 8, 0, 10, 2, 0], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry20 : Sparse.Entry 8 := ⟨scheme20, [0], addr20⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![4, 4, 11, 4, 1, 2, 0, 8, 8, 12, 0, 12, 0, 8, 12], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 11, 0, 1, 2, 4, 8, 12, 8, 0, 8, 0, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 11, 0, 1, 2, 4, 0, 4, 0, 8, 0, 8, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 11], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 11, 0, 1, 2, 4, 0, 4, 0, 8, 0, 8, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [0, 3], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![11, 0, 0, 0, 10, 2, 15, 3, 12, 3, 0, 3, 0, 3, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 8], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![1, 0, 10, 0, 0, 2, 5, 5, 0, 5, 12, 5, 12, 5, 4], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 10], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 11, 0, 1, 2, 4, 8, 12, 8, 0, 8, 0, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [1], addr18⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 11, 1, 0, 3, 5, 8, 12, 8, 0, 9, 1, 9, 9], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![10, 14], ![[], [], [], [0, 1], [0, 1], [0, 1], [0, 1], [0], [0], [0], [0], [1], [1], [1], [1]], ⟨![0, 0, 11, 8, 9, 10, 12, 8, 12, 8, 0, 0, 8, 0, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![5, 8], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 11, 2, 3, 0, 6, 4, 0, 4, 12, 6, 14, 6, 6], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

private def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 10], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [0, 2], [2], [0, 1], [1], [], [0]], ⟨![0, 11, 0, 8, 9, 1, 7, 3, 7, 8, 0, 11, 3, 0, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0, 1], [2], [0, 2], [1], [1, 2], [0], [], [0, 1, 2]], ⟨![14, 5, 0, 15, 0, 8, 0, 10, 0, 15, 9, 5, 3, 0, 14], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry14 : Sparse.Entry 4 := ⟨scheme14, [1], addr14⟩

private def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 12], ![[0], [0, 1], [1], [0, 1, 2], [1, 2], [2], [0, 2], [1], [0, 1], [0], [], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 11, 0, 3, 2, 10, 12, 11, 15, 0, 8, 8, 0, 3, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0], [1, 2], [0, 1, 2], [], [2], [0, 1], [1], [0, 2]], ⟨![14, 5, 0, 15, 0, 8, 0, 11, 1, 14, 8, 4, 2, 1, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry11 : Sparse.Entry 4 := ⟨scheme11, [], addr11⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 12], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [], [0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 11, 0, 8, 9, 1, 7, 0, 4, 11, 3, 8, 0, 3, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [], [0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2]], ⟨![14, 5, 0, 15, 0, 8, 0, 0, 10, 5, 3, 15, 9, 10, 4], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 10], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [1, 2], [0, 1, 2], [0, 2], [2], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 11, 0, 11, 10, 2, 4, 3, 7, 8, 0, 8, 0, 3, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4, 8], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2], [2], [0, 2]], ⟨![0, 1, 10, 1, 0, 2, 4, 4, 0, 5, 13, 5, 13, 4, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 8], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0, 1, 2], [2], [0, 2], [1, 2], [1, 2], [0, 2], [2], [0, 1, 2]], ⟨![10, 1, 0, 11, 0, 8, 4, 14, 0, 15, 13, 5, 7, 4, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry7 : Sparse.Entry 4 := ⟨scheme7, [], addr7⟩

private def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 10], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1, 2], [0, 1, 2], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 11, 0, 11, 10, 2, 4, 3, 7, 8, 0, 8, 0, 3, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4, 8], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [0, 2], [2]], ⟨![0, 1, 10, 1, 0, 2, 4, 4, 0, 5, 13, 5, 13, 4, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry6 : Sparse.Entry 4 := ⟨scheme6, [1], addr6⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 6, 10], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 11, 4, 5, 6, 0, 8, 12, 8, 0, 12, 4, 12, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 6, 10], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [2], [0, 1, 2], [0, 1, 2], [2], [1, 2], [0, 2], [0, 2], [1, 2]], ⟨![5, 5, 11, 4, 0, 3, 0, 8, 9, 13, 0, 12, 1, 9, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

private def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 10], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 11, 1, 0, 3, 5, 8, 12, 8, 0, 9, 1, 9, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 4, 8], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![11, 0, 0, 10, 0, 8, 5, 15, 0, 15, 12, 5, 6, 5, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry2 : Sparse.Entry 4 := ⟨scheme2, [1], addr2⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 8], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 11, 0, 1, 0, 8, 14, 4, 0, 15, 7, 5, 13, 14, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![5, 8, 10], ![[], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2], [0], [0], [1], [1], [2], [2], [0, 2], [0, 2], [0, 1], [0, 1]], ⟨![0, 12, 7, 14, 15, 0, 6, 4, 0, 8, 0, 10, 2, 6, 6], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

private theorem shared64 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 1995 five64 entry64 (pool.extend plan 64) guard 64 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 1995 five63 entry63 (pool.extend plan 63) guard 63) = true := by kernel_check_true

private theorem ok64 :
    LocalDoubleCut.Five.test grid4.rotate 1995 five64 entry64 (pool.extend plan 64) guard 64 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared64).1

private theorem resolved64 : Star.Resolved 4 1995 (pool.extend plan 64) guard 64 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five64
    entry64 (pool.extend plan 64) guard 64 ok64

private theorem ok63 :
    LocalDoubleCut.Five.test grid4.rotate 1995 five63 entry63 (pool.extend plan 63) guard 63 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared64).2

private theorem resolved63 : Star.Resolved 4 1995 (pool.extend plan 63) guard 63 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five63
    entry63 (pool.extend plan 63) guard 63 ok63

private theorem shared58 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 1995 five58 entry58 (pool.extend plan 58) guard 58 &&
    (LocalDoubleCut.Five.stackedTest grid4.rotate 1995 five56 entry56 (pool.extend plan 56) guard 56 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 1995 five55 entry55 (pool.extend plan 55) guard 55)) = true := by kernel_check_true

private theorem ok58 :
    LocalDoubleCut.Five.test grid4.rotate 1995 five58 entry58 (pool.extend plan 58) guard 58 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared58).1

private theorem resolved58 : Star.Resolved 4 1995 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five58
    entry58 (pool.extend plan 58) guard 58 ok58

private theorem ok56 :
    LocalDoubleCut.Five.test grid4.rotate 1995 five56 entry56 (pool.extend plan 56) guard 56 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared58).2).1

private theorem resolved56 : Star.Resolved 4 1995 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five56
    entry56 (pool.extend plan 56) guard 56 ok56

private theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 1995 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared58).2).2

private theorem resolved55 : Star.Resolved 4 1995 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

private theorem shared54 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 1995 five54 entry54 (pool.extend plan 54) guard 54 &&
    (LocalDoubleCut.Five.stackedTest grid4.rotate 1995 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 1995 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 1995 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 1995 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 1995 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 1995 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 1995 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 1995 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared50 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames50 entry50
      (pool.extend plan 50) guard 50 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames41 entry41
      (pool.extend plan 41) guard 41 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames40 entry40
      (pool.extend plan 40) guard 40)) = true := by kernel_check_true

private theorem ok50 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames50 entry50
      (pool.extend plan 50) guard 50 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared50).1

private theorem resolved50 : Star.Resolved 4 1995 (pool.extend plan 50) guard 50 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames50 entry50 (pool.extend plan 50) guard 50 ok50

private theorem ok41 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames41 entry41
      (pool.extend plan 41) guard 41 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared50).2).1

private theorem resolved41 : Star.Resolved 4 1995 (pool.extend plan 41) guard 41 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames41 entry41 (pool.extend plan 41) guard 41 ok41

private theorem ok40 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames40 entry40
      (pool.extend plan 40) guard 40 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared50).2).2

private theorem resolved40 : Star.Resolved 4 1995 (pool.extend plan 40) guard 40 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames40 entry40 (pool.extend plan 40) guard 40 ok40

private theorem shared39 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames39 entry39
      (pool.extend plan 39) guard 39 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames38 entry38
      (pool.extend plan 38) guard 38) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames36 entry36
      (pool.extend plan 36) guard 36 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames28 entry28
      (pool.extend plan 28) guard 28)) = true := by kernel_check_true

private theorem ok39 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames39 entry39
      (pool.extend plan 39) guard 39 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared39).1).1

private theorem resolved39 : Star.Resolved 4 1995 (pool.extend plan 39) guard 39 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames39 entry39 (pool.extend plan 39) guard 39 ok39

private theorem ok38 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames38 entry38
      (pool.extend plan 38) guard 38 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared39).1).2

private theorem resolved38 : Star.Resolved 4 1995 (pool.extend plan 38) guard 38 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames38 entry38 (pool.extend plan 38) guard 38 ok38

private theorem ok36 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames36 entry36
      (pool.extend plan 36) guard 36 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared39).2).1

private theorem resolved36 : Star.Resolved 4 1995 (pool.extend plan 36) guard 36 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames36 entry36 (pool.extend plan 36) guard 36 ok36

private theorem ok28 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames28 entry28
      (pool.extend plan 28) guard 28 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared39).2).2

private theorem resolved28 : Star.Resolved 4 1995 (pool.extend plan 28) guard 28 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames28 entry28 (pool.extend plan 28) guard 28 ok28

private theorem shared27 :
    (((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames27 entry27
      (pool.extend plan 27) guard 27 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames26 entry26
      (pool.extend plan 26) guard 26) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames24 entry24
      (pool.extend plan 24) guard 24 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames23 entry23
      (pool.extend plan 23) guard 23)) &&
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames22 entry22
      (pool.extend plan 22) guard 22 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames20 entry20
      (pool.extend plan 20) guard 20) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames18 entry18
      (pool.extend plan 18) guard 18 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames16 entry16
      (pool.extend plan 16) guard 16)))) = true := by kernel_check_true

private theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).1).1

private theorem resolved27 : Star.Resolved 4 1995 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

private theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).1).2

private theorem resolved26 : Star.Resolved 4 1995 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

private theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).1

private theorem resolved24 : Star.Resolved 4 1995 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).2

private theorem resolved23 : Star.Resolved 4 1995 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).1).1

private theorem resolved22 : Star.Resolved 4 1995 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

private theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).1).2

private theorem resolved20 : Star.Resolved 4 1995 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).1

private theorem resolved19 : Star.Resolved 4 1995 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).2).1

private theorem resolved18 : Star.Resolved 4 1995 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).2).2

private theorem resolved16 : Star.Resolved 4 1995 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared14 :
    (((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames14 entry14
      (pool.extend plan 14) guard 14 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames11 entry11
      (pool.extend plan 11) guard 11) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames8 entry8
      (pool.extend plan 8) guard 8 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames7 entry7
      (pool.extend plan 7) guard 7)) &&
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames6 entry6
      (pool.extend plan 6) guard 6 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames3 entry3
      (pool.extend plan 3) guard 3) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames2 entry2
      (pool.extend plan 2) guard 2 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1995 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).1).1

private theorem resolved14 : Star.Resolved 4 1995 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

private theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).1).2

private theorem resolved11 : Star.Resolved 4 1995 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).2).1

private theorem resolved8 : Star.Resolved 4 1995 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).2).2

private theorem resolved7 : Star.Resolved 4 1995 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

private theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).1).1

private theorem resolved6 : Star.Resolved 4 1995 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).1).2

private theorem resolved3 : Star.Resolved 4 1995 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).2).1

private theorem resolved2 : Star.Resolved 4 1995 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 1995 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).2).2

private theorem resolved1 : Star.Resolved 4 1995 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [1], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [1], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 3], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1], addr24⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 2], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0], addr28⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 0], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 0], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [1], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [3, 1], addr41⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [1, 0], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 1, 2, 3], addr58⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [3], addr64⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(7, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩
private theorem descent0_ok : descent0.valid 1995 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩
private theorem descent1_ok : descent1.valid 1995 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(7, 4), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩
private theorem descent2_ok : descent2.valid 1995 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 1995 (pool.extend plan p) guard p) ∨ Star.Redirect 4 1995 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inr resolved2))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inr resolved6))
      (Star.Tail.step (a:=7) (by decide) (Or.inl (Or.inr resolved7))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inl (Or.inr resolved11))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inl (Or.inr resolved14))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inl (Or.inr resolved20))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inl (Or.inr resolved22))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inr resolved24))
      (Star.Tail.step (a:=25) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inl (Or.inr resolved26))
      (Star.Tail.step (a:=27) (by decide) (Or.inl (Or.inr resolved27))
      (Star.Tail.step (a:=28) (by decide) (Or.inl (Or.inr resolved28))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inl (Or.inr resolved36))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inl (Or.inr resolved38))
      (Star.Tail.step (a:=39) (by decide) (Or.inl (Or.inr resolved39))
      (Star.Tail.step (a:=40) (by decide) (Or.inl (Or.inr resolved40))
      (Star.Tail.step (a:=41) (by decide) (Or.inl (Or.inr resolved41))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inl (Or.inr resolved50))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inr resolved55))
      (Star.Tail.step (a:=56) (by decide) (Or.inl (Or.inr resolved56))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inr resolved58))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inl (Or.inr resolved63))
      (Star.Tail.step (a:=64) (by decide) (Or.inl (Or.inr resolved64))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 1995) :=
  Star.checked_of_descent (Archive.dims4 1995 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_1995

namespace Levine.ChartWalshPrice.SignedPivot4_5255

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x1000100010001000000000001000100000000000000000001, 0x20000000180000001400000014000000140000001400000018000000100000001400000014000000180000001000000010000000180000001400000014000000200000001800000010000000180000001800000010000000180000000c0000001400000014000000140000001400000014000000140000001400000014000000200000001c00000014000000180000001800000014000000140000001800000018000000140000001c0000000c000000180000001400000014000000180000001c0000002000000014000000180000001800000014000000180000001400000014000000180000001c0000000c00000018000000140000001800000014000000200000001800000018000000100000001000000018000000180000000c000000140000001400000014000000140000001400000014000000140000001400000020000000180000001400000014000000140000001400000018000000100000001400000014000000100000001800000018000000100000001400000014000000200000001c000000180000001400000014000000180000001400000018000000180000001400000018000000140000001c0000000c00000014000000180000001c00000020000000180000001400000014000000180000001800000014000000140000001800000018000000140000001c0000000c0000001800000014000000140000001800000020000000140000001c0000001800000018000000140000001c00000018000000180000001400000014000000180000000c0000001400000014000000180000001c00000018000000200000001400000018000000140000001c00000018000000140000001800000018000000140000000c0000001400000014000000140000001800000018000000180000001800000014000000140000002000000010000000140000001400000014000000140000001000000010000000140000001c0000001c0000001c0000001c0000001c0000001c000000140000002000000018000000180000001800000018000000180000001800000008000000180000001400000020000000140000001c000000180000001400000018000000180000001c00000018000000140000001400000018000000140000000c00000018000000140000001c0000001800000020000000140000001400000018000000180000001c00000014000000180000001800000014000000140000000c0000001c000000140000001c0000001c0000001c0000001c000000140000001c00000020000000180000001800000018000000180000001800000018000000080000001c0000001c000000200000002000000020000000200000001c0000001c00000020000000200000001c0000001c0000001c0000001c0000002000000000⟩,
  ⟨0x10001000000000001000100000000000100010000000000010001, 0x200000001c0000001c00000018000000180000001c0000001c00000010000000180000001c0000001c00000010000000100000001c0000001c000000180000002000000018000000140000001c0000001c0000001400000018000000100000001800000018000000140000001400000014000000140000001800000018000000200000001c000000180000001c0000001c0000001800000014000000180000001c000000180000001c000000100000001800000014000000180000001c0000001c000000240000001c0000001c0000001c0000001c0000001c000000140000001800000020000000200000000c00000018000000180000002000000018000000200000001c000000200000001400000014000000200000001c0000000c000000180000001c000000180000001400000014000000180000001c000000180000002400000018000000180000001c0000001c0000001800000018000000140000001c00000018000000100000001c0000001c00000010000000180000001c000000240000001c0000001c0000001c0000001c0000001c000000140000001c00000020000000180000001800000018000000200000000c00000018000000200000001c000000200000001c00000018000000180000001c0000001800000014000000180000001c00000018000000140000001c000000100000001c00000018000000180000001c00000020000000140000001c000000180000001c000000180000001c000000180000001c00000018000000180000001c00000010000000140000001c0000001c0000001c0000001c00000024000000140000001c0000001c0000002000000018000000180000002000000020000000180000000c000000180000001c00000018000000180000001c0000001c00000018000000180000001c0000002400000010000000180000001c0000001c0000001800000010000000140000001800000024000000200000001c0000001c000000200000002400000018000000200000001c000000200000001c0000001c000000200000001c000000080000001c0000001c00000024000000140000001c0000001c0000001c0000001c000000180000002000000020000000180000001800000020000000180000000c0000001c000000180000001c000000180000002000000014000000180000001c000000180000001c000000180000001c0000001c00000018000000140000001000000020000000180000001c0000001c0000001c0000001c000000180000002000000020000000180000001c0000001c0000001c0000001c000000180000000c00000020000000240000002400000020000000200000002400000024000000200000002000000024000000240000002000000020000000240000002400000000⟩,
  ⟨0x10000000100010000000100000000000100000001000100000001, 0x24000000180000001c00000018000000180000001c00000018000000140000001c000000180000001c00000010000000100000001c000000180000001c000000200000001c000000140000002000000020000000140000001c0000000c000000180000001c000000140000001800000018000000140000001c00000018000000240000001c0000001c0000001c0000001c0000001c000000140000001c0000002000000018000000200000000c000000180000001800000018000000200000001c00000020000000180000001c0000001c000000180000001800000014000000180000001c0000001c0000001000000018000000140000001c0000001800000020000000180000001c00000014000000140000001c00000018000000100000001800000018000000140000001400000014000000140000001800000018000000200000001c000000180000001c0000001c000000180000001c00000010000000180000001c000000100000001c0000001c000000100000001c00000018000000200000001c0000001c00000018000000180000001c00000014000000180000001c0000001800000018000000140000001c00000010000000180000001c0000001c000000240000001c0000001c0000001c0000001c0000001c0000001400000018000000200000001800000018000000200000000c00000020000000180000001c0000001c00000024000000140000001c0000001c0000001c0000001c0000002000000018000000200000001800000018000000200000000c00000018000000180000001c0000001c0000001800000020000000140000001c000000180000001c00000018000000180000001c0000001c0000001800000010000000140000001c000000180000001c00000018000000180000001c000000180000001c00000024000000100000001c00000018000000180000001c000000100000001400000018000000240000001c00000020000000200000001c0000002400000018000000200000001c0000001c00000020000000200000001c0000001c000000080000001c0000001800000020000000140000001c00000018000000180000001c000000180000001c0000001c00000018000000180000001c00000014000000100000001c0000001c0000001c0000001c00000024000000140000001c0000001c000000180000002000000018000000200000002000000018000000180000000c00000020000000180000001c0000001c0000001c0000001c000000180000002000000020000000180000001c0000001c0000001c0000001c000000180000000c00000020000000240000002000000024000000240000002000000024000000200000002000000024000000200000002400000024000000200000002400000000⟩,
  ⟨0x1000100000001000000000001000100000000000000000001, 0x1c0000001600000012000000120000001200000012000000160000000c000000120000001200000016000000100000000c0000001600000012000000120000001c000000150000000e00000015000000150000000e000000150000000a000000120000001100000012000000130000000f00000012000000110000001200000018000000180000001000000014000000140000001000000010000000140000001400000010000000180000000c00000014000000100000001000000014000000150000001c0000001100000014000000140000001100000014000000110000001100000014000000190000000b000000140000001100000014000000110000001c00000015000000150000000e0000000e00000015000000150000000a000000110000001200000012000000130000000f0000001200000012000000110000001c0000001400000011000000110000001100000011000000140000000e00000011000000110000000e00000016000000140000000e00000011000000110000001c00000019000000150000001200000012000000150000000f000000160000001500000012000000160000001300000019000000090000001200000015000000180000001c00000015000000110000001100000015000000120000001200000011000000150000001600000012000000180000000a000000150000001100000011000000150000001c00000012000000180000001200000015000000110000001800000016000000150000001100000011000000150000000a00000012000000120000001500000019000000160000001c0000000f0000001500000012000000190000001600000012000000150000001500000012000000090000001300000011000000110000001400000016000000140000001400000011000000110000001c0000000e000000110000001100000011000000110000000e0000000e00000011000000180000001800000019000000150000001800000018000000110000001c0000001500000015000000140000001400000015000000150000000700000014000000110000001c0000001100000015000000140000001100000014000000140000001900000014000000110000001100000014000000110000000b0000001400000010000000180000001400000018000000100000001000000014000000140000001800000010000000140000001400000010000000100000000c00000018000000110000001800000019000000150000001800000011000000180000001c0000001500000014000000150000001500000014000000150000000700000018000000180000001c0000001c000000180000001c00000018000000180000001c0000001c000000180000001800000018000000180000001c00000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ⟨0, ⟨⟨0, 4, ![0, 1, 2, 1, 2, 0, 1, 1, 1, 1, 1, 1, 1, 0, 2]⟩, ⟨80, 0x1000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000000fb⟩⟩⟩]⟩

private theorem valid : fastValid 4 5255 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 5255 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x40000000300000003000000030000000300000003000000030000000200000003000000030000000300000002000000020000000300000003000000030000000400000003000000028000000380000003800000028000000300000001800000030000000300000002800000028000000280000002800000030000000300000004000000038000000300000003800000038000000300000002800000030000000380000003000000038000000180000003000000028000000300000003800000038000000400000003000000038000000380000003000000030000000280000003000000038000000380000001800000030000000280000003800000030000000400000003000000038000000280000002800000038000000300000001800000030000000300000002800000028000000280000002800000030000000300000004000000030000000300000003000000030000000300000003000000020000000300000003000000020000000300000003000000020000000300000003000000040000000380000003800000030000000300000003800000028000000300000003800000030000000300000002800000038000000180000003000000038000000380000004000000038000000300000003000000038000000300000002800000030000000380000003000000028000000380000001800000038000000300000003000000038000000400000002800000038000000300000003800000030000000380000003000000038000000300000003000000038000000180000002800000030000000380000003800000030000000400000002800000038000000300000003800000030000000300000003800000038000000300000001800000028000000300000003000000030000000300000003000000030000000300000003000000040000000200000003000000030000000300000003000000020000000200000003000000040000000380000003800000038000000380000004000000030000000400000003000000038000000380000003800000038000000300000001000000038000000300000004000000028000000380000003000000030000000380000003000000038000000380000003000000030000000380000002800000018000000380000003000000038000000300000004000000028000000300000003800000030000000380000003000000038000000380000003000000028000000180000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

private def planes0 : List ℕ := [0x0, 0x0, 0x0, 0x3d3c5ab599763d3c0000669da55e5aa7669b00003c3c9967a55b3c3c0000, 0x7ee75bc37dfbbefb67c37edb7defbeefcffef3feff3cbd7fcffdf3fd7e7f0000, 0x7fff7eff7fefbfef7eff7fff7ffbbffbdffdf7fdff7fbd7edffef7fe7e7e0000, 0x800080008000400080008000800040002000080000804280200008008180fffe]

private theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 5255) exterior0 = true :=
  by kernel_check_true

private theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

private def rate0_0 : Section.Common := Section.Common.byCols 4 8 ![0xa0a002aa808a82000202828a0020000000000022200a28002888aaa0202, 0x844088c4c8840000000000000c000c48c00000004c0c044888cc80044, 0x2444204001001808000000008189000022046240000000000246, 0x102000203020b0108030c000000030102010400010f02050, 0x1000a0004200000000000000000181281210000000002100000020800000050, 0x10000004002014100000100010001012010040c0000301420100408141c2010, 0x200000141100000000120090161010109000202140000000002860010, 0x100000004009500000001003d009900e100870000001200a200c500ca000200, 0xa004420150028000000052a1102a0118205000200000000000054280002, 0x200000000082000200822881101000200000032042240030000480244, 0x100000000228000200000000008201100114200000000008040810098420046, 0xa000a300d900000000000000000200780000000100280058000e00050, 0xa0040201805000001002002800240204285000000002010810004522052, 0x4002800004000000402200080008000000000144200c300420c0014, 0x804280008906000201420800000000000000220106090018040942016]

private theorem rate0_0_ok : Section.Common.valid 4 5255 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5255 exterior0 rate0_0 = true)

private def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000020000000000000000000020a8200020002a8aa2a88, 0x40004000000040000000000000000004008c000000400ccc448c8, 0x4000001000010000000000001000042420002000000002240, 0x10000000000000000000200010001010000000004040400000000060f07090, 0x4000000000000000000100000000000004a420000000200001210, 0x20000000000010000000000100000000000081000000400241c2010, 0x10000000000000000000040000000000000001000202920000000000820290, 0x20000000000010000000000100000000000430000000400eb000b00, 0x10000000000000000000040000000000000001000201820000000044884188, 0x10000000000000000000200010001010000000004003c00000000003841388, 0x40000000000000000001000000000000000000000000288661900, 0x400040000000400000000000000000040034000000400038003d0, 0x40000010000100000000000010000000000020000a4522150, 0x431000000000c32c0000, 0x2000000000000200000000000000000000241920002000260946090]

private theorem rate0_1_ok : Section.Common.valid 4 5255 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5255 exterior0 rate0_1 = true)

private def rates0 : Section.Rates := [rate0_0, rate0_1]

private theorem rates0_ok : rates0.all (Section.Common.valid 4 5255 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl

private def ledger0 : Section.Ledger 4 5255 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

private def extendPacket0 := widen 8 2 0

private def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x82002100320011, 0x14003200190018], 6, ![
    ⟨extendPacket0 0x6100c400bc00a2, extendPacket0 0x4011021868c80942⟩,
    ⟨extendPacket0 0x480048007100c4, extendPacket0 0x6b806b8040050218⟩,
    ⟨extendPacket0 0x20009200a20019, extendPacket0 0x144081209422ac1⟩,
    ⟨extendPacket0 0x34007100780020, extendPacket0 0x792840056ad00144⟩,
    ⟨extendPacket0 0x40004000400040, extendPacket0 0x1400140014001400⟩,
    ⟨extendPacket0 0xa200c000c000c0, extendPacket0 0x9427a607a607a60⟩], [
    ⟨16, [
      ⟨extendPacket0 0x48004800a20046, extendPacket0 0x200020004000b, extendPacket0 0x2a80618009420a0a⟩,
      ⟨extendPacket0 0x41001e001e0084, extendPacket0 0x5000700050012, extendPacket0 0x4114208a61800618⟩,
      ⟨extendPacket0 0x900080017001f, extendPacket0 0x70012000f001f, extendPacket0 0x2851e004b4b0483⟩,
      ⟨extendPacket0 0x1d000400490004, extendPacket0 0xb0021001a0022, extendPacket0 0x1089483002d01818⟩,
      ⟨extendPacket0 0x21001a0013001d, extendPacket0 0x11002600260026, extendPacket0 0x4411112221211089⟩,
      ⟨extendPacket0 0x8000c00040046, extendPacket0 0x1200330029000b, extendPacket0 0x1980061800780000⟩,
      ⟨extendPacket0 0x15004800a20046, extendPacket0 0x1900020004000b, extendPacket0 0x2409000000000000⟩], [
      ⟨0, 1, extendPacket0 0x220862b368d90229⟩,
      ⟨0, 2, extendPacket0 0x110a0a007a0187⟩,
      ⟨0, 3, extendPacket0 0x158600000a920000⟩,
      ⟨0, 4, extendPacket0 0x4098143a00e21447⟩,
      ⟨0, 5, extendPacket0 0x143a607b1d05⟩,
      ⟨1, 2, extendPacket0 0x43872388007a024e⟩,
      ⟨1, 3, extendPacket0 0x2088000040390229⟩,
      ⟨1, 4, extendPacket0 0x298c0a0a00000018⟩,
      ⟨1, 5, extendPacket0 0x4b2b40390256⟩,
      ⟨2, 3, extendPacket0 0x3aa09c3⟩,
      ⟨2, 4, extendPacket0 0x16ef⟩,
      ⟨2, 5, extendPacket0 0x143a017802cf⟩,
      ⟨3, 4, extendPacket0 0x1408000002301420⟩,
      ⟨3, 5, extendPacket0 0x7a1541⟩,
      ⟨4, 5, extendPacket0 0x168800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x600056000900a2, extendPacket0 0x140005000a0001, extendPacket0 0x11440a0a02850942⟩,
      ⟨extendPacket0 0xa20084007c0060, extendPacket0 0x20001100210018, extendPacket0 0x942061802a81144⟩,
      ⟨extendPacket0 0xc200d2000d00c2, extendPacket0 0x34001400230019, extendPacket0 0x18060c12002d1806⟩], [
      ⟨0, 1, extendPacket0 0x9d0000⟩,
      ⟨0, 2, extendPacket0 0x1a00000348⟩,
      ⟨0, 3, extendPacket0 0xe20106⟩,
      ⟨0, 4, extendPacket0 0x143a00000942⟩,
      ⟨0, 5, extendPacket0 0x1c8202d21609⟩,
      ⟨1, 3, extendPacket0 0x24f0000⟩,
      ⟨1, 4, extendPacket0 0x9040a0a00000000⟩,
      ⟨1, 5, extendPacket0 0x7f0000⟩,
      ⟨2, 3, extendPacket0 0x942000000000942⟩,
      ⟨2, 4, extendPacket0 0x143a00000000⟩,
      ⟨2, 5, extendPacket0 0x46168800000000⟩,
      ⟨3, 5, extendPacket0 0x15c00000024a0000⟩,
      ⟨4, 5, extendPacket0 0x46000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x49008800840006, extendPacket0 0x1700220019001b, extendPacket0 0x5501e00618120c⟩,
      ⟨extendPacket0 0x34001200bc0002, extendPacket0 0x8003400010039, extendPacket0 0x5028606048480606⟩,
      ⟨extendPacket0 0x75008c00d3001b, extendPacket0 0xd00030006003d, extendPacket0 0x1818019848030483⟩,
      ⟨extendPacket0 0x7d00b5006f009d, extendPacket0 0x1f000900070016, extendPacket0 0x1e04209208a1089⟩,
      ⟨extendPacket0 0xc3003900780006, extendPacket0 0x21000a0008001b, extendPacket0 0x48032a8002d00000⟩,
      ⟨extendPacket0 0xca00cc008d0006, extendPacket0 0x2600130013001b, extendPacket0 0x186198024090000⟩,
      ⟨extendPacket0 0x4900eb00840006, extendPacket0 0x17001e0019001b, extendPacket0 0x111100000000⟩], [
      ⟨0, 1, extendPacket0 0x19f0a0a48e10229⟩,
      ⟨0, 2, extendPacket0 0x40cf0a10289a0187⟩,
      ⟨0, 3, extendPacket0 0x54b840bb00980000⟩,
      ⟨0, 4, extendPacket0 0x1102b260010000⟩,
      ⟨0, 5, extendPacket0 0x40cf1c8202d21609⟩,
      ⟨1, 2, extendPacket0 0x48032120403902cf⟩,
      ⟨1, 3, extendPacket0 0x8a26b8b0000024e⟩,
      ⟨1, 4, extendPacket0 0x18e2aaa54190000⟩,
      ⟨1, 5, extendPacket0 0x88a61e1145a0000⟩,
      ⟨2, 3, extendPacket0 0x15e840a1000003c9⟩,
      ⟨2, 4, extendPacket0 0x18e000000001420⟩,
      ⟨2, 5, extendPacket0 0x18e16e8000002cf⟩,
      ⟨3, 4, extendPacket0 0x1a640a116100000⟩,
      ⟨3, 5, extendPacket0 0x168814c21447⟩,
      ⟨4, 5, extendPacket0 0x6000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x1400c8001a00bb, extendPacket0 0xc0032002c0005, extendPacket0 0x502801e011220303⟩,
      ⟨extendPacket0 0x6900e300f8009b, extendPacket0 0x13000c0038000d, extendPacket0 0x780480304b00285⟩,
      ⟨extendPacket0 0x28006f00da003f, extendPacket0 0x16000f000c0017, extendPacket0 0x5280210c21120483⟩,
      ⟨extendPacket0 0x74009a002f00bd, extendPacket0 0x1800160017001e, extendPacket0 0x528618034800505⟩,
      ⟨extendPacket0 0x1400c0001a00bb, extendPacket0 0xc0020002c0005, extendPacket0 0x186000000000⟩,
      ⟨extendPacket0 0x1400de001a00bb, extendPacket0 0xc0027002c0005, extendPacket0 0x112200000000⟩,
      ⟨extendPacket0 0x14003d001a00bb, extendPacket0 0xc002b002c0005, extendPacket0 0x2d00000000⟩], [
      ⟨0, 1, extendPacket0 0x280600120a00106⟩,
      ⟨0, 2, extendPacket0 0xa0a00000161⟩,
      ⟨0, 3, extendPacket0 0x1586421320a00925⟩,
      ⟨0, 4, extendPacket0 0x1408000034621526⟩,
      ⟨0, 5, extendPacket0 0x1c9800001541⟩,
      ⟨1, 2, extendPacket0 0x2800b8a000000e6⟩,
      ⟨1, 3, extendPacket0 0x4107692300000067⟩,
      ⟨1, 4, extendPacket0 0x550f600114200000⟩,
      ⟨1, 5, extendPacket0 0x1ce200000000⟩,
      ⟨2, 3, extendPacket0 0x28001f00980bea⟩,
      ⟨2, 4, extendPacket0 0x142000e6⟩,
      ⟨2, 5, extendPacket0 0x143a15220000⟩,
      ⟨3, 4, extendPacket0 0x15ae0000145a1447⟩,
      ⟨3, 5, extendPacket0 0x2ad00981541⟩,
      ⟨4, 5, extendPacket0 0x6014200000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x10016004d0019, extendPacket0 0x15001500330004, extendPacket0 0x55000a0a002d20c1⟩,
      ⟨extendPacket0 0x1c004c00440042, extendPacket0 0x1e002300390029, extendPacket0 0x52802a828282244⟩,
      ⟨extendPacket0 0x3d004400cd0039, extendPacket0 0xf00310003000c, extendPacket0 0x5028483028050285⟩,
      ⟨extendPacket0 0x100da004d0019, extendPacket0 0x15000600330004, extendPacket0 0x409200000000⟩], [
      ⟨0, 1, extendPacket0 0x40bb28780000⟩,
      ⟨0, 2, extendPacket0 0x1a00002140⟩,
      ⟨0, 3, extendPacket0 0x15ae00002a480844⟩,
      ⟨0, 4, extendPacket0 0x140802a828020000⟩,
      ⟨0, 5, extendPacket0 0x1a2ad00348⟩,
      ⟨1, 2, extendPacket0 0x4aab00000000⟩,
      ⟨1, 3, extendPacket0 0x4107000000000000⟩,
      ⟨1, 4, extendPacket0 0x550f420900050000⟩,
      ⟨1, 5, extendPacket0 0x4aab007f0000⟩,
      ⟨2, 3, extendPacket0 0x2985⟩,
      ⟨2, 4, extendPacket0 0x1a00000000⟩,
      ⟨2, 5, extendPacket0 0x2208⟩,
      ⟨3, 4, extendPacket0 0x15ae000000000000⟩,
      ⟨3, 5, extendPacket0 0xe20106⟩,
      ⟨4, 5, extendPacket0 0x2a800000000⟩]⟩]⟩

private theorem packet0_ok : packet0.valid 4 5255 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5255 ledger0.rates packet0 = true)

private def block0 : Section.Block 4 5255 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

private theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

private def extendPacket1 := widen 8 1 0

private def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x120011, 0x140028], 6, ![
    ⟨extendPacket1 0x6100ea, extendPacket1 0x401162c2⟩,
    ⟨extendPacket1 0x4800c4, extendPacket1 0x6b800218⟩,
    ⟨extendPacket1 0x560051, extendPacket1 0xa0a4141⟩,
    ⟨extendPacket1 0x200068, extendPacket1 0x1446ac4⟩,
    ⟨extendPacket1 0x400040, extendPacket1 0x14001400⟩,
    ⟨extendPacket1 0xc000c0, extendPacket1 0x7a607a60⟩], [
    ⟨16, [
      ⟨extendPacket1 0x480046, extendPacket1 0x2000b, extendPacket1 0x4b00001e⟩,
      ⟨extendPacket1 0x56002a, extendPacket1 0x40021, extendPacket1 0xa0a08a2⟩,
      ⟨extendPacket1 0x410004, extendPacket1 0x90022, extendPacket1 0x551818⟩,
      ⟨extendPacket1 0x900a8, extendPacket1 0xb0028, extendPacket1 0x28510a4⟩,
      ⟨extendPacket1 0x170046, extendPacket1 0xd000b, extendPacket1 0x4b0000⟩,
      ⟨extendPacket1 0x210046, extendPacket1 0x11000b, extendPacket1 0x44110000⟩,
      ⟨extendPacket1 0x80046, extendPacket1 0x12000b, extendPacket1 0x7800000⟩], [
      ⟨0, 1, extendPacket1 0x4387007f⟩,
      ⟨0, 2, extendPacket1 0x40ab0000⟩,
      ⟨0, 3, extendPacket1 0x1f10086⟩,
      ⟨0, 4, extendPacket1 0x14310000⟩,
      ⟨0, 5, extendPacket1 0x144408a2⟩,
      ⟨1, 2, extendPacket1 0x4b250000⟩,
      ⟨1, 3, extendPacket1 0x2c6083c⟩,
      ⟨1, 4, extendPacket1 0x57a70000⟩,
      ⟨1, 5, extendPacket1 0x1444145f⟩,
      ⟨2, 3, extendPacket1 0x1ea0000⟩,
      ⟨3, 5, extendPacket1 0x14a6⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1e0051, extendPacket1 0x60004, extendPacket1 0x61804141⟩,
      ⟨extendPacket1 0x290017, extendPacket1 0x3000f, extendPacket1 0x22114848⟩,
      ⟨extendPacket1 0x7f0084, extendPacket1 0x70012, extendPacket1 0x21120618⟩,
      ⟨extendPacket1 0x3e0011, extendPacket1 0xe0014, extendPacket1 0x60061441⟩,
      ⟨extendPacket1 0x3f00c2, extendPacket1 0x170019, extendPacket1 0x4831806⟩,
      ⟨extendPacket1 0x360013, extendPacket1 0x1c002d, extendPacket1 0x6062121⟩,
      ⟨extendPacket1 0x1e0044, extendPacket1 0x60032, extendPacket1 0x78⟩,
      ⟨extendPacket1 0x1e002e, extendPacket1 0x60003, extendPacket1 0x208a⟩,
      ⟨extendPacket1 0x1e0039, extendPacket1 0x6000c, extendPacket1 0x285⟩], [
      ⟨0, 1, extendPacket1 0x2a26087⟩,
      ⟨0, 2, extendPacket1 0x112309⟩,
      ⟨0, 3, extendPacket1 0x1e06087⟩,
      ⟨0, 4, extendPacket1 0x5481022e⟩,
      ⟨0, 5, extendPacket1 0x14443461⟩,
      ⟨1, 2, extendPacket1 0x2202022e⟩,
      ⟨1, 3, extendPacket1 0x60650a0a⟩,
      ⟨1, 4, extendPacket1 0x57a71420⟩,
      ⟨1, 5, extendPacket1 0x14441438⟩,
      ⟨2, 3, extendPacket1 0x9c4⟩,
      ⟨2, 4, extendPacket1 0x1447⟩,
      ⟨2, 5, extendPacket1 0x32f⟩,
      ⟨3, 4, extendPacket1 0x15a40824⟩,
      ⟨3, 5, extendPacket1 0x16821420⟩,
      ⟨4, 5, extendPacket1 0x67⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x160002, extendPacket1 0x140039, extendPacket1 0x1e006006⟩,
      ⟨extendPacket1 0x100bb, extendPacket1 0x190005, extendPacket1 0x50050303⟩,
      ⟨extendPacket1 0x490095, extendPacket1 0x1b0006, extendPacket1 0x2854209⟩,
      ⟨extendPacket1 0x1f007f, extendPacket1 0x1f0007, extendPacket1 0x483208a⟩,
      ⟨extendPacket1 0x37003f, extendPacket1 0x50017, extendPacket1 0x48030483⟩,
      ⟨extendPacket1 0x160093, extendPacket1 0x14001d, extendPacket1 0x505⟩], [
      ⟨0, 1, extendPacket1 0xa006248⟩,
      ⟨0, 2, extendPacket1 0x6087⟩,
      ⟨0, 3, extendPacket1 0x40a16842⟩,
      ⟨0, 4, extendPacket1 0x548160e0⟩,
      ⟨0, 5, extendPacket1 0x6842⟩,
      ⟨1, 2, extendPacket1 0x43870000⟩,
      ⟨1, 3, extendPacket1 0x640000⟩,
      ⟨1, 4, extendPacket1 0x1e201420⟩,
      ⟨1, 5, extendPacket1 0x14441447⟩,
      ⟨2, 3, extendPacket1 0x3420187⟩,
      ⟨2, 4, extendPacket1 0x2a20166⟩,
      ⟨2, 5, extendPacket1 0x14440000⟩,
      ⟨3, 4, extendPacket1 0x14201420⟩,
      ⟨3, 5, extendPacket1 0x1447⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xa80006, extendPacket1 0x2a001b, extendPacket1 0x10a40c12⟩,
      ⟨extendPacket1 0x280015, extendPacket1 0x1a0036, extendPacket1 0x78000909⟩,
      ⟨extendPacket1 0x7e006e, extendPacket1 0x1e0013, extendPacket1 0x10c2140a⟩,
      ⟨extendPacket1 0xc000d5, extendPacket1 0x200016, extendPacket1 0x18601111⟩,
      ⟨extendPacket1 0xb60006, extendPacket1 0x2c001b, extendPacket1 0x60060000⟩], [
      ⟨0, 1, extendPacket1 0x18⟩,
      ⟨0, 2, extendPacket1 0x2a8⟩,
      ⟨0, 3, extendPacket1 0xa0a⟩,
      ⟨0, 5, extendPacket1 0x1688⟩,
      ⟨1, 2, extendPacket1 0x62a30018⟩,
      ⟨1, 3, extendPacket1 0xa640251⟩,
      ⟨1, 4, extendPacket1 0x6b850000⟩,
      ⟨1, 5, extendPacket1 0x7fa50249⟩,
      ⟨2, 3, extendPacket1 0x6408a2⟩,
      ⟨2, 4, extendPacket1 0x2a20000⟩,
      ⟨2, 5, extendPacket1 0x1682170f⟩,
      ⟨3, 4, extendPacket1 0x1e01420⟩,
      ⟨3, 5, extendPacket1 0x17621c82⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x600042, extendPacket1 0x180029, extendPacket1 0x11440066⟩,
      ⟨extendPacket1 0x68006a, extendPacket1 0xa0031, extendPacket1 0x8c408a2⟩,
      ⟨extendPacket1 0x690068, extendPacket1 0x130008, extendPacket1 0x198008c4⟩], [
      ⟨0, 1, extendPacket1 0x8a20000⟩,
      ⟨0, 3, extendPacket1 0x1e00086⟩,
      ⟨0, 4, extendPacket1 0x86⟩,
      ⟨0, 5, extendPacket1 0x144408c5⟩,
      ⟨1, 3, extendPacket1 0xb840000⟩,
      ⟨1, 4, extendPacket1 0x8a20000⟩,
      ⟨1, 5, extendPacket1 0x14440000⟩,
      ⟨3, 4, extendPacket1 0x640843⟩,
      ⟨3, 5, extendPacket1 0x16820824⟩,
      ⟨4, 5, extendPacket1 0x67⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xe90028, extendPacket1 0x230018, extendPacket1 0x11111e00⟩,
      ⟨extendPacket1 0x8100c0, extendPacket1 0x290020, extendPacket1 0x11111860⟩,
      ⟨extendPacket1 0xe90080, extendPacket1 0x230030, extendPacket1 0x660⟩], [
      ⟨0, 1, extendPacket1 0x110000⟩,
      ⟨0, 3, extendPacket1 0x110249⟩,
      ⟨0, 5, extendPacket1 0x249⟩,
      ⟨1, 3, extendPacket1 0x3420000⟩,
      ⟨1, 5, extendPacket1 0x14440000⟩,
      ⟨3, 4, extendPacket1 0x1c63⟩,
      ⟨3, 5, extendPacket1 0x16820843⟩,
      ⟨4, 5, extendPacket1 0x1420⟩]⟩]⟩

private theorem packet1_ok : packet1.valid 4 5255 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5255 ledger0.rates packet1 = true)

private def block1 : Section.Block 4 5255 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

private theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

private def extendPacket2 := widen 8 2 0

private def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x13001300060036, 0x280028001b002b], 6, ![
    ⟨extendPacket2 0x510051005100a5, extendPacket2 0x4141414141414209⟩,
    ⟨extendPacket2 0xc400c4005600a2, extendPacket2 0x21802180a0a0942⟩,
    ⟨extendPacket2 0x920092002000d4, extendPacket2 0x81208120144020c⟩,
    ⟨extendPacket2 0x68006800780078, extendPacket2 0x6ac46ac46ad06ad0⟩,
    ⟨extendPacket2 0x40004000400040, extendPacket2 0x1400140014001400⟩,
    ⟨extendPacket2 0xc000c000c000c0, extendPacket2 0x7a607a607a607a60⟩], [
    ⟨16, [
      ⟨extendPacket2 0x11001100510094, extendPacket2 0x11001100010014, extendPacket2 0x144114414141120c⟩,
      ⟨extendPacket2 0x160016000e0031, extendPacket2 0x160016000e0015, extendPacket2 0x140a140a410a5005⟩,
      ⟨extendPacket2 0x44004400110049, extendPacket2 0x3200320011001d, extendPacket2 0x6060606014412211⟩,
      ⟨extendPacket2 0x1500150016004e, extendPacket2 0x3300330012001e, extendPacket2 0x24092409140a6018⟩,
      ⟨extendPacket2 0x12001200510094, extendPacket2 0x34003400010014, extendPacket2 0x4422442200000000⟩], [
      ⟨0, 1, extendPacket2 0x420942094134403c⟩,
      ⟨0, 2, extendPacket2 0x4040404001704204⟩,
      ⟨0, 3, extendPacket2 0x2208220840446073⟩,
      ⟨0, 4, extendPacket2 0x14550000⟩,
      ⟨0, 5, extendPacket2 0x1445144500001452⟩,
      ⟨1, 2, extendPacket2 0xa0a0a0a000a0000⟩,
      ⟨1, 3, extendPacket2 0x8430843000a2030⟩,
      ⟨1, 4, extendPacket2 0x142a0000⟩,
      ⟨1, 5, extendPacket2 0x143a143a00000000⟩,
      ⟨2, 3, extendPacket2 0x249024941414209⟩,
      ⟨2, 5, extendPacket2 0x143a143a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x560056005600a2, extendPacket2 0x6000600020002, extendPacket2 0xa0a0a0a0a0a0942⟩,
      ⟨extendPacket2 0x84008400070007, extendPacket2 0x12001200030003, extendPacket2 0x6180618004b0303⟩,
      ⟨extendPacket2 0xd200d200090009, extendPacket2 0x140014000d000d, extendPacket2 0xc120c120a410a41⟩], [
      ⟨0, 1, extendPacket2 0xa7f0b77⟩,
      ⟨0, 2, extendPacket2 0x40314031⟩,
      ⟨0, 3, extendPacket2 0x105000d⟩,
      ⟨1, 2, extendPacket2 0x1a001a0a000840⟩,
      ⟨1, 3, extendPacket2 0x84308430a000840⟩,
      ⟨1, 4, extendPacket2 0x160c160c00000000⟩,
      ⟨1, 5, extendPacket2 0x1445144500000000⟩,
      ⟨2, 3, extendPacket2 0x249024941414209⟩,
      ⟨2, 4, extendPacket2 0x1c061c0600000000⟩,
      ⟨2, 5, extendPacket2 0x1445144500000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x70007004700a5, extendPacket2 0x7000700130001, extendPacket2 0x4848484841414209⟩,
      ⟨extendPacket2 0x400040060000e, extendPacket2 0x2200220014000e, extendPacket2 0x484848481144410a⟩,
      ⟨extendPacket2 0x7000700310047, extendPacket2 0x7000700150013, extendPacket2 0x50050303⟩], [
      ⟨0, 1, extendPacket2 0x1a001a4141430b⟩,
      ⟨0, 2, extendPacket2 0x487c487c01050238⟩,
      ⟨0, 3, extendPacket2 0x3424204⟩,
      ⟨0, 4, extendPacket2 0x235⟩,
      ⟨0, 5, extendPacket2 0x4040404016120000⟩,
      ⟨1, 2, extendPacket2 0x22c022c00000102⟩,
      ⟨1, 3, extendPacket2 0x102⟩,
      ⟨1, 4, extendPacket2 0x102⟩,
      ⟨1, 5, extendPacket2 0x1a001a00000000⟩,
      ⟨2, 3, extendPacket2 0x249024941414209⟩,
      ⟨2, 5, extendPacket2 0x859085900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x47004700180014, extendPacket2 0x170017001c0024, extendPacket2 0x30303032a805028⟩,
      ⟨extendPacket2 0x300030049001d, extendPacket2 0x250025001d0029, extendPacket2 0x30303030a145028⟩,
      ⟨extendPacket2 0x470047004e0014, extendPacket2 0x170017001e0024, extendPacket2 0x20940000⟩], [
      ⟨0, 1, extendPacket2 0x10101010a000000⟩,
      ⟨0, 2, extendPacket2 0x40440238⟩,
      ⟨0, 3, extendPacket2 0x1704204⟩,
      ⟨0, 4, extendPacket2 0x101010100000000⟩,
      ⟨0, 5, extendPacket2 0x101010100001420⟩,
      ⟨1, 2, extendPacket2 0x826082600750000⟩,
      ⟨1, 3, extendPacket2 0x843084320d50000⟩,
      ⟨1, 4, extendPacket2 0x236023600000000⟩,
      ⟨1, 5, extendPacket2 0x253025300000000⟩,
      ⟨2, 3, extendPacket2 0x41414209⟩,
      ⟨2, 4, extendPacket2 0x1a001a00000000⟩,
      ⟨2, 5, extendPacket2 0x1a001a00001420⟩,
      ⟨3, 5, extendPacket2 0x1420⟩]⟩]⟩

private theorem packet2_ok : packet2.valid 4 5255 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5255 ledger0.rates packet2 = true)

private def block2 : Section.Block 4 5255 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩

private theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true

private def extendPacket3 := widen 8 1 0

private def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x1700b2, 0x90009], 6, ![
    ⟨extendPacket3 0x920034, extendPacket3 0x8127928⟩,
    ⟨extendPacket3 0x1900d9, extendPacket3 0x2ac150a1⟩,
    ⟨extendPacket3 0x200062, extendPacket3 0x1447322⟩,
    ⟨extendPacket3 0xf40030, extendPacket3 0x3480150⟩,
    ⟨extendPacket3 0x400040, extendPacket3 0x14001400⟩,
    ⟨extendPacket3 0xc000e0, extendPacket3 0x7a607b24⟩], [
    ⟨16, [
      ⟨extendPacket3 0xd200d9, extendPacket3 0x110002, extendPacket3 0xc1240a1⟩,
      ⟨extendPacket3 0x60016, extendPacket3 0x1d0015, extendPacket3 0x1806140a⟩,
      ⟨extendPacket3 0xd9000d, extendPacket3 0x220023, extendPacket3 0x40a15028⟩,
      ⟨extendPacket3 0x4b001b, extendPacket3 0x230036, extendPacket3 0x330483⟩,
      ⟨extendPacket3 0xd00d9, extendPacket3 0x2e0002, extendPacket3 0x50050000⟩,
      ⟨extendPacket3 0xb00d9, extendPacket3 0x330002, extendPacket3 0x4830000⟩], [
      ⟨0, 1, extendPacket3 0x8b0011e⟩,
      ⟨0, 2, extendPacket3 0x84e1e2a⟩,
      ⟨0, 3, extendPacket3 0x8230000⟩,
      ⟨0, 4, extendPacket3 0x12140f⟩,
      ⟨0, 5, extendPacket3 0x1c7c4209⟩,
      ⟨1, 2, extendPacket3 0x325019f⟩,
      ⟨1, 3, extendPacket3 0x1610000⟩,
      ⟨1, 4, extendPacket3 0x14a114a1⟩,
      ⟨1, 5, extendPacket3 0x84e0081⟩,
      ⟨2, 4, extendPacket3 0x6d0000⟩,
      ⟨2, 5, extendPacket3 0x43050823⟩,
      ⟨3, 5, extendPacket3 0x41410000⟩,
      ⟨4, 5, extendPacket3 0x144d1420⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x190004, extendPacket3 0x20009, extendPacket3 0x2a805050⟩,
      ⟨extendPacket3 0x460012, extendPacket3 0xd001c, extendPacket3 0xa0a6600⟩,
      ⟨extendPacket3 0x1f0009, extendPacket3 0x1f002a, extendPacket3 0x348002d0⟩,
      ⟨extendPacket3 0x14001f, extendPacket3 0x2c003f, extendPacket3 0x50283480⟩,
      ⟨extendPacket3 0x120004, extendPacket3 0x310009, extendPacket3 0x44220000⟩], [
      ⟨0, 1, extendPacket3 0x22e420a0⟩,
      ⟨0, 2, extendPacket3 0x8235400⟩,
      ⟨0, 3, extendPacket3 0x84e0050⟩,
      ⟨0, 4, extendPacket3 0x8235400⟩,
      ⟨0, 5, extendPacket3 0x5c232021⟩,
      ⟨1, 2, extendPacket3 0x20a002a8⟩,
      ⟨1, 3, extendPacket3 0x22e40050⟩,
      ⟨1, 4, extendPacket3 0x3cce148e⟩,
      ⟨1, 5, extendPacket3 0x84e0000⟩,
      ⟨2, 4, extendPacket3 0x14200229⟩,
      ⟨2, 5, extendPacket3 0x56290229⟩,
      ⟨3, 4, extendPacket3 0x14200000⟩,
      ⟨3, 5, extendPacket3 0x546d0050⟩,
      ⟨4, 5, extendPacket3 0x546d1420⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf40056, extendPacket3 0x80005, extendPacket3 0x3480a0a⟩,
      ⟨extendPacket3 0x600094, extendPacket3 0x140031, extendPacket3 0x1144120c⟩,
      ⟨extendPacket3 0x9400c2, extendPacket3 0x1c0034, extendPacket3 0x120c1806⟩], [
      ⟨0, 2, extendPacket3 0x140f⟩,
      ⟨0, 4, extendPacket3 0x80c⟩,
      ⟨0, 5, extendPacket3 0x80c⟩,
      ⟨1, 4, extendPacket3 0x2440000⟩,
      ⟨2, 3, extendPacket3 0x10c0000⟩,
      ⟨2, 4, extendPacket3 0x1610206⟩,
      ⟨2, 5, extendPacket3 0x3480206⟩,
      ⟨3, 4, extendPacket3 0x6d0000⟩,
      ⟨3, 5, extendPacket3 0x15410000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x390062, extendPacket3 0x60004, extendPacket3 0x28051122⟩,
      ⟨extendPacket3 0xcd008f, extendPacket3 0xe0007, extendPacket3 0x28051089⟩,
      ⟨extendPacket3 0x390074, extendPacket3 0x60011, extendPacket3 0x528⟩,
      ⟨extendPacket3 0x3900cf, extendPacket3 0x60017, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x11e⟩,
      ⟨0, 2, extendPacket3 0x153e⟩,
      ⟨0, 4, extendPacket3 0x11e⟩,
      ⟨1, 2, extendPacket3 0x348011e⟩,
      ⟨1, 3, extendPacket3 0x29630000⟩,
      ⟨1, 4, extendPacket3 0x14a1⟩,
      ⟨2, 3, extendPacket3 0x2440000⟩,
      ⟨2, 4, extendPacket3 0x140f⟩]⟩]⟩

private theorem packet3_ok : packet3.valid 4 5255 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5255 ledger0.rates packet3 = true)

private def block3 : Section.Block 4 5255 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩

private theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true

private def extendPacket4 := widen 8 0 0

private def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0xb2, 0x39], 6, ![
    ⟨extendPacket4 0x34, extendPacket4 0x7928⟩,
    ⟨extendPacket4 0x91, extendPacket4 0x3b21⟩,
    ⟨extendPacket4 0x2a, extendPacket4 0x18a2⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x150⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1400⟩,
    ⟨extendPacket4 0xa8, extendPacket4 0x10a4⟩], [
    ⟨8, [
      ⟨extendPacket4 0xa5, extendPacket4 0x3, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0x4, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x44, extendPacket4 0x19, extendPacket4 0x4848⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x23, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x26, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x2f, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0xcf, extendPacket4 0x17, extendPacket4 0x483⟩,
      ⟨extendPacket4 0xd5, extendPacket4 0x1b, extendPacket4 0x5500⟩], [
      ⟨0, 1, extendPacket4 0x433f⟩,
      ⟨0, 2, extendPacket4 0x1d1d⟩,
      ⟨0, 3, extendPacket4 0x824⟩,
      ⟨0, 4, extendPacket4 0x80b⟩,
      ⟨0, 5, extendPacket4 0x5481⟩,
      ⟨1, 2, extendPacket4 0x337⟩,
      ⟨1, 3, extendPacket4 0x149⟩,
      ⟨1, 4, extendPacket4 0x2f⟩,
      ⟨1, 5, extendPacket4 0x2a8⟩,
      ⟨2, 3, extendPacket4 0x166⟩,
      ⟨2, 4, extendPacket4 0x14a6⟩,
      ⟨3, 4, extendPacket4 0x1546⟩,
      ⟨3, 5, extendPacket4 0x149⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1e, extendPacket4 0x5, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x9, extendPacket4 0x7878⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0xc, extendPacket4 0x1122⟩,
      ⟨extendPacket4 0x70, extendPacket4 0x18, extendPacket4 0x550⟩,
      ⟨extendPacket4 0xa8, extendPacket4 0x20, extendPacket4 0x10a4⟩,
      ⟨extendPacket4 0xc2, extendPacket4 0x34, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x74, extendPacket4 0x11, extendPacket4 0x528⟩], [
      ⟨0, 2, extendPacket4 0x6825⟩,
      ⟨0, 3, extendPacket4 0x7c7a⟩,
      ⟨0, 4, extendPacket4 0x1c2b⟩,
      ⟨0, 5, extendPacket4 0x8a2⟩,
      ⟨2, 3, extendPacket4 0x2f⟩,
      ⟨2, 4, extendPacket4 0x2f⟩,
      ⟨2, 5, extendPacket4 0x86⟩,
      ⟨3, 4, extendPacket4 0x145f⟩,
      ⟨4, 5, extendPacket4 0x2f⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x6a, extendPacket4 0x14, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x2a, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x4d, extendPacket4 0x33, extendPacket4 0x4224⟩,
      ⟨extendPacket4 0x34, extendPacket4 0x1, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0xd1, extendPacket4 0x12, extendPacket4 0xc21⟩,
      ⟨extendPacket4 0x6e, extendPacket4 0x1d, extendPacket4 0x140a⟩], [
      ⟨0, 1, extendPacket4 0x5e22⟩,
      ⟨0, 2, extendPacket4 0x80b⟩,
      ⟨0, 3, extendPacket4 0x2f⟩,
      ⟨0, 4, extendPacket4 0x5428⟩,
      ⟨0, 5, extendPacket4 0x4027⟩,
      ⟨1, 3, extendPacket4 0x201⟩,
      ⟨1, 4, extendPacket4 0x1621⟩,
      ⟨1, 5, extendPacket4 0xa9⟩,
      ⟨2, 3, extendPacket4 0x86⟩,
      ⟨2, 4, extendPacket4 0x1489⟩,
      ⟨2, 5, extendPacket4 0xa9⟩,
      ⟨3, 4, extendPacket4 0x140f⟩,
      ⟨3, 5, extendPacket4 0x2f⟩,
      ⟨4, 5, extendPacket4 0x2f⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x95, extendPacket4 0xb, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0xe1, extendPacket4 0x1a, extendPacket4 0xa41⟩,
      ⟨extendPacket4 0x39, extendPacket4 0x22, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x27, extendPacket4 0x27, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x98, extendPacket4 0x28, extendPacket4 0x1e0⟩,
      ⟨extendPacket4 0xc6, extendPacket4 0x3d, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x136⟩,
      ⟨0, 2, extendPacket4 0x4885⟩,
      ⟨0, 3, extendPacket4 0x4803⟩,
      ⟨0, 4, extendPacket4 0x824⟩,
      ⟨0, 5, extendPacket4 0x4197⟩,
      ⟨1, 2, extendPacket4 0x19f⟩,
      ⟨1, 3, extendPacket4 0x22e⟩,
      ⟨1, 4, extendPacket4 0x201⟩,
      ⟨1, 5, extendPacket4 0x22e⟩,
      ⟨2, 3, extendPacket4 0x1cf⟩,
      ⟨2, 4, extendPacket4 0x2f⟩,
      ⟨2, 5, extendPacket4 0x824⟩,
      ⟨3, 5, extendPacket4 0x2f⟩,
      ⟨4, 5, extendPacket4 0x2f⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x49, extendPacket4 0x3a, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x91, extendPacket4 0x2, extendPacket4 0x3300⟩,
      ⟨extendPacket4 0xbb, extendPacket4 0x6, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x8f, extendPacket4 0x7, extendPacket4 0x5280⟩,
      ⟨extendPacket4 0xb6, extendPacket4 0x25, extendPacket4 0x6006⟩], [
      ⟨0, 1, extendPacket4 0x6200⟩,
      ⟨0, 2, extendPacket4 0x3406⟩,
      ⟨0, 5, extendPacket4 0x6087⟩,
      ⟨1, 2, extendPacket4 0x19f⟩,
      ⟨1, 3, extendPacket4 0x201⟩,
      ⟨1, 4, extendPacket4 0x201⟩,
      ⟨1, 5, extendPacket4 0x287⟩,
      ⟨2, 3, extendPacket4 0xa9⟩,
      ⟨2, 4, extendPacket4 0xa9⟩,
      ⟨2, 5, extendPacket4 0x86⟩,
      ⟨3, 5, extendPacket4 0x2f⟩,
      ⟨4, 5, extendPacket4 0x2f⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2e, extendPacket4 0xd, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0xbf, extendPacket4 0xf, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0xcb, extendPacket4 0x1e, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x9c, extendPacket4 0x21, extendPacket4 0x408c⟩,
      ⟨extendPacket4 0x67, extendPacket4 0x37, extendPacket4 0x1806⟩], [
      ⟨0, 1, extendPacket4 0x6001⟩,
      ⟨0, 2, extendPacket4 0x408e⟩,
      ⟨0, 3, extendPacket4 0x5c0c⟩,
      ⟨0, 4, extendPacket4 0x2802⟩,
      ⟨0, 5, extendPacket4 0x5c8a⟩,
      ⟨1, 2, extendPacket4 0x86⟩,
      ⟨1, 4, extendPacket4 0x2f⟩,
      ⟨1, 5, extendPacket4 0x86⟩,
      ⟨2, 3, extendPacket4 0x86⟩,
      ⟨2, 5, extendPacket4 0x86⟩,
      ⟨4, 5, extendPacket4 0x2f⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x8b, extendPacket4 0xe, extendPacket4 0x2d0⟩,
      ⟨extendPacket4 0x3d, extendPacket4 0x2b, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x2e, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x63, extendPacket4 0x3e, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x201⟩,
      ⟨0, 2, extendPacket4 0x1b0⟩,
      ⟨0, 4, extendPacket4 0x136⟩,
      ⟨0, 5, extendPacket4 0x824⟩,
      ⟨1, 2, extendPacket4 0x3b1⟩,
      ⟨1, 5, extendPacket4 0x2a8⟩,
      ⟨2, 4, extendPacket4 0x2f⟩,
      ⟨2, 5, extendPacket4 0x88d⟩,
      ⟨3, 4, extendPacket4 0x149⟩,
      ⟨3, 5, extendPacket4 0x50⟩,
      ⟨4, 5, extendPacket4 0x2f⟩]⟩]⟩

private theorem packet4_ok : packet4.valid 4 5255 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5255 ledger0.rates packet4 = true)

private def block4 : Section.Block 4 5255 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩

private theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true

private def packets : List (Section.Scores.Priced 4 5255) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩]

private def guard := Section.Scores.guard packets

private theorem guard_ok : Pivot.Spaces.Safe 4 5255 guard :=
  Section.Scores.safe patterns4 packets

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[1, 3, 0, 1, 0, 3, 1], [(7, 6), (7, 5), (6, 7), (6, 5), (6, 4), (6, 2), (7, 6), (5, 7), (5, 6), (5, 4), (5, 2), (6, 5), (1, 0), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1], [(7, 6), (5, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0], [(7, 6), (7, 4), (7, 0), (5, 6), (5, 4), (5, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(7, 4), (7, 0), (5, 6), (5, 0), (2, 0), (1, 0)]⟩,
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 2], [(7, 4), (7, 2), (7, 1), (5, 6), (5, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3], [(7, 6), (7, 4), (7, 2), (7, 1), (5, 6), (5, 4), (5, 0), (3, 2), (3, 1), (3, 0)]⟩,
  ⟨[3, 0, 1, 0, 3], [(7, 5), (5, 7), (5, 1), (7, 5), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1], [(7, 5), (7, 2), (7, 1), (7, 0), (5, 7), (5, 2), (5, 0), (7, 5), (3, 2), (3, 1), (3, 0), (1, 0), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 0, 1, 0, 3], [(7, 6), (7, 5), (7, 4), (5, 7), (5, 4), (5, 2), (7, 5), (2, 0), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(7, 2), (7, 1), (7, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(7, 6), (7, 2), (7, 1), (7, 0), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 5255) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 5255 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun _ => 0

private def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr3 : ℕ → ℕ := fun _ => 0

private def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr6 : ℕ → ℕ := fun _ => 0

private def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr8 : ℕ → ℕ := fun _ => 0

private def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr11 : ℕ → ℕ := fun _ => 0

private def scheme14 : Scheme 4 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr14 : ℕ → ℕ := fun _ => 0

private def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr16 : ℕ → ℕ := fun j => match j with
      | 50 => 24
      | 131 => 25
      | _ => 0

private def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr18 : ℕ → ℕ := fun j => readGuide #[0x300c000000000000300e000000000000002700000000000000000000000000003010000000280000300f00000024000000260000000000000000000000000000000000000000] (j % 18)

private def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr19 : ℕ → ℕ := fun _ => 0

private def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr23 : ℕ → ℕ := fun j => readGuide #[0x300500000000000000000000000600000002000000000000300200000005000030000000000000000000000000000000300600000000] (j % 14)

private def scheme26 : Scheme 8 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr26 : ℕ → ℕ := fun j => match j with
      | 33 => 24600
      | 139 => 24607
      | _ => 0

private def scheme27 : Scheme 8 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr27 : ℕ → ℕ := fun j => readGuide #[0x90000000000000009008000000000000c0000000000c0000000000000000000000140000c0080000000000000000] (j % 13)

private def scheme36 : Scheme 8 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr36 : ℕ → ℕ := fun j => readGuide #[0x60000000600c0000601300006004000060150000600e000060030000000000000000] (j % 9)

private def scheme38 : Scheme 8 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr38 : ℕ → ℕ := fun _ => 0

private def scheme39 : Scheme 8 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr39 : ℕ → ℕ := fun j => match j with
      | 1 => 36876
      | 3 => 36878
      | 152 => 36886
      | 184 => 36887
      | _ => 0

private def scheme41 : Scheme 8 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr41 : ℕ → ℕ := fun _ => 0

private def scheme51 : Scheme 12 := ⟨[1, 2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr51 : ℕ → ℕ := fun _ => 0

private def scheme52 : Scheme 12 := ⟨[1, 2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr52 : ℕ → ℕ := fun _ => 0

private def scheme54 : Scheme 12 := ⟨[1, 6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr54 : ℕ → ℕ := fun _ => 0

private def scheme55 : Scheme 12 := ⟨[2, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr55 : ℕ → ℕ := fun _ => 0

private def scheme56 : Scheme 12 := ⟨[2, 5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr56 : ℕ → ℕ := fun _ => 0

private def scheme58 : Scheme 12 := ⟨[3, 5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr58 : ℕ → ℕ := fun _ => 0

private def five58 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 3, 0, 1, 8, 10, 0, 2, 8, 12, 8, 4, 8, 8], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4), (8, 4), (11, 4)]⟩
private def entry58 : Sparse.Entry 12 := ⟨scheme58, [0], addr58⟩
private def five56 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 3, 0, 1, 8, 10, 0, 2, 8, 12, 8, 4, 8, 8], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(12, 4), (14, 4)]⟩
private def entry56 : Sparse.Entry 12 := ⟨scheme56, [0], addr56⟩
private def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 3, 0, 1, 8, 10, 0, 2, 8, 12, 8, 4, 8, 8], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(12, 4), (14, 4)]⟩
private def entry55 : Sparse.Entry 12 := ⟨scheme55, [0], addr55⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 3, 0, 1, 8, 10, 0, 2, 8, 12, 8, 4, 8, 8], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(7, 4), (12, 2)]⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [0], addr54⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 3, 0, 1, 8, 10, 0, 2, 8, 12, 8, 4, 8, 8], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(12, 4), (2, 2)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 3, 0, 1, 8, 10, 0, 2, 8, 12, 8, 4, 8, 8], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(7, 4), (12, 4)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames41 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 2], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [1], [0, 1], [0], [], [0, 1], [1], [], [0]], ⟨![0, 3, 0, 0, 1, 11, 9, 3, 1, 8, 12, 11, 7, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 12], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [1], [0, 1], [0], [], [0, 1], [1], [], [0]], ⟨![0, 4, 7, 0, 1, 12, 14, 4, 6, 8, 12, 12, 0, 8, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [1], [0], [0, 1], [], [0], [1], [], [0, 1]], ⟨![3, 0, 0, 3, 1, 11, 10, 3, 2, 11, 12, 8, 7, 8, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 12], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [1], [0], [0, 1], [], [0], [1], [], [0, 1]], ⟨![14, 10, 7, 14, 1, 12, 0, 4, 8, 6, 12, 2, 0, 8, 6], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 12], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [1], [0, 1], [0], [], [0, 1], [1], [], [0]], ⟨![0, 4, 7, 0, 1, 12, 14, 4, 6, 8, 12, 12, 0, 8, 8], ![⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 12], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [1], [0], [0, 1], [], [0], [1], [], [0, 1]], ⟨![4, 0, 7, 4, 1, 12, 10, 4, 2, 12, 12, 8, 0, 8, 12], ![⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry41 : Sparse.Entry 8 := ⟨scheme41, [2], addr41⟩

private def frames39 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0, 1], [], [0], [1], [1], [0], [], [0, 1]], ⟨![2, 1, 0, 3, 0, 10, 10, 2, 2, 11, 13, 9, 7, 8, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![5, 10], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0], [], [0, 1], [1], [1], [0, 1], [], [0]], ⟨![8, 12, 7, 4, 13, 0, 10, 8, 2, 12, 0, 4, 0, 8, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry39 : Sparse.Entry 8 := ⟨scheme39, [1], addr39⟩

private def frames38 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 2], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [], [0]], ⟨![0, 3, 0, 3, 2, 8, 10, 0, 2, 11, 15, 11, 7, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 4], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [], [0, 1], [0], [1], [0], [1], [], [0, 1]], ⟨![1, 0, 2, 0, 0, 8, 11, 0, 3, 8, 13, 8, 5, 8, 9], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 6], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [], [1], [0, 1], [0], [0, 1], [0], [], [1]], ⟨![10, 9, 0, 9, 2, 8, 0, 0, 8, 1, 15, 1, 7, 8, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 10], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [], [0, 1], [0], [1], [0], [1], [], [0, 1]], ⟨![12, 0, 15, 0, 13, 8, 6, 0, 14, 8, 0, 8, 8, 8, 4], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [], [0]], ⟨![0, 1, 2, 1, 0, 8, 10, 0, 2, 9, 13, 9, 5, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [], [0, 1], [0], [1], [0], [1], [], [0, 1]], ⟨![3, 0, 0, 0, 2, 8, 9, 0, 1, 8, 15, 8, 7, 8, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 6], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [], [1], [0, 1], [0], [0, 1], [0], [], [1]], ⟨![10, 11, 2, 11, 0, 8, 0, 0, 8, 3, 13, 3, 5, 8, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry38 : Sparse.Entry 8 := ⟨scheme38, [1, 0], addr38⟩

private def frames36 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 2], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0], [], [1], [0, 1]], ⟨![0, 3, 0, 3, 2, 8, 10, 3, 1, 8, 12, 8, 4, 11, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 6], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0], [0, 1], [1], [], [1], [], [0], [0, 1]], ⟨![10, 11, 2, 11, 0, 8, 0, 1, 9, 2, 12, 2, 4, 9, 3], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [1], [0], [0, 1], [], [0, 1], [], [1], [0]], ⟨![3, 0, 0, 0, 2, 8, 9, 3, 2, 11, 12, 11, 4, 11, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 6], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0], [0, 1], [1], [], [1], [], [0], [0, 1]], ⟨![10, 9, 0, 9, 2, 8, 0, 3, 11, 2, 12, 2, 4, 11, 1], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0], [], [1], [0, 1]], ⟨![0, 1, 2, 1, 0, 8, 10, 1, 3, 8, 12, 8, 4, 9, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 4], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [1], [0], [0, 1], [], [0, 1], [], [1], [0]], ⟨![1, 0, 2, 0, 0, 8, 11, 1, 2, 9, 12, 9, 4, 9, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [0, 1], [1], [0], [], [0], [], [0, 1], [1]], ⟨![0, 0, 3, 0, 1, 8, 10, 0, 2, 8, 12, 8, 4, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 3], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [0], [1], [0, 1], [], [0, 1], [], [0], [1]], ⟨![3, 0, 0, 0, 2, 8, 9, 3, 2, 11, 12, 11, 4, 11, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry36 : Sparse.Entry 8 := ⟨scheme36, [0, 3], addr36⟩

private def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0], [], [0], [], [1], [0, 1], [1], [0, 1]], ⟨![3, 0, 0, 2, 0, 10, 11, 3, 2, 11, 12, 9, 6, 9, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![7, 12], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 3, 4, 5, 12, 14, 0, 2, 8, 12, 12, 0, 12, 12], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry27 : Sparse.Entry 8 := ⟨scheme27, [0], addr27⟩

private def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 1, 0, 9, 11, 0, 2, 8, 12, 9, 5, 9, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 1, 0, 9, 11, 0, 2, 8, 12, 9, 5, 9, 9], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 12], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [], [0, 1], [0, 1], [], [0], [1], [1], [0]], ⟨![4, 4, 3, 0, 5, 12, 10, 0, 6, 12, 12, 8, 0, 12, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 12], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [], [0, 1], [0, 1], [], [0], [1], [1], [0]], ⟨![14, 14, 3, 10, 5, 12, 0, 0, 12, 6, 12, 2, 0, 12, 2], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 12], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 4, 5, 12, 14, 0, 2, 8, 12, 12, 0, 12, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 12], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 4, 5, 12, 14, 0, 2, 8, 12, 12, 0, 12, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry26 : Sparse.Entry 8 := ⟨scheme26, [1], addr26⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 3, 0, 1, 0, 10, 8, 0, 2, 11, 15, 9, 5, 10, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![5, 10], ![[], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0], [0]], ⟨![0, 12, 15, 4, 5, 0, 2, 0, 2, 4, 0, 12, 0, 0, 0], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 10, 0, 2, 8, 12, 8, 4, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 10, 12, 14, 4, 0, 4, 8, 4, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 12], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 10, 4, 6, 12, 8, 12, 0, 12, 12], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![10, 10, 3, 10, 1, 8, 0, 0, 8, 2, 12, 2, 4, 8, 2], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 10, 0, 2, 8, 12, 8, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 10, 12, 14, 4, 0, 4, 8, 4, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 10, 0, 2, 8, 12, 8, 4, 8, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![6, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![10, 10, 3, 10, 1, 8, 0, 12, 4, 14, 0, 14, 8, 4, 14], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [1, 2], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![3, 0, 0, 0, 2, 8, 9, 0, 1, 8, 15, 8, 7, 8, 11], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 10], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![1, 0, 2, 0, 0, 8, 11, 13, 14, 5, 0, 5, 8, 5, 4], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 8], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![3, 0, 0, 0, 2, 8, 9, 1, 0, 9, 14, 9, 6, 9, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 9], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![3, 0, 0, 0, 2, 8, 9, 8, 9, 0, 7, 0, 15, 0, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 11], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 10, 8, 10, 0, 4, 0, 12, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 12], ![[], [], [], [0], [0], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [1], [1]], ⟨![0, 0, 3, 1, 0, 9, 11, 5, 7, 13, 9, 12, 0, 12, 12], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 3, 1, 0, 9, 11, 0, 2, 8, 12, 9, 5, 9, 9], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![5, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 3, 8, 9, 0, 2, 12, 14, 4, 0, 12, 0, 12, 12], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 8], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 3, 1, 0, 9, 11, 2, 0, 10, 14, 11, 7, 11, 11], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 11], ![[], [], [], [0], [0], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [1], [1]], ⟨![0, 0, 3, 0, 1, 8, 10, 8, 10, 0, 4, 0, 12, 0, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 14], ![[], [], [], [0], [0], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [1], [1]], ⟨![0, 0, 3, 0, 1, 8, 10, 8, 10, 0, 4, 0, 12, 0, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [1], addr16⟩

private def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [0, 2], [2], [0, 1], [1], [], [0]], ⟨![0, 3, 0, 1, 0, 10, 8, 2, 0, 9, 13, 11, 7, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 2, 4], ![[0, 1], [0], [1], [0, 1, 2], [2], [1, 2], [0, 2], [1, 2], [0, 2], [0, 1, 2], [2], [0], [1], [], [0, 1]], ⟨![3, 0, 0, 2, 0, 10, 11, 2, 3, 10, 13, 8, 7, 8, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 3, 4], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [0, 2], [0, 1], [1], [2], [0, 1, 2], [0], [], [1, 2]], ⟨![1, 2, 0, 0, 0, 10, 9, 2, 1, 8, 13, 10, 7, 8, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry14 : Sparse.Entry 4 := ⟨scheme14, [1], addr14⟩

private def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [1], [0, 1], [0], [], [0, 1, 2], [1, 2], [2], [0, 2]], ⟨![0, 3, 0, 1, 0, 10, 8, 3, 1, 8, 12, 10, 6, 9, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 2, 12], ![[0, 1], [0], [1], [0, 2], [1, 2], [2], [0, 1, 2], [1], [0], [0, 1], [], [0, 1, 2], [2], [1, 2], [0, 2]], ⟨![3, 0, 0, 4, 6, 12, 13, 3, 2, 11, 12, 15, 0, 15, 12], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 3, 4], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [0], [0, 1, 2], [1, 2], [], [0, 1], [0, 2], [2], [1]], ⟨![1, 2, 0, 0, 0, 10, 9, 3, 0, 9, 12, 11, 6, 9, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry11 : Sparse.Entry 4 := ⟨scheme11, [], addr11⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [], [0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 3, 0, 1, 0, 10, 8, 0, 2, 11, 15, 9, 5, 10, 10], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 2, 12], ![[0, 1], [0], [1], [0, 1, 2], [2], [1, 2], [0, 2], [], [0, 1], [0], [1], [0, 1, 2], [2], [1, 2], [0, 2]], ⟨![3, 0, 0, 7, 5, 15, 14, 0, 1, 8, 15, 15, 0, 15, 12], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 3, 4], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [], [1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1]], ⟨![1, 2, 0, 0, 0, 10, 9, 0, 3, 10, 15, 8, 5, 10, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 11], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1, 2], [1, 2], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 3, 0, 3, 2, 8, 10, 11, 9, 0, 4, 0, 12, 3, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 3, 10], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [0, 2], [1, 2], [0, 1, 2], [2], [0, 1, 2], [2], [0, 2], [1, 2]], ⟨![3, 0, 0, 0, 2, 8, 9, 15, 14, 7, 0, 7, 8, 7, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 6, 10], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0, 2], [0, 1, 2], [1, 2], [2], [1, 2], [2], [0, 2], [0, 1, 2]], ⟨![10, 9, 0, 9, 2, 8, 0, 15, 7, 14, 0, 14, 8, 7, 13], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry6 : Sparse.Entry 4 := ⟨scheme6, [], addr6⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 9], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 2], [2], [2], [0, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 3, 1, 0, 9, 11, 8, 10, 0, 4, 1, 13, 1, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 4, 10], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 3, 1, 0, 9, 11, 12, 14, 4, 0, 5, 9, 5, 5], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 6, 10], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [2], [0, 1, 2], [0, 1, 2], [2], [1, 2], [0, 2], [0, 2], [1, 2]], ⟨![11, 11, 3, 10, 0, 9, 0, 12, 5, 15, 0, 14, 9, 5, 14], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [], addr3⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 3, 0, 1, 0, 10, 8, 0, 2, 11, 15, 9, 5, 10, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

private theorem shared58 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 5255 five58 entry58 (pool.extend plan 58) guard 58 &&
    (LocalDoubleCut.Five.stackedTest grid4.rotate 5255 five56 entry56 (pool.extend plan 56) guard 56 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 5255 five55 entry55 (pool.extend plan 55) guard 55)) = true := by kernel_check_true

private theorem ok58 :
    LocalDoubleCut.Five.test grid4.rotate 5255 five58 entry58 (pool.extend plan 58) guard 58 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared58).1

private theorem resolved58 : Star.Resolved 4 5255 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five58
    entry58 (pool.extend plan 58) guard 58 ok58

private theorem ok56 :
    LocalDoubleCut.Five.test grid4.rotate 5255 five56 entry56 (pool.extend plan 56) guard 56 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared58).2).1

private theorem resolved56 : Star.Resolved 4 5255 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five56
    entry56 (pool.extend plan 56) guard 56 ok56

private theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 5255 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared58).2).2

private theorem resolved55 : Star.Resolved 4 5255 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

private theorem shared54 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 5255 five54 entry54 (pool.extend plan 54) guard 54 &&
    (LocalDoubleCut.Five.stackedTest grid4.rotate 5255 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 5255 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 5255 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 5255 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 5255 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 5255 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 5255 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 5255 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem ok41 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames41 entry41
      (pool.extend plan 41) guard 41 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  kernel_check_true

private theorem resolved41 : Star.Resolved 4 5255 (pool.extend plan 41) guard 41 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames41 entry41 (pool.extend plan 41) guard 41 ok41

private theorem shared39 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames39 entry39
      (pool.extend plan 39) guard 39 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames38 entry38
      (pool.extend plan 38) guard 38 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames36 entry36
      (pool.extend plan 36) guard 36)) = true := by kernel_check_true

private theorem ok39 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames39 entry39
      (pool.extend plan 39) guard 39 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared39).1

private theorem resolved39 : Star.Resolved 4 5255 (pool.extend plan 39) guard 39 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames39 entry39 (pool.extend plan 39) guard 39 ok39

private theorem ok38 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames38 entry38
      (pool.extend plan 38) guard 38 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared39).2).1

private theorem resolved38 : Star.Resolved 4 5255 (pool.extend plan 38) guard 38 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames38 entry38 (pool.extend plan 38) guard 38 ok38

private theorem ok36 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames36 entry36
      (pool.extend plan 36) guard 36 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared39).2).2

private theorem resolved36 : Star.Resolved 4 5255 (pool.extend plan 36) guard 36 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames36 entry36 (pool.extend plan 36) guard 36 ok36

private theorem shared27 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames27 entry27
      (pool.extend plan 27) guard 27 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames26 entry26
      (pool.extend plan 26) guard 26 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames23 entry23
      (pool.extend plan 23) guard 23)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames18 entry18
      (pool.extend plan 18) guard 18 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).1

private theorem resolved27 : Star.Resolved 4 5255 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

private theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).1

private theorem resolved26 : Star.Resolved 4 5255 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).2

private theorem resolved23 : Star.Resolved 4 5255 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).1

private theorem resolved19 : Star.Resolved 4 5255 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).1

private theorem resolved18 : Star.Resolved 4 5255 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).2

private theorem resolved16 : Star.Resolved 4 5255 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared14 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames14 entry14
      (pool.extend plan 14) guard 14 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames11 entry11
      (pool.extend plan 11) guard 11 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames8 entry8
      (pool.extend plan 8) guard 8)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames6 entry6
      (pool.extend plan 6) guard 6 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5255 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 5255 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).1

private theorem resolved14 : Star.Resolved 4 5255 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

private theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).2).1

private theorem resolved11 : Star.Resolved 4 5255 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).2).2

private theorem resolved8 : Star.Resolved 4 5255 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).1

private theorem resolved6 : Star.Resolved 4 5255 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).2).1

private theorem resolved3 : Star.Resolved 4 5255 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 5255 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).2).2

private theorem resolved1 : Star.Resolved 4 5255 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [], addr11⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [1], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 2], addr19⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [1], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 3], addr36⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 0], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1], addr39⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [2], addr41⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x4]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 0, 1, 0, 3], [(7, 5), (5, 7), (5, 1), (7, 5), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent0_ok : descent0.valid 5255 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 0, 1, 0, 3, 1], [(7, 5), (7, 4), (6, 7), (6, 5), (6, 1), (7, 6), (5, 7), (5, 6), (5, 1), (6, 5), (2, 1), (2, 0), (1, 2), (2, 1), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent1_ok : descent1.valid 5255 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 0, 1, 0, 3, 1], [(7, 6), (7, 5), (6, 7), (6, 5), (6, 4), (6, 2), (7, 6), (5, 7), (5, 6), (5, 4), (5, 2), (6, 5), (1, 0), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent2_ok : descent2.valid 5255 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 5), (7, 4), (7, 2), (7, 1), (7, 0), (5, 7), (5, 4), (5, 1), (5, 0), (7, 5), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (2, 1), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent3_ok : descent3.valid 5255 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 5255 (pool.extend plan p) guard p) ∨ Star.Redirect 4 5255 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inr resolved6))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inl (Or.inr resolved11))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inl (Or.inr resolved14))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=25) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inl (Or.inr resolved26))
      (Star.Tail.step (a:=27) (by decide) (Or.inl (Or.inr resolved27))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inl (Or.inr resolved36))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inl (Or.inr resolved38))
      (Star.Tail.step (a:=39) (by decide) (Or.inl (Or.inr resolved39))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inl (Or.inr resolved41))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inr resolved55))
      (Star.Tail.step (a:=56) (by decide) (Or.inl (Or.inr resolved56))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inr resolved58))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 5255) :=
  Star.checked_of_descent (Archive.dims4 5255 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_5255

namespace Levine.ChartWalshPrice.SignedPivot4_483

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x1000100010001000000000001000100000000000000000001, 0x20000000140000001000000014000000140000001000000014000000100000001400000010000000140000001000000010000000140000001000000014000000200000001800000014000000140000001400000014000000180000001000000014000000140000001800000010000000100000001800000014000000140000002000000018000000140000001c0000001c0000001400000018000000080000001400000014000000180000001800000018000000180000001400000014000000200000001c000000180000001c0000001c000000180000001c0000000800000014000000180000001c00000018000000180000001c00000018000000140000001c0000001c00000010000000180000001800000010000000140000001400000014000000140000001800000010000000180000001000000014000000140000001c0000002000000014000000180000001800000014000000180000001400000014000000180000001c0000000c000000180000001400000018000000140000001c0000001800000014000000180000001800000014000000100000001400000014000000100000001c00000010000000180000001400000010000000140000001c0000001c0000001800000018000000180000001800000014000000140000001400000014000000200000000c00000018000000180000001400000014000000180000001400000018000000140000001c000000100000001400000018000000180000001c00000010000000140000001400000010000000140000001000000018000000180000001c000000140000001c000000140000001800000018000000180000002000000014000000140000001400000014000000180000000c00000018000000100000001c000000140000001c0000001400000010000000180000001800000018000000140000001400000014000000140000001000000010000000180000001400000020000000140000001c000000180000001400000018000000180000001c00000018000000140000001400000018000000140000000c0000001c0000001400000018000000180000001800000018000000140000001c00000020000000180000001400000014000000140000001400000018000000080000001c000000180000001c00000018000000180000001c000000180000001c000000200000001c000000180000001400000014000000180000001c000000080000001c000000180000001c00000020000000200000001c000000180000001c000000200000001c000000180000001c0000001c000000180000001c000000040000001c0000001c000000200000002000000020000000200000001c0000001c00000020000000200000001c0000001c0000001c0000001c0000002000000000⟩,
  ⟨0x3000e0010000d000e0004000000000003000e00000003000e0004, 0x1d800000126000000fc0000013200000138000000fe00000128000001060000013800000126000000fc000000d2000000c6000000fe000001280000013e000001d80000016c000001420000013200000138000001440000016e00000106000001380000016c00000142000000d2000000c6000001440000016e0000013e000001980000011e0000014a00000198000001a40000014a0000012200000086000001180000011e0000014a000001580000014c0000014a000001220000011800000198000001640000019000000198000001a4000001900000016800000080000001180000016400000190000001580000014c000001900000016800000118000001aa00000198000001000000017200000178000001020000012a00000148000001600000015400000136000000dc00000142000000c8000001580000015e0000019e000001d0000001440000016200000166000001440000016800000142000001400000019a0000017a00000096000001300000010e0000019e000001380000017e00000134000001420000019c000001a00000014a000000ca0000011e00000134000000fe00000198000001060000016a00000128000001020000013400000174000001780000017200000162000001660000017200000110000001180000011600000142000001a8000000c0000001300000013c000001460000010e000001a000000142000001360000011c00000182000000c80000014c0000019e0000016a00000198000001000000013200000138000001020000012a00000108000001640000016e0000017800000116000001740000010e00000174000001620000012e000001a4000001420000010c00000116000001440000013e000000c200000174000000fe0000019800000146000001aa0000012800000102000001740000013e00000134000001540000015c0000016000000156000000ca000000de0000016400000140000001d0000001400000019e0000016600000146000001620000012e000001760000019a00000136000001400000019c00000110000000980000019800000130000001320000015200000146000001320000013400000198000001980000013000000132000001120000011e00000132000001340000009e0000019800000176000001780000015200000146000001780000017a00000198000001980000017600000178000001120000011e000001780000017a00000086000001980000015e0000018a000001d8000001cc0000018a0000016200000198000001980000015e0000018a00000198000001a40000018a000001620000004600000198000001a4000001d0000001d8000001cc000001d0000001a80000019800000198000001a4000001d000000198000001a4000001d0000001a800000000⟩,
  ⟨0x1000100010001000000000000000000010001000100010000, 0x24000000180000001400000018000000180000001400000018000000140000001c0000001800000014000000100000001000000014000000180000001c000000240000001c000000180000001800000018000000180000001c000000140000001c0000001c000000180000001000000010000000180000001c0000001c00000020000000180000001c00000024000000240000001c000000180000000800000018000000180000001c0000001c0000001c0000001c0000001800000018000000200000001c000000200000002400000024000000200000001c00000008000000180000001c000000200000001c0000001c000000200000001c000000180000002000000020000000140000001c0000001c0000001400000018000000180000001c0000001c000000180000001000000018000000100000001c0000001c0000002000000024000000180000001c0000001c000000180000001c000000180000001c000000200000001c0000000c0000001800000014000000200000001c0000001c000000180000001c00000020000000200000001c0000001000000014000000180000001400000020000000140000001c0000001800000014000000180000001c0000001c0000001c0000001c0000001c0000001c00000014000000140000001800000018000000200000001000000018000000180000001800000018000000200000001c00000018000000140000001c000000100000001c000000200000001c000000200000001400000018000000180000001400000018000000140000001c0000001c0000001c000000140000001c000000140000001c0000001c00000018000000200000001800000018000000180000001800000018000000100000001c0000001400000020000000180000002000000018000000140000001c00000018000000180000001c0000001c0000001c0000001c00000010000000100000001c000000180000002400000018000000200000001c000000180000001c000000180000001c000000200000001c0000001c00000020000000140000000c0000002000000018000000180000001800000018000000180000001800000020000000200000001800000018000000180000001800000018000000180000000c000000200000001c0000001c00000018000000180000001c0000001c00000020000000200000001c0000001c00000018000000180000001c0000001c0000000c000000200000001c000000200000002400000024000000200000001c00000020000000200000001c000000200000002400000024000000200000001c0000000400000020000000200000002400000024000000240000002400000020000000200000002000000020000000240000002400000024000000240000002000000000⟩,
  ⟨0x10004000500050004000100000000000500000001000100000005, 0x940000005c000000500000006000000060000000500000005c00000054000000640000004c000000600000004000000040000000600000004c0000006400000094000000700000006400000060000000600000006400000070000000540000006400000060000000740000004000000040000000740000006000000064000000800000006c000000580000008400000084000000580000006c00000028000000580000005c000000680000006c0000006c000000680000005c0000005800000080000000800000006c00000084000000840000006c000000800000002800000058000000700000007c0000006c0000006c0000007c00000070000000580000007c0000008000000048000000740000007400000048000000600000005c0000005c00000060000000680000004c0000006c00000048000000600000005c0000007c000000900000005c00000070000000700000005c000000700000005c0000005c000000700000007c00000038000000600000005c000000700000005c00000080000000680000006000000070000000700000006000000048000000600000006000000048000000800000004800000068000000600000004800000060000000800000007c000000740000007000000070000000740000005c00000060000000600000005c000000940000003400000060000000740000005c000000600000007000000060000000680000006000000080000000480000006000000070000000680000008000000048000000600000006000000048000000600000004800000070000000740000007c00000060000000800000005c000000740000007000000060000000940000005c00000060000000600000005c00000074000000340000007400000048000000800000005c0000007c0000006000000048000000740000006c00000068000000600000005c0000005c00000060000000480000004c000000700000005c000000900000005c0000007c000000700000005c00000070000000600000007c000000700000005c0000005c000000700000005c000000380000008000000058000000680000006800000068000000680000005800000080000000800000006800000058000000580000005800000058000000680000002c000000800000006c0000007c00000068000000680000007c0000006c00000080000000800000007c0000006c00000058000000580000006c0000007c0000002c00000080000000700000007c00000094000000940000007c000000700000008000000080000000800000006c00000084000000840000006c000000800000001400000080000000840000009000000094000000940000009000000084000000800000008000000094000000800000008400000084000000800000009400000000⟩,
  ⟨0x10001000000000001000100000000000100010000000000010001, 0x20000000140000001400000018000000180000001400000014000000100000001800000014000000140000001000000010000000140000001400000018000000200000001c0000001c00000018000000180000001c0000001c00000010000000180000001c0000001c00000010000000100000001c0000001c00000018000000200000001800000018000000200000002000000018000000180000000c000000180000001800000018000000180000001800000018000000180000001800000020000000200000002000000020000000200000002000000020000000080000001800000020000000200000001800000018000000200000002000000018000000200000001c0000001400000020000000200000001400000014000000180000001c0000001800000018000000140000001c00000010000000180000001c0000001c000000240000001c0000001c0000001c0000001c0000001c000000140000001800000020000000200000000c0000001800000018000000200000001800000020000000180000001800000020000000200000001800000010000000180000001c000000140000001c000000140000001c00000014000000140000001c0000001c00000020000000200000001c0000001c000000200000001800000014000000180000001c000000240000000c000000180000001c0000001c0000001800000020000000180000001800000018000000200000001000000018000000200000001c0000001c000000140000001c0000001c0000001400000014000000140000001c0000002000000020000000140000001c00000018000000200000001c00000018000000240000001c00000018000000180000001c0000001c0000000c00000020000000140000001c00000018000000200000001400000014000000200000001c00000018000000180000001c0000001c0000001800000010000000140000001c0000001c00000024000000140000001c0000001c0000001c0000001c000000180000002000000020000000180000001800000020000000180000000c0000002000000018000000180000001800000018000000180000001800000020000000200000001800000018000000180000001800000018000000180000000c00000020000000200000002000000018000000180000002000000020000000200000002000000020000000200000001800000018000000200000002000000008000000200000001c0000001c00000020000000200000001c0000001c00000020000000200000001c0000001c00000020000000200000001c0000001c0000000800000020000000240000002400000020000000200000002400000024000000200000002000000024000000240000002000000020000000240000002400000000⟩,
  ⟨0x10009000600060009000100000000000500030000000000030005, 0xd8000000900000007000000090000000900000007000000090000000780000009400000078000000800000006000000060000000800000007800000094000000d8000000b400000094000000900000009000000094000000b400000078000000900000009c000000a40000006000000060000000a40000009c00000090000000c0000000940000008c000000c0000000c00000008c00000094000000440000008400000080000000a00000009c0000009c000000a00000008000000084000000c0000000b8000000b0000000c0000000c0000000b0000000b80000003c00000084000000a4000000c40000009c0000009c000000c4000000a400000084000000c8000000c000000070000000ac000000ac0000007000000090000000980000009800000090000000980000006c0000009c000000680000009000000098000000c0000000e400000094000000a8000000a800000094000000b40000009000000090000000b4000000bc00000048000000900000008c000000b400000090000000b80000009c0000008c000000b4000000b40000008c0000006c000000880000008c0000006c000000b800000078000000a8000000880000006c0000008c000000b4000000c0000000ac000000a8000000a8000000ac00000090000000840000008400000090000000d40000005400000090000000a40000009000000084000000b40000008c0000009c00000088000000b80000006c0000008c000000b4000000a8000000b80000006c0000008c0000008c0000006c0000008800000078000000a8000000ac000000c000000084000000b400000090000000ac000000a800000090000000d400000090000000840000008400000090000000a400000054000000ac00000070000000c000000098000000c80000009000000070000000ac0000009c0000009800000090000000980000009800000090000000680000006c000000a800000094000000e400000090000000c0000000b400000094000000a800000090000000bc000000b40000009000000090000000b40000008c00000048000000c0000000880000009c0000009c0000009c0000009c00000088000000c0000000c000000098000000840000008400000084000000840000009800000048000000c0000000ac000000c00000009c0000009c000000c0000000ac000000c0000000c0000000bc000000a80000008400000084000000a8000000bc0000003c000000c0000000a0000000c0000000d8000000d8000000c0000000a0000000c0000000c0000000b0000000a8000000c0000000c0000000a8000000b000000024000000c0000000c4000000e4000000d8000000d8000000e4000000c4000000c0000000c0000000d4000000cc000000c0000000c0000000cc000000d400000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ⟨2, ⟨⟨0, 4, ![1, 1, 1, 0, 1, 1, 1, 1, 1, 0, 1, 1, 1, 0, 1]⟩, ⟨80, 0x1000000010000000100000001000000010000000100000001000000010000000100000001000000010000000101000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001010000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010300000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001030000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001010000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001010000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000101000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000101000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001010000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000103000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000000fd⟩⟩⟩]⟩

private theorem valid : fastValid 4 483 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 483 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x51, fill 0x5401⟩,
  ⟨fill 0xb2, fill 0x1c02⟩,
  ⟨fill 0x24, fill 0x7848⟩], [
  ⟨0, 1, fill 0x5938⟩,
  ⟨0, 2, fill 0x1c82⟩,
  ⟨1, 2, fill 0x5481⟩]⟩

private theorem noGraph : casesByBlock.test 4 483 0 blocks = true := by kernel_check_true

private def blockGate (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem blockGate_ok : Pivot.Spaces.Safe 4 483 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

open LocalDoubleCut.Polar.Batch

private def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x40000000280000002800000030000000300000002800000028000000200000003000000028000000280000002000000020000000280000002800000030000000400000003000000030000000300000003000000030000000300000002000000030000000300000003000000020000000200000003000000030000000300000004000000030000000300000004000000040000000300000003000000010000000300000003000000030000000300000003000000030000000300000003000000040000000380000003800000040000000400000003800000038000000100000003000000038000000380000003000000030000000380000003800000030000000380000003800000028000000380000003800000028000000280000002800000030000000300000003000000020000000300000002000000030000000300000003800000040000000300000003800000038000000300000003000000028000000300000003800000038000000180000003000000028000000380000003000000038000000300000003000000038000000380000003000000020000000280000003000000028000000380000002000000030000000280000002800000030000000380000003800000038000000380000003800000038000000280000002800000030000000300000004000000018000000300000003000000030000000300000003800000030000000300000002800000038000000200000003000000038000000300000003800000028000000300000003000000028000000280000002000000038000000380000003800000028000000380000002800000038000000380000003000000040000000300000003000000030000000300000003000000018000000380000002800000038000000280000003800000028000000280000003800000030000000300000003000000030000000300000003000000020000000200000003800000030000000400000002800000038000000300000003000000038000000300000003800000038000000300000003000000038000000280000001800000040000000300000003000000030000000300000003000000030000000400000004000000030000000300000003000000030000000300000003000000010000000400000003800000038000000300000003000000038000000380000004000000040000000380000003800000030000000300000003800000038000000100000004000000038000000380000004000000040000000380000003800000040000000400000003800000038000000400000004000000038000000380000000800000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

private def planes0 : List ℕ := [0x0, 0x0, 0x0, 0x6666000000006666ff0099769966ff109966ff01ff0099670000666666670000, 0x18817ee767ff67ffd8ebbefbfca9fcdfebd8ebbfa9fccffd7e7f7e7f66660000, 0x7fff7fff66ff66ffffffbfefffffffcfffffffbeffffdffe7e7e7e7e66660000, 0x800080009800980000004000000000200000004000002000818081809998fffe]

private theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 483) exterior0 = true :=
  by kernel_check_true

private theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

private def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0xa202aaa000000000000002000000000000000002aa2aaa02aa0a2a0a, 0xc4448880000000040000000000000400000000008c4c8c44cc4c0c4c, 0x2024000000040000020000000400000000020000264600002646, 0x10a040a0a0000000000000000000000000000000002070005060702010, 0x42420a000000000000000000000000000000000000000000425a0a5a, 0x200428240000000000000000000000000000000000000000203c2c1c, 0x1084068284000000000000000000000000000000000616061606160616, 0x2f002f00af000e00, 0x102245020400000000000000000000000000000000042a050a45020508, 0x104403000000000000000000000000000000000000234c234c2244214c, 0x946090689460946, 0xa007a004000000040000000000000400000000000f700f500f300e50, 0x42050a8400000004000002000000040000000002a55aa54aa55a255a, 0x2043288000000000000000000000000000000000831c820cc33c031c, 0x84418200000000000000020000000000000000022916281649162916]

private theorem rate0_0_ok : Section.Common.valid 4 483 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 483 exterior0 rate0_0 = true)

private def rates0 : Section.Rates := [rate0_0]

private theorem rates0_ok : rates0.all (Section.Common.valid 4 483 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl

private def ledger0 : Section.Ledger 4 483 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

private def extendPacket0 := widen 8 1 0

private def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xf20022, 0x540054, 0xf80028], 5, ![
    ⟨extendPacket0 0x510051, extendPacket0 0x54015401⟩,
    ⟨extendPacket0 0x7a00d0, extendPacket0 0x18827b04⟩,
    ⟨extendPacket0 0x50007a, extendPacket0 0x1541882⟩,
    ⟨extendPacket0 0x640044, extendPacket0 0x79187928⟩,
    ⟨extendPacket0 0xa00080, extendPacket0 0x7a607a50⟩], [
    ⟨16, [
      ⟨extendPacket0 0x350015, extendPacket0 0x90009, extendPacket0 0x9092828⟩,
      ⟨extendPacket0 0x1e00c5, extendPacket0 0xa000b, extendPacket0 0x410a002d⟩,
      ⟨extendPacket0 0x3400d1, extendPacket0 0xc0011, extendPacket0 0x78002850⟩,
      ⟨extendPacket0 0x1f0001, extendPacket0 0xf0013, extendPacket0 0x30030055⟩], [
      ⟨0, 1, extendPacket0 0x102b0318⟩,
      ⟨0, 2, extendPacket0 0x41390000⟩,
      ⟨0, 3, extendPacket0 0x281e1113⟩,
      ⟨0, 4, extendPacket0 0x120b⟩,
      ⟨1, 2, extendPacket0 0x93a0000⟩,
      ⟨1, 3, extendPacket0 0x601d323f⟩,
      ⟨1, 4, extendPacket0 0x315f⟩,
      ⟨3, 4, extendPacket0 0xb06⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2b00d0, extendPacket0 0x30002, extendPacket0 0x48037800⟩,
      ⟨extendPacket0 0x1002b, extendPacket0 0x50005, extendPacket0 0x50054803⟩,
      ⟨extendPacket0 0x2a003f, extendPacket0 0x6001f, extendPacket0 0x18063003⟩], [
      ⟨0, 1, extendPacket0 0x102b6319⟩,
      ⟨0, 2, extendPacket0 0x4035581c⟩,
      ⟨0, 3, extendPacket0 0x8361113⟩,
      ⟨0, 4, extendPacket0 0x120b⟩,
      ⟨1, 2, extendPacket0 0x8362b1a⟩,
      ⟨1, 3, extendPacket0 0x40352802⟩,
      ⟨1, 4, extendPacket0 0x2802⟩,
      ⟨2, 3, extendPacket0 0x912⟩,
      ⟨2, 4, extendPacket0 0xa0a⟩]⟩]⟩

private theorem packet0_ok : packet0.valid 4 483 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 483 ledger0.rates packet0 = true)

private def block0 : Section.Block 4 483 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

private theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

private def extendPacket1 := widen 8 5 0

private def packet1 : Section.Packet :=
  ⟨5, masks 8 5 [0xa100a100a100a100a100a100a100a100a100a100a100a100a100a100e10077009100e10051007400d400310017009300f300b10031005100670064009100e3, 0xa800a800a800a800a800a800a800a800a800a800a800a800a800a800840009008400e800840009000900380009008400740084008400580009000900980064], 6, ![
    ⟨extendPacket1 0xb200b200b200b200b200b200b200b200b200b200b200b200b200b200720072009600b2007200b200b200b200b2005100d100720072007200b2007200b20091, extendPacket1 0x1c021c021c021c021c021c021c021c021c021c021c021c021c021c0267026702644a1c0267021c021c021c021c0254012e516702670267021c0267021c022f01⟩,
    ⟨extendPacket1 0xe400e400e400e400e400e400e400e400e400e400e400e400e400e400080099000800a400080059009900840099000800080008000800240059009900240008, extendPacket1 0x34803480348034803480348034803480348034803480348034803487f8050817f8002187f802b815081022850817f807f807f807f8078482b81508178487f80⟩,
    ⟨extendPacket1 0x100010001000100010001000100010001000100010001000100010001000d000510010003100d000b000990034007200b20051005100990010001000590010, extendPacket1 0x4000400040004000400040004000400040004000400040004000400047b045401000455617b047a645081784c67021c02540154015081000400042b810004⟩,
    ⟨extendPacket1 0x990099009900990099009900990099009900990099009900990099005100240040009900200024002000b000800040005000700070008000240024004000f2, extendPacket1 0x5081508150815081508150815081508150815081508150815081508154017848015050810030784800307a647a5001500154016401647a507848784801501d52⟩,
    ⟨extendPacket1 0x40004000400040004000400040004000400040004000400040004000600060006000a0007000600084008000a0006000600040004000d00060006000600060, extendPacket1 0x15001500150015001500150015001500150015001500150015001500160016001607a600164016002287a507a6001600160015001507b040160016001600160⟩,
    ⟨extendPacket1 0xa000a000a000a000a000a000a000a000a000a000a000a000a000a000a4008000f400c00084008000c000c000c000f400a400e4008400a00080008000d000a4, extendPacket1 0x7a607a607a607a607a607a607a607a607a607a607a607a607a607a6002187a50034c7b0002287a507b007b007b00034c0218034802287a607a507a507b040218⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa200a200a200a200a200a200a200a200a200a200a200a200a200a2006a00d000d600a2003100d0000200020032001900d10002000200a200d2001200d60018, extendPacket1 0x50005000500050005000500050005000500050005000500050005000700040009000500040004000500090009000b000100090009001100110011000b0006, extendPacket1 0x180618061806180618061806180618061806180618061806180618061806780021121806550033006006600642422a8022116600660018061860222260181980⟩,
      ⟨extendPacket1 0xcf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf004100a200de00060028001f0029003400190032003b0029002900220039003600190035, extendPacket1 0xb000b000b000b000b000b000b000b000b000b000b000b000b000b000c0005000b0007000a000f0006000a000a000c000f000e000e001900120019000c0021, extendPacket1 0x48034803480348034803480348034803480348034803480348034803500518061212060607803003280578000a4166004c802a802a8042420a410a0a22110909⟩,
      ⟨extendPacket1 0x8900890089008900890089008900890089008900890089008900890012001f00190089004100d20034002900060031000b003a003a0006001d00dd003d003d, extendPacket1 0xc000c000c000c000c000c000c000c000c000c000c000c000c000c0011000f000e000c001400110014000c000d0011001700130013001b001a001a000e0023, extendPacket1 0x500550055005500550055005500550055005500550055005500550056600048320c150055005094278002805180655000891198019800a141221282842091089⟩,
      ⟨extendPacket1 0x3b003b003b003b003b003b003b003b003b003b003b003b003b003b000a00120031003b003b0039001f001f002d001a00380011001100c900d2001200d60018, extendPacket1 0xd000d000d000d000d000d000d000d000d000d000d000d000d000d001700110014000d001700120017000f000e0016001a00140014001c00110011000b0006, extendPacket1 0x48304830483048304830483048304830483048304830483048304830186660014414c8004830a41300330035005198066005500550050500000000000000000⟩,
      ⟨extendPacket1 0x60006000600060006000600060006000600060006000600060006003900290028002d002200d0000200020032001900d10002000200a200d2001200d60018, extendPacket1 0x170017001700170017001700170017001700170017001700170017001a0016001a000e00190004000500090009000b000100090009001100110011000b0006, extendPacket1 0x60606060606060606060606060606060606060606060606060606062a8002850780028506060000000000000000000000000000000000000000000000000000⟩,
      ⟨extendPacket1 0x2d002d002d002d002d002d002d002d002d002d002d002d002d002d002100d000d600a2003100d0000200020032001900d10002000200a200d2001200d60018, extendPacket1 0x1e001e001e001e001e001e001e001e001e001e001e001e001e001e001c00040009000500040004000500090009000b000100090009001100110011000b0006, extendPacket1 0x2850285028502850285028502850285028502850285028502850285050500000000000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0xe700e700e700e700e700e700e700e700e700e700e700e700e700e702fa907b327470402028a30031107091659343e8672172f952f9d51040000000060790883⟩,
      ⟨0, 2, extendPacket1 0x822082208220822082208220822082208220822082208220822082244003f2d348000000187093a41051117093651b416957394739c00000000000000000920⟩,
      ⟨0, 3, extendPacket1 0x14a014a014a014a014a014a014a014a014a014a014a014a014a014a073a84543054115a0018710660000411503444400280244004400017e18012b4a007813a8⟩,
      ⟨0, 4, extendPacket1 0x4020402040204020402040204020402040204020402040204020402468a655d05414209470d081f09060000000044002e154400440000000078007800000000⟩,
      ⟨0, 5, extendPacket1 0x40594059405940594059405940594059405940594059405940594059000000000000000000000000000000000000000000000000000000000000000000000920⟩,
      ⟨1, 2, extendPacket1 0x88051241081000001871b310906411541352fb142091c821c8250020000000063491082⟩,
      ⟨1, 3, extendPacket1 0x42f042f042f042f042f042f042f042f042f042f042f042f042f042f01c825083147400810187300300000000034408800289088008801a371b31287a01350330⟩,
      ⟨1, 4, extendPacket1 0xa0a008113c7000010810b57410500000000088040800880088001060078007800000000⟩,
      ⟨1, 5, extendPacket1 0x1098⟩,
      ⟨2, 3, extendPacket1 0x40214021402140214021402140214021402140214021402140214021000011430483000001c20000000009160000000000000000000000780000000000780000⟩,
      ⟨2, 4, extendPacket1 0x15e0483000005040000000000000000000000000000000000000000000000000000⟩,
      ⟨3, 4, extendPacket1 0x8100810081008100810081008100810081008100810081008100810483000000000a0a00450000000000000000000000000000000001060121012200000000⟩,
      ⟨3, 5, extendPacket1 0x85a085a085a085a085a085a085a085a085a085a085a085a085a085a000000000000000000000000000000000000000000000000000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xe400e400e400e400e400e400e400e400e400e400e400e400e400e4001800360039001200110089002200320012003900da0032003200d600c2000200d20008, extendPacket1 0x200020002000200020002000200020002000200020002000200020006001900160011000c0006000d001100110013001600110011000b0015001500110002, extendPacket1 0x348034803480348034803480348034803480348034803480348034834801e002a802222111150056006424242420a4142422442244260181860222218603300⟩,
      ⟨extendPacket1 0xd900d900d900d900d900d900d900d900d900d900d900d900d900d9002b0019006a000400190002000900040039001200160019001900190029002600390003, extendPacket1 0x180018001800180018001800180018001800180018001800180018000b002200230012000e0015000e001200120014002400160016000c0016001d00140019, extendPacket1 0x1111111111111111111111111111111111111111111111111111111104830a411806186008916006280550500a41244212120a410a4122110a410a0a0a413300⟩,
      ⟨extendPacket1 0x1200120012001200120012001200120012001200120012001200120033002200330039002a0026001400190026002800c700380038003d000d00cd001d0008, extendPacket1 0x210021002100210021002100210021002100210021002100210021000d002500250018001b001d001c00140015001a0025001a001a000e001e001e00160002, extendPacket1 0x222222222222222222222222222222222222222222222222222222223003244230030a41198018067800221118061e0030481e001e0042091221282812210000⟩,
      ⟨extendPacket1 0x140014001400140014001400140014001400140014001400140014001800c9003b002f001100cd003f002f000d0003001e0013001300d600c2000200d20008, extendPacket1 0x360036003600360036003600360036003600360036003600360036000600260027001b000c001e001f00170016001d0026001d001d000b0015001500110002, extendPacket1 0x780078007800780078007800780078007800780078007800780078000011110483300300002805300330035005300360183003300300000000000000000000⟩,
      ⟨extendPacket1 0x2f002f002f002f002f002f002f002f002f002f002f002f002f002f001800d60022001200110089002200320012003900da0032003200d600c2000200d20008, extendPacket1 0x3b003b003b003b003b003b003b003b003b003b003b003b003b003b0006002900290011000c0006000d001100110013001600110011000b0015001500110002, extendPacket1 0x30033003300330033003300330033003300330033003300330033003000021120606000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0xa720a720a720a720a720a720a720a720a720a720a720a720a720a72208203303e8411230880192411070a2659343a05274a051d051560790000000018012208⟩,
      ⟨0, 2, extendPacket1 0x1a27c0234800000138c4139410511170936113716883317331f00000000000000000000⟩,
      ⟨0, 3, extendPacket1 0x1023102310231023102310231023102310231023102310231023102334802542000e1123000030030000607903440541000023ca23ca007818012b4a000031a0⟩,
      ⟨0, 4, extendPacket1 0x8220822082208220822082208220822082208220822082208220822000047552401032800001801090600000000000005420000000000000078007800782208⟩,
      ⟨0, 5, extendPacket1 0x780078007800780078007800780078007800780078007800780078000047552401000000000000000000000000000002ec0000000000000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x78007800780078007800780078007800780078007800780078007801a248033a0700001a8b50020906422541350535060a180118016079000000001b310000⟩,
      ⟨1, 3, extendPacket1 0x114311431143114311431143114311431143114311431143114311431081000006071123003d30030000280203442b4600000942094202361b31287a00001269⟩,
      ⟨1, 4, extendPacket1 0x1180118011801180118011801180118011801180118011801180118000050020e87286219bb081f410500540000000042090000000000000078007801351143⟩,
      ⟨1, 5, extendPacket1 0x2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a2a0000507a0e870000000000000000000000000000441e0000000000000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x4831801000000000000000000000078000001c200000541054100780000000000000000⟩,
      ⟨2, 4, extendPacket1 0x78007800780078007800780078007800780078007800780078007800000942000000000000401c000000540000000004830000000000000000000000780000⟩,
      ⟨2, 5, extendPacket1 0x7800780078007800780078007800780078007800780078007800780000093a0000000000000000000000000000000004830000000000000000000000000000⟩,
      ⟨3, 4, extendPacket1 0x7800780078007800780078007800780078007800780078007800780000000000002b4a00000000000000000000000000000000000000000121012200000000⟩,
      ⟨3, 5, extendPacket1 0x3003300330033003300330033003300330033003300330033003300300000216000e000000000000000000000000000000000000000000000000000000000000⟩,
      ⟨4, 5, extendPacket1 0x287a287a287a287a287a287a287a287a287a287a287a287a287a287a000000000000000000000000000000000000000000000000000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2b002b002b002b002b002b002b002b002b002b002b002b002b002b003b003b00c700020002001d002b0036002b002b00d9002b002b00d0002400240024000b, extendPacket1 0x90009000900090009000900090009000900090009000900090009000f0007000500150011001a00030003000300070003000700070010000800080002001b, extendPacket1 0x483048304830483048304830483048304830483048304830483048304834803004b2222006610890483140a4803048311114803480378004848484848480033⟩,
      ⟨extendPacket1 0x160016001600160016001600160016001600160016001600160016001a002400cf0014000a00320036002b0034001100d2000a000a003b00cf00cf00cf0013, extendPacket1 0x13001300130013001300130013001300130013001300130013001300130008000700160013002100110005000400090014000b000b0015000b000b0007001d, extendPacket1 0x140a140a140a140a140a140a140a140a140a140a140a140a140a140a10c24848004b186000662442140a04837800144111221806180648034848484848480033⟩,
      ⟨extendPacket1 0x3d003d003d003d003d003d003d003d003d003d003d003d003d003d003100cf00c7002900020009001d001d001f003a000300210021001f002400240024000b, extendPacket1 0x1a001a001a001a001a001a001a001a001a001a001a001a001a001a0018000b0005001c00110026001200060007000e0015000c000c0017000800080002001b, extendPacket1 0x108910891089108910891089108910891089108910891089108910891441004b00000a41000020c110891089300310c200335005500530030000000000000000⟩,
      ⟨extendPacket1 0x2b002b002b002b002b002b002b002b002b002b002b002b002b002b003b003b00c7003f00020016002b0036002b002b00d9002b002b00d0002400240024000b, extendPacket1 0x90009000900090009000900090009000900090009000900090009000f00070005001f0011002900030003000300070003000700070010000800080002001b, extendPacket1 0x30030000140a000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x47a047a047a047a047a047a047a047a047a047a047a047a047a047a05215124147a11231106381c5d87042e593410811479411d411528023818701860791121⟩,
      ⟨0, 2, extendPacket1 0x1a2500234800000138c000041395d97280211370617111f1117703c00000000380c01a3⟩,
      ⟨0, 3, extendPacket1 0x5ca35ca35ca35ca35ca35ca35ca35ca35ca35ca35ca35ca35ca35ca31123487b000011230000047a00004139000005410000459e4596000060791879000013a8⟩,
      ⟨0, 4, extendPacket1 0x402040204020402040204020402040204020402040204020402040201c200000000032800001801043e00000000000001b90000000000000000000000000000⟩,
      ⟨0, 5, extendPacket1 0x40594059405940594059405940594059405940594059405940594059000000000000000000001801000000000000000000000000000000000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x1a2113b2401000003482883093a00ad60010535172c18011801180100000000507a0000⟩,
      ⟨1, 3, extendPacket1 0xf900f900f900f900f900f900f900f900f900f900f900f900f900f91081187900001123000003c900000000000001c20000091e09160000507a287a00000352⟩,
      ⟨1, 4, extendPacket1 0x1c2000000002862003d008100bd00000000000011430000000000000000000000000062⟩,
      ⟨1, 5, extendPacket1 0x81000000000000000000000000000000000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x483180100000000000009420000093a000001c20000051d0515000000000000000001db⟩,
      ⟨2, 4, extendPacket1 0x62⟩,
      ⟨3, 4, extendPacket1 0x8100810081008100810081008100810081008100810081008100810541000000002b4a0000081f000000000000000000000000000000000000000000000000⟩,
      ⟨3, 5, extendPacket1 0x85a085a085a085a085a085a085a085a085a085a085a085a085a085a000000000000000000000a0a000000000000000000000000000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xdf00df00df00df00df00df00df00df00df00df00df00df00df00df000800c2000800160008003b000b0006000b0008000800080008002400340034000400c7, extendPacket1 0xf000f000f000f000f000f000f000f000f000f000f000f000f000f000200150002000300020007000b001b001b00020002000200020002000c000c001a0029, extendPacket1 0x4b004b004b004b004b004b004b004b004b004b004b004b004b004b330009245500140a3300480304831806483033003300330033004848484848483030004b⟩,
      ⟨extendPacket1 0x40004000400040004000400040004000400040004000400040004002300dd0011002b003300240016001b0014002300330023002300cf00df00df00cb00cf, extendPacket1 0x3200320032003200320032003200320032003200320032003200320009001a000c0009001500080019001d001c0005000d000500050007000f000f001d002b, extendPacket1 0x780078007800780078007800780078007800780078007800780078330009095500048333004848140a4803483033003300330033004848484848483030004b⟩,
      ⟨extendPacket1 0xcb00cb00cb00cb00cb00cb00cb00cb00cb00cb00cb00cb00cb00cb0008000d0008003d000800cf003d002d000b0008000800080008002400340034000400c7, extendPacket1 0x3900390039003900390039003900390039003900390039003900390002001e0002000a0002000b001a001e001b00020002000200020002000c000c001a0029, extendPacket1 0x3300330033003300330033003300330033003300330033003300330000002d000010890000004b108950050000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x105b105b105b105b105b105b105b105b105b105b105b105b105b105b272951245074072a2208381c5d8709165934360627322715271d18793818701818011121⟩,
      ⟨0, 2, extendPacket1 0x1023102310231023102310231023102310231023102310231023102300005124708000003184480341391117180115b434803794379c703c00000000380c0000⟩,
      ⟨0, 3, extendPacket1 0x5820582058205820582058205820582058205820582058205820582037a8086444005da30000287a0000411500740000220800000000000060791879007813a8⟩,
      ⟨0, 4, extendPacket1 0x105b105b105b105b105b105b105b105b105b105b105b105b105b105b000000780000420922080000043e00000074000000000000000000000000000000780000⟩,
      ⟨0, 5, extendPacket1 0x507a507a507a507a507a507a507a507a507a507a507a507a507a507a000000000000000000000000000000000000000000000000000000000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x7800780078007800780078007800780078007800780078007800780000401f3534000012364803093a411550022731172c14021402287a0000000028020000⟩,
      ⟨1, 3, extendPacket1 0x105b105b105b105b105b105b105b105b105b105b105b105b105b105b14020864114303a9000018790000000000740000113b000000000000507a287a01350352⟩,
      ⟨1, 4, extendPacket1 0x7800780078007800780078007800780078007800780078007800780000007800000000113b000000bd00000074000000000000000000000000000001350000⟩,
      ⟨1, 5, extendPacket1 0x78007800780078007800780078007800780078007800780078007800000000000000000000000000000000000000000000000000000000000000000000001a⟩,
      ⟨2, 3, extendPacket1 0x102310231023102310231023102310231023102310231023102310230000081c0000000000004803000009160330000000000000000000000000000000780000⟩,
      ⟨2, 4, extendPacket1 0x330000000000000000000000000000000780000⟩,
      ⟨3, 4, extendPacket1 0x105b105b105b105b105b105b105b105b105b105b105b105b105b105b0000012600000a0a00000000000000000000000000000000000000000000000000000000⟩,
      ⟨3, 5, extendPacket1 0x18791879187918791879187918791879187918791879187918791879000000000000000000000000000000000000000000000000000000000000000000000000⟩]⟩]⟩

private theorem packet1_ok : packet1.valid 4 483 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 483 ledger0.rates packet1 = true)

private def block1 : Section.Block 4 483 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

private theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

private def extendPacket2 := widen 8 0 0

private def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x84], 7, ![
    ⟨extendPacket2 0x51, extendPacket2 0x5401⟩,
    ⟨extendPacket2 0x72, extendPacket2 0x6702⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x150⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x160⟩,
    ⟨extendPacket2 0xe4, extendPacket2 0x348⟩], [
    ⟨16, [
      ⟨extendPacket2 0x41, extendPacket2 0x9, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x6a, extendPacket2 0xe, extendPacket2 0x1806⟩,
      ⟨extendPacket2 0x32, extendPacket2 0x12, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x19, extendPacket2 0x15, extendPacket2 0x2850⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x1a, extendPacket2 0x606⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x1d, extendPacket2 0x55⟩], [
      ⟨0, 1, extendPacket2 0x7080⟩,
      ⟨0, 2, extendPacket2 0x1801⟩,
      ⟨0, 3, extendPacket2 0x4400⟩,
      ⟨0, 4, extendPacket2 0x4083⟩,
      ⟨1, 2, extendPacket2 0x2802⟩,
      ⟨1, 3, extendPacket2 0x330⟩,
      ⟨1, 4, extendPacket2 0x28a⟩,
      ⟨2, 3, extendPacket2 0x93a⟩,
      ⟨2, 4, extendPacket2 0xa0a⟩,
      ⟨3, 4, extendPacket2 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1, extendPacket2 0x19, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0x1e, extendPacket2 0x10c2⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x22, extendPacket2 0x2442⟩,
      ⟨extendPacket2 0x39, extendPacket2 0x25, extendPacket2 0x20c1⟩], [
      ⟨0, 1, extendPacket2 0x3480⟩,
      ⟨0, 2, extendPacket2 0x1081⟩,
      ⟨0, 3, extendPacket2 0x483⟩,
      ⟨0, 4, extendPacket2 0x483⟩,
      ⟨0, 5, extendPacket2 0x483⟩,
      ⟨1, 2, extendPacket2 0x2082⟩,
      ⟨1, 3, extendPacket2 0x1ba⟩,
      ⟨1, 4, extendPacket2 0x1c2⟩,
      ⟨1, 5, extendPacket2 0x1c2⟩,
      ⟨2, 3, extendPacket2 0x1ba⟩,
      ⟨2, 4, extendPacket2 0x1c2⟩,
      ⟨2, 5, extendPacket2 0x1c2⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x21, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x26, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x2a, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x29, extendPacket2 0x2d, extendPacket2 0x2a80⟩], [
      ⟨0, 1, extendPacket2 0x73b0⟩,
      ⟨0, 2, extendPacket2 0x1c82⟩,
      ⟨0, 3, extendPacket2 0x4400⟩,
      ⟨1, 2, extendPacket2 0x2fb1⟩,
      ⟨2, 3, extendPacket2 0x880⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x21, extendPacket2 0x29, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x2e, extendPacket2 0x10c2⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x33, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x28, extendPacket2 0x34, extendPacket2 0x780⟩], [
      ⟨0, 1, extendPacket2 0x120b⟩,
      ⟨0, 2, extendPacket2 0x1402⟩,
      ⟨0, 3, extendPacket2 0x483⟩,
      ⟨0, 4, extendPacket2 0x541⟩,
      ⟨1, 2, extendPacket2 0x28a⟩,
      ⟨1, 3, extendPacket2 0x1ba⟩,
      ⟨1, 4, extendPacket2 0x1c2⟩,
      ⟨2, 3, extendPacket2 0x1ba⟩,
      ⟨2, 4, extendPacket2 0x1c2⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2b, extendPacket2 0x7, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x33, extendPacket2 0xb, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x18, extendPacket2 0xc, extendPacket2 0x7800⟩], [
      ⟨0, 1, extendPacket2 0x7080⟩,
      ⟨0, 2, extendPacket2 0x1801⟩,
      ⟨0, 3, extendPacket2 0x4083⟩,
      ⟨1, 2, extendPacket2 0x2802⟩,
      ⟨1, 3, extendPacket2 0x1ba⟩,
      ⟨2, 3, extendPacket2 0x93a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3b, extendPacket2 0xf, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x11, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0x3a, extendPacket2 0x16, extendPacket2 0x10c2⟩], [
      ⟨0, 1, extendPacket2 0x113b⟩,
      ⟨0, 2, extendPacket2 0x1081⟩,
      ⟨0, 3, extendPacket2 0x483⟩,
      ⟨0, 4, extendPacket2 0x541⟩,
      ⟨1, 2, extendPacket2 0x539⟩,
      ⟨1, 3, extendPacket2 0x1ba⟩,
      ⟨1, 4, extendPacket2 0x1c2⟩,
      ⟨2, 3, extendPacket2 0x1ba⟩,
      ⟨2, 4, extendPacket2 0x1c2⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x38, extendPacket2 0x3c, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x3f, extendPacket2 0x483⟩,
      ⟨extendPacket2 0xc7, extendPacket2 0x43, extendPacket2 0x3003⟩], [
      ⟨0, 1, extendPacket2 0x3480⟩,
      ⟨0, 2, extendPacket2 0x1081⟩,
      ⟨0, 3, extendPacket2 0x1081⟩,
      ⟨0, 4, extendPacket2 0x1081⟩,
      ⟨0, 5, extendPacket2 0x1081⟩,
      ⟨0, 6, extendPacket2 0x1081⟩,
      ⟨1, 2, extendPacket2 0x2082⟩,
      ⟨1, 3, extendPacket2 0x2082⟩,
      ⟨1, 4, extendPacket2 0x2082⟩,
      ⟨1, 5, extendPacket2 0x2082⟩,
      ⟨1, 6, extendPacket2 0x2082⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x23, extendPacket2 0x3, extendPacket2 0x3300⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x3300⟩], [
      ⟨0, 1, extendPacket2 0x37b0⟩,
      ⟨0, 2, extendPacket2 0x1402⟩,
      ⟨1, 2, extendPacket2 0x2731⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb, extendPacket2 0x37, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x3b, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x15b8⟩,
      ⟨0, 2, extendPacket2 0x539⟩,
      ⟨0, 3, extendPacket2 0x483⟩,
      ⟨1, 2, extendPacket2 0x1402⟩,
      ⟨1, 3, extendPacket2 0x483⟩,
      ⟨2, 4, extendPacket2 0x78⟩,
      ⟨2, 5, extendPacket2 0x78⟩,
      ⟨3, 4, extendPacket2 0x78⟩,
      ⟨3, 5, extendPacket2 0x78⟩]⟩]⟩

private theorem packet2_ok : packet2.valid 4 483 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 483 ledger0.rates packet2 = true)

private def block2 : Section.Block 4 483 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩

private theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true

private def packets : List (Section.Scores.Priced 4 483) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩]

private def signedGate := Section.Scores.guard packets

private theorem signedGate_ok : Pivot.Spaces.Safe 4 483 signedGate :=
  Section.Scores.safe patterns4 packets

private def route := Pivot.Spaces.alternate blockGate signedGate

private theorem route_ok : Pivot.Spaces.Safe 4 483 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

private def tickets : Array (Pivot.Ticket 4 483) := #[]

private def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

private def guard := prices

private theorem guard_ok : Pivot.Spaces.Safe 4 483 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(7, 2), (7, 1), (7, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[1, 3, 0, 1, 0, 3, 1], [(7, 6), (6, 7), (6, 5), (6, 2), (7, 6), (1, 0), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(7, 6), (6, 7), (6, 2), (7, 6), (1, 3), (1, 2), (0, 3), (0, 2)]⟩,
  ⟨[2, 1, 3, 0, 1, 0, 3, 1, 2], [(7, 5), (6, 5), (1, 0), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3], [(7, 6), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 1), (6, 0), (7, 6), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 0, 3, 1, 0, 2, 3, 0, 1, 3, 0, 1, 2, 3], [(7, 6), (7, 2), (7, 1), (7, 0), (6, 7), (6, 1), (6, 0), (7, 6), (3, 2), (3, 1), (3, 0), (2, 3), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0, 2, 3], [(7, 5), (7, 2), (7, 1), (7, 0), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3), (0, 1), (1, 0)]⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 483) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 483 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun _ => 0

private def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr3 : ℕ → ℕ := fun _ => 0

private def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr4 : ℕ → ℕ := fun j => match j with
      | 8 => 65552
      | _ => 0

private def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr5 : ℕ → ℕ := fun _ => 0

private def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr8 : ℕ → ℕ := fun _ => 0

private def scheme13 : Scheme 4 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr13 : ℕ → ℕ := fun _ => 0

private def scheme14 : Scheme 4 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr14 : ℕ → ℕ := fun _ => 0

private def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr16 : ℕ → ℕ := fun _ => 0

private def scheme17 : Scheme 8 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr17 : ℕ → ℕ := fun j => readGuide #[0x80d0000080b0000081f0000000000000823000000000000081b0] (j % 7)

private def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr19 : ℕ → ℕ := fun _ => 0

private def scheme20 : Scheme 8 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr20 : ℕ → ℕ := fun j => readGuide #[0x80f2000080120000000000000000000080f00000000000008113000000000000000000000000000080f300008013000000000000801400000000000000000000811000000000000080f4000000000000000000008010] (j % 22)

private def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr23 : ℕ → ℕ := fun j => readGuide #[0x81d0000080900000000000008150000082500000803000000000] (j % 8)

private def scheme26 : Scheme 8 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr26 : ℕ → ℕ := fun _ => 0

private def scheme33 : Scheme 8 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr33 : ℕ → ℕ := fun _ => 0

private def scheme34 : Scheme 8 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr34 : ℕ → ℕ := fun j => readGuide #[0x805600000000000081960000817000000000000081940000805400000000000081760000819000008050000000000000805500000000000081950000000000000000] (j % 18)

private def scheme37 : Scheme 8 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr37 : ℕ → ℕ := fun _ => 0

private def scheme38 : Scheme 8 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr38 : ℕ → ℕ := fun _ => 0

private def scheme39 : Scheme 8 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr39 : ℕ → ℕ := fun j => readGuide #[0x807100000000000082110000000000000000000082140000807400000000000081310000821000008070000000000000807700000000000082170000813000000000] (j % 18)

private def scheme42 : Scheme 8 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr42 : ℕ → ℕ := fun _ => 0

private def scheme43 : Scheme 8 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr43 : ℕ → ℕ := fun _ => 0

private def scheme51 : Scheme 12 := ⟨[1, 2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr51 : ℕ → ℕ := fun _ => 0

private def scheme52 : Scheme 12 := ⟨[1, 2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr52 : ℕ → ℕ := fun _ => 0

private def scheme53 : Scheme 12 := ⟨[1, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr53 : ℕ → ℕ := fun _ => 0

private def scheme55 : Scheme 12 := ⟨[2, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr55 : ℕ → ℕ := fun j => match j with
      | 594 => 16
      | 655 => 17
      | 3935 => 48
      | 3970 => 49
      | _ => 0

private def scheme57 : Scheme 12 := ⟨[3, 4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr57 : ℕ → ℕ := fun _ => 0

private def scheme58 : Scheme 12 := ⟨[3, 5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr58 : ℕ → ℕ := fun _ => 0

private def scheme65 : Scheme 12 := ⟨[1, 2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr65 : ℕ → ℕ := fun _ => 0

private def five65 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![false, false, false, true, true, true, true, true, true, true, true, false, false, false, false], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(10, 4)]⟩
private def entry65 : Sparse.Entry 12 := ⟨scheme65, [4], addr65⟩
private def five58 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(9, 4), (8, 4), (12, 1)]⟩
private def entry58 : Sparse.Entry 12 := ⟨scheme58, [0, 3, 4], addr58⟩
private def five57 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![true, true, false, false, true, true, false, true, false, false, true, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(10, 4), (5, 4)]⟩
private def entry57 : Sparse.Entry 12 := ⟨scheme57, [0], addr57⟩
private def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(10, 4)]⟩
private def entry55 : Sparse.Entry 12 := ⟨scheme55, [0, 1, 2], addr55⟩
private def five53 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(2, 4), (10, 4)]⟩
private def entry53 : Sparse.Entry 12 := ⟨scheme53, [0], addr53⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(6, 4), (3, 4), (14, 4), (12, 4)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(10, 4), (14, 4), (12, 4)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames43 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 7], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [1], [0], [0], [1], [0, 1], [], [], [0, 1]], ⟨![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![6, 7], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [1], [0], [0], [1], [0, 1], [], [], [0, 1]], ⟨![12, 12, 1, 12, 14, 2, 0, 0, 8, 4, 0, 4, 8, 8, 4], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry43 : Sparse.Entry 8 := ⟨scheme43, [4, 0], addr43⟩

private def frames42 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [], [0], [], [0]], ⟨![1, 0, 0, 0, 15, 2, 13, 0, 5, 8, 1, 8, 9, 8, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 7], ![[0, 1], [], [0, 1], [1], [0], [1], [0], [1], [0], [1], [0], [], [0, 1], [], [0, 1]], ⟨![14, 0, 15, 0, 0, 2, 2, 0, 10, 8, 14, 8, 6, 8, 6], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [], [0], [], [0]], ⟨![0, 0, 1, 2, 12, 0, 14, 2, 6, 10, 2, 8, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry42 : Sparse.Entry 8 := ⟨scheme42, [4], addr42⟩

private def frames39 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [1], [], [0], [0, 1], [0, 1], [0], [], [1]], ⟨![0, 1, 0, 1, 15, 2, 12, 0, 4, 9, 1, 9, 9, 8, 8], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 10], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0], [], [0, 1], [1], [1], [0, 1], [], [0]], ⟨![2, 0, 3, 2, 14, 0, 12, 2, 4, 10, 0, 8, 10, 8, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 4], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0, 1], [], [0], [1], [1], [0], [], [0, 1]], ⟨![15, 14, 0, 1, 0, 13, 12, 15, 4, 9, 14, 6, 9, 8, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry39 : Sparse.Entry 8 := ⟨scheme39, [4, 0], addr39⟩

private def frames38 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 10], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [], [0, 1], [0], [1], [0], [1], [], [0, 1]], ⟨![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![6, 10], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [], [0]], ⟨![12, 12, 1, 12, 14, 2, 0, 0, 8, 4, 0, 4, 8, 8, 4], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [], [0]], ⟨![0, 14, 15, 14, 0, 2, 12, 0, 4, 6, 14, 6, 6, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [], [0, 1], [0], [1], [0], [1], [], [0, 1]], ⟨![1, 0, 0, 0, 15, 2, 13, 0, 5, 8, 1, 8, 9, 8, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry38 : Sparse.Entry 8 := ⟨scheme38, [2, 5], addr38⟩

private def frames37 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 10], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [0], [0], [1], [1], [], [], [0, 1], [0, 1]], ⟨![0, 14, 15, 14, 0, 2, 12, 14, 10, 8, 0, 8, 8, 6, 6], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 7], ![[], [0, 1], [0, 1], [1], [1], [0], [0], [1], [1], [0], [0], [], [], [0, 1], [0, 1]], ⟨![0, 2, 3, 0, 14, 0, 14, 0, 4, 10, 2, 8, 8, 10, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [], [], [0], [0]], ⟨![0, 1, 0, 0, 14, 3, 13, 0, 4, 9, 1, 8, 8, 9, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry37 : Sparse.Entry 8 := ⟨scheme37, [4], addr37⟩

private def frames34 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [1], [], [0], [0, 1], [1], [], [0], [0, 1]], ⟨![0, 12, 13, 0, 14, 14, 0, 0, 4, 4, 12, 8, 8, 4, 4], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 7], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [1], [], [0], [0, 1], [1], [], [0], [0, 1]], ⟨![0, 1, 0, 0, 14, 3, 13, 0, 4, 9, 1, 8, 8, 9, 9], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [1], [], [0], [0, 1], [1], [], [0], [0, 1]], ⟨![14, 15, 0, 0, 0, 13, 13, 14, 4, 9, 15, 6, 8, 9, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 5], ![[0, 1], [1], [0], [], [0, 1], [1], [0], [0, 1], [], [0], [1], [0, 1], [], [0], [1]], ⟨![3, 2, 0, 0, 13, 0, 13, 3, 4, 9, 2, 11, 8, 9, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 5], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [0], [], [0, 1], [1], [0], [], [0, 1], [1]], ⟨![14, 2, 13, 0, 0, 0, 0, 14, 4, 4, 2, 6, 8, 4, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry34 : Sparse.Entry 8 := ⟨scheme34, [0], addr34⟩

private def frames33 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 10], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [], [0], [0, 1], [1], [0], [], [1], [0, 1]], ⟨![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![6, 10], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [], [0, 1], [0], [1], [0, 1], [], [1], [0]], ⟨![12, 12, 1, 12, 14, 2, 0, 0, 8, 4, 0, 4, 8, 8, 4], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0, 1], [1]], ⟨![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry33 : Sparse.Entry 8 := ⟨scheme33, [3], addr33⟩

private def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 8], ![[1], [1], [], [0], [0, 1], [0, 1], [0], [], [1], [1], [], [0], [0, 1], [0, 1], [0]], ⟨![4, 4, 1, 0, 10, 6, 12, 0, 0, 12, 0, 8, 12, 12, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 4], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [], [0, 1], [0, 1], [], [0], [1], [1], [0]], ⟨![14, 14, 1, 0, 0, 12, 12, 0, 10, 6, 0, 8, 6, 6, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 6], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [], [0, 1], [0, 1], [], [1], [0], [0], [1]], ⟨![2, 2, 1, 12, 0, 12, 0, 0, 6, 10, 0, 4, 6, 6, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 11], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [], [0], [0], [], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 8, 6, 10, 4, 0, 4, 8, 0, 0, 0, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 14, 0, 12, 2, 0, 4, 8, 0, 6, 6, 6, 6], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 2, 12, 0, 14, 0, 4, 8, 0, 10, 10, 10, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 14, 0, 12, 2, 0, 4, 8, 0, 6, 6, 6, 6], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 5], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 2, 12, 0, 14, 0, 4, 8, 0, 10, 10, 10, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 12], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [], [0, 1], [0, 1], [], [0], [1], [1], [0]], ⟨![8, 8, 1, 0, 6, 10, 12, 0, 12, 0, 0, 8, 0, 0, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 12], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [], [0, 1], [0, 1], [], [0], [1], [1], [0]], ⟨![4, 4, 1, 12, 6, 10, 0, 0, 0, 12, 0, 4, 0, 0, 4], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry26 : Sparse.Entry 8 := ⟨scheme26, [0, 4, 6], addr26⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 10], ![[], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0], [0]], ⟨![0, 0, 1, 12, 2, 14, 0, 0, 4, 8, 0, 4, 4, 4, 4], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 10], ![[], [1], [1], [0], [0], [0, 1], [0, 1], [], [], [1], [1], [0], [0], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 0, 0, 14, 3, 13, 0, 4, 9, 1, 8, 8, 9, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 5], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [], [], [0], [0], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 1, 2, 12, 0, 14, 0, 4, 8, 0, 10, 10, 10, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![14, 14, 1, 0, 0, 12, 12, 0, 10, 6, 0, 8, 6, 6, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![5, 10], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![2, 2, 1, 0, 12, 0, 12, 0, 6, 10, 0, 8, 10, 10, 8], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 8], ![[0], [0], [], [], [0], [0], [], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1]], ⟨![14, 14, 1, 0, 0, 12, 12, 10, 0, 12, 10, 2, 12, 12, 2], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 9], ![[0], [0], [], [], [0], [0], [], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1]], ⟨![14, 14, 1, 0, 0, 12, 12, 6, 12, 0, 6, 14, 0, 0, 14], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry20 : Sparse.Entry 8 := ⟨scheme20, [4], addr20⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![6, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![12, 12, 1, 12, 14, 2, 0, 0, 8, 4, 0, 4, 8, 8, 4], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [3, 5], addr19⟩

private def frames17 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![7, 9], ![[], [0, 1], [0, 1], [], [], [0, 1], [0, 1], [0], [0], [1], [1], [0], [0], [1], [1]], ⟨![0, 8, 9, 0, 14, 10, 4, 0, 4, 0, 8, 8, 8, 0, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 7], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 0, 0, 14, 3, 13, 0, 4, 9, 1, 8, 8, 9, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![6, 9], ![[], [0], [0], [], [], [0], [0], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1]], ⟨![0, 12, 13, 0, 14, 14, 0, 4, 0, 0, 8, 12, 12, 0, 0], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 10], ![[], [0], [0], [], [], [0], [0], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1]], ⟨![0, 1, 0, 0, 14, 3, 13, 1, 5, 8, 0, 9, 9, 8, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry17 : Sparse.Entry 8 := ⟨scheme17, [3], addr17⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 14, 0, 12, 2, 0, 4, 8, 0, 6, 6, 6, 6], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 2, 12, 0, 14, 0, 4, 8, 0, 10, 10, 10, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 14, 2, 12, 0, 4, 8, 0, 8, 8, 8, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [4], addr16⟩

private def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 7], ![[0, 1, 2], [1, 2], [0], [1], [0, 2], [2], [0, 1], [2], [0, 1], [1], [0, 2], [1, 2], [0], [], [0, 1, 2]], ⟨![1, 0, 0, 0, 15, 2, 13, 0, 5, 8, 1, 8, 9, 8, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 6, 7], ![[1, 2], [0, 1], [0, 2], [0, 1, 2], [0], [2], [1], [2], [1], [0, 1, 2], [0], [0, 1], [0, 2], [], [1, 2]], ⟨![12, 2, 15, 2, 0, 2, 0, 0, 8, 10, 14, 10, 6, 8, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry14 : Sparse.Entry 4 := ⟨scheme14, [4], addr14⟩

private def frames13 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 7], ![[1, 2], [0, 1, 2], [0], [1], [2], [0, 2], [0, 1], [2], [1], [0, 1], [0, 2], [1, 2], [], [0], [0, 1, 2]], ⟨![0, 1, 0, 0, 14, 3, 13, 0, 4, 9, 1, 8, 8, 9, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 6, 10], ![[1, 2], [0, 1], [0, 2], [0, 1, 2], [0], [2], [1], [0], [0, 1, 2], [1], [2], [1, 2], [], [0, 2], [0, 1]], ⟨![12, 2, 15, 2, 0, 2, 0, 14, 6, 4, 0, 4, 8, 6, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry13 : Sparse.Entry 4 := ⟨scheme13, [4], addr13⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![3, 4, 10], ![[0, 1], [0, 1, 2], [2], [0], [1], [1, 2], [0, 2], [], [0, 1], [0, 1, 2], [2], [0], [1], [1, 2], [0, 2]], ⟨![14, 14, 1, 0, 0, 12, 12, 0, 10, 6, 0, 8, 6, 6, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 3, 5], ![[0, 1, 2], [1, 2], [0], [1], [0, 2], [2], [0, 1], [], [0, 1, 2], [1, 2], [0], [1], [0, 2], [2], [0, 1]], ⟨![3, 2, 0, 0, 13, 0, 13, 0, 7, 10, 1, 8, 11, 10, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [], [0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2]], ⟨![3, 2, 0, 13, 0, 13, 0, 0, 7, 10, 1, 5, 6, 7, 4], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames5 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 7], ![[1], [0, 1], [0], [1], [], [0], [0, 1], [2], [1, 2], [0, 1, 2], [0, 2], [1, 2], [2], [0, 2], [0, 1, 2]], ⟨![0, 1, 0, 0, 14, 3, 13, 0, 4, 9, 1, 8, 8, 9, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![5, 6, 7], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [2], [0, 1, 2], [1, 2], [0, 2], [0, 1, 2], [2], [0, 2], [1, 2]], ⟨![14, 12, 3, 14, 14, 0, 0, 0, 10, 4, 2, 6, 8, 10, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

private def entry5 : Sparse.Entry 4 := ⟨scheme5, [3], addr5⟩

private def frames4 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 7], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [2], [1, 2], [0, 1, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 2]], ⟨![14, 15, 0, 0, 0, 13, 13, 0, 10, 7, 1, 8, 6, 7, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 6, 7], ![[0, 1], [0], [1], [], [0, 1], [0], [1], [2], [0, 1, 2], [0, 2], [1, 2], [2], [0, 1, 2], [0, 2], [1, 2]], ⟨![14, 2, 13, 0, 0, 0, 0, 0, 10, 10, 12, 8, 6, 10, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

private def entry4 : Sparse.Entry 4 := ⟨scheme4, [], addr4⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![3, 4, 7], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [2], [0, 1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [1, 2], [0, 2]], ⟨![14, 14, 1, 0, 0, 12, 12, 0, 10, 6, 0, 8, 6, 6, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 5, 7], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [2], [0, 1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [1, 2], [0, 2]], ⟨![2, 2, 1, 0, 12, 0, 12, 0, 6, 10, 0, 8, 10, 10, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 6, 7], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [2], [0, 1, 2], [0, 1, 2], [2], [1, 2], [0, 2], [0, 2], [1, 2]], ⟨![2, 2, 1, 12, 0, 12, 0, 0, 6, 10, 0, 4, 6, 6, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [4], addr3⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 1, 0, 0, 14, 3, 13, 0, 4, 9, 1, 8, 8, 9, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 5, 7], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [2], [2], [0, 1, 2], [0, 1, 2], [0, 2], [0, 2], [1, 2], [1, 2]], ⟨![0, 12, 13, 14, 0, 0, 14, 0, 4, 4, 12, 6, 6, 10, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [4], addr1⟩

private theorem ok65 :
    LocalDoubleCut.Five.test grid4.rotate 483 five65 entry65 (pool.extend plan 65) guard 65 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    kernel_check_true

private theorem resolved65 : Star.Resolved 4 483 (pool.extend plan 65) guard 65 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five65
    entry65 (pool.extend plan 65) guard 65 ok65

private theorem shared58 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 483 five58 entry58 (pool.extend plan 58) guard 58 &&
    (LocalDoubleCut.Five.stackedTest grid4.rotate 483 five57 entry57 (pool.extend plan 57) guard 57 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 483 five55 entry55 (pool.extend plan 55) guard 55)) = true := by kernel_check_true

private theorem ok58 :
    LocalDoubleCut.Five.test grid4.rotate 483 five58 entry58 (pool.extend plan 58) guard 58 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared58).1

private theorem resolved58 : Star.Resolved 4 483 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five58
    entry58 (pool.extend plan 58) guard 58 ok58

private theorem ok57 :
    LocalDoubleCut.Five.test grid4.rotate 483 five57 entry57 (pool.extend plan 57) guard 57 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared58).2).1

private theorem resolved57 : Star.Resolved 4 483 (pool.extend plan 57) guard 57 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five57
    entry57 (pool.extend plan 57) guard 57 ok57

private theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 483 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared58).2).2

private theorem resolved55 : Star.Resolved 4 483 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

private theorem shared53 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 483 five53 entry53 (pool.extend plan 53) guard 53 &&
    (LocalDoubleCut.Five.stackedTest grid4.rotate 483 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 483 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok53 :
    LocalDoubleCut.Five.test grid4.rotate 483 five53 entry53 (pool.extend plan 53) guard 53 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared53).1

private theorem resolved53 : Star.Resolved 4 483 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five53
    entry53 (pool.extend plan 53) guard 53 ok53

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 483 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared53).2).1

private theorem resolved52 : Star.Resolved 4 483 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 483 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared53).2).2

private theorem resolved51 : Star.Resolved 4 483 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared43 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames43 entry43
      (pool.extend plan 43) guard 43 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames42 entry42
      (pool.extend plan 42) guard 42) = true := by kernel_check_true

private theorem ok43 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames43 entry43
      (pool.extend plan 43) guard 43 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared43).1

private theorem resolved43 : Star.Resolved 4 483 (pool.extend plan 43) guard 43 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames43 entry43 (pool.extend plan 43) guard 43 ok43

private theorem ok42 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames42 entry42
      (pool.extend plan 42) guard 42 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared43).2

private theorem resolved42 : Star.Resolved 4 483 (pool.extend plan 42) guard 42 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames42 entry42 (pool.extend plan 42) guard 42 ok42

private theorem shared39 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames39 entry39
      (pool.extend plan 39) guard 39 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames38 entry38
      (pool.extend plan 38) guard 38) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames37 entry37
      (pool.extend plan 37) guard 37 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames34 entry34
      (pool.extend plan 34) guard 34 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames33 entry33
      (pool.extend plan 33) guard 33))) = true := by kernel_check_true

private theorem ok39 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames39 entry39
      (pool.extend plan 39) guard 39 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared39).1).1

private theorem resolved39 : Star.Resolved 4 483 (pool.extend plan 39) guard 39 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames39 entry39 (pool.extend plan 39) guard 39 ok39

private theorem ok38 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames38 entry38
      (pool.extend plan 38) guard 38 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared39).1).2

private theorem resolved38 : Star.Resolved 4 483 (pool.extend plan 38) guard 38 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames38 entry38 (pool.extend plan 38) guard 38 ok38

private theorem ok37 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames37 entry37
      (pool.extend plan 37) guard 37 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared39).2).1

private theorem resolved37 : Star.Resolved 4 483 (pool.extend plan 37) guard 37 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames37 entry37 (pool.extend plan 37) guard 37 ok37

private theorem ok34 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames34 entry34
      (pool.extend plan 34) guard 34 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared39).2).2).1

private theorem resolved34 : Star.Resolved 4 483 (pool.extend plan 34) guard 34 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames34 entry34 (pool.extend plan 34) guard 34 ok34

private theorem ok33 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames33 entry33
      (pool.extend plan 33) guard 33 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared39).2).2).2

private theorem resolved33 : Star.Resolved 4 483 (pool.extend plan 33) guard 33 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames33 entry33 (pool.extend plan 33) guard 33 ok33

private theorem shared26 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames26 entry26
      (pool.extend plan 26) guard 26 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames23 entry23
      (pool.extend plan 23) guard 23 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames20 entry20
      (pool.extend plan 20) guard 20)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames17 entry17
      (pool.extend plan 17) guard 17 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared26).1).1

private theorem resolved26 : Star.Resolved 4 483 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared26).1).2).1

private theorem resolved23 : Star.Resolved 4 483 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared26).1).2).2

private theorem resolved20 : Star.Resolved 4 483 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared26).2).1

private theorem resolved19 : Star.Resolved 4 483 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok17 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames17 entry17
      (pool.extend plan 17) guard 17 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared26).2).2).1

private theorem resolved17 : Star.Resolved 4 483 (pool.extend plan 17) guard 17 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames17 entry17 (pool.extend plan 17) guard 17 ok17

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared26).2).2).2

private theorem resolved16 : Star.Resolved 4 483 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared14 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames14 entry14
      (pool.extend plan 14) guard 14 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames13 entry13
      (pool.extend plan 13) guard 13 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames8 entry8
      (pool.extend plan 8) guard 8)) &&
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames5 entry5
      (pool.extend plan 5) guard 5 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames4 entry4
      (pool.extend plan 4) guard 4) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 483 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).1

private theorem resolved14 : Star.Resolved 4 483 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

private theorem ok13 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames13 entry13
      (pool.extend plan 13) guard 13 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).2).1

private theorem resolved13 : Star.Resolved 4 483 (pool.extend plan 13) guard 13 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames13 entry13 (pool.extend plan 13) guard 13 ok13

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).2).2

private theorem resolved8 : Star.Resolved 4 483 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).1).1

private theorem resolved5 : Star.Resolved 4 483 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

private theorem ok4 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames4 entry4
      (pool.extend plan 4) guard 4 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).1).2

private theorem resolved4 : Star.Resolved 4 483 (pool.extend plan 4) guard 4 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames4 entry4 (pool.extend plan 4) guard 4 ok4

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).2).1

private theorem resolved3 : Star.Resolved 4 483 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 483 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).2).2

private theorem resolved1 : Star.Resolved 4 483 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [4], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [4], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [3], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [4], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [4], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [4], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [3], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [3, 5], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [4], addr20⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 4, 6], addr26⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [3], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0], addr34⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [4], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [2, 5], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [4, 0], addr39⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [4], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [4, 0], addr43⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 1, 2], addr55⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 3, 4], addr58⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [4], addr65⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 0, 1, 0, 3, 1], [(7, 6), (6, 7), (6, 5), (6, 2), (7, 6), (1, 0), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent0_ok : descent0.valid 483 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 0, 1, 0, 3, 1, 2], [(7, 5), (6, 5), (1, 0), (0, 3), (0, 1), (1, 0)]⟩
private theorem descent1_ok : descent1.valid 483 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(7, 6), (6, 7), (6, 2), (7, 6), (1, 3), (1, 2), (0, 3), (0, 2)]⟩
private theorem descent2_ok : descent2.valid 483 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 1, 0, 3, 1, 0, 2, 3, 0, 1, 3, 0, 1, 2, 3], [(7, 6), (7, 2), (7, 1), (7, 0), (6, 7), (6, 1), (6, 0), (7, 6), (3, 2), (3, 1), (3, 0), (2, 3), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2)]⟩
private theorem descent3_ok : descent3.valid 483 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 483 (pool.extend plan p) guard p) ∨ Star.Redirect 4 483 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inl (Or.inr resolved4))
      (Star.Tail.step (a:=5) (by decide) (Or.inl (Or.inr resolved5))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inl (Or.inr resolved13))
      (Star.Tail.step (a:=14) (by decide) (Or.inl (Or.inr resolved14))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inl (Or.inr resolved17))
      (Star.Tail.step (a:=18) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inl (Or.inr resolved20))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=25) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inl (Or.inr resolved26))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inl (Or.inr resolved33))
      (Star.Tail.step (a:=34) (by decide) (Or.inl (Or.inr resolved34))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inl (Or.inr resolved37))
      (Star.Tail.step (a:=38) (by decide) (Or.inl (Or.inr resolved38))
      (Star.Tail.step (a:=39) (by decide) (Or.inl (Or.inr resolved39))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inl (Or.inr resolved42))
      (Star.Tail.step (a:=43) (by decide) (Or.inl (Or.inr resolved43))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inl (Or.inr resolved53))
      (Star.Tail.step (a:=54) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inr resolved55))
      (Star.Tail.step (a:=56) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inl (Or.inr resolved57))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inr resolved58))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inl (Or.inr resolved65))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 483) :=
  Star.checked_of_descent (Archive.dims4 483 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_483

namespace Levine.ChartWalshPrice.StarBatch4_1995
open MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def index : Verified 4 := Verified.ofList [
  Verified.single (r := 4) (k := 1995) SignedPivot4_1995.checked,
  Verified.single (r := 4) (k := 5255) SignedPivot4_5255.checked,
  Verified.single (r := 4) (k := 483) SignedPivot4_483.checked]

end Levine.ChartWalshPrice.StarBatch4_1995
