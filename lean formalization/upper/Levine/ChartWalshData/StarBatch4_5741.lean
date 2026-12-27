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

namespace Levine.ChartWalshPrice.SignedPivot4_5741

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x100010000000000000000000100010001000100000000000000000001, 0x180000001800000020000000180000001c0000001400000014000000140000001800000018000000180000000c000000140000001c000000140000001400000018000000180000001c0000001c000000200000000c0000001400000014000000180000001800000014000000140000001800000018000000140000001400000018000000180000001c000000140000002000000018000000140000001400000018000000180000001c000000140000000c0000001800000014000000140000001400000014000000140000001400000020000000100000001000000010000000140000001400000014000000140000001000000010000000100000001000000014000000140000002000000010000000140000001400000010000000100000001400000014000000100000001000000014000000140000001000000010000000180000001800000020000000180000001c00000014000000140000001400000018000000180000000c000000180000001c0000001400000014000000140000001800000018000000200000000c0000001c0000001c0000001400000014000000180000001800000018000000180000001400000014000000140000001400000018000000180000001c00000014000000200000001800000014000000140000001800000018000000140000001c000000180000000c00000014000000140000002000000020000000180000001800000018000000180000001800000018000000200000000800000018000000180000001800000018000000180000001800000018000000200000001400000014000000140000001400000018000000100000001800000010000000140000001400000014000000140000001800000010000000180000001800000014000000140000001400000014000000180000001800000020000000100000001400000014000000140000001400000010000000100000001800000020000000180000001800000018000000180000002000000018000000200000001800000018000000180000001800000018000000180000000800000020000000180000001400000014000000140000001400000010000000180000001800000010000000140000001400000014000000140000001800000010000000200000002000000018000000180000001800000018000000180000001800000018000000180000001800000018000000180000001800000020000000080000002000000018000000180000001800000018000000180000001800000020000000200000001800000018000000180000001800000018000000180000000800000020000000200000001c0000001c0000001c0000001c000000200000002000000020000000200000001c0000001c0000001c0000001c0000002000000000⟩,
  ⟨0x100010000000000010001000000000001000100000000000100010000, 0x20000000200000002000000018000000200000001800000018000000180000002000000020000000180000000c000000180000002000000018000000180000001c0000001c0000001c0000001c000000200000001000000018000000180000001c0000001c0000001400000014000000180000001800000018000000180000001c0000001c0000001c00000014000000200000001800000018000000180000001c0000001c0000001c0000001400000010000000180000001800000018000000180000001800000014000000140000002000000010000000140000001400000018000000180000001400000014000000100000001000000014000000140000001c0000001c0000002000000010000000180000001800000014000000140000001c0000001c000000100000001000000018000000180000001400000014000000200000002000000020000000180000002000000018000000180000001800000020000000200000000c00000018000000200000001800000018000000180000002000000020000000200000000c0000002000000020000000180000001800000020000000200000001800000018000000180000001800000018000000180000001c0000001c0000001c00000014000000200000001800000018000000180000001c0000001c000000140000001c0000001800000010000000180000001800000020000000200000001c0000001c0000001c0000001c0000001800000018000000200000000c0000001c0000001c0000001c0000001c00000018000000180000001c0000002400000018000000180000001c0000001c00000018000000100000001c0000001400000018000000180000001c0000001c00000018000000100000001c0000001c00000018000000180000001c0000001c0000001800000018000000240000001400000018000000180000001c0000001c00000010000000100000001c000000240000001c0000001c00000020000000200000002000000018000000240000001c0000001c0000001c00000020000000200000001800000008000000240000001c00000018000000180000001c0000001c00000010000000180000001c0000001400000018000000180000001c0000001c000000180000001000000024000000240000001c0000001c000000200000002000000018000000180000001c0000001c0000001c0000001c00000020000000200000002000000008000000240000001c0000001c0000001c00000020000000200000001800000020000000240000001c0000001c0000001c0000002000000020000000180000000800000024000000240000002000000020000000240000002400000020000000200000002400000024000000200000002000000024000000240000002000000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 5741 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 5741 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x51, fill 0x4141⟩,
  ⟨fill 0x68, fill 0x6180⟩,
  ⟨fill 0xe0, fill 0x3964⟩], [
  ⟨0, 1, fill 0x215e⟩,
  ⟨0, 2, fill 0x6180⟩,
  ⟨1, 2, fill 0x4141⟩]⟩

private theorem noGraph : casesByBlock.test 4 5741 0 blocks = true := by kernel_check_true

private def blockGate (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem blockGate_ok : Pivot.Spaces.Safe 4 5741 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

open LocalDoubleCut.Polar.Batch

private def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x38000000380000004000000030000000380000002800000030000000300000003800000038000000300000001800000028000000380000003000000030000000380000003800000038000000380000004000000018000000300000003000000038000000380000002800000028000000300000003000000030000000300000003800000038000000380000002800000040000000300000003000000030000000380000003800000038000000280000001800000030000000300000003000000030000000300000002800000028000000400000002000000028000000280000003000000030000000280000002800000020000000200000002800000028000000300000003000000040000000200000002800000028000000280000002800000030000000300000002000000020000000280000002800000028000000280000003800000038000000400000003000000038000000280000003000000030000000380000003800000018000000300000003800000028000000300000003000000038000000380000004000000018000000380000003800000030000000300000003800000038000000300000003000000028000000280000003000000030000000380000003800000038000000280000004000000030000000300000003000000038000000380000002800000038000000300000001800000030000000300000004000000040000000380000003800000038000000380000003000000030000000400000001000000038000000380000003800000038000000300000003000000030000000400000003000000030000000300000003000000030000000200000003000000020000000300000003000000030000000300000003000000020000000300000003000000030000000300000003000000030000000300000003000000040000000200000003000000030000000300000003000000020000000200000003000000040000000380000003800000038000000380000004000000030000000400000003000000038000000380000003800000038000000300000001000000040000000300000003000000030000000300000003000000020000000300000003000000020000000300000003000000030000000300000003000000020000000400000004000000038000000380000003800000038000000300000003000000030000000300000003800000038000000380000003800000040000000100000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

private def planes0 : List ℕ := [0x0, 0x0, 0x0, 0xccdcf4f0f0f833330f0fccecdcccf0f43c3c000000003c3c00003c3c3c3c0000, 0xdbf7f7cfe7efc0c0c0c0dbfbdff3e7df3f7fbebeff3cbd7f7dbe3ffd7e7f0000, 0xdfeff3fff7f7f7ffdfffdfdfcffff7fb3f3fbfffff7fbd7e7fff3ffc7e7e0000, 0x20000800080008002000200020000800c0804000008042808000c0028180fffe]

private theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 5741) exterior0 = true :=
  by kernel_check_true

private theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

private def rate0_0 : Section.Common := Section.Common.byCols 4 8 ![0x808000000000000000000000808000000000000000000000000000000000, 0x0, 0x808000000000000000000000808000000000000000000000000000000000, 0x808080800000000000000000808000000000000000000000000000000000, 0x80800000000000000000000000000000000000000000000000000000, 0x808000000000000000000000808000000000000000000000000000000000, 0x0, 0x80000000000000000000000010000000000000000000000000000000, 0x80000000000000000000000010000000000000000000000000000000, 0x0, 0x0, 0x800000000000000000000010000000000000000000000000000000, 0x800000000000000000000010000000000000000000000000000000, 0x0, 0x0]

private theorem rate0_0_ok : Section.Common.valid 4 5741 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5741 exterior0 rate0_0 = true)

private def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x80000282800000000888800008888a8a88080, 0x400000c8c80000c8888888c0c0, 0x18180040000040400000400000004040, 0x40000090d000009090b0b09090, 0x20200040000018580000181800001010, 0x100000000018180000181810101010, 0x8000010100000000090900000909080809090, 0x38000100000040000000400038004100, 0x100000000000000000000000280100000040000000400000284100, 0x100000000000000000000008100001000000000000000010080140, 0x8000000180001000000000000000008000140, 0x100000000000000000000030000001000000000000000000300010, 0x8000000200001000000000000000020100010, 0x100100000000000000000000100010, 0x100000000000000000000000000100000000000000000000100000]

private theorem rate0_1_ok : Section.Common.valid 4 5741 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5741 exterior0 rate0_1 = true)

private def rates0 : Section.Rates := [rate0_0, rate0_1]

private theorem rates0_ok : rates0.all (Section.Common.valid 4 5741 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl

private def ledger0 : Section.Ledger 4 5741 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

private def exterior1 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010000000000000000000100010001000100000000000000000001, 0x180000001800000020000000180000001c0000001400000014000000140000001800000018000000180000000c000000140000001c000000140000001400000018000000180000001c0000001c000000200000000c0000001400000014000000180000001800000014000000140000001800000018000000140000001400000018000000180000001c000000140000002000000018000000140000001400000018000000180000001c000000140000000c0000001800000014000000140000001400000014000000140000001400000020000000100000001000000010000000140000001400000014000000140000001000000010000000100000001000000014000000140000002000000010000000140000001400000010000000100000001400000014000000100000001000000014000000140000001000000010000000180000001800000020000000180000001c00000014000000140000001400000018000000180000000c000000180000001c0000001400000014000000140000001800000018000000200000000c0000001c0000001c0000001400000014000000180000001800000018000000180000001400000014000000140000001400000018000000180000001c00000014000000200000001800000014000000140000001800000018000000140000001c000000180000000c00000014000000140000002000000020000000180000001800000018000000180000001800000018000000200000000800000018000000180000001800000018000000180000001800000018000000200000001400000014000000140000001400000018000000100000001800000010000000140000001400000014000000140000001800000010000000180000001800000014000000140000001400000014000000180000001800000020000000100000001400000014000000140000001400000010000000100000001800000020000000180000001800000018000000180000002000000018000000200000001800000018000000180000001800000018000000180000000800000020000000180000001400000014000000140000001400000010000000180000001800000010000000140000001400000014000000140000001800000010000000200000002000000018000000180000001800000018000000180000001800000018000000180000001800000018000000180000001800000020000000080000002000000018000000180000001800000018000000180000001800000020000000200000001800000018000000180000001800000018000000180000000800000020000000200000001c0000001c0000001c0000001c000000200000002000000020000000200000001c0000001c0000001c0000001c0000002000000000⟩

private def planes1 : List ℕ := [0x0, 0x0, 0xf1f3733333bf0f0cccc0f2f1f0f333700003c3c3c3c00003c3c000000003c3c, 0xd8f4f4cce4ec00000000d8f8dcf0e4dc3f7f8282c300bd7f41823ffd7e7f3c3c, 0xdfeff3fff7f7f7ffdfffdfdfcffff7fb3f3fbfffff7fbd7e7fff3ffc7e7e3c3c, 0x20000800080008002000200020000800c0804000008042808000c0028180c3c2]

private theorem exterior1_ok : ChartWalshPrice.shape 4 (fastColumn 4 5741) exterior1 = true :=
  by kernel_check_true

private theorem planes1_ok : Section.scoreCheck 4 exterior1 planes1 = true :=
  by kernel_check_true

private def rate1_0 : Section.Common := Section.Common.byCols 4 4 ![0x88208000000000000000008880a80000000000000000000000000000000000, 0x80000000000000000088408880000000000040004040040040400044004400, 0x1020000000000088000000080011000040000040040001400000004000, 0x208020800000000000000000a00000000040004010000040000040000010, 0x1000800000000000400000000001040040000000000001000000000010, 0x0, 0x8000000000000000000000000000010040000000010000000000004000400, 0x20000000000088000000a80011000000000041000000400044004500, 0x201000000000000088408800000000000000000050000000400000004100, 0x8008000000000000000008800080000000000004011000001000000000100, 0x40000000000100, 0x8200000800000000000000080000010000000004001000001000000100010, 0x80000000800000000000000000a00000040000000000000040000004100410, 0x80000000000000000000400000000001000000000001040000000040100010, 0x9020000000000000000080000000040000000000040000000000100010]

private theorem rate1_0_ok : Section.Common.valid 4 5741 exterior1 rate1_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior1_ok
    (by kernel_check_true : Section.Common.parallel 4 5741 exterior1 rate1_0 = true)

private def rates1 : Section.Rates := [rate1_0]

private theorem rates1_ok : rates1.all (Section.Common.valid 4 5741 exterior1) = true := by
  unfold rates1
  refine Pivot.valid_cons rate1_0_ok ?_
  rfl

private def ledger1 : Section.Ledger 4 5741 :=
  ⟨exterior1, rates1, planes1, ⟨exterior1_ok⟩, ⟨rates1_ok⟩, ⟨planes1_ok⟩⟩

private def extendPacket0 := widen 8 2 0

private def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x3001100610061, 0x390016006200e2], 6, ![
    ⟨extendPacket0 0xf4008600f40004, extendPacket0 0x4108397a41087878⟩,
    ⟨extendPacket0 0xd3006800680068, extendPacket0 0x43618061806180⟩,
    ⟨extendPacket0 0xc0005500e00010, extendPacket0 0x3364393939640014⟩,
    ⟨extendPacket0 0x68002000d300a1, extendPacket0 0x61800a0000437831⟩,
    ⟨extendPacket0 0x40004000600060, extendPacket0 0x140014001e001e00⟩,
    ⟨extendPacket0 0xf000e000f00082, extendPacket0 0x3970396439704102⟩], [
    ⟨16, [
      ⟨extendPacket0 0x7b007500680023, extendPacket0 0xe000c00020028, extendPacket0 0x285111161800033⟩,
      ⟨extendPacket0 0x93001d0014004b, extendPacket0 0x12000e0005002a, extendPacket0 0x1441108978000033⟩,
      ⟨extendPacket0 0x74006600600023, extendPacket0 0x15002100100028, extendPacket0 0x2424001e1e000000⟩,
      ⟨extendPacket0 0x1c000e00080023, extendPacket0 0x1d002300120028, extendPacket0 0x2a8018607800000⟩,
      ⟨extendPacket0 0x4007500680023, extendPacket0 0x21000c00020028, extendPacket0 0x3048000000000000⟩], [
      ⟨0, 1, extendPacket0 0x158b41144120⟩,
      ⟨0, 2, extendPacket0 0x42ed001879800000⟩,
      ⟨0, 3, extendPacket0 0x19c001800000000⟩,
      ⟨0, 4, extendPacket0 0x1588000000000000⟩,
      ⟨0, 5, extendPacket0 0x1a8001800006180⟩,
      ⟨1, 2, extendPacket0 0x3cd018721080000⟩,
      ⟨1, 3, extendPacket0 0x1c901870000001d⟩,
      ⟨1, 4, extendPacket0 0x14410000079c0000⟩,
      ⟨1, 5, extendPacket0 0x18700006002⟩,
      ⟨2, 3, extendPacket0 0x4175000000000000⟩,
      ⟨2, 4, extendPacket0 0x3684000018000000⟩,
      ⟨2, 5, extendPacket0 0x3549000000000000⟩,
      ⟨3, 4, extendPacket0 0x19c000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x270015007c0027, extendPacket0 0x3001400070029, extendPacket0 0x4b090908c4004b⟩,
      ⟨extendPacket0 0x4f007d0074004f, extendPacket0 0xb00160015002b, extendPacket0 0x4b08912244004b⟩,
      ⟨extendPacket0 0x270046001c0027, extendPacket0 0x3002900170029, extendPacket0 0x1e02a80000⟩,
      ⟨extendPacket0 0x27002e00040027, extendPacket0 0x3002b00210029, extendPacket0 0x18628280000⟩], [
      ⟨0, 1, extendPacket0 0xb932108415c⟩,
      ⟨0, 2, extendPacket0 0x6180001860280000⟩,
      ⟨0, 3, extendPacket0 0x2108001800000000⟩,
      ⟨0, 4, extendPacket0 0x18019c0000⟩,
      ⟨0, 5, extendPacket0 0x1801a86180⟩,
      ⟨1, 2, extendPacket0 0x187607d0000⟩,
      ⟨1, 3, extendPacket0 0x301870000001d⟩,
      ⟨1, 4, extendPacket0 0x1872a800000⟩,
      ⟨1, 5, extendPacket0 0x18721086002⟩,
      ⟨2, 3, extendPacket0 0x4141000000000000⟩,
      ⟨2, 4, extendPacket0 0x1fd0000⟩,
      ⟨2, 5, extendPacket0 0xa200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf000800270043, extendPacket0 0x1b001a00090038, extendPacket0 0x4b0780004b0033⟩,
      ⟨extendPacket0 0x170073004f002b, extendPacket0 0x270035000b003a, extendPacket0 0x4b0505004b0033⟩,
      ⟨extendPacket0 0xf001b00270043, extendPacket0 0x1b003700090038, extendPacket0 0x48300000000⟩,
      ⟨extendPacket0 0xf000600270043, extendPacket0 0x1b003900090038, extendPacket0 0x60600000000⟩], [
      ⟨0, 1, extendPacket0 0xba721084120⟩,
      ⟨0, 2, extendPacket0 0x6028004661800000⟩,
      ⟨0, 3, extendPacket0 0x21080a0700000000⟩,
      ⟨0, 4, extendPacket0 0x19c142000000000⟩,
      ⟨0, 5, extendPacket0 0x1a81e0000006180⟩,
      ⟨1, 2, extendPacket0 0x3018741410000⟩,
      ⟨1, 3, extendPacket0 0x30b800003001d⟩,
      ⟨1, 4, extendPacket0 0x3000000000000⟩,
      ⟨1, 5, extendPacket0 0x301a000006002⟩,
      ⟨2, 3, extendPacket0 0x4141000000000000⟩,
      ⟨2, 4, extendPacket0 0x1c9000000000000⟩,
      ⟨2, 5, extendPacket0 0x1c9004600000000⟩,
      ⟨3, 5, extendPacket0 0xa0700000000⟩,
      ⟨4, 5, extendPacket0 0x142000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x44001300470047, extendPacket0 0x31002d00190039, extendPacket0 0x780303004b004b⟩,
      ⟨extendPacket0 0x2c007b002f002f, extendPacket0 0x39002f001b003b, extendPacket0 0x780285004b004b⟩,
      ⟨extendPacket0 0x44004e00470047, extendPacket0 0x31003300190039, extendPacket0 0x18600000000⟩], [
      ⟨0, 1, extendPacket0 0xa072108415c⟩,
      ⟨0, 2, extendPacket0 0x6180004661800000⟩,
      ⟨0, 3, extendPacket0 0x2108002700000000⟩,
      ⟨0, 4, extendPacket0 0x2700000000⟩,
      ⟨0, 5, extendPacket0 0x6180⟩,
      ⟨1, 2, extendPacket0 0x18741410000⟩,
      ⟨1, 3, extendPacket0 0xb800003001d⟩,
      ⟨1, 4, extendPacket0 0x18700000000⟩,
      ⟨1, 5, extendPacket0 0x6002⟩,
      ⟨2, 3, extendPacket0 0x4141000000000000⟩,
      ⟨2, 5, extendPacket0 0x4600000000⟩,
      ⟨3, 5, extendPacket0 0x34002700000000⟩,
      ⟨4, 5, extendPacket0 0x2700000000⟩]⟩]⟩

private theorem packet0_ok : packet0.valid 4 5741 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5741 ledger0.rates packet0 = true)

private def block0 : Section.Block 4 5741 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

private theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

private def extendPacket1 := widen 8 0 0

private def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x11, 0x18], 6, ![
    ⟨extendPacket1 0x82, extendPacket1 0x4102⟩,
    ⟨extendPacket1 0x4, extendPacket1 0x7878⟩,
    ⟨extendPacket1 0x39, extendPacket1 0x20c1⟩,
    ⟨extendPacket1 0x20, extendPacket1 0xa00⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x1400⟩,
    ⟨extendPacket1 0xe0, extendPacket1 0x3964⟩], [
    ⟨4, [
      ⟨extendPacket1 0x4, extendPacket1 0x2, extendPacket1 0x6018⟩,
      ⟨extendPacket1 0xe4, extendPacket1 0x22, extendPacket1 0x4114⟩,
      ⟨extendPacket1 0x66, extendPacket1 0x23, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0xa6, extendPacket1 0xb, extendPacket1 0x2112⟩], [
      ⟨0, 1, extendPacket1 0x200d⟩,
      ⟨0, 3, extendPacket1 0x106⟩,
      ⟨0, 5, extendPacket1 0x106⟩,
      ⟨1, 3, extendPacket1 0x2015⟩,
      ⟨1, 5, extendPacket1 0x400a⟩]⟩]⟩

private theorem packet1_ok : packet1.valid 4 5741 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5741 ledger1.rates packet1 = true)

private def block1 : Section.Block 4 5741 := ⟨ledger1, packet1, ⟨packet1_ok⟩⟩

private theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

private def extendPacket2 := widen 8 0 0

private def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x81], 7, ![
    ⟨extendPacket2 0x72, extendPacket2 0x7872⟩,
    ⟨extendPacket2 0x4, extendPacket2 0x7878⟩,
    ⟨extendPacket2 0x68, extendPacket2 0x6180⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x14⟩,
    ⟨extendPacket2 0x20, extendPacket2 0xa00⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x1400⟩,
    ⟨extendPacket2 0xa1, extendPacket2 0x7831⟩], [
    ⟨4, [
      ⟨extendPacket2 0x78, extendPacket2 0xc, extendPacket2 0x2094⟩,
      ⟨extendPacket2 0x7c, extendPacket2 0xe, extendPacket2 0x8c4⟩,
      ⟨extendPacket2 0x30, extendPacket2 0x18, extendPacket2 0xa14⟩,
      ⟨extendPacket2 0x42, extendPacket2 0x19, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x36, extendPacket2 0x23, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x4e, extendPacket2 0x2f, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x34, extendPacket2 0x780⟩,
      ⟨extendPacket2 0xf3, extendPacket2 0x51, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0x8b, extendPacket2 0x5d, extendPacket2 0x285⟩,
      ⟨extendPacket2 0x97, extendPacket2 0x63, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x8d, extendPacket2 0x66, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x54ca⟩,
      ⟨0, 2, extendPacket2 0x2b4a⟩,
      ⟨0, 3, extendPacket2 0x6055⟩,
      ⟨0, 4, extendPacket2 0x54ca⟩,
      ⟨0, 5, extendPacket2 0x740b⟩,
      ⟨0, 6, extendPacket2 0x549f⟩,
      ⟨1, 2, extendPacket2 0x19f⟩,
      ⟨1, 5, extendPacket2 0x1414⟩,
      ⟨1, 6, extendPacket2 0x4a⟩,
      ⟨2, 3, extendPacket2 0x210b⟩,
      ⟨2, 4, extendPacket2 0x210b⟩,
      ⟨2, 5, extendPacket2 0x3480⟩,
      ⟨3, 4, extendPacket2 0x1f⟩,
      ⟨3, 5, extendPacket2 0x1f⟩,
      ⟨3, 6, extendPacket2 0x1f⟩,
      ⟨4, 5, extendPacket2 0x1e00⟩]⟩,
    ⟨4, [
      ⟨extendPacket2 0x72, extendPacket2 0x1, extendPacket2 0x5050⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x5, extendPacket2 0x10c2⟩,
      ⟨extendPacket2 0x66, extendPacket2 0xb, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x2e, extendPacket2 0x1f, extendPacket2 0x186⟩,
      ⟨extendPacket2 0xdd, extendPacket2 0x4e, extendPacket2 0x408c⟩,
      ⟨extendPacket2 0xaf, extendPacket2 0x4f, extendPacket2 0x186⟩], [
      ⟨0, 1, extendPacket2 0x601f⟩,
      ⟨0, 2, extendPacket2 0x54ca⟩,
      ⟨0, 3, extendPacket2 0x601f⟩,
      ⟨0, 4, extendPacket2 0x1f⟩,
      ⟨0, 6, extendPacket2 0x604a⟩,
      ⟨1, 2, extendPacket2 0x208b⟩,
      ⟨1, 6, extendPacket2 0x4a⟩,
      ⟨2, 3, extendPacket2 0x2094⟩,
      ⟨2, 4, extendPacket2 0x180⟩,
      ⟨2, 6, extendPacket2 0x2114⟩,
      ⟨3, 4, extendPacket2 0x1f⟩]⟩,
    ⟨4, [
      ⟨extendPacket2 0x1e, extendPacket2 0x7, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x14, extendPacket2 0xa, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x48, extendPacket2 0x14, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0xf7, extendPacket2 0x53, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0xe7, extendPacket2 0x5b, extendPacket2 0x4209⟩], [
      ⟨0, 2, extendPacket2 0x208b⟩,
      ⟨0, 3, extendPacket2 0x3480⟩,
      ⟨0, 4, extendPacket2 0x7e1f⟩,
      ⟨0, 6, extendPacket2 0x7e4a⟩,
      ⟨1, 2, extendPacket2 0x208b⟩,
      ⟨1, 3, extendPacket2 0x2b⟩,
      ⟨1, 4, extendPacket2 0xa0b⟩,
      ⟨1, 6, extendPacket2 0x4a⟩,
      ⟨2, 4, extendPacket2 0x2a80⟩,
      ⟨3, 4, extendPacket2 0xa0b⟩,
      ⟨3, 6, extendPacket2 0x2b⟩,
      ⟨4, 6, extendPacket2 0xa14⟩]⟩,
    ⟨4, [
      ⟨extendPacket2 0x4, extendPacket2 0x2, extendPacket2 0x1818⟩,
      ⟨extendPacket2 0xe, extendPacket2 0xf, extendPacket2 0x186⟩,
      ⟨extendPacket2 0xd7, extendPacket2 0x43, extendPacket2 0x1818⟩,
      ⟨extendPacket2 0xab, extendPacket2 0x4d, extendPacket2 0x186⟩], [
      ⟨0, 1, extendPacket2 0x1f⟩,
      ⟨0, 6, extendPacket2 0x1e4a⟩,
      ⟨1, 2, extendPacket2 0x180⟩,
      ⟨1, 3, extendPacket2 0x34⟩,
      ⟨1, 6, extendPacket2 0x4a⟩,
      ⟨2, 6, extendPacket2 0x180⟩,
      ⟨3, 6, extendPacket2 0x34⟩]⟩,
    ⟨4, [
      ⟨extendPacket2 0xa, extendPacket2 0xd, extendPacket2 0x10c2⟩,
      ⟨extendPacket2 0x4c, extendPacket2 0x16, extendPacket2 0x348⟩,
      ⟨extendPacket2 0x9f, extendPacket2 0x57, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x8f, extendPacket2 0x5f, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x34ca⟩,
      ⟨0, 2, extendPacket2 0x2114⟩,
      ⟨0, 3, extendPacket2 0x4a⟩,
      ⟨0, 4, extendPacket2 0x3ede⟩,
      ⟨0, 6, extendPacket2 0x1e4a⟩,
      ⟨1, 2, extendPacket2 0x2094⟩,
      ⟨1, 3, extendPacket2 0x2b⟩,
      ⟨1, 6, extendPacket2 0x4a⟩,
      ⟨2, 4, extendPacket2 0x208b⟩,
      ⟨2, 6, extendPacket2 0x180⟩,
      ⟨3, 6, extendPacket2 0x2b⟩,
      ⟨4, 6, extendPacket2 0xa14⟩]⟩,
    ⟨4, [
      ⟨extendPacket2 0x56, extendPacket2 0x13, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x9b, extendPacket2 0x55, extendPacket2 0x303⟩,
      ⟨extendPacket2 0xed, extendPacket2 0x56, extendPacket2 0x909⟩], [
      ⟨0, 1, extendPacket2 0x2a9f⟩,
      ⟨0, 2, extendPacket2 0x210b⟩,
      ⟨0, 6, extendPacket2 0x1f⟩,
      ⟨1, 2, extendPacket2 0x210b⟩,
      ⟨1, 4, extendPacket2 0xa14⟩,
      ⟨1, 6, extendPacket2 0x1f⟩,
      ⟨2, 4, extendPacket2 0xa0b⟩,
      ⟨4, 6, extendPacket2 0xa14⟩]⟩]⟩

private theorem packet2_ok : packet2.valid 4 5741 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5741 ledger1.rates packet2 = true)

private def block2 : Section.Block 4 5741 := ⟨ledger1, packet2, ⟨packet2_ok⟩⟩

private theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true

private def extendPacket3 := widen 8 0 0

private def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x3], 7, ![
    ⟨extendPacket3 0xd3, extendPacket3 0x43⟩,
    ⟨extendPacket3 0xf4, extendPacket3 0x4108⟩,
    ⟨extendPacket3 0x68, extendPacket3 0x6180⟩,
    ⟨extendPacket3 0xe0, extendPacket3 0x3964⟩,
    ⟨extendPacket3 0x20, extendPacket3 0xa00⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x1400⟩,
    ⟨extendPacket3 0xf0, extendPacket3 0x3970⟩], [
    ⟨16, [
      ⟨extendPacket3 0x68, extendPacket3 0x4, extendPacket3 0x6180⟩,
      ⟨extendPacket3 0x14, extendPacket3 0xa, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0xd4, extendPacket3 0x12, extendPacket3 0x4b00⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x3e, extendPacket3 0x2a8⟩], [
      ⟨1, 2, extendPacket3 0x4088⟩,
      ⟨1, 3, extendPacket3 0x6180⟩,
      ⟨1, 4, extendPacket3 0x4088⟩,
      ⟨1, 5, extendPacket3 0x19c⟩,
      ⟨2, 3, extendPacket3 0x6ba0⟩,
      ⟨2, 4, extendPacket3 0xb88⟩,
      ⟨2, 5, extendPacket3 0x19c⟩,
      ⟨3, 4, extendPacket3 0xa20⟩,
      ⟨3, 5, extendPacket3 0xa20⟩,
      ⟨4, 5, extendPacket3 0xa14⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x27, extendPacket3 0x3, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x4f, extendPacket3 0x7, extendPacket3 0x4b⟩], [
      ⟨0, 2, extendPacket3 0x3⟩,
      ⟨1, 2, extendPacket3 0x2108⟩,
      ⟨1, 3, extendPacket3 0x6180⟩,
      ⟨2, 3, extendPacket3 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7, extendPacket3 0x13, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x27, extendPacket3 0x4b⟩], [
      ⟨0, 2, extendPacket3 0x3⟩,
      ⟨0, 4, extendPacket3 0x3⟩,
      ⟨0, 5, extendPacket3 0x3⟩,
      ⟨1, 2, extendPacket3 0x2108⟩,
      ⟨1, 3, extendPacket3 0x6180⟩,
      ⟨1, 4, extendPacket3 0x19c⟩,
      ⟨1, 5, extendPacket3 0x19c⟩,
      ⟨2, 3, extendPacket3 0x4141⟩,
      ⟨3, 4, extendPacket3 0x1c9⟩,
      ⟨3, 5, extendPacket3 0x1c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x47, extendPacket3 0x33, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x37, extendPacket3 0x4b⟩], [
      ⟨0, 2, extendPacket3 0x3⟩,
      ⟨1, 2, extendPacket3 0x2108⟩,
      ⟨1, 3, extendPacket3 0x6180⟩,
      ⟨2, 3, extendPacket3 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4, extendPacket3 0x42, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x4c, extendPacket3 0x56, extendPacket3 0x78⟩], [
      ⟨1, 2, extendPacket3 0x2108⟩,
      ⟨1, 3, extendPacket3 0x6180⟩,
      ⟨1, 4, extendPacket3 0x19c⟩,
      ⟨2, 3, extendPacket3 0x4141⟩,
      ⟨2, 6, extendPacket3 0x34⟩,
      ⟨3, 4, extendPacket3 0x1c9⟩,
      ⟨4, 6, extendPacket3 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x24, extendPacket3 0x52, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x2c, extendPacket3 0x66, extendPacket3 0x78⟩], [
      ⟨1, 2, extendPacket3 0x2108⟩,
      ⟨1, 3, extendPacket3 0x6180⟩,
      ⟨1, 4, extendPacket3 0x19c⟩,
      ⟨1, 5, extendPacket3 0x19c⟩,
      ⟨2, 3, extendPacket3 0x4141⟩,
      ⟨2, 6, extendPacket3 0x34⟩,
      ⟨3, 4, extendPacket3 0x1c9⟩,
      ⟨3, 5, extendPacket3 0x1c9⟩,
      ⟨4, 6, extendPacket3 0x34⟩,
      ⟨5, 6, extendPacket3 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x17, extendPacket3 0x5b, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x6f, extendPacket3 0x4b⟩], [
      ⟨0, 2, extendPacket3 0x3⟩,
      ⟨0, 4, extendPacket3 0x3⟩,
      ⟨0, 5, extendPacket3 0x3⟩,
      ⟨1, 2, extendPacket3 0x2108⟩,
      ⟨1, 3, extendPacket3 0x6180⟩,
      ⟨1, 4, extendPacket3 0x19c⟩,
      ⟨1, 5, extendPacket3 0x19c⟩,
      ⟨2, 3, extendPacket3 0x4141⟩,
      ⟨3, 4, extendPacket3 0x1c9⟩,
      ⟨3, 5, extendPacket3 0x1c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x44, extendPacket3 0x62, extendPacket3 0x78⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x76, extendPacket3 0x78⟩], [
      ⟨1, 2, extendPacket3 0x2108⟩,
      ⟨1, 3, extendPacket3 0x6180⟩,
      ⟨1, 4, extendPacket3 0x19c⟩,
      ⟨2, 3, extendPacket3 0x4141⟩,
      ⟨2, 6, extendPacket3 0x34⟩,
      ⟨3, 4, extendPacket3 0x1c9⟩,
      ⟨4, 6, extendPacket3 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x7c, extendPacket3 0xe, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0xd7, extendPacket3 0x43, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0xdf, extendPacket3 0x77, extendPacket3 0x198⟩], [
      ⟨0, 2, extendPacket3 0x19c⟩,
      ⟨0, 3, extendPacket3 0x1e00⟩,
      ⟨1, 2, extendPacket3 0x2108⟩,
      ⟨1, 3, extendPacket3 0x6180⟩,
      ⟨1, 4, extendPacket3 0x19c⟩,
      ⟨1, 5, extendPacket3 0x19c⟩,
      ⟨2, 3, extendPacket3 0x5e88⟩,
      ⟨2, 4, extendPacket3 0x19c⟩,
      ⟨2, 5, extendPacket3 0x19c⟩,
      ⟨2, 6, extendPacket3 0x19c⟩,
      ⟨3, 4, extendPacket3 0x1a8⟩,
      ⟨3, 5, extendPacket3 0x1a8⟩,
      ⟨3, 6, extendPacket3 0x1e00⟩,
      ⟨4, 6, extendPacket3 0x34⟩,
      ⟨5, 6, extendPacket3 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xe7, extendPacket3 0x1b, extendPacket3 0x2d⟩,
      ⟨extendPacket3 0x8f, extendPacket3 0x1f, extendPacket3 0x2d⟩], [
      ⟨0, 2, extendPacket3 0x55⟩,
      ⟨1, 2, extendPacket3 0x2108⟩,
      ⟨1, 3, extendPacket3 0x6180⟩,
      ⟨2, 3, extendPacket3 0x4175⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x87, extendPacket3 0x2b, extendPacket3 0x2d⟩,
      ⟨extendPacket3 0xef, extendPacket3 0x2f, extendPacket3 0x2d⟩], [
      ⟨0, 2, extendPacket3 0x55⟩,
      ⟨1, 2, extendPacket3 0x2108⟩,
      ⟨1, 3, extendPacket3 0x6180⟩,
      ⟨2, 3, extendPacket3 0x4175⟩]⟩]⟩

private theorem packet3_ok : packet3.valid 4 5741 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5741 ledger0.rates packet3 = true)

private def block3 : Section.Block 4 5741 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩

private theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true

private def packets : List (Section.Scores.Priced 4 5741) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩]

private def signedGate := Section.Scores.guard packets

private theorem signedGate_ok : Pivot.Spaces.Safe 4 5741 signedGate :=
  Section.Scores.safe patterns4 packets

private def route := Pivot.Spaces.alternate blockGate signedGate

private theorem route_ok : Pivot.Spaces.Safe 4 5741 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

private def tickets : Array (Pivot.Ticket 4 5741) := #[]

private def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

private def guard := prices

private theorem guard_ok : Pivot.Spaces.Safe 4 5741 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(7, 0), (2, 0), (1, 0)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0], [(7, 6), (7, 5), (7, 4), (7, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[1], [(7, 6), (7, 5), (7, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 1, 2, 1, 0], [(5, 4), (4, 5), (5, 4), (3, 0), (0, 3), (3, 0)]⟩,
  ⟨[2, 1, 0, 3, 1, 2], [(7, 6), (7, 4), (7, 0), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (0, 3), (3, 0)]⟩,
  ⟨[1, 2, 1, 0, 3, 0, 1, 2], [(7, 5), (7, 0), (6, 4), (4, 6), (6, 4), (3, 0), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[2, 1, 3, 1, 2], [(7, 6), (7, 5), (7, 3), (6, 5), (5, 6), (6, 5), (0, 3)]⟩,
  ⟨[1, 2, 1, 3, 0, 1, 2], [(7, 4), (7, 3), (6, 5), (6, 4), (5, 6), (6, 5), (4, 5), (5, 4), (3, 0), (2, 1), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[1, 2, 1, 3, 1, 2], [(7, 4), (7, 3), (6, 5), (5, 6), (6, 5), (2, 1), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[2, 1, 3, 0, 1, 2], [(7, 6), (7, 5), (7, 3), (6, 5), (6, 4), (5, 6), (6, 5), (4, 5), (5, 4), (3, 0), (0, 3)]⟩,
  ⟨[1, 2, 1, 0, 3, 1, 2], [(7, 5), (7, 0), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (2, 1), (1, 2), (2, 1), (0, 3), (3, 0)]⟩,
  ⟨[0, 1, 0, 2, 1, 0], [(7, 6), (7, 5), (7, 4), (5, 4), (4, 5), (5, 4), (3, 0), (2, 1), (1, 2), (2, 1), (0, 3), (3, 0)]⟩,
  ⟨[2, 1, 0, 3, 0, 1, 2], [(7, 6), (7, 4), (7, 0), (6, 4), (4, 6), (6, 4), (3, 0)]⟩,
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 0), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[0, 1, 0, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 0), (5, 4), (4, 5), (5, 4), (3, 0), (2, 1), (1, 3), (1, 2), (2, 1), (0, 3), (3, 0)]⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 5741) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 5741 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun j => match j with
      | 8 => 131104
      | _ => 0

private def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr2 : ℕ → ℕ := fun _ => 0

private def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 196640
      | 8 => 196642
      | _ => 0

private def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr6 : ℕ → ℕ := fun _ => 0

private def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr16 : ℕ → ℕ := fun j => match j with
      | 102 => 96
      | 230 => 32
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
private def addr19 : ℕ → ℕ := fun _ => 0

private def scheme22 : Scheme 8 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr22 : ℕ → ℕ := fun j => match j with
      | 17 => 160
      | 24 => 161
      | 152 => 162
      | 153 => 163
      | _ => 0

private def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr23 : ℕ → ℕ := fun j => readGuide #[0x10023000000000001002700010025000100200001002c000000000001002b00000000000100240000000000000000000000000001002a00000000000100260001002900000000000000000001002d0000000000010028] (j % 22)

private def scheme25 : Scheme 8 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr25 : ℕ → ℕ := fun j => match j with
      | 48 => 224
      | 51 => 228
      | 56 => 238
      | 59 => 239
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

private def five63 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 9, 0, 1, 8, 8, 0, 8, 10, 12, 2, 4, 8, 0], ![false, true, true, true, true, false, false, false, false, true, true, true, true, false, false], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(3, 4)]⟩
private def entry63 : Sparse.Entry 12 := ⟨scheme63, [0], addr63⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 9, 0, 1, 8, 8, 0, 8, 10, 12, 2, 4, 8, 0], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(3, 4), (14, 4)]⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [0], addr54⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 9, 0, 1, 8, 8, 0, 8, 10, 12, 2, 4, 8, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(12, 4), (3, 4)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 9, 0, 1, 8, 8, 0, 8, 10, 12, 2, 4, 8, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(12, 4), (14, 4)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 3], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0], [], [], [0], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 0, 8, 10, 12, 2, 4, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 9, 1, 0, 9, 9, 0, 8, 10, 12, 3, 5, 9, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![7, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 9, 2, 3, 10, 10, 0, 8, 10, 12, 0, 6, 10, 2], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![10, 14], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![12, 12, 9, 12, 1, 8, 4, 12, 8, 10, 0, 2, 8, 4, 0], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 0, 8, 10, 12, 2, 4, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 9, 1, 0, 9, 9, 0, 8, 10, 12, 3, 5, 9, 1], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 9], ![[], [1], [1], [0], [0], [0, 1], [0, 1], [], [], [1], [1], [0], [0], [0, 1], [0, 1]], ⟨![0, 10, 3, 0, 1, 2, 2, 0, 8, 0, 6, 2, 4, 2, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 12], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 9, 4, 5, 12, 12, 0, 8, 10, 12, 6, 0, 12, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 9, 0, 0, 1, 1, 1, 0, 8, 3, 5, 2, 4, 1, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 9], ![[], [0], [0], [0], [0], [], [], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 10, 2, 0, 6, 8, 14, 2, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 10], ![[], [0], [0], [0], [0], [], [], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 12, 4, 6, 0, 14, 8, 4, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 9, 0, 9, 8, 8, 8, 0, 8, 3, 5, 11, 13, 8, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 8], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 9, 0, 9, 8, 8, 8, 8, 0, 11, 13, 3, 5, 0, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 9], ![[], [0], [0], [0], [0], [], [], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1]], ⟨![0, 9, 0, 9, 8, 8, 8, 3, 11, 0, 6, 8, 14, 11, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 10], ![[], [0], [0], [0], [0], [], [], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1]], ⟨![0, 9, 0, 9, 8, 8, 8, 5, 13, 6, 0, 14, 8, 13, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry22 : Sparse.Entry 8 := ⟨scheme22, [1, 0], addr22⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 9, 0, 1, 8, 8, 10, 2, 0, 6, 8, 14, 2, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 12, 4, 6, 0, 14, 8, 4, 12], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 0, 8, 10, 12, 2, 4, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 8], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 9, 0, 1, 8, 8, 8, 0, 2, 4, 10, 12, 0, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 12, 4, 6, 0, 14, 8, 4, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 9, 0, 1, 8, 8, 10, 2, 0, 6, 8, 14, 2, 10], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [1, 0], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 0, 8, 10, 12, 2, 4, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 10], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![9, 0, 0, 0, 8, 8, 1, 5, 4, 15, 0, 7, 8, 13, 12], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 9], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 10, 2, 0, 6, 8, 14, 2, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 8], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![9, 0, 0, 0, 8, 8, 1, 1, 0, 11, 4, 3, 12, 9, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 10], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 9, 0, 1, 8, 8, 12, 4, 6, 0, 14, 8, 4, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![9, 0, 0, 0, 8, 8, 1, 0, 1, 10, 5, 2, 13, 8, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![7, 10], ![[0, 1], [], [0, 1], [], [0, 1], [], [0, 1], [0], [1], [0], [1], [0], [1], [0], [1]], ⟨![12, 0, 5, 0, 13, 8, 4, 0, 4, 10, 0, 2, 8, 8, 12], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![8, 9], ![[0, 1], [], [0, 1], [], [0, 1], [], [0, 1], [1], [0], [1], [0], [1], [0], [1], [0]], ⟨![2, 0, 11, 0, 3, 8, 10, 10, 0, 0, 4, 8, 12, 2, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 9], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![9, 0, 0, 0, 8, 8, 1, 10, 11, 0, 15, 8, 7, 2, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![9, 10], ![[0, 1], [], [0, 1], [], [0, 1], [], [0, 1], [0], [1], [0], [1], [0], [1], [0], [1]], ⟨![6, 0, 15, 0, 7, 8, 14, 10, 4, 0, 0, 8, 8, 2, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [1], addr18⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 9], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 10, 2, 0, 6, 8, 14, 2, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 9, 1, 0, 9, 9, 12, 4, 6, 0, 15, 9, 5, 13], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 8], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 8, 0, 2, 4, 10, 12, 0, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 9, 1, 0, 9, 9, 0, 8, 10, 12, 3, 5, 9, 1], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 8], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 9, 1, 0, 9, 9, 8, 0, 2, 4, 11, 13, 1, 9], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 9, 0, 1, 8, 8, 12, 4, 6, 0, 14, 8, 4, 12], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![6, 9], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 9, 8, 9, 0, 0, 10, 2, 0, 6, 0, 6, 10, 2], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

private def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 9], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0, 2], [1, 2], [2], [0, 1, 2], [2], [0, 1, 2], [0, 2], [1, 2]], ⟨![9, 0, 0, 0, 8, 8, 1, 10, 11, 0, 15, 8, 7, 2, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 2, 10], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [1, 2], [0, 2], [0, 1, 2], [2], [0, 1, 2], [2], [1, 2], [0, 2]], ⟨![9, 0, 0, 0, 8, 8, 1, 5, 4, 15, 0, 7, 8, 13, 12], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 9, 10], ![[1, 2], [0], [0, 1, 2], [0], [0, 1, 2], [], [1, 2], [0, 1], [0, 2], [1], [2], [1], [2], [0, 1], [0, 2]], ⟨![6, 0, 15, 0, 7, 8, 14, 10, 4, 0, 0, 8, 8, 2, 12], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry6 : Sparse.Entry 4 := ⟨scheme6, [1], addr6⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 3, 9], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0, 2], [2], [2], [0, 2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 9, 0, 1, 8, 8, 10, 2, 0, 6, 8, 14, 2, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 3, 10], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 9, 0, 1, 8, 8, 12, 4, 6, 0, 14, 8, 4, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [], addr3⟩

private def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 9], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![9, 0, 0, 0, 8, 8, 1, 10, 11, 0, 15, 8, 7, 2, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 3, 10], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0, 2], [2], [0, 2], [2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![9, 0, 0, 0, 8, 8, 1, 5, 4, 15, 0, 7, 8, 13, 12], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![3, 9, 10], ![[1, 2], [], [1, 2], [0], [0, 1, 2], [0], [0, 1, 2], [1], [2], [1], [2], [0, 1], [0, 2], [0, 1], [0, 2]], ⟨![6, 0, 15, 0, 7, 8, 14, 10, 4, 0, 0, 8, 8, 2, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 9, 12], ![[0], [], [0], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2], [1], [0, 1], [1], [0, 1], [0, 2], [2], [0, 2], [2]], ⟨![9, 0, 0, 7, 15, 15, 6, 10, 11, 0, 15, 15, 0, 5, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry2 : Sparse.Entry 4 := ⟨scheme2, [], addr2⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 3, 9], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 2], [0, 2], [2], [2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 0, 9, 0, 1, 8, 8, 10, 2, 0, 6, 8, 14, 2, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 3, 10], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 2], [0, 2], [2], [2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 0, 9, 0, 1, 8, 8, 12, 4, 6, 0, 14, 8, 4, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [1], addr1⟩

private theorem ok63 :
    LocalDoubleCut.Five.test grid4.rotate 5741 five63 entry63 (pool.extend plan 63) guard 63 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    kernel_check_true

private theorem resolved63 : Star.Resolved 4 5741 (pool.extend plan 63) guard 63 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five63
    entry63 (pool.extend plan 63) guard 63 ok63

private theorem shared54 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 5741 five54 entry54 (pool.extend plan 54) guard 54 &&
    (LocalDoubleCut.Five.stackedTest grid4.rotate 5741 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 5741 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 5741 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 5741 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 5741 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 5741 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 5741 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 5741 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared25 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 5741 frames25 entry25
      (pool.extend plan 25) guard 25 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5741 frames23 entry23
      (pool.extend plan 23) guard 23 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 5741 frames22 entry22
      (pool.extend plan 22) guard 22)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5741 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5741 frames18 entry18
      (pool.extend plan 18) guard 18 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 5741 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 5741 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1

private theorem resolved25 : Star.Resolved 4 5741 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 5741 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).1

private theorem resolved23 : Star.Resolved 4 5741 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 5741 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).2

private theorem resolved22 : Star.Resolved 4 5741 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 5741 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1

private theorem resolved19 : Star.Resolved 4 5741 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 5741 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).1

private theorem resolved18 : Star.Resolved 4 5741 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 5741 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).2

private theorem resolved16 : Star.Resolved 4 5741 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared6 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 5741 frames6 entry6
      (pool.extend plan 6) guard 6 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 5741 frames3 entry3
      (pool.extend plan 3) guard 3) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5741 frames2 entry2
      (pool.extend plan 2) guard 2 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 5741 frames1 entry1
      (pool.extend plan 1) guard 1)) = true := by kernel_check_true

private theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 5741 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared6).1).1

private theorem resolved6 : Star.Resolved 4 5741 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 5741 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared6).1).2

private theorem resolved3 : Star.Resolved 4 5741 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 5741 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared6).2).1

private theorem resolved2 : Star.Resolved 4 5741 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 5741 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared6).2).2

private theorem resolved1 : Star.Resolved 4 5741 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [1], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1], addr6⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 0], addr19⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0], addr63⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(7, 6), (7, 5), (7, 4), (2, 1), (1, 2), (2, 1)]⟩
private theorem descent0_ok : descent0.valid 5741 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 0], [(5, 4), (4, 5), (5, 4), (3, 0), (0, 3), (3, 0)]⟩
private theorem descent1_ok : descent1.valid 5741 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 0, 1, 0, 2, 3, 0, 1, 3, 1, 2], [(7, 4), (7, 3), (7, 0), (6, 5), (5, 6), (6, 5), (2, 1), (1, 2), (1, 0), (2, 1), (0, 3)]⟩
private theorem descent2_ok : descent2.valid 5741 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 1, 0, 3, 1, 0, 2, 3, 0, 1, 0, 3, 0], [(7, 6), (7, 4), (7, 3), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (2, 3), (2, 0), (1, 3), (1, 0), (0, 3), (3, 0)]⟩
private theorem descent3_ok : descent3.valid 5741 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 5741 (pool.extend plan p) guard p) ∨ Star.Redirect 4 5741 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inr resolved2))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inr resolved6))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inl (Or.inr resolved22))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=56) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inl (Or.inr resolved63))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 5741) :=
  Star.checked_of_descent (Archive.dims4 5741 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_5741

namespace Levine.ChartWalshPrice.SignedPivot4_5745

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x100010000000000000000000100010001000100000000000000000001, 0x200000001c000000180000001400000014000000180000001c0000000c0000001800000014000000180000001400000014000000180000001400000018000000200000001c000000140000001800000018000000140000001c0000000c00000018000000140000001400000018000000180000001400000014000000180000001c000000180000001800000014000000140000001800000020000000140000001c00000018000000180000001400000014000000180000000c000000140000001c000000180000001400000018000000180000001400000020000000140000001c00000018000000140000001800000018000000140000000c00000014000000200000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000002000000018000000140000001400000014000000140000001800000010000000100000001800000014000000140000001400000014000000180000001000000020000000100000001400000014000000140000001400000018000000180000001800000018000000140000001400000014000000140000001000000010000000200000001800000018000000180000001800000018000000200000001800000018000000200000001800000018000000180000001800000018000000080000001c000000200000001800000014000000140000001800000018000000140000001c0000000c0000001800000014000000140000001800000018000000140000001c000000200000001400000018000000180000001400000018000000140000001c0000000c000000140000001800000018000000140000001800000014000000180000001c000000180000001400000014000000180000001c00000018000000200000001400000018000000140000001400000018000000140000000c000000180000001c000000140000001800000018000000140000001c00000018000000200000001400000014000000180000001800000014000000140000000c00000020000000180000001400000014000000140000001400000010000000180000001800000010000000140000001400000014000000140000001800000010000000200000002000000018000000180000001800000018000000180000001800000018000000180000001800000018000000180000001800000020000000080000002000000018000000180000001800000018000000180000001800000020000000200000001800000018000000180000001800000018000000180000000800000020000000200000001c0000001c0000001c0000001c000000200000002000000020000000200000001c0000001c0000001c0000001c0000002000000000⟩,
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x40000000380000003800000030000000300000003800000038000000180000003000000028000000380000003000000030000000380000002800000030000000400000003800000030000000380000003800000030000000380000001800000030000000280000003000000038000000380000003000000028000000300000003800000030000000380000003000000030000000380000004000000028000000380000003000000038000000300000003000000038000000180000002800000038000000300000003000000038000000380000003000000040000000280000003800000030000000300000003800000038000000300000001800000028000000400000002000000028000000280000002800000028000000200000002000000020000000200000002800000028000000280000002800000020000000200000004000000030000000300000003000000030000000300000003000000020000000200000003000000030000000300000003000000030000000300000002000000040000000200000003000000030000000300000003000000030000000300000003000000030000000300000003000000030000000300000002000000020000000400000003000000038000000380000003800000038000000400000003000000030000000400000003800000038000000380000003800000030000000100000003800000040000000380000003000000030000000380000003000000028000000380000001800000038000000300000003000000038000000300000002800000038000000400000003000000038000000380000003000000030000000280000003800000018000000300000003800000038000000300000003000000028000000300000003800000038000000300000003000000038000000380000003000000040000000280000003800000030000000300000003800000028000000180000003000000038000000300000003800000038000000300000003800000030000000400000002800000030000000380000003800000030000000280000001800000040000000300000003000000030000000300000003000000020000000300000003000000020000000300000003000000030000000300000003000000020000000400000004000000038000000380000003800000038000000300000003000000030000000300000003800000038000000380000003800000040000000100000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩,
  ⟨0x30001000200000001000300000000000300010000000200010003, 0x500000004c0000004a000000360000003e0000004a0000004c000000240000003c000000380000004a0000003e000000360000004a000000380000003c000000500000004c0000003a000000460000004e0000003a0000004c000000240000003c000000380000003a0000004e000000460000003a000000380000003c0000004c0000003c0000004e0000003a0000003a0000004600000050000000380000004c0000003c000000460000003a0000003a0000004e00000024000000380000004c0000003c0000003e0000004a0000004a0000003600000050000000380000004c0000003c000000360000004a0000004a0000003e00000024000000380000005c000000280000003800000034000000380000003800000028000000340000003400000028000000380000003800000034000000380000002800000034000000500000004800000040000000400000004400000040000000480000002800000028000000480000004000000044000000400000004000000048000000280000005c000000280000004400000040000000400000003c0000003c00000048000000480000003c0000003c000000400000004000000044000000280000003400000050000000480000004c0000004c00000048000000480000005c0000003c0000003c0000005c00000048000000480000004c0000004c00000048000000140000004c00000050000000460000003a0000003a0000004e0000003c000000380000004c000000240000004e0000003a0000003a000000460000003c000000380000004c00000050000000360000004a0000004a0000003e0000003c000000380000004c000000240000003e0000004a0000004a000000360000003c000000380000003c0000004c0000004a0000003e000000360000004a0000004c0000003c00000050000000380000004a000000360000003e0000004a00000038000000240000003c0000004c0000003a0000004e000000460000003a0000004c0000003c00000050000000380000003a000000460000004e0000003a00000038000000240000005c0000003c0000003c000000400000004000000044000000280000004800000048000000280000004400000040000000400000003c0000003c00000034000000500000005c000000480000004c000000480000004c000000480000003c0000003c000000480000004c000000480000004c000000480000005c00000014000000500000003c000000440000004800000040000000440000003c00000050000000500000003c000000440000004000000048000000440000003c00000020000000500000005c000000540000005800000050000000540000005c00000050000000500000005c000000540000005000000058000000540000005c00000000⟩,
  ⟨0x10000000100010000000100000000000100000001000100000001, 0x200000001c0000001c00000018000000180000001c0000001c0000001000000018000000140000001c00000018000000180000001c0000001400000018000000200000002000000018000000200000002000000018000000200000000c000000180000001800000018000000200000002000000018000000180000001800000020000000180000002000000018000000180000002000000020000000180000002000000018000000200000001800000018000000200000000c000000180000001c00000018000000180000001c0000001c0000001800000020000000140000001c00000018000000180000001c0000001c00000018000000100000001400000024000000100000001800000014000000140000001800000010000000140000001400000010000000180000001400000014000000180000001000000014000000200000001c000000180000001c0000001c000000180000001c00000010000000100000001c000000180000001c0000001c000000180000001c0000001000000024000000100000001c00000018000000180000001c000000180000001c0000001c000000180000001c00000018000000180000001c0000001000000014000000200000001c0000001c00000020000000200000001c000000240000001800000018000000240000001c00000020000000200000001c0000001c000000080000002000000020000000200000001800000018000000200000001800000018000000200000000c0000002000000018000000180000002000000018000000180000001c00000020000000180000001c0000001c0000001800000018000000140000001c00000010000000180000001c0000001c000000180000001800000014000000180000001c0000001c00000018000000180000001c0000001c0000001800000020000000140000001c00000018000000180000001c00000014000000100000001800000020000000180000002000000020000000180000002000000018000000200000001800000018000000200000002000000018000000180000000c00000024000000180000001c00000018000000180000001c000000100000001c0000001c000000100000001c00000018000000180000001c000000180000001400000020000000240000001c00000020000000200000001c0000001c00000018000000180000001c0000001c00000020000000200000001c000000240000000800000020000000180000001c0000001c0000001c0000001c000000180000002000000020000000180000001c0000001c0000001c0000001c000000180000000c00000020000000240000002000000024000000240000002000000024000000200000002000000024000000200000002400000024000000200000002400000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 5745 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 5745 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x91, fill 0x1441⟩,
  ⟨fill 0x62, fill 0x7862⟩,
  ⟨fill 0x54, fill 0x6c68⟩], [
  ⟨0, 1, fill 0x4fc⟩,
  ⟨0, 2, fill 0x10f6⟩,
  ⟨1, 2, fill 0x1441⟩]⟩

private theorem noGraph : casesByBlock.test 4 5745 0 blocks = true := by kernel_check_true

private def blockGate (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem blockGate_ok : Pivot.Spaces.Safe 4 5745 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

open LocalDoubleCut.Polar.Batch

private def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x40000000380000003800000030000000300000003800000038000000180000003000000028000000380000003000000030000000380000002800000030000000400000003800000030000000380000003800000030000000380000001800000030000000280000003000000038000000380000003000000028000000300000003800000030000000380000003000000030000000380000004000000028000000380000003000000038000000300000003000000038000000180000002800000038000000300000003000000038000000380000003000000040000000280000003800000030000000300000003800000038000000300000001800000028000000400000002000000028000000280000002800000028000000200000002000000020000000200000002800000028000000280000002800000020000000200000004000000030000000300000003000000030000000300000003000000020000000200000003000000030000000300000003000000030000000300000002000000040000000200000003000000030000000300000003000000030000000300000003000000030000000300000003000000030000000300000002000000020000000400000003000000038000000380000003800000038000000400000003000000030000000400000003800000038000000380000003800000030000000100000003800000040000000380000003000000030000000380000003000000028000000380000001800000038000000300000003000000038000000300000002800000038000000400000003000000038000000380000003000000030000000280000003800000018000000300000003800000038000000300000003000000028000000300000003800000038000000300000003000000038000000380000003000000040000000280000003800000030000000300000003800000028000000180000003000000038000000300000003800000038000000300000003800000030000000400000002800000030000000380000003800000030000000280000001800000040000000300000003000000030000000300000003000000020000000300000003000000020000000300000003000000030000000300000003000000020000000400000004000000038000000380000003800000038000000300000003000000030000000300000003800000038000000380000003800000040000000100000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

private def planes0 : List ℕ := [0x0, 0x0, 0x0, 0x67665b5aa5a7999b3c3c000000003c3ca5e599d966675a5b00003c3c3c3c0000, 0x7fbd7fbdfcfefcfe00007e7e3ffc7dbfbefebefeff3dff3d7dbe3ffd7e7f0000, 0x7eff7efffdfdfdfd7fff7fff7fff7dbebfbfbfbfff7eff7e7fff3ffc7e7e0000, 0x8000800002000200800080008000824040004000008000808000c0028180fffe]

private theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 5745) exterior0 = true :=
  by kernel_check_true

private theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

private def rate0_0 : Section.Common := Section.Common.byCols 4 8 ![0x20000000000000000000000000000000800000208000000000000a00000, 0x4004000000000000000000004000000000000008400000000000800040, 0x4000000800000000000000004000000040, 0x4000200000000000000000005000000000000000500000000000000000, 0x20004200000000000000000000000000000000008100000004000000000, 0x8100000000004200000, 0x1000000000000200100000000004000000, 0x5000000000000000000000001000800000000000000000004000000, 0x24000000001000000000000000001000000000200000000000004800000, 0x1000000000000000000004000000800000000400000000000800040, 0x1000000000000000000000000000000000000004000200040, 0x1200000000000000000004000000000000000400000000000200000, 0x20000200001000000000000005000000000000000000000004000000000, 0x1000000000000000000001001000000000000000000000000000000, 0x4004000001000000000000000001000000000200000000000000000000]

private theorem rate0_0_ok : Section.Common.valid 4 5745 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5745 exterior0 rate0_0 = true)

private def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x2000200000000000000800002aa8a00000000000200020200aa8aaaaaaa82, 0x40004000000000000000804000c8cc00000000004000400040c8ccccccc8c4, 0x624600000000000000000001624200006246, 0x40004000000000000000804000f0d000000000004000400040f0d07070d050, 0x5a52000000000000000000015a5a00005a52, 0x381400000000000000000000381808183814, 0x2000200000000000000800002929600000000000200020200929616169216, 0x1000100000001004000b10000000000000000000200aa00bf008300, 0x40004000010001000000010000000000000000000200020000010051aa0180, 0x2000201000100000000010000230400010001004000400001000033c823c4, 0x10001000001000002990400010001000000000040890499068144, 0x20002010001000000000100000b100001000100400040000100000a700850, 0x10001000001000002211800010001000000000040a110241a2050, 0x1000100000001004000010c000000000000000002008214021c0014, 0x40004000010001000000010000000000000000000200020000211060022814]

private theorem rate0_1_ok : Section.Common.valid 4 5745 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5745 exterior0 rate0_1 = true)

private def rates0 : Section.Rates := [rate0_0, rate0_1]

private theorem rates0_ok : rates0.all (Section.Common.valid 4 5745 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl

private def ledger0 : Section.Ledger 4 5745 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

private def extendPacket0 := widen 8 2 0

private def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x91007100320031, 0x98003800240032], 6, ![
    ⟨extendPacket0 0x6200ea00c10074, extendPacket0 0x786246e200516668⟩,
    ⟨extendPacket0 0xd400dc00880088, extendPacket0 0x2d6852e83e803e80⟩,
    ⟨extendPacket0 0x390019001200d3, extendPacket0 0x20c12ac166726623⟩,
    ⟨extendPacket0 0x2000e800400040, extendPacket0 0xa00208414041404⟩,
    ⟨extendPacket0 0x4000d800740070, extendPacket0 0x14042a9066681e10⟩,
    ⟨extendPacket0 0xd0008000800080, extendPacket0 0x5510410041004100⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1900360041002f, extendPacket0 0xc000300210007, extendPacket0 0xa41140a41410483⟩,
      ⟨extendPacket0 0x1b001b0089001b, extendPacket0 0x15000d002b000e, extendPacket0 0x8a20c2100550483⟩,
      ⟨extendPacket0 0x2000400e6002f, extendPacket0 0x19001200340007, extendPacket0 0x661818410a0000⟩,
      ⟨extendPacket0 0x8d002b002e002f, extendPacket0 0x1e0015003e0007, extendPacket0 0x2850033001e0000⟩], [
      ⟨0, 1, extendPacket0 0x1e0014de064f1094⟩,
      ⟨0, 2, extendPacket0 0xca0c7202f80003⟩,
      ⟨0, 3, extendPacket0 0x4b042804c51690⟩,
      ⟨0, 4, extendPacket0 0x41c009f00720000⟩,
      ⟨0, 5, extendPacket0 0x410a0000⟩,
      ⟨1, 2, extendPacket0 0x4b70870062e0000⟩,
      ⟨1, 3, extendPacket0 0xa20000000000299⟩,
      ⟨1, 4, extendPacket0 0x101610bd062e0000⟩,
      ⟨2, 3, extendPacket0 0xca0811048e0003⟩,
      ⟨2, 4, extendPacket0 0x457081102c10000⟩,
      ⟨2, 5, extendPacket0 0x41200000⟩,
      ⟨3, 4, extendPacket0 0xa0a0000048e0000⟩,
      ⟨4, 5, extendPacket0 0x41200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf6002d00a70004, extendPacket0 0x13000e00150011, extendPacket0 0x410a5005004b0078⟩,
      ⟨extendPacket0 0xd0001d0026008c, extendPacket0 0x200016001c0013, extendPacket0 0x55004209001e0078⟩,
      ⟨extendPacket0 0x4003000010004, extendPacket0 0x22001800290011, extendPacket0 0x18180a1400550000⟩,
      ⟨extendPacket0 0x8b000600a70004, extendPacket0 0x25001b00150011, extendPacket0 0xc12181800000000⟩], [
      ⟨0, 1, extendPacket0 0x5f0a125806040a68⟩,
      ⟨0, 2, extendPacket0 0xa0a22f002b30000⟩,
      ⟨0, 3, extendPacket0 0x618004c50000⟩,
      ⟨0, 4, extendPacket0 0x4012495000392a80⟩,
      ⟨0, 5, extendPacket0 0x40120000004b0000⟩,
      ⟨1, 2, extendPacket0 0x504187806040000⟩,
      ⟨1, 3, extendPacket0 0x9f00000000⟩,
      ⟨1, 4, extendPacket0 0x118109706042210⟩,
      ⟨1, 5, extendPacket0 0x118000006040000⟩,
      ⟨2, 3, extendPacket0 0x9f048e0000⟩,
      ⟨2, 4, extendPacket0 0x4b02c10000⟩,
      ⟨2, 5, extendPacket0 0x118000002990000⟩,
      ⟨3, 4, extendPacket0 0x284048e0000⟩,
      ⟨3, 5, extendPacket0 0x48e0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6000f10081002b, extendPacket0 0x18000c00090016, extendPacket0 0x1e000a4100550483⟩,
      ⟨extendPacket0 0x4600d80009001f, extendPacket0 0x2b0010000b001f, extendPacket0 0xa0a2a8000550483⟩,
      ⟨extendPacket0 0x1d001f0081002b, extendPacket0 0x2e001f00090016, extendPacket0 0x1089048300000000⟩,
      ⟨extendPacket0 0x1f00820081002b, extendPacket0 0x37002900090016, extendPacket0 0x483244200000000⟩], [
      ⟨0, 1, extendPacket0 0x11804d6004b1094⟩,
      ⟨0, 2, extendPacket0 0x10972e3700000003⟩,
      ⟨0, 3, extendPacket0 0xa0a025000001690⟩,
      ⟨0, 4, extendPacket0 0x140a0e4300000000⟩,
      ⟨0, 5, extendPacket0 0x1124040200000000⟩,
      ⟨1, 2, extendPacket0 0x41c006114190000⟩,
      ⟨1, 3, extendPacket0 0xe16000006040299⟩,
      ⟨1, 5, extendPacket0 0x1420000000000000⟩,
      ⟨2, 3, extendPacket0 0x8128d016800003⟩,
      ⟨2, 4, extendPacket0 0x81284f00000000⟩,
      ⟨2, 5, extendPacket0 0x205e00000000⟩,
      ⟨3, 4, extendPacket0 0xa0a000000000000⟩,
      ⟨3, 5, extendPacket0 0xa0a000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x390019001b0084, extendPacket0 0x40004000f0031, extendPacket0 0x20c120c104830078⟩,
      ⟨extendPacket0 0x8f002f002f000c, extendPacket0 0x7000700170033, extendPacket0 0x483048304830078⟩,
      ⟨extendPacket0 0x220002001b0084, extendPacket0 0x110009000f0031, extendPacket0 0x2442244200000000⟩], [
      ⟨0, 1, extendPacket0 0x101604d600000a68⟩,
      ⟨0, 2, extendPacket0 0x20eb04b700000000⟩,
      ⟨0, 3, extendPacket0 0x24c300130000⟩,
      ⟨0, 4, extendPacket0 0x206a000000132a80⟩,
      ⟨1, 2, extendPacket0 0x4b7006114200000⟩,
      ⟨1, 3, extendPacket0 0x28a0000⟩,
      ⟨1, 4, extendPacket0 0x1420000004a42210⟩,
      ⟨2, 3, extendPacket0 0x208a16930000⟩,
      ⟨2, 4, extendPacket0 0x130000⟩]⟩]⟩

private theorem packet0_ok : packet0.valid 4 5745 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5745 ledger0.rates packet0 = true)

private def block0 : Section.Block 4 5745 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

private theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

private def extendPacket1 := widen 8 1 0

private def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x910031, 0x880028], 6, ![
    ⟨extendPacket1 0x620042, extendPacket1 0x78627262⟩,
    ⟨extendPacket1 0xfc00fc, extendPacket1 0x58e858e8⟩,
    ⟨extendPacket1 0x110091, extendPacket1 0x55411441⟩,
    ⟨extendPacket1 0x200040, extendPacket1 0xa001404⟩,
    ⟨extendPacket1 0x4000f8, extendPacket1 0x14042090⟩,
    ⟨extendPacket1 0xf80080, extendPacket1 0x20904100⟩], [
    ⟨16, [
      ⟨extendPacket1 0x110004, extendPacket1 0x40012, extendPacket1 0x14410078⟩,
      ⟨extendPacket1 0x60002b, extendPacket1 0x180015, extendPacket1 0x1e000033⟩,
      ⟨extendPacket1 0x20006, extendPacket1 0x19001b, extendPacket1 0x2244001e⟩,
      ⟨extendPacket1 0x8d0029, extendPacket1 0x1e001c, extendPacket1 0x2d0055⟩,
      ⟨extendPacket1 0x40004, extendPacket1 0x220012, extendPacket1 0x28280000⟩], [
      ⟨0, 1, extendPacket1 0x2a80002a⟩,
      ⟨0, 2, extendPacket1 0x1044100f⟩,
      ⟨0, 3, extendPacket1 0x3a5c106e⟩,
      ⟨0, 4, extendPacket1 0x3a5c0000⟩,
      ⟨0, 5, extendPacket1 0x2a800000⟩,
      ⟨1, 2, extendPacket1 0x42f0464⟩,
      ⟨1, 3, extendPacket1 0x2a042f⟩,
      ⟨1, 4, extendPacket1 0x42f0000⟩,
      ⟨1, 5, extendPacket1 0x2a0000⟩,
      ⟨2, 3, extendPacket1 0x405100f⟩,
      ⟨2, 4, extendPacket1 0x4050000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x51002d, extendPacket1 0x14000e, extendPacket1 0x41415005⟩,
      ⟨extendPacket1 0x130011, extendPacket1 0x1d0024, extendPacket1 0x11225500⟩,
      ⟨extendPacket1 0x8b0082, extendPacket1 0x250029, extendPacket1 0x330606⟩,
      ⟨extendPacket1 0x240013, extendPacket1 0x2a002d, extendPacket1 0x50500303⟩], [
      ⟨0, 1, extendPacket1 0x70c55105⟩,
      ⟨0, 2, extendPacket1 0x55610607⟩,
      ⟨0, 3, extendPacket1 0x400b1044⟩,
      ⟨0, 4, extendPacket1 0x542b0000⟩,
      ⟨0, 5, extendPacket1 0x50b65105⟩,
      ⟨1, 2, extendPacket1 0xb20405⟩,
      ⟨1, 3, extendPacket1 0xb20405⟩,
      ⟨1, 5, extendPacket1 0x20120000⟩,
      ⟨2, 3, extendPacket1 0x14a044e⟩,
      ⟨2, 4, extendPacket1 0x4b0000⟩,
      ⟨2, 5, extendPacket1 0xd30405⟩,
      ⟨3, 5, extendPacket1 0x98450f⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x9e0091, extendPacket1 0x30004, extendPacket1 0x208a1441⟩,
      ⟨extendPacket1 0x8f002f, extendPacket1 0x70007, extendPacket1 0x4c83003⟩,
      ⟨extendPacket1 0x220002, extendPacket1 0x110009, extendPacket1 0x24422442⟩], [
      ⟨0, 1, extendPacket1 0x20123056⟩,
      ⟨0, 2, extendPacket1 0x14203037⟩,
      ⟨0, 3, extendPacket1 0x3453⟩,
      ⟨0, 4, extendPacket1 0x34530000⟩,
      ⟨1, 2, extendPacket1 0x4fc0061⟩,
      ⟨2, 3, extendPacket1 0x140a⟩,
      ⟨2, 4, extendPacket1 0x140a0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x260046, extendPacket1 0x330013, extendPacket1 0x14140a0a⟩,
      ⟨extendPacket1 0x60051, extendPacket1 0x3b002c, extendPacket1 0x6064141⟩,
      ⟨extendPacket1 0x170078, extendPacket1 0x3f0030, extendPacket1 0x3036180⟩,
      ⟨extendPacket1 0xe90084, extendPacket1 0x240032, extendPacket1 0x11113048⟩,
      ⟨extendPacket1 0x260086, extendPacket1 0x33003b, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x26006b, extendPacket1 0x33001d, extendPacket1 0x285⟩], [
      ⟨0, 1, extendPacket1 0x30852288⟩,
      ⟨0, 2, extendPacket1 0x1f2b120d⟩,
      ⟨0, 3, extendPacket1 0x202⟩,
      ⟨0, 4, extendPacket1 0x14200000⟩,
      ⟨0, 5, extendPacket1 0x98002a⟩,
      ⟨1, 2, extendPacket1 0x1b304d6⟩,
      ⟨1, 3, extendPacket1 0xc95⟩,
      ⟨1, 4, extendPacket1 0xb20000⟩,
      ⟨1, 5, extendPacket1 0x201208ba⟩,
      ⟨2, 3, extendPacket1 0xb0b1044⟩,
      ⟨2, 4, extendPacket1 0x101004b⟩,
      ⟨2, 5, extendPacket1 0x98450f⟩,
      ⟨3, 4, extendPacket1 0x4050000⟩,
      ⟨3, 5, extendPacket1 0x450f⟩,
      ⟨4, 5, extendPacket1 0x98410a⟩]⟩]⟩

private theorem packet1_ok : packet1.valid 4 5745 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5745 ledger0.rates packet1 = true)

private def block1 : Section.Block 4 5745 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

private theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

private def extendPacket2 := widen 8 1 0

private def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x90003], 7, ![
    ⟨extendPacket2 0x6200f3, extendPacket2 0x78626c23⟩,
    ⟨extendPacket2 0x540054, extendPacket2 0x6c686c68⟩,
    ⟨extendPacket2 0x3900a8, extendPacket2 0x20c13480⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x14041404⟩,
    ⟨extendPacket2 0x200020, extendPacket2 0xa000a00⟩,
    ⟨extendPacket2 0x500050, extendPacket2 0x14101410⟩,
    ⟨extendPacket2 0x800080, extendPacket2 0x41004100⟩], [
    ⟨16, [
      ⟨extendPacket2 0x360070, extendPacket2 0x30030, extendPacket2 0x140a1e00⟩,
      ⟨extendPacket2 0x1400d8, extendPacket2 0xa0034, extendPacket2 0x18602a80⟩,
      ⟨extendPacket2 0x600007, extendPacket2 0x180053, extendPacket2 0x1e000303⟩,
      ⟨extendPacket2 0xd0008, extendPacket2 0x1e0054, extendPacket2 0x12210780⟩,
      ⟨extendPacket2 0x40013, extendPacket2 0x220059, extendPacket2 0x783003⟩,
      ⟨extendPacket2 0xb0070, extendPacket2 0x250030, extendPacket2 0x330000⟩], [
      ⟨0, 1, extendPacket2 0x146b4b03⟩,
      ⟨0, 2, extendPacket2 0x1a576f14⟩,
      ⟨0, 3, extendPacket2 0x14203483⟩,
      ⟨0, 4, extendPacket2 0x610a20⟩,
      ⟨0, 5, extendPacket2 0x4360000⟩,
      ⟨0, 6, extendPacket2 0x6534⟩,
      ⟨1, 2, extendPacket2 0x4570000⟩,
      ⟨1, 3, extendPacket2 0x14200000⟩,
      ⟨1, 4, extendPacket2 0xe160a20⟩,
      ⟨1, 5, extendPacket2 0x103c0000⟩,
      ⟨1, 6, extendPacket2 0x4120⟩,
      ⟨2, 3, extendPacket2 0x4b1409⟩,
      ⟨2, 4, extendPacket2 0xa410000⟩,
      ⟨2, 5, extendPacket2 0x4573480⟩,
      ⟨2, 6, extendPacket2 0x519d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2d00a7, extendPacket2 0xe0003, extendPacket2 0x2d004b⟩,
      ⟨extendPacket2 0x1600a8, extendPacket2 0x130004, extendPacket2 0xa0a3480⟩,
      ⟨extendPacket2 0x19000f, extendPacket2 0x140007, extendPacket2 0xa410483⟩,
      ⟨extendPacket2 0x20014, extendPacket2 0x19000a, extendPacket2 0x663048⟩], [
      ⟨0, 1, extendPacket2 0x146b245c⟩,
      ⟨0, 2, extendPacket2 0x3483⟩,
      ⟨0, 3, extendPacket2 0x4363480⟩,
      ⟨0, 4, extendPacket2 0xa410000⟩,
      ⟨1, 2, extendPacket2 0x47d1094⟩,
      ⟨1, 3, extendPacket2 0x103c0048⟩,
      ⟨1, 4, extendPacket2 0xe3c0000⟩,
      ⟨2, 3, extendPacket2 0x4571409⟩,
      ⟨2, 4, extendPacket2 0xa410000⟩,
      ⟨3, 4, extendPacket2 0x41c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x260060, extendPacket2 0x2b0018, extendPacket2 0x1e1e00⟩,
      ⟨extendPacket2 0x2400c8, extendPacket2 0x32001c, extendPacket2 0x782a80⟩,
      ⟨extendPacket2 0x2b0024, extendPacket2 0x350032, extendPacket2 0x333030⟩,
      ⟨extendPacket2 0x9002b, extendPacket2 0x3c0035, extendPacket2 0x5504b0⟩], [
      ⟨0, 1, extendPacket2 0x146b20a0⟩,
      ⟨0, 2, extendPacket2 0x4b3480⟩,
      ⟨0, 3, extendPacket2 0x4360000⟩,
      ⟨0, 4, extendPacket2 0x2a0000⟩,
      ⟨0, 5, extendPacket2 0x3034⟩,
      ⟨1, 2, extendPacket2 0x4361420⟩,
      ⟨1, 3, extendPacket2 0x103c0000⟩,
      ⟨1, 4, extendPacket2 0x2a0000⟩,
      ⟨1, 5, extendPacket2 0x4b4⟩,
      ⟨2, 3, extendPacket2 0x4573480⟩,
      ⟨2, 4, extendPacket2 0xa09⟩,
      ⟨2, 5, extendPacket2 0x1094⟩,
      ⟨3, 4, extendPacket2 0x41c0000⟩,
      ⟨4, 5, extendPacket2 0x41c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x560087, extendPacket2 0x1b0013, extendPacket2 0xa0a004b⟩,
      ⟨extendPacket2 0x700004, extendPacket2 0x300022, extendPacket2 0x1e000078⟩,
      ⟨extendPacket2 0x1d000b, extendPacket2 0x360025, extendPacket2 0x10890033⟩,
      ⟨extendPacket2 0x8f0087, extendPacket2 0x470013, extendPacket2 0x4830000⟩], [
      ⟨0, 1, extendPacket2 0x41c04ff⟩,
      ⟨0, 2, extendPacket2 0x10971423⟩,
      ⟨0, 3, extendPacket2 0x2a0000⟩,
      ⟨0, 4, extendPacket2 0xa0a0003⟩,
      ⟨0, 5, extendPacket2 0x3037⟩,
      ⟨0, 6, extendPacket2 0x2a0000⟩,
      ⟨1, 2, extendPacket2 0x41c0000⟩,
      ⟨1, 3, extendPacket2 0x2a0000⟩,
      ⟨1, 4, extendPacket2 0xe160048⟩,
      ⟨1, 5, extendPacket2 0x140a04fc⟩,
      ⟨1, 6, extendPacket2 0x4360000⟩,
      ⟨2, 4, extendPacket2 0x810000⟩,
      ⟨2, 5, extendPacket2 0x812414⟩,
      ⟨2, 6, extendPacket2 0x810000⟩,
      ⟨3, 4, extendPacket2 0xa0a0000⟩,
      ⟨4, 5, extendPacket2 0xa0a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x460088, extendPacket2 0x330014, extendPacket2 0xa0a3480⟩,
      ⟨extendPacket2 0x6001f, extendPacket2 0x3b002f, extendPacket2 0x1e000483⟩,
      ⟨extendPacket2 0x820083, extendPacket2 0x590031, extendPacket2 0x6063003⟩,
      ⟨extendPacket2 0x8d0088, extendPacket2 0x5e0014, extendPacket2 0x120c0000⟩], [
      ⟨0, 1, extendPacket2 0xa0a0003⟩,
      ⟨0, 2, extendPacket2 0x1a1c20a3⟩,
      ⟨0, 3, extendPacket2 0x4363483⟩,
      ⟨0, 4, extendPacket2 0xa200003⟩,
      ⟨0, 5, extendPacket2 0x140a0000⟩,
      ⟨0, 6, extendPacket2 0x10160000⟩,
      ⟨1, 2, extendPacket2 0x41c04b4⟩,
      ⟨1, 3, extendPacket2 0x103c0000⟩,
      ⟨1, 4, extendPacket2 0xa200000⟩,
      ⟨1, 5, extendPacket2 0x140a0000⟩,
      ⟨1, 6, extendPacket2 0x41c0000⟩,
      ⟨2, 3, extendPacket2 0x41c2089⟩,
      ⟨2, 4, extendPacket2 0xa0a049d⟩,
      ⟨2, 5, extendPacket2 0x3480⟩,
      ⟨3, 4, extendPacket2 0xa0a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xc0008c, extendPacket2 0x480036, extendPacket2 0x550004c8⟩,
      ⟨extendPacket2 0xf60027, extendPacket2 0x4b0043, extendPacket2 0x410a004b⟩,
      ⟨extendPacket2 0x84008f, extendPacket2 0x620047, extendPacket2 0x18180483⟩,
      ⟨extendPacket2 0x8b008c, extendPacket2 0x650036, extendPacket2 0xc120000⟩], [
      ⟨0, 1, extendPacket2 0xa0a0048⟩,
      ⟨0, 2, extendPacket2 0xa0a1097⟩,
      ⟨0, 3, extendPacket2 0x140a0000⟩,
      ⟨0, 5, extendPacket2 0x10163480⟩,
      ⟨0, 6, extendPacket2 0x41200000⟩,
      ⟨1, 2, extendPacket2 0x48⟩,
      ⟨1, 3, extendPacket2 0x140a0000⟩,
      ⟨1, 4, extendPacket2 0x48⟩,
      ⟨1, 5, extendPacket2 0x41c0048⟩,
      ⟨1, 6, extendPacket2 0x41200048⟩,
      ⟨2, 4, extendPacket2 0x49d⟩,
      ⟨2, 5, extendPacket2 0x41c2089⟩,
      ⟨2, 6, extendPacket2 0x49d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x39001b, extendPacket2 0x4000d, extendPacket2 0x20c10483⟩,
      ⟨extendPacket2 0xf002f, extendPacket2 0x70017, extendPacket2 0x4830483⟩,
      ⟨extendPacket2 0x22001b, extendPacket2 0x9000d, extendPacket2 0x24420000⟩], [
      ⟨0, 1, extendPacket2 0x10160003⟩,
      ⟨0, 2, extendPacket2 0x20eb1420⟩,
      ⟨0, 3, extendPacket2 0x206a3483⟩,
      ⟨0, 4, extendPacket2 0x3⟩,
      ⟨1, 2, extendPacket2 0x4b704b4⟩,
      ⟨1, 3, extendPacket2 0x14200000⟩,
      ⟨2, 3, extendPacket2 0x2089⟩,
      ⟨2, 4, extendPacket2 0x49d⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x290023, extendPacket2 0x2c0061, extendPacket2 0x20c10033⟩,
      ⟨extendPacket2 0x1f008b, extendPacket2 0x2f0065, extendPacket2 0x4830033⟩,
      ⟨extendPacket2 0x120023, extendPacket2 0x310061, extendPacket2 0x24420000⟩], [
      ⟨0, 1, extendPacket2 0x10160000⟩,
      ⟨0, 2, extendPacket2 0x20eb1423⟩,
      ⟨0, 3, extendPacket2 0x206a0000⟩,
      ⟨0, 4, extendPacket2 0x206a0000⟩,
      ⟨0, 5, extendPacket2 0x3480⟩,
      ⟨1, 2, extendPacket2 0x4b70000⟩,
      ⟨1, 3, extendPacket2 0x14200000⟩,
      ⟨1, 4, extendPacket2 0x4360000⟩,
      ⟨2, 5, extendPacket2 0x2414⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b0084, extendPacket2 0xd0062, extendPacket2 0x4830078⟩,
      ⟨extendPacket2 0x2f002c, extendPacket2 0x170066, extendPacket2 0x4830078⟩], [
      ⟨0, 1, extendPacket2 0x10160000⟩,
      ⟨0, 2, extendPacket2 0x1420⟩,
      ⟨0, 3, extendPacket2 0x2a0000⟩,
      ⟨0, 4, extendPacket2 0x2a0000⟩,
      ⟨0, 5, extendPacket2 0x3480⟩,
      ⟨1, 2, extendPacket2 0x810048⟩,
      ⟨1, 3, extendPacket2 0x14200000⟩,
      ⟨1, 4, extendPacket2 0x4360000⟩,
      ⟨2, 3, extendPacket2 0x810000⟩,
      ⟨2, 4, extendPacket2 0x810000⟩,
      ⟨2, 5, extendPacket2 0x2414⟩]⟩]⟩

private theorem packet2_ok : packet2.valid 4 5745 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5745 ledger0.rates packet2 = true)

private def block2 : Section.Block 4 5745 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩

private theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true

private def extendPacket3 := widen 8 0 0

private def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x16], 7, ![
    ⟨extendPacket3 0xc1, extendPacket3 0x51⟩,
    ⟨extendPacket3 0x32, extendPacket3 0x6c72⟩,
    ⟨extendPacket3 0xa8, extendPacket3 0x3480⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x1404⟩,
    ⟨extendPacket3 0x20, extendPacket3 0xa00⟩,
    ⟨extendPacket3 0x54, extendPacket3 0x6c68⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x4100⟩], [
    ⟨16, [
      ⟨extendPacket3 0xa8, extendPacket3 0x4, extendPacket3 0x3480⟩,
      ⟨extendPacket3 0x60, extendPacket3 0x18, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x28, extendPacket3 0x3048⟩,
      ⟨extendPacket3 0x46, extendPacket3 0x32, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x35, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x3a, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x59, extendPacket3 0x55⟩], [
      ⟨0, 1, extendPacket3 0x4fc⟩,
      ⟨0, 2, extendPacket3 0x1097⟩,
      ⟨0, 3, extendPacket3 0x49d⟩,
      ⟨0, 4, extendPacket3 0x58⟩,
      ⟨0, 5, extendPacket3 0x39⟩,
      ⟨0, 6, extendPacket3 0x4b⟩,
      ⟨1, 2, extendPacket3 0x301d⟩,
      ⟨1, 3, extendPacket3 0x3037⟩,
      ⟨1, 4, extendPacket3 0xa19⟩,
      ⟨1, 5, extendPacket3 0x20c1⟩,
      ⟨1, 6, extendPacket3 0x49d⟩,
      ⟨2, 4, extendPacket3 0x48e⟩,
      ⟨2, 5, extendPacket3 0x48e⟩,
      ⟨3, 4, extendPacket3 0xa0a⟩,
      ⟨3, 5, extendPacket3 0x4a4⟩,
      ⟨3, 6, extendPacket3 0x48e⟩,
      ⟨4, 5, extendPacket3 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xe1, extendPacket3 0x11, extendPacket3 0xa41⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x12, extendPacket3 0x2442⟩,
      ⟨extendPacket3 0x88, extendPacket3 0x14, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x37, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x4b⟩,
      ⟨0, 2, extendPacket3 0x49d⟩,
      ⟨0, 4, extendPacket3 0xa0a⟩,
      ⟨0, 5, extendPacket3 0x13⟩,
      ⟨1, 2, extendPacket3 0x20b3⟩,
      ⟨1, 5, extendPacket3 0x13⟩,
      ⟨2, 4, extendPacket3 0xa0a⟩,
      ⟨2, 5, extendPacket3 0x4a4⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x41, extendPacket3 0x41, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x28, extendPacket3 0x44, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x46, extendPacket3 0x10c2⟩,
      ⟨extendPacket3 0x8f, extendPacket3 0x67, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x4b⟩,
      ⟨0, 2, extendPacket3 0x4c5⟩,
      ⟨0, 5, extendPacket3 0x13⟩,
      ⟨0, 6, extendPacket3 0x410a⟩,
      ⟨1, 2, extendPacket3 0x1420⟩,
      ⟨1, 5, extendPacket3 0x13⟩,
      ⟨2, 5, extendPacket3 0x4a4⟩,
      ⟨2, 6, extendPacket3 0x410a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x13, extendPacket3 0x5b, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x89, extendPacket3 0x5d, extendPacket3 0xa14⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x61, extendPacket3 0x909⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x6e, extendPacket3 0x1e⟩], [
      ⟨0, 1, extendPacket3 0x4b7⟩,
      ⟨0, 3, extendPacket3 0x49d⟩,
      ⟨0, 4, extendPacket3 0x13⟩,
      ⟨0, 5, extendPacket3 0x39⟩,
      ⟨1, 2, extendPacket3 0x2a⟩,
      ⟨1, 3, extendPacket3 0x4f9d⟩,
      ⟨1, 4, extendPacket3 0x4f8e⟩,
      ⟨1, 5, extendPacket3 0x4f8e⟩,
      ⟨1, 6, extendPacket3 0x4120⟩,
      ⟨2, 4, extendPacket3 0xa0a⟩,
      ⟨2, 5, extendPacket3 0x2a⟩,
      ⟨3, 4, extendPacket3 0x48e⟩,
      ⟨3, 5, extendPacket3 0x48e⟩,
      ⟨3, 6, extendPacket3 0x410a⟩,
      ⟨4, 6, extendPacket3 0x410a⟩,
      ⟨5, 6, extendPacket3 0x4120⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x54, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x27, extendPacket3 0x63, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x73, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x7c, extendPacket3 0x4c8⟩], [
      ⟨0, 1, extendPacket3 0x4b00⟩,
      ⟨0, 2, extendPacket3 0x58⟩,
      ⟨0, 3, extendPacket3 0x58⟩,
      ⟨0, 4, extendPacket3 0xa41⟩,
      ⟨0, 5, extendPacket3 0x58⟩,
      ⟨0, 6, extendPacket3 0x410a⟩,
      ⟨1, 2, extendPacket3 0x5f19⟩,
      ⟨1, 3, extendPacket3 0x34b9⟩,
      ⟨1, 4, extendPacket3 0xa0a⟩,
      ⟨1, 5, extendPacket3 0x4b58⟩,
      ⟨1, 6, extendPacket3 0x4120⟩,
      ⟨2, 3, extendPacket3 0x208a⟩,
      ⟨2, 4, extendPacket3 0xa0a⟩,
      ⟨2, 5, extendPacket3 0x48e⟩,
      ⟨2, 6, extendPacket3 0x410a⟩,
      ⟨3, 5, extendPacket3 0x2a⟩,
      ⟨4, 5, extendPacket3 0xa0a⟩,
      ⟨5, 6, extendPacket3 0x4120⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x9, extendPacket3 0x1d, extendPacket3 0x55⟩,
      ⟨extendPacket3 0xa7, extendPacket3 0x23, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x8e, extendPacket3 0x2e, extendPacket3 0x1e⟩], [
      ⟨0, 1, extendPacket3 0x4b7⟩,
      ⟨0, 2, extendPacket3 0x4b⟩,
      ⟨0, 3, extendPacket3 0x4c5⟩,
      ⟨0, 4, extendPacket3 0x4b⟩,
      ⟨0, 5, extendPacket3 0x39⟩,
      ⟨1, 2, extendPacket3 0x2a⟩,
      ⟨1, 3, extendPacket3 0x48e⟩,
      ⟨1, 4, extendPacket3 0x49d⟩,
      ⟨1, 5, extendPacket3 0x4c5⟩,
      ⟨2, 5, extendPacket3 0x2a⟩,
      ⟨3, 4, extendPacket3 0x48e⟩,
      ⟨3, 5, extendPacket3 0x48e⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x26, extendPacket3 0x2a, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x87, extendPacket3 0x33, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x49, extendPacket3 0x55⟩], [
      ⟨0, 1, extendPacket3 0x4b7⟩,
      ⟨0, 3, extendPacket3 0x4c5⟩,
      ⟨0, 4, extendPacket3 0x4b⟩,
      ⟨0, 5, extendPacket3 0x39⟩,
      ⟨0, 6, extendPacket3 0x4b⟩,
      ⟨1, 3, extendPacket3 0x48e⟩,
      ⟨1, 4, extendPacket3 0x2a⟩,
      ⟨1, 5, extendPacket3 0x4c5⟩,
      ⟨1, 6, extendPacket3 0x49d⟩,
      ⟨3, 5, extendPacket3 0x48e⟩,
      ⟨3, 6, extendPacket3 0x48e⟩,
      ⟨4, 5, extendPacket3 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x81, extendPacket3 0x9, extendPacket3 0x55⟩,
      ⟨extendPacket3 0x29, extendPacket3 0xd, extendPacket3 0x55⟩], [
      ⟨0, 2, extendPacket3 0x4b⟩,
      ⟨1, 2, extendPacket3 0x1419⟩,
      ⟨1, 3, extendPacket3 0x3480⟩,
      ⟨2, 3, extendPacket3 0x2404⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1b, extendPacket3 0xf, extendPacket3 0x483⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x27, extendPacket3 0x483⟩], [
      ⟨0, 3, extendPacket3 0x13⟩,
      ⟨0, 5, extendPacket3 0x13⟩,
      ⟨1, 2, extendPacket3 0x1420⟩,
      ⟨1, 3, extendPacket3 0x3493⟩,
      ⟨1, 5, extendPacket3 0x13⟩,
      ⟨2, 3, extendPacket3 0x208a⟩,
      ⟨2, 5, extendPacket3 0x4a4⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x86, extendPacket3 0x7a, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x2e, extendPacket3 0x7e, extendPacket3 0x1e⟩], [
      ⟨1, 2, extendPacket3 0x1433⟩,
      ⟨1, 3, extendPacket3 0x3480⟩,
      ⟨2, 3, extendPacket3 0x2404⟩,
      ⟨2, 5, extendPacket3 0x2a⟩]⟩]⟩

private theorem packet3_ok : packet3.valid 4 5745 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5745 ledger0.rates packet3 = true)

private def block3 : Section.Block 4 5745 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩

private theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true

private def extendPacket4 := widen 8 0 0

private def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x19], 7, ![
    ⟨extendPacket4 0x62, extendPacket4 0x7862⟩,
    ⟨extendPacket4 0xfc, extendPacket4 0x58e8⟩,
    ⟨extendPacket4 0x91, extendPacket4 0x1441⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1404⟩,
    ⟨extendPacket4 0x20, extendPacket4 0xa00⟩,
    ⟨extendPacket4 0xf8, extendPacket4 0x2090⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x4100⟩], [
    ⟨16, [
      ⟨extendPacket4 0x46, extendPacket4 0x33, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x51, extendPacket4 0x4c, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0xa0, extendPacket4 0x50, extendPacket4 0x4b00⟩,
      ⟨extendPacket4 0x84, extendPacket4 0x62, extendPacket4 0x78⟩,
      ⟨extendPacket4 0x8b, extendPacket4 0x65, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x20eb⟩,
      ⟨0, 2, extendPacket4 0x4b⟩,
      ⟨0, 4, extendPacket4 0xa0a⟩,
      ⟨0, 5, extendPacket4 0x98⟩,
      ⟨0, 6, extendPacket4 0x2a⟩,
      ⟨1, 2, extendPacket4 0xb2⟩,
      ⟨1, 4, extendPacket4 0xa0a⟩,
      ⟨1, 5, extendPacket4 0x2012⟩,
      ⟨1, 6, extendPacket4 0x2a⟩,
      ⟨2, 3, extendPacket4 0x4b⟩,
      ⟨2, 5, extendPacket4 0xd3⟩,
      ⟨2, 6, extendPacket4 0x410a⟩,
      ⟨3, 6, extendPacket4 0x410a⟩,
      ⟨4, 5, extendPacket4 0xa0a⟩,
      ⟨4, 6, extendPacket4 0x4b00⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x60, extendPacket4 0x18, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x19, extendPacket4 0x4444⟩,
      ⟨extendPacket4 0xf1, extendPacket4 0x1c, extendPacket4 0xa41⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x1e, extendPacket4 0x5005⟩], [
      ⟨0, 1, extendPacket4 0x5105⟩,
      ⟨0, 2, extendPacket4 0x4544⟩,
      ⟨0, 3, extendPacket4 0x1044⟩,
      ⟨1, 2, extendPacket4 0x405⟩,
      ⟨1, 3, extendPacket4 0x405⟩,
      ⟨2, 3, extendPacket4 0x1044⟩,
      ⟨2, 4, extendPacket4 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x26, extendPacket4 0x2b, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x2c, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x32, extendPacket4 0x78⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x35, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x2a⟩,
      ⟨0, 2, extendPacket4 0x100f⟩,
      ⟨0, 3, extendPacket4 0x106e⟩,
      ⟨0, 4, extendPacket4 0x2a⟩,
      ⟨1, 2, extendPacket4 0x464⟩,
      ⟨1, 3, extendPacket4 0x42f⟩,
      ⟨1, 4, extendPacket4 0x2a⟩,
      ⟨2, 3, extendPacket4 0x100f⟩,
      ⟨2, 4, extendPacket4 0x4b⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1e, extendPacket4 0x43, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x44, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x82, extendPacket4 0x59, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x8d, extendPacket4 0x5e, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x2a⟩,
      ⟨0, 2, extendPacket4 0x1044⟩,
      ⟨0, 3, extendPacket4 0x106e⟩,
      ⟨0, 4, extendPacket4 0x2a⟩,
      ⟨0, 6, extendPacket4 0x4120⟩,
      ⟨1, 2, extendPacket4 0x42f⟩,
      ⟨1, 3, extendPacket4 0x42f⟩,
      ⟨1, 4, extendPacket4 0x2a⟩,
      ⟨1, 6, extendPacket4 0x4120⟩,
      ⟨2, 3, extendPacket4 0x100f⟩,
      ⟨2, 4, extendPacket4 0x4b⟩,
      ⟨2, 6, extendPacket4 0x410a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1c, extendPacket4 0x5a, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x5d, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x78, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x7f, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x2012⟩,
      ⟨0, 5, extendPacket4 0x2a⟩,
      ⟨1, 2, extendPacket4 0x405⟩,
      ⟨1, 5, extendPacket4 0x20a0⟩,
      ⟨2, 5, extendPacket4 0x405⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x9e, extendPacket4 0x3, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x7, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x22, extendPacket4 0x9, extendPacket4 0x2442⟩], [
      ⟨0, 1, extendPacket4 0x2012⟩,
      ⟨0, 2, extendPacket4 0x1420⟩,
      ⟨0, 3, extendPacket4 0x3453⟩,
      ⟨1, 2, extendPacket4 0x4fc⟩,
      ⟨2, 3, extendPacket4 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x91, extendPacket4 0x4, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x2d, extendPacket4 0xe, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x17, extendPacket4 0x4c8⟩], [
      ⟨0, 1, extendPacket4 0x10dc⟩,
      ⟨0, 3, extendPacket4 0x1441⟩,
      ⟨1, 2, extendPacket4 0x405⟩,
      ⟨1, 3, extendPacket4 0x98⟩,
      ⟨1, 4, extendPacket4 0x98⟩,
      ⟨2, 3, extendPacket4 0x4b⟩,
      ⟨2, 4, extendPacket4 0x44e⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6, extendPacket4 0x3b, extendPacket4 0x606⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x3c, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x8f, extendPacket4 0x47, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x2a80⟩,
      ⟨0, 2, extendPacket4 0xe0f⟩,
      ⟨0, 3, extendPacket4 0x42f⟩,
      ⟨0, 4, extendPacket4 0xa0a⟩,
      ⟨0, 5, extendPacket4 0x2a⟩,
      ⟨0, 6, extendPacket4 0x2a⟩,
      ⟨1, 2, extendPacket4 0x405⟩,
      ⟨1, 3, extendPacket4 0x4b7⟩,
      ⟨1, 4, extendPacket4 0xa92⟩,
      ⟨1, 5, extendPacket4 0x20a0⟩,
      ⟨1, 6, extendPacket4 0xb2⟩,
      ⟨2, 3, extendPacket4 0x405⟩,
      ⟨2, 4, extendPacket4 0xe0f⟩,
      ⟨2, 5, extendPacket4 0x405⟩,
      ⟨2, 6, extendPacket4 0x405⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4, extendPacket4 0x22, extendPacket4 0x4830⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x25, extendPacket4 0x4830⟩], [
      ⟨0, 1, extendPacket4 0x6ba0⟩,
      ⟨0, 2, extendPacket4 0x4b00⟩,
      ⟨0, 5, extendPacket4 0x98⟩,
      ⟨1, 2, extendPacket4 0xb2⟩,
      ⟨1, 5, extendPacket4 0x2012⟩,
      ⟨2, 5, extendPacket4 0x98⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xd8, extendPacket4 0x30, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0xc0, extendPacket4 0x48, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x78, extendPacket4 0x60, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x66, extendPacket4 0xc21⟩,
      ⟨extendPacket4 0x86, extendPacket4 0x7b, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x4b, extendPacket4 0x2d, extendPacket4 0x33⟩,
      ⟨extendPacket4 0xd5, extendPacket4 0x2e, extendPacket4 0x1818⟩], [
      ⟨0, 1, extendPacket4 0x30af⟩,
      ⟨0, 2, extendPacket4 0x42f⟩,
      ⟨0, 3, extendPacket4 0x1e61⟩,
      ⟨0, 4, extendPacket4 0x2a32⟩,
      ⟨0, 5, extendPacket4 0x10dc⟩,
      ⟨0, 6, extendPacket4 0x3a76⟩,
      ⟨1, 2, extendPacket4 0x42f⟩,
      ⟨1, 4, extendPacket4 0xab8⟩,
      ⟨1, 5, extendPacket4 0x2012⟩,
      ⟨1, 6, extendPacket4 0x98⟩,
      ⟨2, 3, extendPacket4 0x1441⟩,
      ⟨2, 5, extendPacket4 0x44e⟩,
      ⟨2, 6, extendPacket4 0x4b⟩,
      ⟨3, 4, extendPacket4 0xa0a⟩,
      ⟨3, 6, extendPacket4 0x410a⟩,
      ⟨4, 6, extendPacket4 0xa0a⟩,
      ⟨5, 6, extendPacket4 0x410a⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1a, extendPacket4 0x61, extendPacket4 0x1e0⟩,
      ⟨extendPacket4 0xe6, extendPacket4 0x63, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0xda, extendPacket4 0x29, extendPacket4 0x4092⟩,
      ⟨extendPacket4 0x44, extendPacket4 0x2a, extendPacket4 0x78⟩], [
      ⟨0, 1, extendPacket4 0x20eb⟩,
      ⟨0, 3, extendPacket4 0x416b⟩,
      ⟨0, 5, extendPacket4 0x98⟩,
      ⟨0, 6, extendPacket4 0x4b⟩,
      ⟨1, 3, extendPacket4 0x98⟩,
      ⟨1, 5, extendPacket4 0x2012⟩,
      ⟨1, 6, extendPacket4 0x41b8⟩]⟩]⟩

private theorem packet4_ok : packet4.valid 4 5745 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5745 ledger0.rates packet4 = true)

private def block4 : Section.Block 4 5745 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩

private theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true

private def packets : List (Section.Scores.Priced 4 5745) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩]

private def signedGate := Section.Scores.guard packets

private theorem signedGate_ok : Pivot.Spaces.Safe 4 5745 signedGate :=
  Section.Scores.safe patterns4 packets

private def route := Pivot.Spaces.alternate blockGate signedGate

private theorem route_ok : Pivot.Spaces.Safe 4 5745 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

private def tickets : Array (Pivot.Ticket 4 5745) := #[]

private def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

private def guard := prices

private theorem guard_ok : Pivot.Spaces.Safe 4 5745 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(6, 7), (6, 5), (6, 3), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 0, 1, 0, 3, 1], [(7, 5), (5, 7), (7, 5), (1, 0), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(7, 5), (6, 7), (6, 3), (5, 7), (7, 5), (1, 3), (0, 3)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(6, 4), (2, 0), (1, 0)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0], [(2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[1], [(6, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[1, 2, 3, 0, 1, 3, 1, 0, 2, 3], [(7, 5), (6, 7), (6, 4), (6, 3), (5, 7), (7, 5), (2, 3), (2, 1), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0, 1], [(7, 5), (6, 7), (6, 4), (6, 3), (5, 7), (7, 5), (2, 3), (2, 0), (1, 0), (0, 3)]⟩,
  ⟨[0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0], [(7, 5), (6, 7), (6, 3), (5, 7), (7, 5), (2, 3), (2, 1), (1, 2), (1, 0), (2, 1), (0, 3)]⟩,
  ⟨[3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3], [(6, 5), (6, 4), (6, 2), (6, 1), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3], [(6, 5), (6, 2), (6, 1), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 2), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(6, 7), (6, 4), (6, 0), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2)]⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 5745) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 5745 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun _ => 0

private def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 106522
      | 4 => 106534
      | _ => 0

private def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr6 : ℕ → ℕ := fun j => match j with
      | 1 => 159770
      | 5 => 159774
      | _ => 0

private def scheme9 : Scheme 4 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr9 : ℕ → ℕ := fun j => match j with
      | 0 => 106574
      | 1 => 213018
      | 4 => 106575
      | 5 => 213024
      | _ => 0

private def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr16 : ℕ → ℕ := fun j => match j with
      | 51 => 26
      | 119 => 27
      | 153 => 28
      | 221 => 29
      | _ => 0

private def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr18 : ℕ → ℕ := fun j => readGuide #[0x4e0000000000000056000000000000000000000054000000000000005700000052000000530000005100000055] (j % 12)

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
private def addr23 : ℕ → ℕ := fun j => readGuide #[0xd0250000d0540000000000000088000000000000d04e000000000000d0200000000000000000000000000000d01a00000000000000b60000d059000000820000d024000000bc000000000000000000000000000000000000d058] (j % 24)

private def scheme25 : Scheme 8 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr25 : ℕ → ℕ := fun _ => 0

private def scheme31 : Scheme 8 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr31 : ℕ → ℕ := fun _ => 0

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

private def scheme59 : Scheme 12 := ⟨[3, 5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr59 : ℕ → ℕ := fun _ => 0

private def five59 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 5, 0, 1, 0, 0, 0, 8, 2, 4, 2, 4, 0, 8], ![true, true, false, true, false, false, true, true, false, false, true, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(13, 4), (6, 4), (12, 4)]⟩
private def entry59 : Sparse.Entry 12 := ⟨scheme59, [0], addr59⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 5, 0, 1, 0, 0, 0, 8, 2, 4, 2, 4, 0, 8], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(4, 4), (14, 4)]⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [0], addr54⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 5, 0, 1, 0, 0, 0, 8, 2, 4, 2, 4, 0, 8], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4), (11, 4)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 5, 0, 1, 0, 0, 0, 8, 2, 4, 2, 4, 0, 8], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4), (13, 4)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames31 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 2], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [], [0], [0, 1], [1]], ⟨![0, 5, 0, 5, 4, 0, 0, 5, 13, 2, 4, 2, 4, 5, 13], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [], [0], [0, 1], [1]], ⟨![0, 1, 4, 1, 0, 0, 0, 1, 9, 2, 4, 2, 4, 1, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 8], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [], [0, 1], [0], [1]], ⟨![8, 0, 13, 0, 9, 0, 8, 0, 0, 2, 12, 2, 12, 0, 0], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![7, 10], ![[1], [0], [0, 1], [0], [0, 1], [], [1], [0], [0, 1], [], [1], [], [1], [0], [0, 1]], ⟨![4, 0, 1, 0, 5, 0, 4, 0, 12, 2, 0, 2, 0, 0, 12], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [], [0, 1], [0], [1]], ⟨![5, 0, 0, 0, 4, 0, 5, 0, 13, 2, 1, 2, 1, 0, 13], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 4], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [], [0, 1], [0], [1]], ⟨![1, 0, 4, 0, 0, 0, 1, 0, 9, 2, 5, 2, 5, 0, 9], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry31 : Sparse.Entry 8 := ⟨scheme31, [1, 0], addr31⟩

private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 5, 1, 0, 1, 1, 0, 8, 2, 4, 3, 5, 1, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![7, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 5, 2, 3, 2, 2, 0, 8, 2, 4, 0, 6, 2, 10], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![10, 14], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![4, 4, 5, 12, 9, 8, 12, 4, 8, 2, 0, 10, 8, 12, 0], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 5, 1, 0, 1, 1, 0, 8, 2, 4, 3, 5, 1, 9], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![7, 14], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 5, 8, 9, 8, 8, 0, 8, 2, 4, 10, 12, 8, 0], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![10, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![4, 4, 5, 6, 3, 2, 6, 4, 8, 2, 0, 0, 2, 6, 10], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 5, 2, 3, 2, 2, 0, 8, 2, 4, 0, 6, 2, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 14], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 5, 8, 9, 8, 8, 0, 8, 2, 4, 10, 12, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [2], addr25⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 5, 0, 1, 0, 4, 4, 0, 8, 7, 1, 3, 5, 4, 12], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![9, 14], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [], [], [0], [0], [0, 1], [0, 1], [1], [1]], ⟨![0, 2, 7, 10, 11, 8, 8, 0, 8, 0, 6, 8, 14, 8, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 5, 0, 1, 0, 0, 0, 8, 2, 4, 2, 4, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 8], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 5, 0, 1, 0, 0, 8, 0, 10, 12, 10, 12, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 5, 0, 1, 0, 0, 2, 10, 0, 6, 0, 6, 2, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![9, 10], ![[0, 1], [0, 1], [], [0, 1], [], [], [0, 1], [1], [0], [0], [1], [0], [1], [1], [0]], ⟨![6, 6, 5, 6, 1, 0, 6, 4, 10, 0, 0, 0, 0, 4, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![7, 8], ![[0, 1], [0, 1], [], [0, 1], [], [], [0, 1], [0], [1], [1], [0], [1], [0], [0], [1]], ⟨![8, 8, 5, 8, 1, 0, 8, 0, 0, 10, 4, 10, 4, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 8], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 5, 0, 1, 0, 0, 8, 0, 10, 12, 10, 12, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 5, 0, 1, 0, 0, 2, 10, 0, 6, 0, 6, 2, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 5, 0, 1, 0, 0, 4, 12, 6, 0, 6, 0, 4, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![7, 9], ![[0, 1], [0, 1], [], [0, 1], [], [], [0, 1], [0], [1], [1], [0], [1], [0], [0], [1]], ⟨![2, 2, 5, 2, 1, 0, 2, 0, 10, 0, 4, 0, 4, 0, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![8, 10], ![[0, 1], [0, 1], [], [0, 1], [], [], [0, 1], [1], [0], [0], [1], [0], [1], [1], [0]], ⟨![12, 12, 5, 12, 1, 0, 12, 4, 0, 10, 0, 10, 0, 4, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [2, 3], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![5, 0, 0, 0, 4, 0, 5, 0, 13, 2, 1, 2, 1, 0, 13], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 8], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![1, 0, 4, 0, 0, 0, 1, 9, 0, 11, 12, 11, 12, 9, 0], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 9], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![5, 0, 0, 0, 4, 0, 5, 2, 15, 0, 3, 0, 3, 2, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [1], addr18⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 5, 1, 0, 1, 1, 0, 8, 2, 4, 3, 5, 1, 9], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![8, 11], ![[], [], [], [0, 1], [0, 1], [0, 1], [0, 1], [0], [0], [0], [0], [1], [1], [1], [1]], ⟨![0, 0, 5, 10, 11, 10, 10, 8, 0, 10, 12, 0, 6, 2, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 8], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 5, 1, 0, 1, 1, 8, 0, 10, 12, 11, 13, 9, 1], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 9], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 5, 1, 0, 1, 1, 2, 10, 0, 6, 1, 7, 3, 11], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

private def frames9 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [0], [], [1], [0, 1], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 5, 0, 1, 0, 4, 4, 0, 8, 7, 1, 3, 5, 4, 12], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry9 : Sparse.Entry 4 := ⟨scheme9, [], addr9⟩

private def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 8], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [0, 2], [2]], ⟨![0, 5, 0, 5, 4, 0, 0, 8, 0, 15, 9, 15, 9, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 2, 9], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1, 2], [1, 2], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 5, 0, 5, 4, 0, 0, 7, 15, 0, 6, 0, 6, 7, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry6 : Sparse.Entry 4 := ⟨scheme6, [1], addr6⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 8], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 2], [2], [2], [0, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 5, 1, 0, 1, 1, 8, 0, 10, 12, 11, 13, 9, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4, 9], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 2], [2], [2], [0, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 5, 1, 0, 1, 1, 2, 10, 0, 6, 1, 7, 3, 11], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 8, 11], ![[0], [0], [], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2]], ⟨![0, 0, 5, 10, 11, 10, 10, 8, 0, 10, 12, 0, 6, 2, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [], addr3⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 8], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 5, 0, 1, 0, 4, 4, 8, 0, 15, 9, 11, 13, 12, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

private theorem ok59 :
    LocalDoubleCut.Five.test grid4.rotate 5745 five59 entry59 (pool.extend plan 59) guard 59 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    kernel_check_true

private theorem resolved59 : Star.Resolved 4 5745 (pool.extend plan 59) guard 59 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five59
    entry59 (pool.extend plan 59) guard 59 ok59

private theorem shared54 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 5745 five54 entry54 (pool.extend plan 54) guard 54 &&
    (LocalDoubleCut.Five.stackedTest grid4.rotate 5745 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 5745 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 5745 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 5745 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 5745 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 5745 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 5745 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 5745 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem ok31 :
    LocalDoubleCut.Contraction.test grid4.rotate 5745 frames31 entry31
      (pool.extend plan 31) guard 31 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  kernel_check_true

private theorem resolved31 : Star.Resolved 4 5745 (pool.extend plan 31) guard 31 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames31 entry31 (pool.extend plan 31) guard 31 ok31

private theorem shared25 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 5745 frames25 entry25
      (pool.extend plan 25) guard 25 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 5745 frames23 entry23
      (pool.extend plan 23) guard 23) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5745 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5745 frames18 entry18
      (pool.extend plan 18) guard 18 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 5745 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 5745 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1

private theorem resolved25 : Star.Resolved 4 5745 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 5745 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2

private theorem resolved23 : Star.Resolved 4 5745 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 5745 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1

private theorem resolved19 : Star.Resolved 4 5745 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 5745 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).1

private theorem resolved18 : Star.Resolved 4 5745 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 5745 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).2

private theorem resolved16 : Star.Resolved 4 5745 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared9 :
    ((LocalDoubleCut.Contraction.sparseTest grid4.rotate 5745 frames9 entry9
      (pool.extend plan 9) guard 9 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 5745 frames6 entry6
      (pool.extend plan 6) guard 6) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 5745 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 5745 frames1 entry1
      (pool.extend plan 1) guard 1)) = true := by kernel_check_true

private theorem ok9 :
    LocalDoubleCut.Contraction.test grid4.rotate 5745 frames9 entry9
      (pool.extend plan 9) guard 9 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).1).1

private theorem resolved9 : Star.Resolved 4 5745 (pool.extend plan 9) guard 9 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames9 entry9 (pool.extend plan 9) guard 9 ok9

private theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 5745 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).1).2

private theorem resolved6 : Star.Resolved 4 5745 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 5745 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).2).1

private theorem resolved3 : Star.Resolved 4 5745 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 5745 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).2).2

private theorem resolved1 : Star.Resolved 4 5745 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1], addr6⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [], addr9⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [2, 3], addr19⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2], addr25⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1, 0], addr31⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0], addr59⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 0, 1, 0, 3], [(7, 5), (6, 4), (5, 7), (7, 5), (2, 0), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent0_ok : descent0.valid 5745 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(6, 7), (6, 5), (6, 3), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent1_ok : descent1.valid 5745 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 1, 3, 1, 3], [(7, 5), (6, 7), (6, 5), (6, 0), (5, 7), (7, 5), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 2), (2, 1), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent2_ok : descent2.valid 5745 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0], [(7, 5), (6, 4), (5, 7), (7, 5), (2, 1), (2, 0), (1, 3), (1, 2), (2, 1), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent3_ok : descent3.valid 5745 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 5745 (pool.extend plan p) guard p) ∨ Star.Redirect 4 5745 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inr resolved6))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=9) (by decide) (Or.inl (Or.inr resolved9))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inl (Or.inr resolved31))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=56) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inl (Or.inr resolved59))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 5745) :=
  Star.checked_of_descent (Archive.dims4 5745 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_5745

namespace Levine.ChartWalshPrice.StarBatch4_5741
open MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def index : Verified 4 := Verified.ofList [
  Verified.single (r := 4) (k := 5741) SignedPivot4_5741.checked,
  Verified.single (r := 4) (k := 5745) SignedPivot4_5745.checked]

end Levine.ChartWalshPrice.StarBatch4_5741
