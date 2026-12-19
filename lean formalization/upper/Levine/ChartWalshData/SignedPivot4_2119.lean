import Levine.LocalDoubleFrameSearch
import Levine.ChartWalshStarTail
import Levine.LocalDoubleFive
import Levine.ChartWalshStarTail
import Levine.LocalDoubleFull
import Levine.LocalDoubleFullSplit
import Levine.ChartWalshOrbitClosure
import Levine.ChartWalshStarPages
import Levine.ChartWalshStarPacked
import Levine.FixedSpaces.Chart4_2119Relabel
import Levine.ChartWalshSymmetry
import Levine.LocalDoubleStackedSearch
import Levine.ChartWalshImageCases
import Levine.PolarBatchData
import Levine.PolarSectionScores
import Levine.ChartWalshTickets
import Levine.ChartWalshRotation
import Levine.ChartWalshIntervals
import Levine.Quotient.Archive.Dims4

namespace Levine.ChartWalshPrice.SignedPivot4_2119

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨40, [
  ⟨0x10001000200000001000100000000000000000000000000010001, 0x210000001a000000230000001c000000220000001b000000160000001700000019000000160000001b000000180000001c000000150000000d000000210000001a00000020000000200000001a000000200000001e0000001e0000000c000000140000001e0000001e0000001c0000001a00000018000000180000001a000000200000001b000000200000001b0000001b000000240000001f0000000b0000001a000000190000001e0000001d000000150000001e000000190000001a000000200000001a0000001a00000020000000200000001e0000001e0000000c0000001a0000001800000018000000220000001a00000018000000180000001a000000170000001f0000001f000000170000001800000020000000160000001600000016000000160000002000000012000000170000001300000013000000170000001c000000230000001a00000021000000220000001b000000160000001700000019000000160000001b00000018000000210000000d000000150000001c000000210000001900000019000000210000001c000000240000001600000016000000200000000e0000001a0000001a000000190000001500000015000000190000001b000000200000001b000000200000001b000000240000001f0000000b0000001a000000190000001e0000001d0000001a000000190000001e000000150000002000000016000000240000001a00000021000000150000001500000021000000190000001900000019000000190000001c0000001a0000000e000000160000001a0000001f000000240000001d00000020000000190000001e0000001b00000015000000200000001b0000001a0000001b0000001e000000190000000b000000200000001a000000240000001e0000001b0000001f0000001f0000001b0000001b0000001b0000001b0000001b00000016000000240000001a0000000a00000020000000190000001e0000002300000020000000190000001e0000001b0000001b0000001a00000015000000200000001b0000001e000000190000000b0000001a0000001f000000240000001d0000001b0000001e00000019000000200000001a0000001b00000020000000150000001b0000001e000000190000000b0000001a0000001e0000001e00000022000000200000001800000018000000200000001a0000001a0000001a0000001a0000002000000018000000180000000c00000020000000190000001e000000230000001b0000001e000000190000002000000020000000150000001a0000001b0000001b0000001e000000190000000b00000020000000240000002400000028000000200000002400000024000000200000002000000020000000200000002000000020000000240000002400000000⟩,
  ⟨0x300020003000400000009000900000003000300020000000900090009, 0xea000000c8000000ec000000c20000010e000000cc000000a80000009e000000ce000000a8000000c8000000aa000000de000000b80000008a00000102000000e2000001100000010c000000d600000128000000fa000000fa0000004c000000c4000000ee000000f2000000c8000000e6000000dc000000dc000000e600000110000000ec0000010c000000e000000104000001280000010400000042000000f2000000ca000000f2000000d2000000c20000010a000000e6000000e600000110000000e2000000de0000010400000128000000fa000000fa0000004c000000f2000000c0000000c4000000f6000000e6000000dc000000dc000000e6000000c20000010400000100000000be000000de000000fa000000b000000096000000dc000000be0000010a0000007e000000d4000000b6000000b8000000cc000000c8000000f0000000c6000000e60000010e000000cc000000a6000000a0000000ce000000a2000000d0000000ac0000010400000088000000ba000000de00000106000000c8000000c400000102000000e200000100000000b4000000960000010e00000076000000e0000000c6000000d6000000b6000000bc000000d6000000ea00000110000000e60000010400000102000001280000010200000044000000f2000000c8000000f2000000d0000000e6000000e40000010a000000c0000000f2000000a8000000f6000000ac00000104000000a6000000a800000102000000ce000000d0000000c6000000c8000000f0000000de00000082000000a6000000e2000000e600000110000000c000000104000000d4000000fa000000de000000bc00000110000000e6000000d600000102000000fa000000d40000005400000110000000c200000110000000ca000000e00000010200000104000000de000000ea000000ec000000e6000000e0000000de00000128000000de0000004a00000110000000b8000000e2000000ee00000104000000d4000000fa000000de000000ea000000e2000000b80000010400000102000000fa000000d400000054000000e2000000e800000110000000c2000000e0000000fa000000d600000104000000e2000000ec0000010c000000b200000104000000fa000000d600000052000000e2000000de000000e2000000e600000104000000cc000000cc00000104000000e2000000e2000000de000000d600000128000000cc000000cc0000005c00000110000000ba000000e2000000f0000000e0000000fa000000d60000010400000110000000be000000de000000e000000104000000fa000000d600000052000001100000010c00000110000001140000010400000128000001280000010400000110000001100000010c0000010400000128000001280000012800000000⟩,
  ⟨0x100000001000d001a001b000000150008000b000600160009000a, 0x25c000001d80000023c000001c80000026c000001d00000017c0000015c000001c400000190000001cc0000017400000204000001d00000017c0000022c0000025c0000028c0000029800000220000002c40000022c00000230000000a8000001c40000022c00000228000001c80000025c0000022c0000023000000228000002c000000234000002980000022c0000026c000002900000023c0000009c00000228000001d400000228000001d400000204000002900000023c00000228000002c0000002300000023c00000284000002c40000023400000238000000a000000228000001d0000001cc0000022c0000025c000002340000023800000228000002140000027c00000280000001e000000210000002400000018c0000015c00000214000001ac000002600000011400000238000001d0000001dc000001fc0000020000000230000001e00000022000000268000001d00000017800000160000001d000000174000001ec000001700000025c00000174000001d4000001d40000028c000001e4000002000000027000000210000002400000018c00000154000002580000011c00000214000001a40000021c000001d8000001f0000001f8000002640000028c0000023c00000284000002680000029000000238000000a000000228000001d000000228000001d00000025c0000023400000294000001cc00000234000001880000023c000001800000028c000001c8000001c000000270000002100000021c00000200000001fc0000022000000214000001200000017400000208000002140000026c000001b0000002a0000002140000027400000210000002000000028c0000023c00000220000002680000022c000001d4000000c00000026c000001bc0000026c000001bc0000024800000278000002800000021000000264000002340000023c0000022c0000021000000290000001e0000000b40000026c000001b80000021000000214000002a00000021c0000027c000002100000026400000230000001e0000002840000026800000234000001dc000000b800000208000002180000026c000001b400000248000002700000021c0000026c0000025c0000023400000298000001c80000026c0000022c000001d8000000bc0000020800000214000002100000020c000002a000000214000002180000026c0000025c000002300000023c00000220000002c4000001d0000001d4000000c00000026c000001bc00000210000002180000024800000278000002240000026c000002c0000001d80000023c0000022c0000026c00000234000001e0000000b40000026c000002700000026c00000270000002a0000002d4000002d80000026c000002c00000028c0000029800000284000002c4000002900000029400000000⟩,
  ⟨0x100050001000500010001000100010001000100010001000100050001, 0x70000000580000007000000058000000680000006000000048000000400000005800000050000000580000005000000060000000480000003000000068000000600000007000000070000000600000007000000070000000600000002000000050000000700000006000000060000000600000005000000050000000600000007000000060000000700000006000000060000000800000006000000020000000600000006000000060000000600000005000000060000000500000006000000070000000600000006000000070000000700000007000000060000000200000006000000060000000500000007000000060000000500000005000000060000000500000006000000060000000500000005000000070000000400000004000000050000000500000006000000040000000500000004000000040000000500000005800000070000000580000007000000068000000600000004800000040000000580000005000000058000000500000006800000030000000480000006000000060000000500000005000000060000000500000007000000040000000400000006000000040000000500000005000000050000000400000004000000050000000600000007000000060000000700000006000000080000000600000002000000060000000600000006000000060000000600000005000000060000000500000007000000050000000700000005000000068000000480000004800000068000000580000005800000058000000580000006000000060000000300000004000000060000000700000007000000060000000700000005000000060000000600000005000000070000000600000006000000060000000700000005000000020000000700000006000000070000000600000006000000060000000600000006000000060000000600000006000000060000000500000008000000050000000200000007000000060000000600000007000000070000000500000006000000060000000600000006000000050000000700000006000000070000000500000002000000060000000700000007000000060000000600000006000000050000000700000006000000060000000700000005000000060000000700000005000000020000000600000007000000060000000700000007000000050000000500000007000000060000000600000006000000060000000700000006000000050000000200000007000000060000000600000007000000060000000600000005000000070000000700000005000000060000000600000006000000070000000500000002000000070000000800000007000000080000000700000007000000070000000700000007000000070000000700000007000000070000000800000007000000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 2119 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 2119 = true := by kernel_check_true

namespace Representatives

namespace Remainder

open LocalDoubleCut.Polar.Batch

private def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x38000000300000003800000030000000380000003000000028000000200000003000000028000000300000002800000030000000280000002000000038000000380000004000000040000000380000004000000038000000380000001000000030000000380000003800000030000000380000003000000030000000380000004000000038000000400000003800000038000000400000003800000010000000380000003000000038000000300000003000000038000000300000003800000040000000380000003800000040000000400000003800000038000000100000003800000030000000300000003800000038000000300000003000000038000000300000003800000038000000300000003000000038000000280000002000000030000000280000003800000020000000300000002800000028000000300000003000000038000000300000003800000038000000300000002800000020000000300000002800000030000000280000003800000020000000280000003000000038000000300000003000000038000000300000003800000028000000200000003800000020000000300000002800000030000000280000002800000030000000380000004000000038000000400000003800000040000000380000001000000038000000300000003800000030000000380000003000000038000000300000003800000028000000380000002800000038000000280000002800000038000000300000003000000030000000300000003000000030000000200000002000000038000000380000004000000030000000400000003000000038000000380000003000000040000000380000003800000038000000380000003000000010000000400000003000000040000000300000003800000038000000380000003800000038000000380000003800000038000000300000004000000030000000100000004000000030000000380000003800000040000000300000003800000038000000380000003800000030000000400000003800000038000000300000001000000038000000380000004000000030000000380000003800000030000000400000003800000038000000400000003000000038000000380000003000000010000000380000003800000038000000380000004000000030000000300000004000000038000000380000003800000038000000400000003000000030000000100000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

private def planes0 : List ℕ := [0x0, 0x0, 0x0, 0xaa5596695aa5669966665a5a9696aaaaff00c33c0ff033ccccccf0f03c3c0000, 0xfca997ff5bff67fffca9fca9fca9abffa9fcd7bf5ffb77efdedff6f77e7f0000, 0xffff96ff5aff66ffffffffffffffaaffffffd7be5ffa77eededef6f67e7e0000, 0x6800a4009800000000000000540000002840a0048810212009088180fffe]

private theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 2119) exterior0 = true :=
  by kernel_check_true

private theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

private def rate0_0 : Section.Common := Section.Common.byCols 4 8 ![0x8288888a08aaaaaaaaaaaaaaa0800000028288822a8a822088880a88080, 0xcccc4808c8c88000cccc00000000080cccccc8440044804888000c8c80088884, 0x402040400000666600000000000400004040204000000002000000000000, 0xf0f04000404000e00000f0e00000b000f0f0e07020d0a0603010309080b02010, 0x48180000084200005a4a0000020000004040000000000000100000000000, 0x3c3c083000082828000000003c3c10043c3c281c280c302038302c1400302814, 0x80000002000000009696000400000000009012800000000080900000, 0xff008000000002005000520000000000, 0xaa55001000408000000000000000000000000000000000005002548000800102, 0x4830c00080020000cc23cc33840133cc0048008833803000120400c00000, 0x6699400840082088000066896699260100008864084491601822180480600906, 0x5008c009a00af00f0000f00f00090ff0015008d003a008300b8000f00190, 0x5aa55820488108205aa500005aa518010000a1582058a148a01225188058a012, 0x180008c108c23cc33cc300002c01c33cc13000100328c010430c80388110, 0x9669102880498060966996690000960900006914209421006812699400902896]

private theorem rate0_0_ok : Section.Common.valid 4 2119 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2119 exterior0 rate0_0 = true)

private def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0xaaaaaaaaaaaa000000000000aaaa0000aaaaaaaaaaaaaaaaaaaaaaaa8a8a, 0xcccccccccccc000000000000cccc0000cccccccccccccccccccccccccccc, 0x666666660000000000000000666600006666666600006666000000004666, 0xf0f0f0f0f0f0000000000000f0f00000f0f0f0f0f0f0f0f0f070f0f0d0f0, 0x5a5a00005a5a0000000000005a5a00005a5a00005a5a00005a5a00005252, 0x3c3c3c3c1c3c0000000000003c3c00003c3c3c3c3c3c3c3c3c3c3c3c1414, 0x96969696000000000000969600000000969696960000000096969692, 0xff00ff00ff00ff00ff00ff00df00, 0xaa55aa55aa550000000000000000000000000000000055aa55aa55aa55aa, 0xcc33cc33cc33000000000000cc33000033cc33cc334433cc33cc33cc138c, 0x669866996699000000000000669900009966996699669966996699669946, 0xf00ff00ff00f000000000000d00f00000ff00ff00ff00ff00ff00ff00fd0, 0x5aa55aa55aa50000000000005aa50000a55aa55aa55aa55aa55aa55a815a, 0x3cc33cc33cc30000000000003c830000c33cc33cc33cc33cc33cc33cc138, 0x966996699669000000000000962900006996699669966996699669964994]

private theorem rate0_1_ok : Section.Common.valid 4 2119 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2119 exterior0 rate0_1 = true)

private def rates0 : Section.Rates := [rate0_0, rate0_1]

private theorem rates0_ok : rates0.all (Section.Common.valid 4 2119 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl

private def ledger0 : Section.Ledger 4 2119 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

private def extendPacket0 := widen 8 0 0

private def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0x71, extendPacket0 0x5401⟩,
    ⟨extendPacket0 0xa2, extendPacket0 0x1822⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7828⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x180⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x104⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x110⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x140⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x7e00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1, extendPacket0 0x71, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x35, extendPacket0 0x75, extendPacket0 0x924⟩,
      ⟨extendPacket0 0x39, extendPacket0 0x99, extendPacket0 0x285⟩,
      ⟨extendPacket0 0xe1, extendPacket0 0xb1, extendPacket0 0xa14⟩,
      ⟨extendPacket0 0xd4, extendPacket0 0xc4, extendPacket0 0x348⟩,
      ⟨extendPacket0 0xc, extendPacket0 0xec, extendPacket0 0x7f8⟩], [
      ⟨0, 1, extendPacket0 0x1e00⟩,
      ⟨0, 2, extendPacket0 0x1420⟩,
      ⟨0, 3, extendPacket0 0x7d5⟩,
      ⟨0, 4, extendPacket0 0x140a⟩,
      ⟨0, 5, extendPacket0 0x13df⟩,
      ⟨0, 6, extendPacket0 0x120b⟩,
      ⟨0, 7, extendPacket0 0xc0b⟩,
      ⟨1, 2, extendPacket0 0x1801⟩,
      ⟨1, 4, extendPacket0 0x1221⟩,
      ⟨1, 5, extendPacket0 0x1221⟩,
      ⟨1, 6, extendPacket0 0x1801⟩,
      ⟨1, 7, extendPacket0 0xc21⟩,
      ⟨2, 3, extendPacket0 0x1fe⟩,
      ⟨2, 4, extendPacket0 0x1d4⟩,
      ⟨2, 5, extendPacket0 0x1fe⟩,
      ⟨3, 4, extendPacket0 0x1d4⟩,
      ⟨3, 5, extendPacket0 0x1d4⟩,
      ⟨3, 6, extendPacket0 0x1d4⟩,
      ⟨4, 5, extendPacket0 0x1d4⟩,
      ⟨5, 6, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x55, extendPacket0 0x35, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0xdd, extendPacket0 0x3d, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x3e, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x41, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0xc2, extendPacket0 0x42, extendPacket0 0x1122⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x6600⟩,
      ⟨0, 3, extendPacket0 0x4209⟩,
      ⟨0, 4, extendPacket0 0x45dc⟩,
      ⟨0, 5, extendPacket0 0x4408⟩,
      ⟨0, 6, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2222⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x1fe⟩,
      ⟨1, 5, extendPacket0 0x2a⟩,
      ⟨1, 6, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4e, extendPacket0 0x2e, extendPacket0 0x4092⟩,
      ⟨extendPacket0 0x51, extendPacket0 0x51, extendPacket0 0x4444⟩,
      ⟨extendPacket0 0x82, extendPacket0 0x52, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x3c, extendPacket0 0x8c, extendPacket0 0x780⟩,
      ⟨extendPacket0 0xe4, extendPacket0 0xa4, extendPacket0 0x330⟩], [
      ⟨0, 1, extendPacket0 0x1420⟩,
      ⟨0, 2, extendPacket0 0x4422⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x45dc⟩,
      ⟨0, 5, extendPacket0 0x4408⟩,
      ⟨0, 6, extendPacket0 0x45dc⟩,
      ⟨0, 7, extendPacket0 0x140a⟩,
      ⟨1, 2, extendPacket0 0x4223⟩,
      ⟨1, 3, extendPacket0 0x13df⟩,
      ⟨1, 4, extendPacket0 0x1fe⟩,
      ⟨1, 5, extendPacket0 0x1fe⟩,
      ⟨1, 6, extendPacket0 0x1fe⟩,
      ⟨1, 7, extendPacket0 0x1420⟩,
      ⟨3, 5, extendPacket0 0x1d4⟩,
      ⟨3, 7, extendPacket0 0x7d5⟩,
      ⟨5, 7, extendPacket0 0x7d5⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x25, extendPacket0 0x45, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0x4a, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x65, extendPacket0 0x55, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x5a, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0xa20⟩,
      ⟨0, 4, extendPacket0 0x13df⟩,
      ⟨1, 2, extendPacket0 0xa20⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨1, 4, extendPacket0 0x13df⟩,
      ⟨2, 4, extendPacket0 0x1fe⟩,
      ⟨3, 4, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x34, extendPacket0 0x4, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xe7, extendPacket0 0x7, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x5b, extendPacket0 0xb, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 3, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x64, extendPacket0 0x24, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x1f, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x1b, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨0, 5, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2a⟩,
      ⟨2, 5, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xec, extendPacket0 0x2c, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x3f, extendPacket0 0x2f, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x83, extendPacket0 0x23, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 3, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x54, extendPacket0 0x44, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x87, extendPacket0 0x47, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xc3, extendPacket0 0x33, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 4, extendPacket0 0x4408⟩,
      ⟨0, 5, extendPacket0 0x4408⟩,
      ⟨0, 6, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨1, 5, extendPacket0 0x2a⟩,
      ⟨1, 6, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xdc, extendPacket0 0x4c, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x4f, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x4b, extendPacket0 0x3b, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 4, extendPacket0 0x4408⟩,
      ⟨0, 5, extendPacket0 0x4408⟩,
      ⟨0, 6, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨1, 5, extendPacket0 0x2a⟩,
      ⟨1, 6, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x14, extendPacket0 0x54, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xc7, extendPacket0 0x57, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x3b, extendPacket0 0x4b, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x4408⟩,
      ⟨0, 4, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8c, extendPacket0 0x6c, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xd7, extendPacket0 0x67, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xe3, extendPacket0 0x63, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x44, extendPacket0 0x74, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x5f, extendPacket0 0x6f, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x6b, extendPacket0 0x6b, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xcc, extendPacket0 0x7c, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x7f, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0x7b, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc5, extendPacket0 0x85, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x86, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x82, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4d, extendPacket0 0x8d, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x56, extendPacket0 0x96, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x62, extendPacket0 0x92, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x85, extendPacket0 0x95, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xde, extendPacket0 0x9e, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xea, extendPacket0 0x9a, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d, extendPacket0 0xad, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xce, extendPacket0 0xae, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x32, extendPacket0 0xb2, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x4408⟩,
      ⟨0, 4, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd5, extendPacket0 0xb5, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x6, extendPacket0 0xb6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x42, extendPacket0 0xc2, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 4, extendPacket0 0x4408⟩,
      ⟨0, 5, extendPacket0 0x4408⟩,
      ⟨0, 6, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨1, 5, extendPacket0 0x2a⟩,
      ⟨1, 6, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5d, extendPacket0 0xbd, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x8e, extendPacket0 0xbe, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xca, extendPacket0 0xca, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 4, extendPacket0 0x4408⟩,
      ⟨0, 5, extendPacket0 0x4408⟩,
      ⟨0, 6, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨1, 5, extendPacket0 0x2a⟩,
      ⟨1, 6, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe5, extendPacket0 0xd5, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x36, extendPacket0 0xd6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x8a, extendPacket0 0xda, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 3, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6d, extendPacket0 0xdd, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x26, extendPacket0 0xe6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x12, extendPacket0 0xe2, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨0, 5, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2a⟩,
      ⟨2, 5, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3d, extendPacket0 0xfd, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xee, extendPacket0 0xfe, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xda, extendPacket0 0xfa, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x80, extendPacket0 0x80, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x53, extendPacket0 0x83, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x67, extendPacket0 0x87, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨1, 2, extendPacket0 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x88, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xdb, extendPacket0 0x8b, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xef, extendPacket0 0x8f, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨1, 2, extendPacket0 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc0, extendPacket0 0x90, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x93, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x97, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨1, 2, extendPacket0 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x48, extendPacket0 0x98, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x3, extendPacket0 0xa3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x37, extendPacket0 0xa7, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨0, 5, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨1, 4, extendPacket0 0xa20⟩,
      ⟨1, 5, extendPacket0 0xa20⟩,
      ⟨2, 3, extendPacket0 0x2222⟩,
      ⟨2, 4, extendPacket0 0x2222⟩,
      ⟨2, 5, extendPacket0 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x58, extendPacket0 0xa8, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x43, extendPacket0 0xb3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x7, extendPacket0 0xc7, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x120b⟩,
      ⟨0, 5, extendPacket0 0x4209⟩,
      ⟨0, 6, extendPacket0 0x4209⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨1, 5, extendPacket0 0xa0a⟩,
      ⟨1, 6, extendPacket0 0xa0a⟩,
      ⟨2, 3, extendPacket0 0x2222⟩,
      ⟨2, 4, extendPacket0 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0xb8, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xcb, extendPacket0 0xbb, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x8f, extendPacket0 0xcf, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 4, extendPacket0 0x4209⟩,
      ⟨0, 5, extendPacket0 0x4209⟩,
      ⟨0, 6, extendPacket0 0x4209⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 4, extendPacket0 0xa0a⟩,
      ⟨1, 5, extendPacket0 0xa0a⟩,
      ⟨1, 6, extendPacket0 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe0, extendPacket0 0xc0, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x33, extendPacket0 0xc3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x47, extendPacket0 0xd7, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 4, extendPacket0 0x4209⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 4, extendPacket0 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x28, extendPacket0 0xd8, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x63, extendPacket0 0xe3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x57, extendPacket0 0xe7, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨0, 5, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨1, 4, extendPacket0 0xa20⟩,
      ⟨1, 5, extendPacket0 0xa20⟩,
      ⟨2, 3, extendPacket0 0x2222⟩,
      ⟨2, 4, extendPacket0 0x2222⟩,
      ⟨2, 5, extendPacket0 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x38, extendPacket0 0xe8, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x23, extendPacket0 0xf3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x17, extendPacket0 0xf7, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨1, 4, extendPacket0 0xa20⟩,
      ⟨2, 3, extendPacket0 0x2222⟩,
      ⟨2, 4, extendPacket0 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe2, extendPacket0 0x12, extendPacket0 0x924⟩,
      ⟨extendPacket0 0x6a, extendPacket0 0x1a, extendPacket0 0x10a4⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0xa, extendPacket0 0x1980⟩], [
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨1, 4, extendPacket0 0x1801⟩,
      ⟨3, 4, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5, extendPacket0 0x15, extendPacket0 0x210c⟩,
      ⟨extendPacket0 0x5e, extendPacket0 0x1e, extendPacket0 0x408c⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x6180⟩], [
      ⟨0, 2, extendPacket0 0x2208⟩,
      ⟨0, 4, extendPacket0 0x51d6⟩,
      ⟨1, 2, extendPacket0 0x2208⟩,
      ⟨1, 4, extendPacket0 0x13f5⟩,
      ⟨2, 3, extendPacket0 0x2208⟩,
      ⟨2, 4, extendPacket0 0x2222⟩,
      ⟨3, 4, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x21, extendPacket0 0x21, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x61, extendPacket0 0x31, extendPacket0 0x1414⟩,
      ⟨extendPacket0 0x31, extendPacket0 0x11, extendPacket0 0x505⟩], [
      ⟨0, 4, extendPacket0 0x120b⟩,
      ⟨0, 5, extendPacket0 0x601⟩,
      ⟨4, 5, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc6, extendPacket0 0x26, extendPacket0 0x2112⟩,
      ⟨extendPacket0 0x86, extendPacket0 0x36, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0xd6, extendPacket0 0x16, extendPacket0 0x210c⟩], [
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2222⟩,
      ⟨2, 5, extendPacket0 0x2208⟩,
      ⟨4, 5, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe9, extendPacket0 0x39, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x69, extendPacket0 0xb9, extendPacket0 0x891⟩,
      ⟨extendPacket0 0x3a, extendPacket0 0x3a, extendPacket0 0x1980⟩], [
      ⟨0, 3, extendPacket0 0x1d4⟩,
      ⟨0, 7, extendPacket0 0x1801⟩,
      ⟨1, 3, extendPacket0 0x1d4⟩,
      ⟨1, 7, extendPacket0 0x1801⟩,
      ⟨3, 7, extendPacket0 0x1d4⟩,
      ⟨5, 7, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0xc9, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0xc1, extendPacket0 0xe1, extendPacket0 0x2850⟩,
      ⟨extendPacket0 0x29, extendPacket0 0xa9, extendPacket0 0x891⟩], [
      ⟨0, 5, extendPacket0 0x120b⟩,
      ⟨0, 6, extendPacket0 0x120b⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨1, 5, extendPacket0 0x1221⟩,
      ⟨1, 6, extendPacket0 0x1801⟩,
      ⟨2, 3, extendPacket0 0x2222⟩,
      ⟨2, 5, extendPacket0 0x2222⟩,
      ⟨3, 5, extendPacket0 0x1d4⟩,
      ⟨3, 6, extendPacket0 0x1d4⟩,
      ⟨5, 6, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5c, extendPacket0 0xcc, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0x84, extendPacket0 0xe4, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x6c, extendPacket0 0xac, extendPacket0 0x4b0⟩], [
      ⟨0, 5, extendPacket0 0x140a⟩,
      ⟨0, 6, extendPacket0 0x140a⟩,
      ⟨1, 5, extendPacket0 0x1221⟩,
      ⟨1, 6, extendPacket0 0x1221⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 5, extendPacket0 0x2a⟩,
      ⟨3, 5, extendPacket0 0x1d4⟩,
      ⟨3, 6, extendPacket0 0x1d4⟩,
      ⟨5, 6, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd9, extendPacket0 0x59, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x59, extendPacket0 0xd9, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x3e, extendPacket0 0x5e, extendPacket0 0x6180⟩], [
      ⟨0, 1, extendPacket0 0x1e00⟩,
      ⟨0, 2, extendPacket0 0x6600⟩,
      ⟨0, 3, extendPacket0 0x1d4⟩,
      ⟨0, 7, extendPacket0 0x1801⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0x1d4⟩,
      ⟨1, 7, extendPacket0 0x1420⟩,
      ⟨2, 3, extendPacket0 0x1d4⟩,
      ⟨2, 7, extendPacket0 0x2423⟩,
      ⟨3, 7, extendPacket0 0x1d4⟩,
      ⟨6, 7, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1c, extendPacket0 0xdc, extendPacket0 0x4c8⟩,
      ⟨extendPacket0 0xc4, extendPacket0 0xf4, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x2c, extendPacket0 0xbc, extendPacket0 0x4b0⟩], [
      ⟨0, 5, extendPacket0 0x140a⟩,
      ⟨0, 6, extendPacket0 0x140a⟩,
      ⟨1, 5, extendPacket0 0x1221⟩,
      ⟨1, 6, extendPacket0 0x1221⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 5, extendPacket0 0x2a⟩,
      ⟨3, 5, extendPacket0 0x1d4⟩,
      ⟨3, 6, extendPacket0 0x1d4⟩,
      ⟨5, 6, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc9, extendPacket0 0x69, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x49, extendPacket0 0xe9, extendPacket0 0x891⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x6a, extendPacket0 0x1980⟩], [
      ⟨0, 3, extendPacket0 0x1d4⟩,
      ⟨0, 7, extendPacket0 0x1801⟩,
      ⟨1, 3, extendPacket0 0x1d4⟩,
      ⟨1, 7, extendPacket0 0x1801⟩,
      ⟨3, 7, extendPacket0 0x1d4⟩,
      ⟨5, 7, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2e, extendPacket0 0x6e, extendPacket0 0x2112⟩,
      ⟨extendPacket0 0x6e, extendPacket0 0x7e, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0xed, extendPacket0 0x5d, extendPacket0 0x210c⟩], [
      ⟨0, 2, extendPacket0 0x2208⟩,
      ⟨0, 4, extendPacket0 0x1d4⟩,
      ⟨1, 2, extendPacket0 0x2208⟩,
      ⟨1, 4, extendPacket0 0x1fe⟩,
      ⟨2, 4, extendPacket0 0x2222⟩,
      ⟨2, 5, extendPacket0 0x2208⟩,
      ⟨4, 5, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd2, extendPacket0 0x72, extendPacket0 0x942⟩,
      ⟨extendPacket0 0x81, extendPacket0 0xf1, extendPacket0 0x2850⟩,
      ⟨extendPacket0 0xe6, extendPacket0 0x76, extendPacket0 0x2112⟩], [
      ⟨0, 1, extendPacket0 0x1e00⟩,
      ⟨0, 2, extendPacket0 0x3602⟩,
      ⟨0, 5, extendPacket0 0x1d4⟩,
      ⟨0, 6, extendPacket0 0x1d4⟩,
      ⟨1, 2, extendPacket0 0x3003⟩,
      ⟨1, 5, extendPacket0 0x1d4⟩,
      ⟨1, 6, extendPacket0 0x1d4⟩,
      ⟨1, 7, extendPacket0 0xc21⟩,
      ⟨2, 5, extendPacket0 0x1d4⟩,
      ⟨2, 7, extendPacket0 0x2423⟩,
      ⟨5, 7, extendPacket0 0x1d4⟩,
      ⟨6, 7, extendPacket0 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x89, extendPacket0 0x79, extendPacket0 0x1414⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0xfc, extendPacket0 0x4b0⟩,
      ⟨extendPacket0 0x5a, extendPacket0 0x7a, extendPacket0 0x10a4⟩], [
      ⟨0, 1, extendPacket0 0x1420⟩,
      ⟨0, 2, extendPacket0 0x1420⟩,
      ⟨0, 4, extendPacket0 0x1d4⟩,
      ⟨0, 5, extendPacket0 0x1d4⟩,
      ⟨0, 7, extendPacket0 0x140a⟩,
      ⟨1, 2, extendPacket0 0x1221⟩,
      ⟨1, 3, extendPacket0 0x1d4⟩,
      ⟨1, 4, extendPacket0 0x1d4⟩,
      ⟨1, 7, extendPacket0 0x1420⟩,
      ⟨2, 3, extendPacket0 0x1d4⟩,
      ⟨2, 5, extendPacket0 0x1d4⟩,
      ⟨3, 7, extendPacket0 0x1d4⟩,
      ⟨5, 7, extendPacket0 0x1d4⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xfc, extendPacket0 0x1c, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x6f, extendPacket0 0xf, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xd3, extendPacket0 0x3, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x4408⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x24, extendPacket0 0x34, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xf7, extendPacket0 0x37, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x2b, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x4408⟩,
      ⟨0, 4, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x4, extendPacket0 0x64, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x4f, extendPacket0 0x5f, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xf3, extendPacket0 0x53, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x140a⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨0, 5, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2a⟩,
      ⟨2, 5, extendPacket0 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xd, extendPacket0 0x9d, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x46, extendPacket0 0xa6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xfa, extendPacket0 0xaa, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x140a⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨0, 5, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2a⟩,
      ⟨2, 5, extendPacket0 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x2d, extendPacket0 0xcd, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0xfe, extendPacket0 0xce, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x2, extendPacket0 0xd2, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 3, extendPacket0 0x4408⟩,
      ⟨0, 4, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xf5, extendPacket0 0xe5, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x66, extendPacket0 0xf6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x52, extendPacket0 0xf2, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x5028⟩,
      ⟨0, 2, extendPacket0 0x4408⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xbc, extendPacket0 0xc, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xb7, extendPacket0 0x27, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xb3, extendPacket0 0x43, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 5, extendPacket0 0x120b⟩,
      ⟨0, 6, extendPacket0 0x4209⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨1, 5, extendPacket0 0x2a⟩,
      ⟨1, 6, extendPacket0 0xa0a⟩,
      ⟨2, 3, extendPacket0 0x2222⟩,
      ⟨2, 5, extendPacket0 0x2222⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xd0, extendPacket0 0xa0, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x8b, extendPacket0 0xab, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xbf, extendPacket0 0xaf, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨2, 3, extendPacket0 0x2222⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x68, extendPacket0 0xc8, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xbb, extendPacket0 0xcb, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xcf, extendPacket0 0xdf, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 4, extendPacket0 0x4209⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 4, extendPacket0 0xa0a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xb0, extendPacket0 0xe0, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xeb, extendPacket0 0xeb, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xdf, extendPacket0 0xef, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5a08⟩,
      ⟨0, 2, extendPacket0 0x6001⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x2802⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨2, 3, extendPacket0 0x2222⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x9e, extendPacket0 0x8e, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x9b, extendPacket0 0x9b, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0x45, extendPacket0 0x5, extendPacket0 0xc21⟩], [
      ⟨0, 1, extendPacket0 0x1801⟩,
      ⟨0, 2, extendPacket0 0x601⟩,
      ⟨0, 3, extendPacket0 0x601⟩,
      ⟨0, 4, extendPacket0 0x601⟩,
      ⟨0, 7, extendPacket0 0x601⟩,
      ⟨1, 2, extendPacket0 0x1221⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨1, 4, extendPacket0 0x1221⟩,
      ⟨1, 7, extendPacket0 0xc21⟩,
      ⟨2, 7, extendPacket0 0x601⟩,
      ⟨4, 7, extendPacket0 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x90, extendPacket0 0xb0, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x95, extendPacket0 0xa5, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0xcd, extendPacket0 0xd, extendPacket0 0xc21⟩], [
      ⟨0, 1, extendPacket0 0x1e00⟩,
      ⟨0, 3, extendPacket0 0x601⟩,
      ⟨0, 5, extendPacket0 0x601⟩,
      ⟨0, 7, extendPacket0 0x601⟩,
      ⟨1, 2, extendPacket0 0x1801⟩,
      ⟨1, 3, extendPacket0 0xa20⟩,
      ⟨1, 4, extendPacket0 0x1801⟩,
      ⟨1, 5, extendPacket0 0xa20⟩,
      ⟨1, 7, extendPacket0 0xc21⟩,
      ⟨2, 7, extendPacket0 0x601⟩,
      ⟨4, 7, extendPacket0 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xaa, extendPacket0 0x8a, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0xaf, extendPacket0 0x9f, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0xa7, extendPacket0 0x17, extendPacket0 0x2409⟩], [
      ⟨0, 2, extendPacket0 0x6600⟩,
      ⟨0, 3, extendPacket0 0x601⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨0, 7, extendPacket0 0x601⟩,
      ⟨1, 4, extendPacket0 0x1221⟩,
      ⟨2, 3, extendPacket0 0x2208⟩,
      ⟨2, 4, extendPacket0 0x2222⟩,
      ⟨2, 7, extendPacket0 0x2208⟩,
      ⟨4, 7, extendPacket0 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xa0, extendPacket0 0xd0, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0xa5, extendPacket0 0xc5, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x8d, extendPacket0 0x1d, extendPacket0 0x2409⟩], [
      ⟨0, 2, extendPacket0 0x6600⟩,
      ⟨0, 3, extendPacket0 0x601⟩,
      ⟨0, 4, extendPacket0 0x5603⟩,
      ⟨0, 6, extendPacket0 0x601⟩,
      ⟨0, 7, extendPacket0 0x601⟩,
      ⟨1, 4, extendPacket0 0x1221⟩,
      ⟨2, 3, extendPacket0 0x2208⟩,
      ⟨2, 4, extendPacket0 0x2a⟩,
      ⟨2, 6, extendPacket0 0x2208⟩,
      ⟨2, 7, extendPacket0 0x2208⟩,
      ⟨4, 7, extendPacket0 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x72, extendPacket0 0xa2, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x77, extendPacket0 0xb7, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x74, extendPacket0 0x14, extendPacket0 0x2828⟩], [
      ⟨0, 1, extendPacket0 0x4422⟩,
      ⟨0, 2, extendPacket0 0x2a⟩,
      ⟨0, 4, extendPacket0 0x140a⟩,
      ⟨0, 7, extendPacket0 0xa0a⟩,
      ⟨1, 2, extendPacket0 0x602b⟩,
      ⟨1, 4, extendPacket0 0x120b⟩,
      ⟨1, 5, extendPacket0 0xa20⟩,
      ⟨1, 7, extendPacket0 0xc21⟩,
      ⟨2, 4, extendPacket0 0x2222⟩,
      ⟨2, 5, extendPacket0 0x2208⟩,
      ⟨2, 7, extendPacket0 0x2208⟩,
      ⟨4, 7, extendPacket0 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x73, extendPacket0 0xd3, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x76, extendPacket0 0xc6, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x25, extendPacket0 0x2828⟩], [
      ⟨0, 1, extendPacket0 0x4422⟩,
      ⟨0, 2, extendPacket0 0x2a⟩,
      ⟨0, 4, extendPacket0 0x140a⟩,
      ⟨0, 7, extendPacket0 0xa0a⟩,
      ⟨1, 2, extendPacket0 0x602b⟩,
      ⟨1, 4, extendPacket0 0x120b⟩,
      ⟨1, 5, extendPacket0 0xa20⟩,
      ⟨1, 6, extendPacket0 0xa20⟩,
      ⟨1, 7, extendPacket0 0xc21⟩,
      ⟨2, 4, extendPacket0 0x2222⟩,
      ⟨2, 5, extendPacket0 0x2208⟩,
      ⟨2, 6, extendPacket0 0x2208⟩,
      ⟨2, 7, extendPacket0 0x2208⟩,
      ⟨4, 7, extendPacket0 0x601⟩]⟩]⟩

private theorem packet0_ok : packet0.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet0 = true)

private def block0 : Section.Block 4 2119 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

private theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

private def extendPacket1 := widen 8 5 0

private def packet1 : Section.Packet :=
  ⟨5, masks 8 5 [0xd100d100d100d100d100d100d1001100d100e100e1006100e100b100610011004100a100d10011004100d10091007100f10041003100e100a1006100a10011, 0xb200b200b200b200b200b200b200c2003200c200b200320032009200a200d20062008200f2005200920042004200b20032006200e20062006200b200c20032, 0x140014001400140014001400140034001400140014001400140034004400340034004400340034001400140014001400140034001400440044001400140054, 0x180018001800180018001800180018003800180018001800180048001800180038003800380038003800380038001800180048003800180018001800180038], 4, ![
    ⟨extendPacket1 0xa100a100a100a100a100a100a100f9004100c000c2001e00a200f900180079009c001800f1007100aa00a900a900a10041001400a900180018001e00fc0071, extendPacket1 0x2b112b112b112b112b112b112b11558154517f041962618a182255817f942b8179ec7f942a01540167a2549154912b115451786c54917f947f94618a78ac5401⟩,
    ⟨extendPacket1 0x2200220022002200220022002200c0002a0021004100410041007a00a100c0002e0029007200ac002800280028003c003c00a600420099009900a10021002a, extendPacket1 0x66226622662266226622662266227f0419a2551154515451545118b22b117f0461da2a91673279bc7fc47fc47fc407a807a8605a676254c154c12b11551119a2⟩,
    ⟨extendPacket1 0x7c007c007c007c007c007c007c004200c000a200a000fc00c00048009a00420071005c005c00c2004100c20042006200a200f900c0006400a2007c00a20044, extendPacket1 0x6ac06ac06ac06ac06ac06ac06ac67627f0418227e4478ac7f047e8467f26762540106e806e819625451196267626726182255817f047938182206ac1822797c⟩,
    ⟨extendPacket1 0xe000e000e000e000e000e000e000e400b400dc00dc008000bc00dc00e400e4008000aa00c0008000b400b400b400e000c0008000b400a200e400e000e00080, extendPacket1 0x7f407f407f407f407f407f407f400738062878e878e87e0079a878e8073807387e0067a27f047e000628062806287f407f047e000628182207387f407f407e00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8300830083008300830083008300c00041002100c2004100410048008200c0002e0018008300dd0028002800280062004100ed004200810081001e00830044, extendPacket1 0x30003000300030003000300030002000100020001000200020004000500020002000100030003000200020002000400010005000200030003000100060004, extendPacket1 0x44224422442244224422442244226600441144110942505044111e0018063300410a4c804411092478004b007800442214412409066022110a14410a48033048⟩,
      ⟨extendPacket1 0x5e005e005e005e005e005e005e0039002a0083004100e2006200320023004200ed005c005c00c200820081008100410081004b006900640023006200e0001f, extendPacket1 0x60006000600060006000600060003000200060002000500050006000700040005000400040004000300030003000900090007000500040007000500080007, extendPacket1 0x6006600660066006600660066006280508a24830144118066006222212122222090904c804c8112218600a410a41144122444803028528280033600678003048⟩,
      ⟨extendPacket1 0x410041004100410041004100410042006b00dc006200c1008100dc00e4003b005f0044002e006e004100c2004200dc0062008000820023006500dd00630044, extendPacket1 0x90009000900090009000900090004000300080005000a00060008000800050006000500060006000400040004000a000c00080006000b000b0006000e0004, extendPacket1 0x1441144114411441144114411441424204b01860660028500055282806180483300300784092600650500942424250280606660000660033002d210c30030000⟩,
      ⟨extendPacket1 0x63006300630063006300630063008200c0001c00230062001e0025004500e40080008300df008000eb006b00eb001f00230026002b00de0046001e00830044, extendPacket1 0xb000b000b000b000b000b000b0006000400090007000d00090009000a00080008000a00070008000500050005000f000d000a0007000d000c000100060004, extendPacket1 0x300330033003300330033003300300664b0004c803032222208a24090c21052878004830004b7800303048033003004b30030a0a04830a0a0a0a000000000000⟩,
      ⟨extendPacket1 0x3d003d003d003d003d003d003d00e400df003d00dc003d005f005f005d005d002e0018008300dd0028002800280062004100ed004200810081001e00830044, extendPacket1 0xd000d000d000d000d000d000d0008000b000b0008000e000b000b000b000b0002000100030003000200020002000400010005000200030003000100060004, extendPacket1 0x2d002d002d002d002d002d002d0528030310897800422404c83003002d10890000000000000000000000000000000000000000000000000000000000000000⟩,
      ⟨extendPacket1 0x1f001f001f001f001f001f001f00dd0041002100c2004100410048008200c0002e0018008300dd0028002800280062004100ed004200810081001e00830044, extendPacket1 0xf000f000f000f000f000f000f000b000100020001000200020004000500020002000100030003000200020002000400010005000200030003000100060004, extendPacket1 0x4b004b004b004b004b004b004b0909000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x4042404240424042404240424042640e14b30c0b514f2208546c100f1e1f368361094c18441a5b246c2042097e0129490300120b178322080210210061405024⟩,
      ⟨0, 2, extendPacket1 0x306030603060306030603060306410853085028250b78240126140a0a1522a33b010479204f000064704043544b014b10073c08010622080a93410f7800226a⟩,
      ⟨0, 3, extendPacket1 0x2204220422042204220422042204040f10070562180142071103140a0a3f00ab7800489900005002000000000000140a1547780000000ab90a8f000059230000⟩,
      ⟨1, 2, extendPacket1 0x626c626c626c626c626c626c626c02661b2110344643142e405d2aa3002a0501120b042464dd7326044a01402641652a06015603166c00000883000e00006049⟩,
      ⟨1, 3, extendPacket1 0x1641164116411641164116411641090b1007018d40420a5410ec28a7002a140a00000000000028020000000000001c610000060f000000af0099000018010000⟩,
      ⟨2, 3, extendPacket1 0x16701670167016701670167016701250320082420430c052423208300000125000000a5000000000000000000004042200414040000002a002a000000260000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x22002200220022002200220022001d008100c00083001e00e30083001800df00c300290043001f006900ea006a00c300e3001400eb0018001800c300dd00ee, extendPacket1 0x200020002000200020002000200090005000100030001000300030001000d00070002000b000700060006000600050005000100030001000100070003000e, extendPacket1 0x6600660066006600660066006600108922441e0048036180480300334c80004b442208910033140a0a14422410a448034803304833004c804c804803002d0c0c⟩,
      ⟨extendPacket1 0xdd00dd00dd00dd00dd00dd00dd005f00ea00e100e1005f00c000cb003b001f001c006d006d005d00c3001d001d00e000df005f00c0003b003b00e0003d0035, extendPacket1 0x5000500050005000500050005000d0006000300060003000400070006000f00090007000d000b0007000900090008000700060004000a00060008000b0005, extendPacket1 0x2d002d002d002d002d002d002d0010892222280528050483780000334c80004b02a81089002d50280c124209108978000303304833004c804c807800002d0c0c⟩,
      ⟨extendPacket1 0xe000e000e000e000e000e000e0001d00350062005f008000230083001800df003200ee00ee0042003600350035002300c0001400eb00180018005f00dd00ee, extendPacket1 0x80008000800080008000800080009000d0005000b0008000700030001000d000b000d000e000c000b000b000b000d00080001000300010001000b0003000e, extendPacket1 0x4b004b004b004b004b004b004b000000002d060630036600300300000000000006061818001e44220606002d002d30034b000000000000000000300300000000⟩,
      ⟨extendPacket1 0x22002200220022002200220022001d001f0043003d00df00e30083001800df006d00290043001f006900ea006a00c300e3001400eb0018001800c300dd00ee, extendPacket1 0x20002000200020002000200020009000f0007000e000b000300030001000d000d0002000b000700060006000600050005000100030001000100070003000e, extendPacket1 0x4b3003500503030000000000000000408c000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x26642664266426642664266426640000006b080e44080184580c0c844c1205010024189b093b44220804424f148f00000727604937045c90548a684019401e00⟩,
      ⟨0, 2, extendPacket1 0x2b222b222b222b222b222b222b2200812208260d1c6100002802088144910d0450ae09b3202d5002069640ec142068404c247242140a10a05c0940420000000c⟩,
      ⟨0, 3, extendPacket1 0x900090009000900090009000900000010460000204367020000000000000000502818b10106140606874080108018014408000000004ca900005002112c1406⟩,
      ⟨1, 2, extendPacket1 0x60106010601060106010601060111202208100f40420000600104b2089c09624406008f203f002a00860085068400000e07500c27011096188408410000000c⟩,
      ⟨1, 3, extendPacket1 0x42054205420542054205420542052123112b000040420601000000000000002a060f00000805002a008602cf020e00000f210000000000000000180118011801⟩,
      ⟨2, 3, extendPacket1 0x210901060000202600000000000000000000140401890000002600000260022450020920000000000000000000000000000c⟩]⟩]⟩

private theorem packet1_ok : packet1.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet1 = true)

private def block1 : Section.Block 4 2119 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

private theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

private def extendPacket2 := widen 8 3 0

private def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0xa100510041004100a1009100210091, 0x560032003600620082002600360032, 0xa0014000a00340014000a000a0014], 5, ![
    ⟨extendPacket2 0x4a0088002a00880008002a001a0008, extendPacket2 0x18e2018019a201807f8019a219f27f80⟩,
    ⟨extendPacket2 0xa000410014001400400011004000c1, extendPacket2 0x7e445451786c786c0104554101042a51⟩,
    ⟨extendPacket2 0x7100a2003000a60021004000710022, extendPacket2 0x540118220050605a5511010454016622⟩,
    ⟨extendPacket2 0x50007400710071005400b400540040, extendPacket2 0x110792c540154017968062879680104⟩,
    ⟨extendPacket2 0xb400800080008000a200d0008000b4, extendPacket2 0x6287e007e007e0018227f107e000628⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1a0041002a00140008006a005a0081, extendPacket2 0x9000200010002000100050003000a, extendPacket2 0x1980505008a260605500180600662805⟩,
      ⟨extendPacket2 0x21006b0024002e0061000e000e00d6, extendPacket2 0xc0007000600050006001d000b001c, extendPacket2 0x55000033502861805005018601866006⟩,
      ⟨extendPacket2 0x810035006b003a0069002a001a0017, extendPacket2 0xe000a000d0007000700010001001e, extendPacket2 0x280528284c8001860285198001e04803⟩,
      ⟨extendPacket2 0x5e001f00800065005c006a005a0081, extendPacket2 0x13000f0010000a000900050003000a, extendPacket2 0x6006004b1e00002d02a8000000000000⟩,
      ⟨extendPacket2 0xe0080008e00d7001c006a005a0081, extendPacket2 0x1b00100017000c000b00050003000a, extendPacket2 0x18678000a0a004b0528000000000000⟩,
      ⟨extendPacket2 0x350041002a00140008006a005a0081, extendPacket2 0x1e000200010002000100050003000a, extendPacket2 0x5050000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x6c880050182b618f578e000000c8630e⟩,
      ⟨0, 2, extendPacket2 0x1c60000012a3000e5b8518a90000212d⟩,
      ⟨0, 3, extendPacket2 0x46002a5aa000000280008200820000⟩,
      ⟨0, 4, extendPacket2 0xc40000062700000000008200002b27⟩,
      ⟨1, 2, extendPacket2 0x644a1e500000224e00000000000008ab⟩,
      ⟨1, 3, extendPacket2 0x6047364344224265002a000001240184⟩,
      ⟨1, 4, extendPacket2 0x60475002062b000000000000000002a1⟩,
      ⟨2, 3, extendPacket2 0x182b000042070d86032500000184⟩,
      ⟨2, 4, extendPacket2 0x4270c21060100000000030f00000000⟩,
      ⟨3, 4, extendPacket2 0x2423140600000000000000000184⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xea0022003e00ed0083008f00da005f, extendPacket2 0x300140003000b0014000b00130017, extendPacket2 0x42242222208a24090c21424242243480⟩,
      ⟨extendPacket2 0x140063001a004b008b00eb00e50008, extendPacket2 0x1200160005000f00150013001e0001, extendPacket2 0x6060300310c248031221030342243480⟩,
      ⟨extendPacket2 0xd1003d006500080048001100da005f, extendPacket2 0x6001b000a00110003000200130017, extendPacket2 0x2244002d240966001e00414100000000⟩,
      ⟨extendPacket2 0xea0056004100260083008f00da005f, extendPacket2 0x3001c000c00140014000b00130017, extendPacket2 0x120c14410a0a0000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x4005120760db18011e00416d01243288⟩,
      ⟨0, 2, extendPacket2 0x12210082000e170700004f0c3ea9⟩,
      ⟨0, 3, extendPacket2 0xc502414040526011701240000⟩,
      ⟨0, 4, extendPacket2 0x2600000000006011e00002a060134a3⟩,
      ⟨1, 2, extendPacket2 0x224e12070000120b00000000010e0e80⟩,
      ⟨1, 3, extendPacket2 0x242f247b3c080000426201240000⟩,
      ⟨1, 4, extendPacket2 0x60010000000078000000030f00000000⟩,
      ⟨2, 3, extendPacket2 0x122d060156030d86000044220000⟩,
      ⟨2, 4, extendPacket2 0x60f000000000a0a0000⟩,
      ⟨3, 4, extendPacket2 0x601000014040000032506010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3b00c90014005f00cb00c100eb001f, extendPacket2 0x500030002000d001700120015001f, extendPacket2 0x48031111780030032121285000333480⟩,
      ⟨extendPacket2 0xcb002a005b00c30035001f006b0048, extendPacket2 0xf00050009000e000e001f00050009, extendPacket2 0x30031122480348032121304800333480⟩,
      ⟨extendPacket2 0x4400e3004f008000cb002400eb001f, extendPacket2 0x1a0006000b00100017001c0015001f, extendPacket2 0x78000033300378000000181800000000⟩], [
      ⟨0, 1, extendPacket2 0x6c0a0011280222080000184000003288⟩,
      ⟨0, 2, extendPacket2 0x1c0c00260000000e090718011e003ea9⟩,
      ⟨0, 3, extendPacket2 0x80600005a04120528020b1d00000000⟩,
      ⟨0, 4, extendPacket2 0x180100000000000028282208143234a3⟩,
      ⟨1, 2, extendPacket2 0x60015013000028020000105200000e80⟩,
      ⟨1, 3, extendPacket2 0x440801a260013a090000034e00000000⟩,
      ⟨1, 4, extendPacket2 0x60010000000078000000021800000000⟩,
      ⟨2, 3, extendPacket2 0x40d43810000500c0907000000000000⟩,
      ⟨2, 4, extendPacket2 0x18d201018010000⟩,
      ⟨3, 4, extendPacket2 0x8a0201000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xdf00d6000e003200d7003500ce0035, extendPacket2 0x1d000c00070016001c001e0019001a, extendPacket2 0x4b410a210c4224004b09090c122424⟩,
      ⟨extendPacket2 0x2f005e005500e500df00cf002b0062, extendPacket2 0x17000d000e001a001d000f0007000c, extendPacket2 0x1089208a002d4224004b09090c122424⟩,
      ⟨extendPacket2 0x4a000800db003200d7003500ce0035, extendPacket2 0x1001100190016001c001e0019001a, extendPacket2 0x10c26180212100000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0xa85002432d00000000013d18132706⟩,
      ⟨0, 2, extendPacket2 0x82138313050000090700000a322d0c⟩,
      ⟨0, 3, extendPacket2 0x2a01885d210000056e021818130000⟩,
      ⟨0, 4, extendPacket2 0x10c3018415040000002a0a2018132706⟩,
      ⟨1, 2, extendPacket2 0x104114202222002400000000140a0a20⟩,
      ⟨1, 3, extendPacket2 0x44b4422242f0a2e0000023200000184⟩,
      ⟨1, 4, extendPacket2 0x2a5002242300000000030f00000000⟩,
      ⟨2, 3, extendPacket2 0x40d6001120744080d86000014200184⟩,
      ⟨2, 4, extendPacket2 0x14200000060100000000140a02a1⟩,
      ⟨3, 4, extendPacket2 0x2a242318010a040000002a00000184⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xfe004900c100df0054009e005400e3, extendPacket2 0x110013001c001d0008000900080006, extendPacket2 0x140a0a412850480348481e0078004803⟩,
      ⟨extendPacket2 0xc5001700eb0043009f00e5003f00eb, extendPacket2 0x14001e001d001e001f000e000d0007, extendPacket2 0x50284b00303030030a41122130033003⟩,
      ⟨extendPacket2 0x6b00fc00aa00b2003d003b00bf00bc, extendPacket2 0xd000900110006000f0003001d0011, extendPacket2 0x442250286600180642090c2148037800⟩,
      ⟨extendPacket2 0xfe009700b000ba0054009e005400e3, extendPacket2 0x11000e001400170008000900080006, extendPacket2 0x1441780060060000000000000000⟩,
      ⟨extendPacket2 0xfe00f4009a00df0054009e005400e3, extendPacket2 0x1100180015001d0008000900080006, extendPacket2 0x528066000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x5028444500003a074803180100007e01⟩,
      ⟨0, 2, extendPacket2 0x2a180100540000410400001420720a⟩,
      ⟨0, 3, extendPacket2 0x2a002a5a041205056e0a2060010000⟩,
      ⟨0, 4, extendPacket2 0x2a0601000000000a2000000c0b7800⟩,
      ⟨1, 2, extendPacket2 0x140a0041600150020000101300000e80⟩,
      ⟨1, 3, extendPacket2 0x440815c300723a090048060100000000⟩,
      ⟨1, 4, extendPacket2 0x442244450000180f0000000000000000⟩,
      ⟨2, 3, extendPacket2 0x5b800000500c0dce023222220000⟩,
      ⟨2, 4, extendPacket2 0x2a06010601000e018d000048030000⟩,
      ⟨3, 4, extendPacket2 0x62b0000000001c5000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x8f00c100e5006d001400de00140075, extendPacket2 0x150012001a001b000a000d000a0012, extendPacket2 0x42092211500550281860140a78002828⟩,
      ⟨extendPacket2 0x6500eb00cf00570097006400b100de, extendPacket2 0x160017001b001c001e00180016001d, extendPacket2 0x24090033480348481441502828050a0a⟩,
      ⟨extendPacket2 0xa000de00be009c00c300fa00310022, extendPacket2 0x2001d001300030016001100060004, extendPacket2 0x66000a0a180618600c21442250052222⟩,
      ⟨extendPacket2 0x8f007400e5006d001400de00140075, extendPacket2 0x150008001a001b000a000d000a0012, extendPacket2 0x2828000000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x502814174205484b0000412c00002802⟩,
      ⟨0, 2, extendPacket2 0x10411801000000001106002a00002802⟩,
      ⟨0, 3, extendPacket2 0x2a182700000526002a18010a0a⟩,
      ⟨0, 4, extendPacket2 0x20c060100000000112c112e19252208⟩,
      ⟨1, 2, extendPacket2 0x76410a17000018490000140a00000000⟩,
      ⟨1, 3, extendPacket2 0x222200265a6a0000442200000000⟩,
      ⟨1, 4, extendPacket2 0x662a0a06000018630000050e010e002a⟩,
      ⟨2, 3, extendPacket2 0x2a0000500c0965002a6600002a⟩,
      ⟨2, 4, extendPacket2 0xa2000000000000000001801002a⟩,
      ⟨3, 4, extendPacket2 0x2208000000000965002a2423002a⟩]⟩]⟩

private theorem packet2_ok : packet2.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet2 = true)

private def block2 : Section.Block 4 2119 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩

private theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true

private def extendPacket3 := widen 8 0 0

private def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x71, 0x32, 0x14], 5, ![
    ⟨extendPacket3 0x88, extendPacket3 0x180⟩,
    ⟨extendPacket3 0x41, extendPacket3 0x5451⟩,
    ⟨extendPacket3 0x34, extendPacket3 0x7828⟩,
    ⟨extendPacket3 0xe2, extendPacket3 0x1926⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x7e00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x41, extendPacket3 0x2, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0xc9, extendPacket3 0x3, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0xe2, extendPacket3 0x8, extendPacket3 0x1122⟩,
      ⟨extendPacket3 0xd6, extendPacket3 0xc, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0x3c, extendPacket3 0x15, extendPacket3 0x528⟩], [
      ⟨0, 1, extendPacket3 0x141b⟩,
      ⟨0, 2, extendPacket3 0x2a⟩,
      ⟨1, 2, extendPacket3 0x5002⟩,
      ⟨1, 3, extendPacket3 0x5180⟩,
      ⟨1, 4, extendPacket3 0x140a⟩,
      ⟨2, 3, extendPacket3 0x2a⟩,
      ⟨2, 4, extendPacket3 0x140a⟩,
      ⟨3, 4, extendPacket3 0x1a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6a, extendPacket3 0x9, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x5e, extendPacket3 0xd, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0xea, extendPacket3 0x19, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0xde, extendPacket3 0x1d, extendPacket3 0xa0a⟩], [
      ⟨0, 2, extendPacket3 0x182⟩,
      ⟨1, 2, extendPacket3 0x1420⟩,
      ⟨1, 3, extendPacket3 0x5028⟩,
      ⟨2, 3, extendPacket3 0x5180⟩,
      ⟨2, 4, extendPacket3 0x2e29⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x80, extendPacket3 0x10, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x23, extendPacket3 0x1a, extendPacket3 0x3030⟩,
      ⟨extendPacket3 0x2b, extendPacket3 0xb, extendPacket3 0x4830⟩], [
      ⟨0, 1, extendPacket3 0x4218⟩,
      ⟨0, 2, extendPacket3 0xa20⟩,
      ⟨1, 2, extendPacket3 0x3602⟩,
      ⟨1, 4, extendPacket3 0x4812⟩,
      ⟨2, 3, extendPacket3 0x7800⟩,
      ⟨2, 4, extendPacket3 0xc21⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x34, extendPacket3 0x4, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x11, extendPacket3 0x2d00⟩,
      ⟨extendPacket3 0xfd, extendPacket3 0x7, extendPacket3 0x528⟩], [
      ⟨0, 2, extendPacket3 0x2828⟩,
      ⟨1, 2, extendPacket3 0x2a⟩,
      ⟨1, 3, extendPacket3 0x5180⟩,
      ⟨1, 4, extendPacket3 0x140a⟩,
      ⟨2, 3, extendPacket3 0x5180⟩,
      ⟨2, 4, extendPacket3 0x3c22⟩,
      ⟨3, 4, extendPacket3 0x1a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xbc, extendPacket3 0x5, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0xf, extendPacket3 0x3048⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x1e, extendPacket3 0x4848⟩], [
      ⟨0, 1, extendPacket3 0x4248⟩,
      ⟨0, 2, extendPacket3 0xa0a⟩,
      ⟨1, 2, extendPacket3 0x3602⟩,
      ⟨1, 4, extendPacket3 0x4842⟩,
      ⟨2, 3, extendPacket3 0x7800⟩,
      ⟨2, 4, extendPacket3 0xc0b⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x62, extendPacket3 0x18, extendPacket3 0x4422⟩,
      ⟨extendPacket3 0x56, extendPacket3 0x1c, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0xf5, extendPacket3 0x16, extendPacket3 0x5028⟩], [
      ⟨1, 2, extendPacket3 0x4408⟩,
      ⟨1, 3, extendPacket3 0x5028⟩,
      ⟨2, 3, extendPacket3 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x49, extendPacket3 0x13, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x7d, extendPacket3 0x17, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x75, extendPacket3 0x6, extendPacket3 0x2828⟩], [
      ⟨0, 2, extendPacket3 0x29aa⟩,
      ⟨1, 2, extendPacket3 0x1420⟩,
      ⟨1, 3, extendPacket3 0x5028⟩,
      ⟨2, 3, extendPacket3 0x5180⟩,
      ⟨2, 4, extendPacket3 0x2e29⟩]⟩]⟩

private theorem packet3_ok : packet3.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet3 = true)

private def block3 : Section.Block 4 2119 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩

private theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true

private def extendPacket4 := widen 8 6 0

private def packet4 : Section.Packet :=
  ⟨6, masks 8 6 [0x710071007100710071007100710071007100710071007100710071007100710071007100710071007100710071007100710071001100e100210041003100d10071006100310071001100a10091004100a100110011009100b100710021009100e1002100910091002100a10011004100a1004100210041001100f1001100b1, 0x260026002600260026002600260026002600260026002600260026002600260026002600260026002600260026002600260026008200820056008200a200260082008200260082005200d6008200b200820082009200b2009200b200820036002600b20056004200a20082008200820082002600a20056003200b200920032, 0xa000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a00540014000a00140014000a00540014000a00340034000a005400340034003400440054003400340054000a000a0054000a001400540054004400340044000a0014000a0054003400340014], 5, ![
    ⟨extendPacket4 0x6a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a00080008004a00080008002a00080008007a0008008800aa000800080008000800080008000800080008002a00aa0008004a000800080008000800080008002a0008001a0088000800080008, extendPacket4 0x18a618a618a618a618a618a618a618a618a618a618a618a618a618a618a618a618a618a618a618a618a618a618a618a618a618a67f807f8018e27f807f8019a27f807f8018b27f80018067a27f807f807f807f807f807f807f807f807f8019a267a27f8018e27f807f807f807f807f807f8019a27f8019f201807f807f807f80⟩,
    ⟨extendPacket4 0x110011001100110011001100110011001100110011001100110011001100110011001100110011001100110011001100110011007100740014002000a100110071007400110071007100f400710016004000710091007100f100710014007100c00016007100a1001400140011001400100010004000200071007100f100c1, extendPacket4 0x554155415541554155415541554155415541554155415541554155415541554155415541554155415541554155415541554155415401792c786c00442b1155415401792c554154015401072c54011e0a010454012b4154012a015401786c54017f041e0a54012b11786c786c5541786c0014001401040044540154012a012a51⟩,
    ⟨extendPacket4 0x340034003400340034003400340034003400340034003400340034003400340034003400340034003400340034003400340034002000210071003400c200c00034002100340030002400710020003000710040002000220072003000710040009100710020002000f10071002000300021003400a1003400a2003000400034, extendPacket4 0x78287828782878287828782878287828782878287828782878287828782878287828782878287828782878287828782878287828004455115401782819627f047828551178280050783c540100440050540101040044662267320050540101042b415401004400442a01540100440050551178282b1178281822005001047828⟩,
    ⟨extendPacket4 0x500050005000500050005000500050005000500050005000500050005000500050005000500050005000500050005000500050006400600050004100400050005000600040005400c2005000640071005400640064009400400082005000d400b4009400b4004200500050006400710054004100540071004400c200640040, extendPacket4 0x110011001100110011001100110011001100110011001100110011001100110011001100110011001100110011001100110011079380140011054510104011001100140010479681962011079385401796879387938066c01041866011007680628066c0628676201100110793854017968545179685401797c196279380104⟩,
    ⟨extendPacket4 0x80008000800080008000800080008000800080008000800080008000800080008000800080008000800080008000800080008000a200a2008000a200b400b40082009600800082008000e000f2009400f200c200a200d000d400d4009600b000d000d000d000b4009600a200a2009600a2008000c200800080009400c200a2, extendPacket4 0x7e007e007e007e007e007e007e007e007e007e007e007e007e007e007e007e007e007e007e007e007e007e007e007e007e007e00182218227e001822062806281866600a7e0018667e007f401932066c1932196218227f1007680768600a7e507f107f107f100628600a18221822600a18227e0019627e007e00066c19621822⟩], [
    ⟨16, [
      ⟨extendPacket4 0x6a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a006a00db00d6004a003400c2002a003c0008005100640055004a0028001600390039006c0022004800380008002a006a0016004a0042001c00080011000800080041004800510066000800330063, extendPacket4 0x1000100010001000100010001000100010001000100010001000100010001000100010001000100010001000100010001000100130012000100040004000100050001000a000c00060011000500020007000700090004000900050001000100030002000100080003000100020001000100080003000a001c000100120012, extendPacket4 0x8a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a23300600608a250281860198007801980144178002828186052800a0a2a802a8002a822224c802d005500198018060a0a10c2606002a8550014412d0034805050528050051e004c8022223003⟩,
      ⟨extendPacket4 0x5e005e005e005e005e005e005e005e005e005e005e005e005e005e005e005e005e005e005e005e005e005e005e005e005e005e008200de003b003c00ca001100580014002b006c004a00cf0051001e005c006c003b002a0032008a0044005b00510082003b004a005800440019001c006500df00e900d10053004100ee0057, extendPacket4 0x500050005000500050005000500050005000500050005000500050005000500050005000500050005000500050005000500050014001300050005000500020009000a000b000d00090017000600030009000900130005000c0009000a00030006000a000300090009000a00030003000e001d0007001a00160006001d0016, extendPacket4 0x208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a208a18061806048302a8606041414c8028280c1202a808a24b4b5005410a0660061808a211220606222200780483500518064c801860528000780a4104c82409414155002805122144110a0a4803⟩,
      ⟨extendPacket4 0x250025002500250025002500250025002500250025002500250025002500250025002500250025002500250025002500250025008a00c2001a004100e100c00021001c000e001d00e6001a005900380014001d008200d0003a00d4004c006a004f008a006a00c300c6004c0082002c006d00eb001c003400d3004900640008, extendPacket4 0x600060006000600060006000600060006000600060006000600060006000600060006000600060006000600060006000600060015001800090008000a0004000a000b000d000f000c001900070005000a000b00140010000d0010000b0005000f000b0005000e0018000b00140007000f0019000b00040006000700080001, extendPacket4 0x240924092409240924092409240924092409240924092409240924092409240924092409240924092409240924092409240924096006112211224411280578005500052860181089410a1122028507801860108918064b0001860528007818063003422418064803410a00781806019810891111078078000c21089128287800⟩,
      ⟨extendPacket4 0x1f001f001f001f001f001f001f001f001f001f001f001f001f001f001f001f001f001f001f001f001f001f001f001f001f001f00c600ca0021004900e9008f00640041001f008a008000440044004100650024008a008300d400560021003100d000e5005100cb00d20021008a004900080041004800510066000800330063, extendPacket4 0xf000f000f000f000f000f000f000f000f000f000f000f000f000f000f000f000f000f000f000f000f000f000f000f000f000f00180019000c0009000b0013000c000c000f00110010001a000c000c000e000c0015001600100018000c00060010000c0006000f001a000c0015000d000100080003000a001c000100120012, extendPacket4 0x30033003300330033003300330033003300330033003300330033003300330033003300330033003300330033003300330033003410a2222550008915005004b18181441004b22226600601800784411240918180606480303480a0a550005057800502844443003112255000606285000000000000000000000000000000000⟩,
      ⟨extendPacket4 0x80008000800080008000800080008000800080008000800080008000800080008000800080008000800080008000800080008000e600e300d000820082005e006c0049008000c3000800c1004c0049006d005500ce008b005700380008002a006a0016004a0042001c00080011000800080041004800510066000800330063, extendPacket4 0x100010001000100010001000100010001000100010001000100010001000100010001000100010001000100010001000100010001c001c00180012000c0015000d000d001000160011001c000d000d000f000e00190017001600050001000100030002000100080003000100020001000100080003000a001c000100120012, extendPacket4 0x1e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e00001e48034b0018060066208a061820c178004803078022110078089110892409140a300348480000000000000000000000000000000000000000000000000000000000000000000000000000⟩,
      ⟨extendPacket4 0xea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ee00eb00eb008a008a002a003c0008005100640055004a0028001600390039006c0022004800380008002a006a0016004a0042001c00080011000800080041004800510066000800330063, extendPacket4 0x110011001100110011001100110011001100110011001100110011001100110011001100110011001100110011001100110011001d001d001d0013000d000100050001000a000c00060011000500020007000700090004000900050001000100030002000100080003000100020001000100080003000a001c000100120012, extendPacket4 0x222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222220a140303030306060066000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x4223422342234223422342234223422342234223422342234223422342234223422342234223422342234223422342234223422322087d4400001e456905006b4d1228280a59498b0000624b43830f0306010f0508ce7e014b060000146a049b6814500c4c987d0913b1146817030501348200000000180100005d8722087800⟩,
      ⟨0, 2, extendPacket4 0x72887288728872887288728872887288728872887288728872887288728872887288728872887288728872887288728872887288720a420500a446887b0e39ba0d9b3dc3601322080a20602700444b510f051a811e455f2545862d034d12190f641f50021847780000004d121e4529823d8151004408180100004cd00a0a4223⟩,
      ⟨0, 3, extendPacket4 0x2a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a5f3378000a2054d778000000079119c40a20722001824223143a4a853eea3e9016a100004b0628025513000020170a2e0000096e0281551305222802318a1474048000000000145022080000⟩,
      ⟨0, 4, extendPacket4 0xa0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a002a00261e261e2a00000195000000000c21662a078300000000005a0000000002ab33054b060f21000000006001000000000000500c00001e2a0000000014200000186d0000000028025028⟩,
      ⟨1, 2, extendPacket4 0x2a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a00000dc244220000138c41121c800dc044490000782a40690000000000000481000016900b8400001c800517041e0000444e000000001c800000005a00000000000060011e00000000000281⟩,
      ⟨1, 3, extendPacket4 0x120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b120b15820000000000000000000000000000500211290000015a15804680006215840000000000000000000000001103002a00000d88002a00000d82000000000000000000000000158400000000⟩,
      ⟨1, 4, extendPacket4 0x140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a140a00000000442200000000006b00000000500204ab500208400000000000000000002a000000480000000000001801000000000000002a000000000000000000000000004606010000002a0000⟩,
      ⟨2, 3, extendPacket4 0x22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222002a000006011c8000000000000000002222000049ab111700000000158408920000000000000000000000000117002a0000000000000000000000540d8214611384660018010000002a0000⟩,
      ⟨2, 4, extendPacket4 0x24232423242324232423242324232423242324232423242324232423242324232423242324232423242324232423242324232423002a00001207000000002139000000002423002a3003084000000000000000000000000000480000000000000000000000000000000000000000000000004422000024230c210000002a2802⟩,
      ⟨3, 4, extendPacket4 0x8a0000000000000000000000000002a00000000002a0000000000000000000000000000000000000000000000540000180106010000002a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x11001100110011001100110011001100110011001100110011001100110011001100110011001100110011001100110011001100280008005e00610008003b00290021001100540024005e006400260008004800080008000800dc0014004e0081001e001b000800140014000800140018006b00c200650044008300dd006b, extendPacket4 0x20002000200020002000200020002000200020002000200020002000200020002000200020002000200020002000200020002000500010003000a00010003000b00040002000800040003000800060001000500010001000100110002001900160003000700010002000200010002000300090010000e0008000e000f0013, extendPacket4 0x14411441144114411441144114411441144114411441144114411441144114411441144114411441144114411441144114411441528019806006500578000c212a801111144130485028408c1818121278004c802d0034804b0050283048208a2211208a0c2178002828780034804848780048030942002d4848003309090483⟩,
      ⟨extendPacket4 0x3400340034003400340034003400340034003400340034003400340034003400340034003400340034003400340034003400340051001400440069006300ea00150029006b005c00c2002f006c002e0031003100640053002500e4001c0015002b00c600c50081008a00d3005500240083005f00ca00e50017008b0017005f, extendPacket4 0x400040004000400040004000400040004000400040004000400040004000400040004000400040004000400040004000400040006000a000a000b00060005000e00050003000900080007000900070006000600080006001200140003001a00170012000a000600130014000e00060014000d0011001e001e000f001e0017, extendPacket4 0x5028502850285028502850285028502850285028502850285028502850285028502850285028502850285028502850285028502850052828606028053003060624090891442204c81860048304b060185500550028283003090903300660212100332112122128052222480324091818480330034242002d4848003309090483⟩,
      ⟨extendPacket4 0x4f004f004f004f004f004f004f004f004f004f004f004f004f004f004f004f004f004f004f004f004f004f004f004f004f004f0059001c003500e3006b00d1001d00680034002d003b000e001d008a0054006400d5005b002d00ec008a000e0064004c00de0089006700db005d0041008b0080003700650044008300dd006b, extendPacket4 0x700070007000700070007000700070007000700070007000700070007000700070007000700070007000700070007000700070007000b000e001800070006000f00090004000b000b000b000b001300080008000e0007001300150013001d00180019000d000700140015000f000c00150010001c000e0008000e000f0013, extendPacket4 0x4b004b004b004b004b004b004b004b004b004b004b004b004b004b004b004b004b004b004b004b004b004b004b004b004b004b028505280c0c480348030a4110895280502810894803001e1089222228281818002d04834209181822220186282804b01e0050050a0a300310895050300378004b0000000000000000000000⟩,
      ⟨extendPacket4 0x4100410041004100410041004100410041004100410041004100410041004100410041004100410041004100410041004100410044004100c400eb00080065008200c3005f0015001f0021003500e5001c002c00dd00080008002700e7005500ce0035001b000800140014000800140018006b00c200650044008300dd006b, extendPacket4 0xa000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000a000c000c001a001900010016001000160007000e000f000c000e0018000b000d000f00010001001a0014001e0019001c000700010002000200010002000300090010000e0008000e000f0013, extendPacket4 0x4411441144114411441144114411441144114411441144114411441144114411441144114411441144114411441144114411441100781441066030030000002d18064803004b2409004b44110c215028052801980505000000004b00140a002d0a0a052800000000000000000000000000000000000000000000000000000000⟩,
      ⟨extendPacket4 0x2b002b002b002b002b002b002b002b002b002b002b002b002b002b002b002b002b002b002b002b002b002b002b002b002b002b004c0049008e00610008004f008a00cb001100540024005e006400260008004800080008000800dc0014004e0081001e001b000800140014000800140018006b00c200650044008300dd006b, extendPacket4 0xb000b000b000b000b000b000b000b000b000b000b000b000b000b000b000b000b000b000b000b000b000b000b000b000b000b000d000d001b000a00010017001100170002000800040003000800060001000500010001000100110002001900160003000700010002000200010002000300090010000e0008000e000f0013, extendPacket4 0x330033003300330033003300330033003300330033003300330033003300330033003300330033003300330033003300330033007820c10a0a00000000004b06060303000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x150015001500150015001500150015001500150015001500150015001500150015001500150015001500150015001500150015043812828600d784569050c4a06014e0244492581500205110d81500250024408144f329548035302144000002802469e18017d090a206c203d81500278000000000000000000110109050000⟩,
      ⟨0, 2, extendPacket4 0x2a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a00443dc11e0014207b0e0e2d20885bd2002a2100182b41970900725044081801054c20920a201b5b1404119f2a370306000078460a04600134824803710330035a0800000000005600000ea0⟩,
      ⟨0, 3, extendPacket4 0x13b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b143819c400261844000000001e0052820000145000644133143a5002392d0d9d2e03000000005f7900000058212a02b20a20094400000000318a500205225a0848631e00000014760a0a0000⟩,
      ⟨0, 4, extendPacket4 0x1e46782a0000002a1e064b4600000000000000000000727a00000000000000004b2c00003602204808152090000000002802782600000000782a1801002a144c000000002b0d2828⟩,
      ⟨1, 2, extendPacket4 0x5069506950695069506950695069506950695069506950695069506950695069506950695069506950695069506950695069506900000dc2000c0000138c0e071c800dc050690481482940430481000e00000000000016900b8400000000111d000046901013000000001c800000005a00000000000000005a04000000000281⟩,
      ⟨1, 3, extendPacket4 0x4408440844084408440844084408440844084408440844084408440844084408440844084408440844084408440844084408440815820000602700000000000000000000000015820064017c15aa0000002a158413a8000000001c88000000580322029806010d88000000000d8200000000000000000000004815840b840000⟩,
      ⟨1, 4, extendPacket4 0x2a0000000001560000000000000000000000000000002a000000000000000000000000002a20480000019e00000000002a00000000000000000000000000465002000002810000⟩,
      ⟨2, 3, extendPacket4 0x1c80000000000000000000000188506a051101a0000015840018002a0000000000000000002a0000002a0232000000000000000000540d826001138400000048000000000000⟩,
      ⟨2, 4, extendPacket4 0x14060000000001170000000000000000000000000000000000000000000000000000002a000e00000000000000000000000e000000000000000060010000002a1801000000002802⟩,
      ⟨3, 4, extendPacket4 0x2a000000000000000000000000000000000000019000000000000000000000000000000000000018010048000020890000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xcf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00640029006b00080048006b000800ea004e0082006e0085003d00080048005d004400e500830082005800d400c00008008f00280044001c00280038002100cf008a008e00cc00e5003b002b, extendPacket4 0x17001700170017001700170017001700170017001700170017001700170017001700170017001700170017001700170017001700080005000d00010009000b0001001300050010000d0006000f00010003000f000c000a000600080009000800020001000b0005000a0003000500050004001f00130017000900120013001b, extendPacket4 0x909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090909090918182a8048034c807800003334802424208a18064092502842094c80348042240078002d00331806528003482d004c8048037800282804c8330078004411480322220c123048002d04830483⟩,
      ⟨extendPacket4 0xd000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d0006c006800800014002300e400450082002500cb002c008b00da0067002500ca004c00ed008b005e0029008f003b006700d000e300ce005800d700e70031004f00de006b001f00ed005f001f, extendPacket4 0x1800180018001800180018001800180018001800180018001800180018001800180018001800180018001800180018001800180009000900100006000e00180006001a000600170015000d0015000a000c0011000d000b00070019000d000b000500060010000a00190009001a00180006000f001b0009000f0013001b001f, extendPacket4 0x2d002d002d002d002d002d002d002d002d002d002d002d002d002d002d002d002d002d002d002d002d002d002d002d002d002d0004b05280780048483003033024090066212133000330300366004803240942420078002d003360060891004b4c804803780048030a0a348030033003050530030a0a0c123048002d04830483⟩,
      ⟨extendPacket4 0xc100c100c100c100c100c100c100c100c100c100c100c100c100c100c100c100c100c100c100c100c100c100c100c100c100c1001d0083002f001c002b00df004d00d7003a00d6005d001400e7006f002d008a004400e50083002f00ef00eb001e006f00eb00eb00da00c700df00ef00e600340014008e00cc00e5003b002b, extendPacket4 0x1a001a001a001a001a001a001a001a001a001a001a001a001a001a001a001a001a001a001a001a001a001a001a001a001a001a000b001400070007000f001b0007001c0009001800170012001a000b000d0015000c000a0006001b00150013000900070013000b001b0016001b0019001a0004000a0017000900120013001b, extendPacket4 0x2211221122112211221122112211221122112211221122112211221122112211221122112211221122112211221122112211221110894803300304c848030303108924420186210c40a1282824090483108900660000000000003003480303036180048330033003222230480303480341147800282800000000000000000000⟩,
      ⟨extendPacket4 0x8e008e008e008e008e008e008e008e008e008e008e008e008e008e008e008e008e008e008e008e008e008e008e008e008e008e0035008b006b00080048006b000800ea006500de0033003b003d00080048005d004400e50083001700ce00d400c00008008f00280044001c00280038002100cf008a008e00cc00e5003b002b, extendPacket4 0x1d001d001d001d001d001d001d001d001d001d001d001d001d001d001d001d001d001d001d001d001d001d001d001d001d001d000e0015000d00010009000b00010013000e0019001a0015000f00010003000f000c000a0006001e0019000800020001000b0005000a0003000500050004001f00130017000900120013001b, extendPacket4 0x61806180618061806180618061806180618061806180618061806180618061806180618061806180618061806180618061806180c213003000000000000000000000000002d0a0a0303480300000000000000000000000000004803121200000000000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x122112211221122112211221122112211221122112211221122112211221122112211221122112211221122112211221122112210d83056230034c826905082c2c83056e0000220807836510770108823482530c1146060103056001140a01242409089258107d090a2020ea3a09140a44081801000018130000110100000000⟩,
      ⟨0, 2, extendPacket4 0x1801180118011801180118011801180118011801180118011801180118011801180118011801180118011801180118011801180109025bc15a0458887b0e000020882d46228a330b000020642102000025874209000014200a324408519200004d884a950000780000002802330a780041006001000018130000000000000ea0⟩,
      ⟨0, 3, extendPacket4 0xb310b310b310b310b310b310b310b310b310b310b310b310b310b310b310b310b310b310b310b310b310b310b310b310b310b311438528218271844000011100000280201873f2a01822042720a4a8520885603033a000c0000140c4406034e619400000812710200003482360260014100000022080a320000142007a50000⟩,
      ⟨0, 4, extendPacket4 0x60106010601060106010601060106010601060106010601060106010601060106010601060106010601060106010601060106010000782618010000000002260000214d0000002a07837d37660000000000420900000000000018015f19010e0000000028020000280c3025330a780e4100182b282818130000000c212d2828⟩,
      ⟨1, 2, extendPacket4 0x3029302930293029302930293029302930293029302930293029302930293029302930293029302930293029302930293029302904810dc260010000138c0a0a1c80088a220800001801140a048100000000018e000016900b840489140a0000090246900000000000001cc80000000000156001000000005024000000000281⟩,
      ⟨1, 3, extendPacket4 0x111011101110111011101110111011101110111011101110111011101110111011101110111011101110111011101110111011115a80000422300000000111000000965010515820627000015804680000014201382000000001c88088a062b0000000040110d88000000000d821c80001500000000140a226a158402810000⟩,
      ⟨1, 4, extendPacket4 0xa0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a0a00000000600100000000011700002143000000005a04091a04810000000000000000000000000000000004410000000060010000002a00480000000000150000000000000000000000000000⟩,
      ⟨2, 3, extendPacket4 0x13b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b013b01a2000012071c800000000000000544012f000043931041018a0000158401a40000000000000882051100000000000000000000000000000000000000006600000014206049000000000000⟩,
      ⟨2, 4, extendPacket4 0x60106010601060106010601060106010601060106010601060106010601060106010601060106010601060106010601060106010000000000000000000000000000000e0000000012130c0700000000000001e60000000000000000048f00000000000000000000000000000000000000004422000000000000000000002802⟩,
      ⟨3, 4, extendPacket4 0x11700000000000000060783000020880000000001a40000000000000006019e06010000000000000000000000000000000000001801002a140a0000000021070000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x640064006400640064006400640064006400640064006400640064006400640064006400640064006400640064006400640064003d005500ca0028001500810034005500df0008004200db0008005700830008002800c700c30008006500e500de00ce00e5006200e50065004400650029000e006b00eb000800d5005700ea, extendPacket4 0xc000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000f0006001100030012000e0004000600170001001800050001000e001400010005000e000e00010006000e000b0013000e000c00060006000c000a000500070015001900110016001a0019, extendPacket4 0x181818181818181818181818181818181818181818181818181818181818181818181818181818181818181818181818181818185028002d222234800c2128055028002d03034c80424233002d00004b00332d003300004b00334c80002d002d0c0c0a0a120c6600002d002d0078002d08910186048300334c80002d42420606⟩,
      ⟨extendPacket4 0xde00de00de00de00de00de00de00de00de00de00de00de00de00de00de00de00de00de00de00de00de00de00de00de00de00de00d3005d00140055001d000e00d2005d00c00041006600e00015005f008b0015003300cf00cb0041006d00cf002500440081001500ed006d004c006d0039003a003f004b005b00dd00ca00de, extendPacket4 0x150015001500150015001500150015001500150015001500150015001500150015001500150015001500150015001500150015001200070002000e0013001d0018000700180006001c0010000a000f0015000a0012000f000f00060007000f000c00180016001200070007000d000b00070003001d000b000700170011001d, extendPacket4 0x1e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e004422002d282824091221210c1122002d2d0044110a0a33002d00004b00332d003300004b00334411002d004b0c2128280a142409002d002d0078002d02850186048300334c80002d42420606⟩,
      ⟨extendPacket4 0xe400e400e400e400e400e400e400e400e400e400e400e400e400e400e400e400e400e400e400e400e400e400e400e400e400e400ce005500de005d0036003500e6005500d10049001700db0008005700830008002800c700c30049006500da00e500520064001d00e500650044006500ee000e006b00eb000800d5005700ea, extendPacket4 0x1c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001c001900060013000f001c001e001c0006001a0007001e00050001000e001400010005000e000e000700060015000e001a0018001300060006000c000a001b00070015001900110016001a0019, extendPacket4 0x6180618061806180618061806180618061806180618061806180618061806180618061806180618061806180618061806180618140a00000a0a10891e000909410a000028050891484800000000000000000000000000000000089100000066002d22221818420900000000000000000a140000000000000000000000000000⟩,
      ⟨extendPacket4 0x640064006400640064006400640064006400640064006400640064006400640064006400640064006400640064006400640064003d005500ca00280015008100340055008e0008004200db0008005700830008002800c700c30008006500e500de00ce00e5006200e50065004400650029000e006b00eb000800d5005700ea, extendPacket4 0xc000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000c000f0006001100030012000e00040006001d0001001800050001000e001400010005000e000e00010006000e000b0013000e000c00060006000c000a000500070015001900110016001a0019, extendPacket4 0x60600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x1e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e001e00140a056e602b00000f0505300000056e062b5d81000000003c08440600003c08220806010305548b142e11370e1428021c1863090a2e142c0946142e088a000000001233018411014b0c0000⟩,
      ⟨0, 2, extendPacket4 0x50020943440420881d2426051131094100004cd8000037540000000011050000330b14060a324cd018010124043400001801660018011801000000000a0a5182000000000184000000000f24⟩,
      ⟨0, 3, extendPacket4 0x180118011801180118011801180118011801180118011801180118011801180118011801180118011801180118011801180118014422000000002c831e00000050020000130e145000000000390306011420390703220048000014500000116f03080a0a0e556f2800000000053a18010a20502807a41e000000142048030000⟩,
      ⟨0, 4, extendPacket4 0xa200a200a200a200a200a200a200a200a200a200a200a200a200a200a200a200a200a200a200a200a200a200a200a200a200a20500200000c21000000000b1d5028000000000000000027150000005a0012000033210000000000000000116f00000000124d662a00000000000000000a200000212c14320184000c00422828⟩,
      ⟨1, 2, extendPacket4 0xdc200000000138c200400000dc0242300004e2800000000000000000000000016900b8400001c80010e08150000000000001a801c800000000000150015000000000a20000000000000⟩,
      ⟨1, 3, extendPacket4 0x2a0000000000000000000000000000150f15820064000015804680000015841382000000001c88000014520322002a02180d88000000000d821c80001500000000120b01a215840b840000⟩,
      ⟨1, 4, extendPacket4 0x19101910191019101910191019101910191019101910191019101910191019101910191019101910191019101910191019101910002a0000220800000000013d000000000a0a000000000000000000000000000000000000000000000000140a0000000002180000000000000000000000150000000000004404000000420000⟩,
      ⟨2, 3, extendPacket4 0x2a000000001c8000000000002a000001050000004200000000000015840000000000000000000000000124002a0000025e0000000000000000000000001234028100004381000000000184⟩,
      ⟨2, 4, extendPacket4 0x2a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a002a000000000000000000002004002a00000000000006011406000000000000000000000000000000000000010e00000000025e0000000000000000000000000000000000000c21000000002802⟩,
      ⟨3, 4, extendPacket4 0x7100710071007100710071007100710071007100710071007100710071007100710071007100710071007100710071007100710002a00000000000000000000000000000601000000000000000000000000000000000000000000000000044100000000021800000000000000000000000000002106180101a2000000420000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a00080035006500cb00d700ce00c7003500eb003800dd00d5008300ed00c300d7001b003500dc00c30035001b008f00ed00cb00350008003500e600550044008e002b00df003d0038001f0017, extendPacket4 0x900090009000900090009000900090009000900090009000900090009000900090009000900090009000900090009000900090001000e0006001b001600190016000e001300050007000e001200190016001a0017001a0011000e000e0007000d000d001700160001000e001c000e000a00170017001d001b0005001f001e, extendPacket4 0x18601860186018601860186018601860186018601860186018601860186018601860186018601860186018601860186018601862d00002d002d0303004b1818004b002d12122d00002d002d0033002d0033004b0483002d30480033002d480342422d002121002d3480002d001e002d007818184c80004b002d4b0024420303⟩,
      ⟨extendPacket4 0xe000e000e000e000e000e000e000e000e000e000e000e000e000e000e000e000e000e000e000e000e000e000e000e000e000e0015003d00e500df00df002400cf003d00ce002500d50065008b00d500cb00df005f003d005f00cb003d0064004100d00015003d006f003d00ee005d004c00240008005f00350027008a0023, extendPacket4 0xd000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000d000a000f0016001d0017001c0017000f0015000a001600160013001c0017001b001b001b0017000f000f001800140010001a00170015000f001d000f000b00060001000d000a001a0015001a, extendPacket4 0x18601860186018601860186018601860186018601860186018601860186018601860186018601860186018601860186018601862d00002d002d0303004b1818004b002d12122d00002d002d0033002d0033004b0483002d30480033002d780050502d002121002d3480002d001e002d007818184c80004b002d4b0024420303⟩,
      ⟨extendPacket4 0x3a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a003a00080035006500cb00d700ce00c7003500eb003800dd00d5008300ed00c300d7001b003500dc00c30035003f00eb00ed00cb00350008003500e600550044008e002b00df003d0038001f0017, extendPacket4 0x900090009000900090009000900090009000900090009000900090009000900090009000900090009000900090009000900090001000e0006001b001600190016000e001300050007000e001200190016001a0017001a0011000e000e001b0015000d001700160001000e001c000e000a00170017001d001b0005001f001e, extendPacket4 0x30031212000000000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x502850285028502850285028502850285028502850285028502850285028502850285028502850285028502850285028502850283c08056e00000f0b110500001801056e0a323c081207000011014408000011050000060133061801142e581012214408041905090a0a142c0946142e000000004c83000012075a042d0c0000⟩,
      ⟨0, 2, extendPacket4 0x50865086508650865086508650865086508650865086508650865086508650865086508650865086508650865086508650865086000009431e000f2103661b30140a094100122d0b122d15500000060111050000048014203a09005a1801081205482b04103900462c82180100450000091642095d86000012214b0500000925⟩,
      ⟨0, 3, extendPacket4 0x390100000000000000001110000000000000390100000461142006011420140a0ea0000c0000147a0000081240162d0b1420094400000000053a1801056a5c1c03241e00000c5f252e030000⟩,
      ⟨0, 4, extendPacket4 0x14202828002a020c004200000000000000001420001a002400120042092800000000000000002802431e2d052100002a348d0000002a000000000c214ca9146600004b2300002828⟩,
      ⟨1, 2, extendPacket4 0x1330133013301330133013301330133013301330133013301330133013301330133013301330133013301330133013301330133000000dc2000008a0138c00001c800dc0142000001e0000000000028800000000018916900b8400001c80401100004690101300001a801c800000000000000000000000001e00000000000281⟩,
      ⟨1, 3, extendPacket4 0x15820000000004810000140a00000000000015820000000c15804680000015840281000000001c88000040110322000010130d88000000000d821c800000000000000000000015840b840000⟩,
      ⟨1, 4, extendPacket4 0xc002a00000000000000000a0a00001801000c00000000000000000000000000480000000060010000000000000000000000000000000000000000000000001801000000420000⟩,
      ⟨2, 3, extendPacket4 0x4810000051a000000000000000000000447000004871584000001a300000000000000000000015600000000000000000000000000000d820000138400000000000000000000⟩,
      ⟨2, 4, extendPacket4 0x180128020000002a0000000006010000142c05110000002400000000002a00000048000000000000054800002100000000000000000000000000002a0000002a1420000000002802⟩,
      ⟨3, 4, extendPacket4 0x90200000000000000000000000000002100000000000000000000000000181400001801000c000000420000⟩]⟩]⟩

private theorem packet4_ok : packet4.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet4 = true)

private def block4 : Section.Block 4 2119 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩

private theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true

private def extendPacket5 := widen 8 1 0

private def packet5 : Section.Packet :=
  ⟨1, masks 8 1 [0x210071, 0x820036, 0x14000a], 5, ![
    ⟨extendPacket5 0x8006a, extendPacket5 0x7f8018a6⟩,
    ⟨extendPacket5 0x400071, extendPacket5 0x1045401⟩,
    ⟨extendPacket5 0x210030, extendPacket5 0x55110050⟩,
    ⟨extendPacket5 0x540054, extendPacket5 0x79687968⟩,
    ⟨extendPacket5 0xc20080, extendPacket5 0x19627e00⟩], [
    ⟨16, [
      ⟨extendPacket5 0x21001b, extendPacket5 0x40003, extendPacket5 0x55004c80⟩,
      ⟨extendPacket5 0x61003e, extendPacket5 0x60009, extendPacket5 0x50056180⟩,
      ⟨extendPacket5 0x6900c1, extendPacket5 0x70016, extendPacket5 0x2852850⟩,
      ⟨extendPacket5 0x5c00d4, extendPacket5 0x90018, extendPacket5 0x2a80348⟩,
      ⟨extendPacket5 0x1c00e4, extendPacket5 0xb001c, extendPacket5 0x5280618⟩], [
      ⟨0, 1, extendPacket5 0x578c44a0⟩,
      ⟨0, 2, extendPacket5 0xe8b0a20⟩,
      ⟨0, 3, extendPacket5 0x2807380⟩,
      ⟨0, 4, extendPacket5 0x1801⟩,
      ⟨1, 2, extendPacket5 0x58⟩,
      ⟨1, 3, extendPacket5 0x2a7220⟩,
      ⟨1, 4, extendPacket5 0x140a⟩,
      ⟨2, 3, extendPacket5 0xd84227a⟩,
      ⟨2, 4, extendPacket5 0x601⟩,
      ⟨3, 4, extendPacket5 0x2501⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x14005a, extendPacket5 0xa0005, extendPacket5 0x304810c2⟩,
      ⟨extendPacket5 0xc20041, extendPacket5 0x100006, extendPacket5 0x11221441⟩,
      ⟨extendPacket5 0x82002b, extendPacket5 0x120007, extendPacket5 0x660483⟩,
      ⟨extendPacket5 0xd6005a, extendPacket5 0x1a0005, extendPacket5 0x210c0000⟩], [
      ⟨0, 1, extendPacket5 0x180156ab⟩,
      ⟨0, 3, extendPacket5 0x11044251⟩,
      ⟨0, 4, extendPacket5 0x11040000⟩,
      ⟨1, 3, extendPacket5 0x9050072⟩,
      ⟨1, 4, extendPacket5 0x2a0000⟩,
      ⟨3, 4, extendPacket5 0x214d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xe30025, extendPacket5 0x14000a, extendPacket5 0xc212828⟩,
      ⟨extendPacket5 0x3d00ea, extendPacket5 0xf0011, extendPacket5 0x40a12424⟩,
      ⟨extendPacket5 0x8008e, extendPacket5 0x1001d, extendPacket5 0x4c800c0c⟩], [
      ⟨0, 1, extendPacket5 0x4c824e28⟩,
      ⟨0, 2, extendPacket5 0x4587182d⟩,
      ⟨0, 3, extendPacket5 0x4587602d⟩,
      ⟨0, 4, extendPacket5 0xc210c21⟩,
      ⟨1, 2, extendPacket5 0x481140a⟩,
      ⟨1, 3, extendPacket5 0x8a02208⟩,
      ⟨2, 3, extendPacket5 0xc21002a⟩,
      ⟨2, 4, extendPacket5 0x1a50000⟩,
      ⟨3, 4, extendPacket5 0x1a52409⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xca00da, extendPacket5 0x110015, extendPacket5 0x22222222⟩,
      ⟨extendPacket5 0xde00cf, extendPacket5 0x1b001b, extendPacket5 0xa0a0a0a⟩,
      ⟨extendPacket5 0x540064, extendPacket5 0x8000c, extendPacket5 0x28282828⟩], [
      ⟨0, 1, extendPacket5 0xa0a4422⟩,
      ⟨0, 2, extendPacket5 0x182b⟩,
      ⟨0, 3, extendPacket5 0x2208602b⟩,
      ⟨0, 4, extendPacket5 0x28280c21⟩,
      ⟨1, 2, extendPacket5 0x140a⟩,
      ⟨1, 3, extendPacket5 0x2a002a⟩,
      ⟨1, 4, extendPacket5 0x2a0a0a⟩,
      ⟨2, 3, extendPacket5 0x2a⟩,
      ⟨2, 4, extendPacket5 0x601⟩,
      ⟨3, 4, extendPacket5 0x2a2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x8a0054, extendPacket5 0x130008, extendPacket5 0x24243048⟩,
      ⟨extendPacket5 0x35004f, extendPacket5 0xe000b, extendPacket5 0x24243048⟩], [
      ⟨0, 1, extendPacket5 0x50e5028⟩,
      ⟨0, 2, extendPacket5 0x2d0c0000⟩,
      ⟨0, 3, extendPacket5 0x24236059⟩,
      ⟨0, 4, extendPacket5 0x24090000⟩,
      ⟨1, 2, extendPacket5 0x50e0000⟩,
      ⟨1, 3, extendPacket5 0x1a5227a⟩,
      ⟨1, 4, extendPacket5 0x1a50000⟩,
      ⟨2, 3, extendPacket5 0x8a00000⟩,
      ⟨3, 4, extendPacket5 0x1a50000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xbf0080, extendPacket5 0x1d0010, extendPacket5 0x48031e00⟩,
      ⟨extendPacket5 0xeb009b, extendPacket5 0x150013, extendPacket5 0x30031221⟩,
      ⟨extendPacket5 0x480015, extendPacket5 0x3000e, extendPacket5 0x78000c21⟩], [
      ⟨0, 1, extendPacket5 0x78001801⟩,
      ⟨0, 2, extendPacket5 0x78000a20⟩,
      ⟨0, 3, extendPacket5 0x4d270a20⟩,
      ⟨0, 4, extendPacket5 0x592d0a20⟩,
      ⟨1, 2, extendPacket5 0x601⟩,
      ⟨1, 3, extendPacket5 0x601⟩,
      ⟨1, 4, extendPacket5 0x601⟩,
      ⟨2, 3, extendPacket5 0x4810000⟩,
      ⟨3, 4, extendPacket5 0x21070000⟩]⟩]⟩

private theorem packet5_ok : packet5.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet5 = true)

private def block5 : Section.Block 4 2119 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩

private theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true

private def extendPacket6 := widen 8 4 0

private def packet6 : Section.Packet :=
  ⟨4, masks 8 4 [0xf100f100f100f100f100d1004100b1009100b1004100410041009100e100d1, 0x260026002600260026002600a200a200520082002600a20056003200560056, 0x3a003a003a003a003a003a0034005400340054003a0014003a0054000a003a], 5, ![
    ⟨extendPacket6 0xa200a200a200a200a20022000800080008000800a200080092000800ca00ca, extendPacket6 0x1822182218221822182266227f807f807f807f8018227f8018727f8066e266e2⟩,
    ⟨extendPacket6 0x1900190019001900190019001400f100710021009800a000a8007100a000f1, extendPacket6 0x2ac12ac12ac12ac12ac12ac1786c2a015401551101947e4401c454017e442a01⟩,
    ⟨extendPacket6 0x34003400340034003400c00096007200f00034003400220034002200f10028, extendPacket6 0x782878287828782878287f04600a67327f54782878286622782866222a017fc4⟩,
    ⟨extendPacket6 0x580058005800580058005800f100a00042007000410041007100f000b40058, extendPacket6 0x7e907e907e907e907e907e902a017e44676201545451545154017f5406287e90⟩,
    ⟨extendPacket6 0xc000c000c000c000c000b400b000e400d400a2008000b4008000b400d000b4, extendPacket6 0x7f047f047f047f047f0406287e500738076818227e0006287e0006287f100628⟩], [
    ⟨16, [
      ⟨extendPacket6 0x1900190019001900190022001400590042001500e30082005700e7003b0028, extendPacket6 0x2000200020002000200010002000b0008000600090006001d001600050004, extendPacket6 0x20c120c120c120c120c1660060600a4124420909480318064803300348034c80⟩,
      ⟨extendPacket6 0x3400340034003400340019008200da004a006d00d7003e0063005b002f003b, extendPacket6 0x4000400040004000400020006000d0009000f000d001700190007000f0003, extendPacket6 0x282828282828282828282a800066066010c21089300301863003048330034c80⟩,
      ⟨extendPacket6 0x8f008f008f008f008f003b008a00e4003b00080080002a0080000800d00028, extendPacket6 0x70007000700070007000300070010000b0001001000050010000100100004, extendPacket6 0x4b004b004b004b004b04832222052804831980780019807800348078000000⟩,
      ⟨extendPacket6 0x58005800580058005800c000e5001500e7001500e30082005700e7003b0028, extendPacket6 0x800080008000800080004000a0012001a000600090006001d001600050004, extendPacket6 0x4c804c804c804c804c8078004224090930030000000000000000000000000000⟩,
      ⟨extendPacket6 0x4100410041004100410063001400590042001500e30082005700e7003b0028, extendPacket6 0xa000a000a000a000a000b0002000b0008000600090006001d001600050004, extendPacket6 0x4411441144114411441130030000000000000000000000000000000000000000⟩,
      ⟨extendPacket6 0xe300e300e300e300e30022001400590042001500e30082005700e7003b0028, extendPacket6 0xb000b000b000b000b00010002000b0008000600090006001d001600050004, extendPacket6 0x33003300330033003300000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket6 0x10e410e410e410e410e40e140a200305318d0185000019c40000328d3a234e94⟩,
      ⟨0, 2, extendPacket6 0x2a002a002a002a002a7800220605340000088a3003062b280234a662344681⟩,
      ⟨0, 3, extendPacket6 0xbb00bb00bb00bb00bb20865a060c0b00641c805a0806445a08000020170000⟩,
      ⟨0, 4, extendPacket6 0xf1414200000180123a20000142060010000⟩,
      ⟨1, 2, extendPacket6 0x685f685f685f685f685f1e000054000001c01984000002e1000002a418010a0a⟩,
      ⟨1, 3, extendPacket6 0x1c841c841c841c841c8406011ab402cb00640481000000000000000012210000⟩,
      ⟨1, 4, extendPacket6 0x28f04a50000000002a4000004a518010000⟩,
      ⟨2, 3, extendPacket6 0x120b000002e10000088a600106446001000002350000⟩,
      ⟨2, 4, extendPacket6 0x1a000000000600120860000208600000000⟩,
      ⟨3, 4, extendPacket6 0x20860000000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2d002d002d002d002d00e20008000800d400c70057004900d9008900140058, extendPacket6 0x600060006000600060005000100010010001e001d0009000a000b000a0008, extendPacket6 0x4209420942094209420911224b00550003482409480320c10505500548484c80⟩,
      ⟨extendPacket6 0xce00ce00ce00ce00ce006d00ed005100dc00440063006b0028006e008f004b, extendPacket6 0xd000d000d000d000d0016000b000a0011000c0019000d0012001d000d000f, extendPacket6 0xa0a0a0a0a0a0a0a0a0a10a40909444448486018300304832d00600648484c80⟩,
      ⟨extendPacket6 0xd700d700d700d700d7002c006700d200ef0021001800d70059005300140058, extendPacket6 0xf000f000f000f000f001c000c000c001b00020012001c001a0006000a0008, extendPacket6 0x300330033003300330030198420911444b004411780024422805300300000000⟩,
      ⟨extendPacket6 0xc000c000c000c000c0000e0008000800d400c70057004900d9008900140058, extendPacket6 0x100010001000100010001d000100010010001e001d0009000a000b000a0008, extendPacket6 0x78007800780078007800001e0000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket6 0xbb00bb00bb00bb00bb0a20211944084e02711a180100000000600140504e94⟩,
      ⟨0, 2, extendPacket6 0x381c381c381c381c381c190560011b040000550628022687000056034a704681⟩,
      ⟨0, 3, extendPacket6 0x10a510a510a510a510a5021f531356035f6d41195a080644006c360202590000⟩,
      ⟨0, 4, extendPacket6 0x12211221122112211221002a00000000002a0504000006010000410300000000⟩,
      ⟨1, 2, extendPacket6 0x623e623e623e623e623e10142099000001c0111b600102e10000048f0a0a0a0a⟩,
      ⟨1, 3, extendPacket6 0x3a093a093a093a093a09028e1801004414440511000000000142048f02590000⟩,
      ⟨1, 4, extendPacket6 0x2802280228022802280200000000000000000185000002e10104000000000000⟩,
      ⟨2, 3, extendPacket6 0x2a002a002a002a002a010402910bc400000000600106012222028e002a0000⟩,
      ⟨2, 4, extendPacket6 0x4223422342234223422311100000000000002088000020860000208600000000⟩,
      ⟨3, 4, extendPacket6 0xc0b018400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xd900d900d900d900d900d9001c00ec00810059002c00e900ed00cd0064008f, extendPacket6 0x1200120012001200120006000300110006000b0016000b000e001300180013, extendPacket6 0x5050505050505050505444402a87800005520c107800505002d09093030004b⟩,
      ⟨extendPacket6 0x4f004f004f004f004f0041002600670089004c005900cb006d00ef00eb00d7, extendPacket6 0x170017001700170017000a001400160007000d001a000f001e00170015001b, extendPacket6 0x483048304830483048344110a0a4803005502d002852121002d09093030004b⟩,
      ⟨extendPacket6 0x3a003a003a003a003a0081003a006f0081002900d9005500ed00cd0064008f, extendPacket6 0x190019001900190019000e0017001700060003000a001a000e001300180013, extendPacket6 0x1860186018601860186005508a2300300002211050524240000000000000000⟩], [
      ⟨0, 1, extendPacket6 0x2037203720372037203700000a507b0505010280000000450000000018010a9c⟩,
      ⟨0, 2, extendPacket6 0x280228022802280228024408029f720a0014028000002d0d00001b212c700000⟩,
      ⟨0, 3, extendPacket6 0xc0b0c0b0c0b0c0b0c0b44080000000014442208000006441e00000022640a66⟩,
      ⟨0, 4, extendPacket6 0x1040104010401040104000002c500000000000000002423144c222202350000⟩,
      ⟨1, 2, extendPacket6 0x83508350835083508350601002a0b8001c0000001800a200000108510520000⟩,
      ⟨1, 3, extendPacket6 0x88e088e088e088e088e06400000000014440051018000000000000010520289⟩,
      ⟨1, 4, extendPacket6 0x10401040104010401040000002a000000000000010402a40046000000000000⟩,
      ⟨2, 3, extendPacket6 0x4850485048504850485021f0000000000000051000006010000000000000000⟩,
      ⟨2, 4, extendPacket6 0x60102a4002a2208041e0000⟩,
      ⟨3, 4, extendPacket6 0x10401040104010401040000000000000000000006010000180100000235002a⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x6c006c006c006c006c005800320083000800d2000e00140012003500c4006d, extendPacket6 0xc000c000c000c000c00080016000600010018000700120011001a001a0016, extendPacket6 0x2a802a802a802a802a84c80660000333300112201864848244209090660408c⟩,
      ⟨extendPacket6 0x230023002300230023008f0041008b003300e6003a00df00d7001700ca000e, extendPacket6 0x1b001b001b001b001b001300180007000a001c0003001d000d001e0001001d, extendPacket6 0x33003300330033003304803441100333300211201864848244209090660408c⟩,
      ⟨extendPacket6 0xe000e000e000e000e004f004900830008008b000e00140012003500c4006d, extendPacket6 0x1d001d001d001d001d00170019000600010013000700120011001a001a0016, extendPacket6 0x198019801980198019804832211000000003030000000000000000000000000⟩], [
      ⟨0, 1, extendPacket6 0x3a983a983a983a983a9846ac6c5003053602390c00004e020000000004584acc⟩,
      ⟨0, 2, extendPacket6 0x282828282828282828280c0b66000a3a000028025002440800461b2100000815⟩,
      ⟨0, 3, extendPacket6 0x44087e010000270939195028484614660000043440ec⟩,
      ⟨0, 4, extendPacket6 0x660000540000000028280000220814662222066d2208⟩,
      ⟨1, 2, extendPacket6 0x8a408a408a408a408a4009100000b8001c0093001950a200000108500000046⟩,
      ⟨1, 3, extendPacket6 0x101e101e101e101e101e08841a90000014440190000004ca0000000002730000⟩,
      ⟨1, 4, extendPacket6 0x38003800380038003802aa600000000000000000000002a0000000000002208⟩,
      ⟨2, 3, extendPacket6 0x910091009100910091000000000000000008a0123404e02222000000000046⟩,
      ⟨2, 4, extendPacket6 0x33b033b033b033b033b00000000000000002802000022082423220800000000⟩,
      ⟨3, 4, extendPacket6 0x2a140a00000000002a⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x6200620062006200620056006f002300c30083004f003600260044005f00ec, extendPacket6 0x1100110011001100110015000d000e000e0012000f001600150018001d0018, extendPacket6 0x60606060606060606060a0a208a003300330c12108906060c12181814413030⟩,
      ⟨extendPacket6 0x56005600560056005600ec002e002b00cb00ee006d008a00e3006600510063, extendPacket6 0x15001500150015001500180015000f000f001d001e00070009001c0006000b, extendPacket6 0x60606060606060606061818208a003300330c12108906060c12181814413030⟩,
      ⟨extendPacket6 0x62006200620062006200ce006f002300c30083004f003600260044005f00ec, extendPacket6 0x1100110011001100110019000d000e000e0012000f001600150018001d0018, extendPacket6 0x12120000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket6 0x2828282828282828282802a40a5003050501050400910045000000001c5922d8⟩,
      ⟨0, 2, extendPacket6 0x28022802280228022802182b00000a3a005a05044209062b18131b21066d1801⟩,
      ⟨0, 3, extendPacket6 0xbb38960000146e0511441d06440a32000006010815⟩,
      ⟨0, 4, extendPacket6 0x220820c300000000280214202423181322220c4d02e5⟩,
      ⟨1, 2, extendPacket6 0x8a408a408a408a408a40a0a00000b8001c00930000002e10000000002591052⟩,
      ⟨1, 3, extendPacket6 0xa0a1a90000014440190000000000000000010520096⟩,
      ⟨1, 4, extendPacket6 0x2222000000000000002a009102a400000000120b2222⟩,
      ⟨2, 3, extendPacket6 0x48504850485048504850000000e0000000008a0000006441420019002350000⟩,
      ⟨2, 4, extendPacket6 0x2150215021502150215002a000e000000002802002a20860000220806011052⟩,
      ⟨3, 4, extendPacket6 0x2a000000000000002a00150000140a000000000096⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xed00ed00ed00ed00ed00d700550044005500da00cf005d008e003d003500c4, extendPacket6 0x160016001600160016001b001a001800160019001f001b0017001b001e001c, extendPacket6 0x280528052805280528052409002d0078002d4242090952800c124224002d0660⟩,
      ⟨extendPacket6 0x8100810081008100810035005d004c005d00cf00ed0008004b00da00e500ca, extendPacket6 0x1a001a001a001a001a001e001b00190017001f000e0001000b000d000e0001, extendPacket6 0x280528052805280528052d00002d0078002d4242090952800c124224002d0660⟩,
      ⟨extendPacket6 0xed00ed00ed00ed00ed001700550044005500da00cf005d008e003d003500c4, extendPacket6 0x160016001600160016001f001a001800160019001f001b0017001b001e001c, extendPacket6 0x9090000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket6 0xe140a2e000005015312011152c90000470200000a20⟩,
      ⟨0, 2, extendPacket6 0x273800000a20004e5a2242090c21181355090e140e78⟩,
      ⟨0, 3, extendPacket6 0x1801034114440511441d54c80a3200000000066d⟩,
      ⟨0, 4, extendPacket6 0x1a002a28280c2152a6181341030a4c2465⟩,
      ⟨1, 2, extendPacket6 0x2a172a172a172a172a1706010000000001c010b4000008c10000142000000000⟩,
      ⟨1, 3, extendPacket6 0x2e032e032e032e032e0300001a90000014440540000000000000018400000000⟩,
      ⟨1, 4, extendPacket6 0x69006900690069006900000000000000000002a011100000000000000462222⟩,
      ⟨2, 3, extendPacket6 0xb8000000051000006441420018400000000⟩,
      ⟨2, 4, extendPacket6 0x2150215021502150215002a0000000000002802002a0000000002a406010000⟩,
      ⟨3, 4, extendPacket6 0x28402840284028402840000000000000000000000150000140a0184002a0000⟩]⟩]⟩

private theorem packet6_ok : packet6.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet6 = true)

private def block6 : Section.Block 4 2119 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩

private theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true

private def extendPacket7 := widen 8 0 0

private def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0x91, 0xa2, 0x54], 5, ![
    ⟨extendPacket7 0x8, extendPacket7 0x7f80⟩,
    ⟨extendPacket7 0xa1, extendPacket7 0x2b11⟩,
    ⟨extendPacket7 0x22, extendPacket7 0x6622⟩,
    ⟨extendPacket7 0xf0, extendPacket7 0x7f54⟩,
    ⟨extendPacket7 0xb4, extendPacket7 0x628⟩], [
    ⟨16, [
      ⟨extendPacket7 0x22, extendPacket7 0x4, extendPacket7 0x4422⟩,
      ⟨extendPacket7 0x2a, extendPacket7 0x5, extendPacket7 0x8a2⟩,
      ⟨extendPacket7 0x51, extendPacket7 0xa, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x59, extendPacket7 0xb, extendPacket7 0x285⟩,
      ⟨extendPacket7 0xd2, extendPacket7 0xc, extendPacket7 0x1806⟩,
      ⟨extendPacket7 0xda, extendPacket7 0xd, extendPacket7 0x606⟩], [
      ⟨0, 1, extendPacket7 0x5499⟩,
      ⟨0, 2, extendPacket7 0x51ad⟩,
      ⟨0, 3, extendPacket7 0x4c98⟩,
      ⟨1, 2, extendPacket7 0x784⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x8, extendPacket7 0x1, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x83, extendPacket7 0x6, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x8b, extendPacket7 0x7, extendPacket7 0x3003⟩], [
      ⟨0, 1, extendPacket7 0x7e01⟩,
      ⟨0, 2, extendPacket7 0x7b0a⟩,
      ⟨1, 2, extendPacket7 0x784⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x15, extendPacket7 0x12, extendPacket7 0x909⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x13, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0x37, extendPacket7 0x16, extendPacket7 0x4b00⟩], [
      ⟨0, 1, extendPacket7 0x601⟩,
      ⟨0, 2, extendPacket7 0x4829⟩,
      ⟨0, 4, extendPacket7 0x2a⟩,
      ⟨1, 2, extendPacket7 0x784⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x3f, extendPacket7 0x17, extendPacket7 0x3480⟩,
      ⟨extendPacket7 0x44, extendPacket7 0x18, extendPacket7 0x3030⟩,
      ⟨extendPacket7 0x4c, extendPacket7 0x19, extendPacket7 0x4b0⟩], [
      ⟨0, 1, extendPacket7 0x328c⟩,
      ⟨0, 2, extendPacket7 0x37ad⟩,
      ⟨0, 3, extendPacket7 0x3498⟩,
      ⟨1, 2, extendPacket7 0x784⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xe5, extendPacket7 0x1a, extendPacket7 0x120c⟩,
      ⟨extendPacket7 0xed, extendPacket7 0x1b, extendPacket7 0xc0c⟩,
      ⟨extendPacket7 0x66, extendPacket7 0x1c, extendPacket7 0x1e00⟩], [
      ⟨0, 1, extendPacket7 0x1814⟩,
      ⟨0, 2, extendPacket7 0x1d20⟩,
      ⟨0, 3, extendPacket7 0x15⟩,
      ⟨0, 4, extendPacket7 0x2a⟩,
      ⟨1, 2, extendPacket7 0x784⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x6e, extendPacket7 0x1d, extendPacket7 0x6018⟩,
      ⟨extendPacket7 0xc7, extendPacket7 0x1e, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0xa9, extendPacket7 0x3, extendPacket7 0x4411⟩], [
      ⟨0, 1, extendPacket7 0x6001⟩,
      ⟨0, 2, extendPacket7 0x4408⟩,
      ⟨0, 3, extendPacket7 0x4408⟩,
      ⟨0, 4, extendPacket7 0x4408⟩,
      ⟨1, 2, extendPacket7 0x4b1⟩,
      ⟨1, 3, extendPacket7 0x49b⟩,
      ⟨1, 4, extendPacket7 0x3f⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xcf, extendPacket7 0x1f, extendPacket7 0x4b00⟩,
      ⟨extendPacket7 0xf0, extendPacket7 0x8, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x9e, extendPacket7 0x15, extendPacket7 0x1e00⟩], [
      ⟨0, 1, extendPacket7 0x4d08⟩,
      ⟨0, 2, extendPacket7 0x5629⟩,
      ⟨0, 3, extendPacket7 0x1e00⟩,
      ⟨0, 4, extendPacket7 0x5523⟩,
      ⟨1, 2, extendPacket7 0x784⟩]⟩]⟩

private theorem packet7_ok : packet7.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet7 = true)

private def block7 : Section.Block 4 2119 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩

private theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true

private def extendPacket8 := widen 8 3 0

private def packet8 : Section.Packet :=
  ⟨3, masks 8 3 [0x82008200820082003200a300110013, 0x140014001400140014002500320025], 6, ![
    ⟨extendPacket8 0x210021002100210041007100040071, extendPacket8 0x55115511551155115451540178785401⟩,
    ⟨extendPacket8 0x80008000800080088000800880088, extendPacket8 0x7f807f807f807f8001807f8001800180⟩,
    ⟨extendPacket8 0x4000400040004000a2004000710092, extendPacket8 0x1040104010401041822010454011872⟩,
    ⟨extendPacket8 0x34003400340034003400c200a20040, extendPacket8 0x78287828782878287828196218220104⟩,
    ⟨extendPacket8 0x600060006000600040005000400064, extendPacket8 0x1400140014001400104011001047938⟩,
    ⟨extendPacket8 0xa200a200a200a2008000b400800080, extendPacket8 0x18221822182218227e0006287e007e00⟩], [
    ⟨16, [
      ⟨extendPacket8 0x3c003c003c003c0041004800c40048, extendPacket8 0xa000a000a000a000100060031002a, extendPacket8 0x7800780078007801441348006183480⟩,
      ⟨extendPacket8 0x680068006800680001003900480039, extendPacket8 0x12001200120012001100070032002b, extendPacket8 0x4c804c804c804c800550028578000285⟩,
      ⟨extendPacket8 0x2800280028002800c100c2003900da, extendPacket8 0x16001600160016002100080036002e, extendPacket8 0x7800780078007800a41112228052424⟩,
      ⟨extendPacket8 0x54005400540054008100ca003d006c, extendPacket8 0x180018001800180031000a00370032, extendPacket8 0x484848484848484800552222500502a8⟩,
      ⟨extendPacket8 0x5c005c005c005c00c900210062001d, extendPacket8 0x1a001a001a001a0003001100380033, extendPacket8 0x4c804c804c804c81111111106061089⟩,
      ⟨extendPacket8 0x350035003500350049006100660048, extendPacket8 0x1d001d001d001d002300150039002a, extendPacket8 0x2d002d002d002d08911414001e0000⟩,
      ⟨extendPacket8 0x3d003d003d003d0009004800c40048, extendPacket8 0x1f001f001f001f003300060031002a, extendPacket8 0x2d002d002d002d0285000000000000⟩], [
      ⟨0, 1, extendPacket8 0x48034803480348030601079700000000⟩,
      ⟨0, 2, extendPacket8 0x4896a211e00⟩,
      ⟨0, 3, extendPacket8 0x49c649c649c649c600000000501a078d⟩,
      ⟨0, 4, extendPacket8 0x4890000078d⟩,
      ⟨0, 5, extendPacket8 0x6010a0a⟩,
      ⟨1, 2, extendPacket8 0x7c407c407c407c41801271700000000⟩,
      ⟨1, 3, extendPacket8 0xa200a200a200a200000333700000000⟩,
      ⟨1, 4, extendPacket8 0x7c407c407c407c40184000000000000⟩,
      ⟨1, 5, extendPacket8 0x601000000000000⟩,
      ⟨2, 3, extendPacket8 0x502813ad⟩,
      ⟨2, 4, extendPacket8 0x196000031a5⟩,
      ⟨3, 5, extendPacket8 0x6010601⟩,
      ⟨4, 5, extendPacket8 0x601000000000601⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2100210021002100800069008400e3, extendPacket8 0x10001000100010020001700210005, extendPacket8 0x44114411441144111e00089106604803⟩,
      ⟨extendPacket8 0x29002900290029006300360022001a, extendPacket8 0x30003000300030025002c00280006, extendPacket8 0x22112211221122111221140a22221860⟩,
      ⟨extendPacket8 0x48004800480048006b003e00260031, extendPacket8 0x60006000600060007002e00290009, extendPacket8 0x52805280528052800c210186140a5005⟩,
      ⟨extendPacket8 0x55005500550055008000e4005300d2, extendPacket8 0xd000d000d000d00200030002c000c, extendPacket8 0x24092409240924090000052830030066⟩,
      ⟨extendPacket8 0x5d005d005d005d008000ec005700e3, extendPacket8 0xf000f000f000f00200032002d0005, extendPacket8 0x108910891089108900001818004b0000⟩,
      ⟨extendPacket8 0x21002100210021008000d5008400e3, extendPacket8 0x10001000100010020003500210005, extendPacket8 0x2d00000000⟩], [
      ⟨0, 1, extendPacket8 0x4a924a924a924a9206010d9d00000000⟩,
      ⟨0, 2, extendPacket8 0x44084408440844081e00159c246b181b⟩,
      ⟨0, 3, extendPacket8 0x1c801c801c801c80000001bc50604385⟩,
      ⟨0, 4, extendPacket8 0x159c00000196⟩,
      ⟨0, 5, extendPacket8 0x601048906010000⟩,
      ⟨1, 2, extendPacket8 0x22082208220822080a20091400001869⟩,
      ⟨1, 3, extendPacket8 0x20882088208820880000168200000000⟩,
      ⟨1, 4, extendPacket8 0x88200000000⟩,
      ⟨1, 5, extendPacket8 0xd9d00000000⟩,
      ⟨2, 3, extendPacket8 0x1bc502813ef⟩,
      ⟨2, 4, extendPacket8 0x19600004385⟩,
      ⟨2, 5, extendPacket8 0xa20000000000000⟩,
      ⟨3, 4, extendPacket8 0x8a800000000⟩,
      ⟨3, 5, extendPacket8 0x28806010000⟩,
      ⟨4, 5, extendPacket8 0x1bc00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xd600d600d600d600c00008004c005a, extendPacket8 0x2c002c002c002c003000020033000e, extendPacket8 0x60066006600660061e005500007808a2⟩,
      ⟨extendPacket8 0xca00ca00ca00ca0023003100ea002b, extendPacket8 0x3200320032003200350005003a000f, extendPacket8 0x60606060606060601221550022224cb3⟩,
      ⟨extendPacket8 0x8a008a008a008a002b008200ee0015, extendPacket8 0x360036003600360017000c003b0011, extendPacket8 0x660066006600660c21006612122409⟩,
      ⟨extendPacket8 0xd700d700d700d700c0008a001300ec, extendPacket8 0x390039003900390030000e003c0012, extendPacket8 0x4b004b004b004b0000006630036018⟩,
      ⟨extendPacket8 0xdf00df00df00df00c000080017005a, extendPacket8 0x3b003b003b003b00300002003d000e, extendPacket8 0x4b004b004b004b00000000004b0000⟩], [
      ⟨0, 1, extendPacket8 0x480348034803480306014408304b078d⟩,
      ⟨0, 2, extendPacket8 0x44084408440844081e005002246b5c23⟩,
      ⟨0, 3, extendPacket8 0x49c649c649c649c60000159c50785603⟩,
      ⟨0, 4, extendPacket8 0x4408440844084408000000000000759d⟩,
      ⟨0, 5, extendPacket8 0x601000006010000⟩,
      ⟨1, 2, extendPacket8 0x2d462d462d462d460a20051f00000000⟩,
      ⟨1, 3, extendPacket8 0x28282828282828280000146200000000⟩,
      ⟨1, 4, extendPacket8 0x2d462d462d462d460000000000002208⟩,
      ⟨1, 5, extendPacket8 0x28282828282828280000000000000000⟩,
      ⟨2, 3, extendPacket8 0x9650965096509650000000050281211⟩,
      ⟨2, 4, extendPacket8 0x1c501c501c501c50000000000001211⟩,
      ⟨2, 5, extendPacket8 0xa20000000000000⟩,
      ⟨3, 4, extendPacket8 0x8a008a008a008a00000000000000000⟩,
      ⟨3, 5, extendPacket8 0x28022802280228020000000000000000⟩,
      ⟨4, 5, extendPacket8 0x2a002a002a002a0000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x14001400140014000800d2002a0087, extendPacket8 0x1c001c001c001c0022001c000a0015, extendPacket8 0x48484848484848481e00006611223003⟩,
      ⟨extendPacket8 0x1c001c001c001c00eb00da002e0024, extendPacket8 0x1e001e001e001e0027001e000b0018, extendPacket8 0x34803480348034812210066410a5028⟩,
      ⟨extendPacket8 0xc300c300c300c300350085003100dd, extendPacket8 0x25002500250025001900250014001b, extendPacket8 0x48034803480348030c21002d5005002d⟩,
      ⟨extendPacket8 0xcb00cb00cb00cb0008008d0035003e, extendPacket8 0x27002700270027002200270015001e, extendPacket8 0x3030303030303030000002d002d6006⟩], [
      ⟨0, 1, extendPacket8 0x3450345034503450601111550284209⟩,
      ⟨0, 2, extendPacket8 0x180100004209123b⟩,
      ⟨0, 3, extendPacket8 0x49c649c649c649c60601159c002a1387⟩,
      ⟨0, 4, extendPacket8 0x44084408440844080601000051ac239e⟩,
      ⟨0, 5, extendPacket8 0x414c414c414c414c0601000000000000⟩,
      ⟨1, 2, extendPacket8 0xa2000000000002a⟩,
      ⟨1, 3, extendPacket8 0xa0a0a0a0a0a0a0a0000146200000000⟩,
      ⟨1, 4, extendPacket8 0xf4e0f4e0f4e0f4e0000000000002208⟩,
      ⟨1, 5, extendPacket8 0xa0a0a0a0a0a0a0a0000002a00000000⟩,
      ⟨2, 3, extendPacket8 0xa20000050280196⟩,
      ⟨2, 4, extendPacket8 0xa20000000004385⟩,
      ⟨2, 5, extendPacket8 0xa20000000000000⟩,
      ⟨3, 4, extendPacket8 0x2212⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x80008000800080048005800e2000f, extendPacket8 0x20002000200020032001200180017, extendPacket8 0x19801980198019801e0078000924140a⟩,
      ⟨extendPacket8 0x15001500150015003d00e3006a0055, extendPacket8 0x9000900090009003b0019001a0019, extendPacket8 0x9090909090909091221480310a42828⟩,
      ⟨extendPacket8 0x1d001d001d001d00e300eb00800080, extendPacket8 0xb000b000b000b0005001b00200020, extendPacket8 0x10891089108910890c2130031e001e00⟩,
      ⟨extendPacket8 0x80008000800080048005800080012, extendPacket8 0x20002000200020032001200220024, extendPacket8 0x7802222⟩], [
      ⟨0, 1, extendPacket8 0x1c501c501c501c5060169151221140a⟩,
      ⟨0, 2, extendPacket8 0x1801000000004e32⟩,
      ⟨0, 3, extendPacket8 0x19c419c419c419c40601519418010000⟩,
      ⟨0, 4, extendPacket8 0x601000018012212⟩,
      ⟨0, 5, extendPacket8 0x60100001801140a⟩,
      ⟨1, 2, extendPacket8 0xa2000000000001a⟩,
      ⟨1, 3, extendPacket8 0x88a088a088a088a0000280201840000⟩,
      ⟨1, 4, extendPacket8 0x184001a⟩,
      ⟨1, 5, extendPacket8 0x7850000⟩,
      ⟨2, 3, extendPacket8 0x1221000000000a20⟩,
      ⟨2, 4, extendPacket8 0xa2000000000782a⟩,
      ⟨2, 5, extendPacket8 0xc21000000000a3a⟩,
      ⟨3, 4, extendPacket8 0x2208⟩,
      ⟨3, 5, extendPacket8 0x601000000000000⟩,
      ⟨4, 5, extendPacket8 0x2413⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x690069006900690022001800cc00c7, extendPacket8 0x7000700070007002400160013001d, extendPacket8 0x20942094209420946600660060183003⟩,
      ⟨extendPacket8 0x4900490049004900d700c500e60008, extendPacket8 0x13001300130013000d002100190022, extendPacket8 0x20c120c120c120c12442420941143300⟩,
      ⟨extendPacket8 0x1000100010001005700cd006e00eb, extendPacket8 0x15001500150015002d0023001b0027, extendPacket8 0x550055005500554242240920940303⟩,
      ⟨extendPacket8 0x6900690069006900220018000c00c7, extendPacket8 0x7000700070007002400160023001d, extendPacket8 0x1980000⟩], [
      ⟨0, 1, extendPacket8 0x110011001100110000631f4211120b⟩,
      ⟨0, 2, extendPacket8 0x4810481048104810000440800004408⟩,
      ⟨0, 3, extendPacket8 0x660001bc6001120b⟩,
      ⟨0, 4, extendPacket8 0x4900490049004900000440800182585⟩,
      ⟨0, 5, extendPacket8 0x64044220018120b⟩,
      ⟨1, 2, extendPacket8 0x25cc25cc25cc25cc000022080000001a⟩,
      ⟨1, 3, extendPacket8 0x1840000⟩,
      ⟨1, 4, extendPacket8 0x25cc25cc25cc25cc0000220801842212⟩,
      ⟨1, 5, extendPacket8 0x220801840000⟩,
      ⟨2, 3, extendPacket8 0x1a⟩,
      ⟨2, 4, extendPacket8 0x1c501c501c501c50000000000007386⟩,
      ⟨2, 5, extendPacket8 0x2a00000000061b⟩,
      ⟨3, 4, extendPacket8 0x2212⟩,
      ⟨3, 5, extendPacket8 0x2222000000000000⟩,
      ⟨4, 5, extendPacket8 0x2413⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x61006100610061006200dd0004004f, extendPacket8 0x5000500050005003400370001001f, extendPacket8 0x14141414141414146600090978002442⟩,
      ⟨extendPacket8 0x41004100410041005f002600d30063, extendPacket8 0x11001100110011000f0038000c0025, extendPacket8 0x144114411441144124420a0a48032222⟩,
      ⟨extendPacket8 0x90009000900090017001700d70052, extendPacket8 0x17001700170017003d003d000d002c, extendPacket8 0x550055005500554242030330030660⟩], [
      ⟨0, 1, extendPacket8 0x1100110011001106401b1f0000140a⟩,
      ⟨0, 2, extendPacket8 0x108b108b108b108b000000006a211e68⟩,
      ⟨0, 3, extendPacket8 0x6600113f2802140a⟩,
      ⟨0, 4, extendPacket8 0x109a109a109a109a0640000000000000⟩,
      ⟨0, 5, extendPacket8 0x640002a00001e00⟩,
      ⟨1, 2, extendPacket8 0x544054405440544002a0a0a00001253⟩,
      ⟨1, 3, extendPacket8 0x22221b3500000000⟩,
      ⟨1, 4, extendPacket8 0x5440544054405440000000000002212⟩,
      ⟨1, 5, extendPacket8 0x2a00000000⟩,
      ⟨2, 3, extendPacket8 0x2a5028123b⟩,
      ⟨2, 4, extendPacket8 0x1c501c501c501c5002a000000000042⟩,
      ⟨2, 5, extendPacket8 0x2a002a00001452⟩,
      ⟨3, 4, extendPacket8 0x2222000000002212⟩,
      ⟨3, 5, extendPacket8 0x2222028800000601⟩,
      ⟨4, 5, extendPacket8 0x2413⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x34003400340034002a0007008c0007, extendPacket8 0x80008000800080006002900030035, extendPacket8 0x78007800780078001980004b78004803⟩,
      ⟨extendPacket8 0x83008300830083006a000f005b00d5, extendPacket8 0x210021002100210016002b000e0039, extendPacket8 0x480348034803480310a4004b48035005⟩,
      ⟨extendPacket8 0x8b008b008b008b00e20007005f0036, extendPacket8 0x2300230023002300140029000f003c, extendPacket8 0x30033003300330030924000030031806⟩], [
      ⟨0, 1, extendPacket8 0x30033003300330030000111500000000⟩,
      ⟨0, 2, extendPacket8 0x6a21181b⟩,
      ⟨0, 3, extendPacket8 0x58a258a258a258a20000159c28024385⟩,
      ⟨0, 4, extendPacket8 0x196⟩,
      ⟨0, 5, extendPacket8 0x50285028502850280000000000000000⟩,
      ⟨1, 2, extendPacket8 0xa20000000000000⟩,
      ⟨1, 3, extendPacket8 0x28022802280228020000146200000000⟩,
      ⟨1, 4, extendPacket8 0x184000000000000⟩,
      ⟨1, 5, extendPacket8 0x28022802280228020000002a00000000⟩,
      ⟨2, 3, extendPacket8 0x50280b86⟩,
      ⟨2, 4, extendPacket8 0x1801000000004385⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xe200e200e200e2003400470044006b, extendPacket8 0x240024002400240008002d00110007, extendPacket8 0x9240924092409242828004b78004830⟩,
      ⟨extendPacket8 0xc200c200c200c20016004f001b0064, extendPacket8 0x30003000300030002c002f001e0010, extendPacket8 0x9420942094209420a0a004b48034830⟩,
      ⟨extendPacket8 0x8200820082008200ea0047001f006b, extendPacket8 0x340034003400340036002d001f0007, extendPacket8 0x660066006600662222000030030000⟩], [
      ⟨0, 1, extendPacket8 0x140a111578005002⟩,
      ⟨0, 2, extendPacket8 0x440800006a215a38⟩,
      ⟨0, 3, extendPacket8 0x159c28020000⟩,
      ⟨0, 4, extendPacket8 0x140a000000005002⟩,
      ⟨1, 2, extendPacket8 0x120b000000001831⟩,
      ⟨1, 3, extendPacket8 0x2222146200000000⟩,
      ⟨1, 5, extendPacket8 0x601002a00000000⟩,
      ⟨2, 3, extendPacket8 0x8a008a008a008a0602b000050280000⟩,
      ⟨2, 4, extendPacket8 0x1c501c501c501c5120b000000001831⟩,
      ⟨2, 5, extendPacket8 0x2a002a002a002a0c21000000000000⟩,
      ⟨3, 4, extendPacket8 0x8a008a008a008a02222000000000000⟩,
      ⟨3, 5, extendPacket8 0x2208000000000000⟩,
      ⟨4, 5, extendPacket8 0x601000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xea00ea00ea00ea00d6005700db00c0, extendPacket8 0x26002600260026001c0039002e0028, extendPacket8 0x606060606060606210c004b30033300⟩,
      ⟨extendPacket8 0xde00de00de00de005e005f00df0023, extendPacket8 0x2e002e002e002e001e003b002f002d, extendPacket8 0x606060606060606408c004b48033300⟩,
      ⟨extendPacket8 0xea00ea00ea00ea001e005700c000c0, extendPacket8 0x26002600260026000e003900300028, extendPacket8 0x6180000078000000⟩], [
      ⟨0, 1, extendPacket8 0x111578000000⟩,
      ⟨0, 2, extendPacket8 0x6a211e00⟩,
      ⟨0, 3, extendPacket8 0x5440544054405440000159c28020000⟩,
      ⟨0, 4, extendPacket8 0x5002000078002384⟩,
      ⟨0, 5, extendPacket8 0xa0a⟩,
      ⟨1, 3, extendPacket8 0xa200a200a200a202208146200000000⟩,
      ⟨1, 4, extendPacket8 0x184000000000000⟩,
      ⟨1, 5, extendPacket8 0x28282828282828280000002a00000000⟩,
      ⟨2, 3, extendPacket8 0x1c501c501c501c50000000050280000⟩,
      ⟨2, 4, extendPacket8 0x1221000000002384⟩,
      ⟨2, 5, extendPacket8 0x601⟩,
      ⟨3, 4, extendPacket8 0x2222000000000000⟩,
      ⟨3, 5, extendPacket8 0x28022802280228020000000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0xaa00aa00aa00aa0089002900f900e4, extendPacket8 0x220022002200220013001300060030, extendPacket8 0x660066006600660044112a8055000330⟩,
      ⟨extendPacket8 0xff00ff00ff00ff0056002e00fd008f, extendPacket8 0x2f002f002f002f003c003a00070037, extendPacket8 0x410a410a410a410a1806618005284209⟩,
      ⟨extendPacket8 0xf600f600f600f6003c006600a6002c, extendPacket8 0x38003800380038002a003c0009003a, extendPacket8 0x410a410a410a410a07801e1e60180198⟩,
      ⟨extendPacket8 0xb600b600b600b600de006e0097005d, extendPacket8 0x3c003c003c003c003e003e001d003b, extendPacket8 0x60066006600660060606001e1441002d⟩,
      ⟨extendPacket8 0x9700970097009700ab00f30079007e, extendPacket8 0x3d003d003d003d0037000d00260016, extendPacket8 0x1441144114411441221144222a80208a⟩,
      ⟨extendPacket8 0xbe00be00be00be00b500fb007d00b6, extendPacket8 0x3e003e003e003e0039000f0027001c, extendPacket8 0x18061806180618065005112202a86006⟩,
      ⟨extendPacket8 0x9f009f009f009f00fd002900ae00e4, extendPacket8 0x3f003f003f003f000b0013002b0030, extendPacket8 0xa410a410a410a410528000006180000⟩,
      ⟨extendPacket8 0xaa00aa00aa00aa00bd0029009f00e4, extendPacket8 0x22002200220022001b0013003f0030, extendPacket8 0x280500000a410000⟩,
      ⟨extendPacket8 0xaa00aa00aa00aa007d002900f900e4, extendPacket8 0x22002200220022002b001300060030, extendPacket8 0x2a8000000000000⟩], [
      ⟨0, 1, extendPacket8 0x174f174f174f174f438d6e8273de4408⟩,
      ⟨0, 2, extendPacket8 0x5039440866001831⟩,
      ⟨0, 3, extendPacket8 0x4ca84ca84ca84ca84422159c78004385⟩,
      ⟨0, 4, extendPacket8 0x500218010196⟩,
      ⟨0, 5, extendPacket8 0x2a002a002a002a4812500222725a08⟩,
      ⟨1, 2, extendPacket8 0x274c274c274c274c0a0a0f15060101a6⟩,
      ⟨1, 3, extendPacket8 0x220822082208220800003e800000018c⟩,
      ⟨1, 4, extendPacket8 0x274c274c274c274c0000051f00002212⟩,
      ⟨1, 5, extendPacket8 0x2fbf0000078d⟩,
      ⟨2, 3, extendPacket8 0x2a002a002a002a60010000000001a6⟩,
      ⟨2, 5, extendPacket8 0x2a002a002a002a0c21000006011211⟩,
      ⟨3, 4, extendPacket8 0x2a002a002a002a0000000000002212⟩,
      ⟨3, 5, extendPacket8 0x220800000000018c⟩,
      ⟨4, 5, extendPacket8 0x2a002a002a002a018400000601001a⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0xe300e300e300e300aa001f00750047, extendPacket8 0x310031003100310026003f0005003d, extendPacket8 0xc120c120c120c126600300328280a41⟩,
      ⟨extendPacket8 0xeb00eb00eb00eb001f00b30093009d, extendPacket8 0x33003300330033001f0009001c0013, extendPacket8 0x1212121212121212244248030c210c21⟩,
      ⟨extendPacket8 0x9e009e009e009e00df00bc00f5009a, extendPacket8 0x2a002a002a002a002f002200250026, extendPacket8 0x1e001e001e001e004242780050280660⟩,
      ⟨extendPacket8 0xe300e300e300e300aa001f00aa0047, extendPacket8 0x310031003100310026003f002a003d, extendPacket8 0x66000000⟩,
      ⟨extendPacket8 0xe300e300e300e300aa001f009b0047, extendPacket8 0x310031003100310026003f003e003d, extendPacket8 0x12210000⟩], [
      ⟨0, 1, extendPacket8 0x6100610061006100000691572200601⟩,
      ⟨0, 2, extendPacket8 0x108366004261⟩,
      ⟨0, 3, extendPacket8 0x1c801c801c801c806600519478000601⟩,
      ⟨0, 4, extendPacket8 0x140a140a140a140a0640108318010000⟩,
      ⟨0, 5, extendPacket8 0x640408124090601⟩,
      ⟨1, 2, extendPacket8 0x280206010a48⟩,
      ⟨1, 3, extendPacket8 0xa200a200a200a200000280200000000⟩,
      ⟨1, 4, extendPacket8 0xa0a0a0a0a0a0a0a0000280200000000⟩,
      ⟨1, 5, extendPacket8 0x2a002a002a002a0000091400000601⟩,
      ⟨2, 3, extendPacket8 0x88200000a48⟩,
      ⟨2, 4, extendPacket8 0x2a000000004261⟩,
      ⟨2, 5, extendPacket8 0x2a000006010c21⟩,
      ⟨3, 4, extendPacket8 0x2222088200000000⟩,
      ⟨3, 5, extendPacket8 0x2222019600000601⟩,
      ⟨4, 5, extendPacket8 0x6010601⟩]⟩]⟩

private theorem packet8_ok : packet8.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet8 = true)

private def block8 : Section.Block 4 2119 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩

private theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true

private def extendPacket9 := widen 8 2 0

private def packet9 : Section.Packet :=
  ⟨2, masks 8 2 [0x930093007100a2, 0x25002500320014], 6, ![
    ⟨extendPacket9 0x710071003400a1, extendPacket9 0x5401540178282b11⟩,
    ⟨extendPacket9 0x8000800880008, extendPacket9 0x7f807f8001807f80⟩,
    ⟨extendPacket9 0xc200c200710040, extendPacket9 0x1962196254010104⟩,
    ⟨extendPacket9 0x40004000300022, extendPacket9 0x104010400506622⟩,
    ⟨extendPacket9 0xb400b400e200b4, extendPacket9 0x628062819260628⟩,
    ⟨extendPacket9 0xd000d0008000e0, extendPacket9 0x7f107f107e007f40⟩], [
    ⟨16, [
      ⟨extendPacket9 0xc200c2006a0022, extendPacket9 0x4000400120008, extendPacket9 0x1122112210a42222⟩,
      ⟨extendPacket9 0x360036002f0055, extendPacket9 0x1c001c00170015, extendPacket9 0x1806180634802424⟩,
      ⟨extendPacket9 0x3e003e006200de, extendPacket9 0x1e001e0030001e, extendPacket9 0x186018624240606⟩,
      ⟨extendPacket9 0x630063006a0022, extendPacket9 0x25002500120008, extendPacket9 0x33003300000000⟩,
      ⟨extendPacket9 0x1a001a006a0022, extendPacket9 0x26002600120008, extendPacket9 0x8a208a200000000⟩,
      ⟨extendPacket9 0x6b006b006a0022, extendPacket9 0x27002700120008, extendPacket9 0x33003300000000⟩], [
      ⟨0, 1, extendPacket9 0x50f050f3181030e⟩,
      ⟨0, 2, extendPacket9 0x1bc01bc36022106⟩,
      ⟨0, 3, extendPacket9 0x140a140a000026e8⟩,
      ⟨0, 4, extendPacket9 0x1420142051800000⟩,
      ⟨0, 5, extendPacket9 0x30030000⟩,
      ⟨1, 2, extendPacket9 0x2a002a1588030e⟩,
      ⟨1, 3, extendPacket9 0xd9d0d9d0000050f⟩,
      ⟨1, 4, extendPacket9 0xdb70db7002c0000⟩,
      ⟨1, 5, extendPacket9 0x892089200000000⟩,
      ⟨2, 3, extendPacket9 0x1ef⟩,
      ⟨2, 4, extendPacket9 0x51800000⟩,
      ⟨2, 5, extendPacket9 0x2a002a140a0000⟩,
      ⟨3, 4, extendPacket9 0x2222⟩,
      ⟨4, 5, extendPacket9 0x2c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x150015005a00c3, extendPacket9 0x310031001a000d, extendPacket9 0x909090910a44803⟩,
      ⟨extendPacket9 0x6c006c001f00cb, extendPacket9 0x320032001f000f, extendPacket9 0x2a802a834803003⟩,
      ⟨extendPacket9 0x1d001d00ea0054, extendPacket9 0x33003300320030, extendPacket9 0x5280528024247800⟩,
      ⟨extendPacket9 0x240024005a00c3, extendPacket9 0x380038001a000d, extendPacket9 0x1818181800000000⟩,
      ⟨extendPacket9 0x550055005a00c3, extendPacket9 0x390039001a000d, extendPacket9 0x2d002d00000000⟩,
      ⟨extendPacket9 0xe600e6005a00c3, extendPacket9 0x3c003c001a000d, extendPacket9 0x4114411400000000⟩], [
      ⟨0, 1, extendPacket9 0x5b9e5b9e0182740b⟩,
      ⟨0, 2, extendPacket9 0x45b445b436022802⟩,
      ⟨0, 3, extendPacket9 0x550d550d30032cc8⟩,
      ⟨0, 4, extendPacket9 0x51802802⟩,
      ⟨0, 5, extendPacket9 0x30032802⟩,
      ⟨1, 2, extendPacket9 0x601060101825002⟩,
      ⟨1, 3, extendPacket9 0xc0b0c0b00005002⟩,
      ⟨1, 4, extendPacket9 0x2a002a00005002⟩,
      ⟨1, 5, extendPacket9 0x5002⟩,
      ⟨2, 3, extendPacket9 0x1bc01bc140a0000⟩,
      ⟨2, 4, extendPacket9 0x51800000⟩,
      ⟨2, 5, extendPacket9 0x2980298140a0000⟩,
      ⟨3, 4, extendPacket9 0x2c0000⟩,
      ⟨4, 5, extendPacket9 0x2c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x390039005e006b, extendPacket9 0xb000b0013002b, extendPacket9 0x28052805408c4803⟩,
      ⟨extendPacket9 0xd000d0001b003f, extendPacket9 0x2000200016001b, extendPacket9 0x4b004b004c803003⟩,
      ⟨extendPacket9 0x12001200560014, extendPacket9 0x24002400310034, extendPacket9 0x606060600c0c7800⟩,
      ⟨extendPacket9 0x520052005e006b, extendPacket9 0x2c002c0013002b, extendPacket9 0x66006600000000⟩,
      ⟨extendPacket9 0x230023005e006b, extendPacket9 0x2d002d0013002b, extendPacket9 0x303030300000000⟩], [
      ⟨0, 1, extendPacket9 0x2e032e0319a97b0e⟩,
      ⟨0, 2, extendPacket9 0x410741074e022802⟩,
      ⟨0, 3, extendPacket9 0x196019600002cc8⟩,
      ⟨0, 4, extendPacket9 0x518029c7⟩,
      ⟨0, 5, extendPacket9 0x50f050f182b2707⟩,
      ⟨1, 2, extendPacket9 0x2208220815885002⟩,
      ⟨1, 3, extendPacket9 0x210621060000530c⟩,
      ⟨1, 4, extendPacket9 0x2c4107⟩,
      ⟨1, 5, extendPacket9 0x2d0d2d0d00001105⟩,
      ⟨2, 3, extendPacket9 0x96c096c00000000⟩,
      ⟨2, 4, extendPacket9 0x51800000⟩,
      ⟨2, 5, extendPacket9 0x140a0000⟩,
      ⟨3, 4, extendPacket9 0x20c3⟩,
      ⟨3, 5, extendPacket9 0x30e030e0000030e⟩,
      ⟨4, 5, extendPacket9 0x2c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xe100e1006e0023, extendPacket9 0x290029001b002d, extendPacket9 0x28052805408c3003⟩,
      ⟨extendPacket9 0xe900e9002b0062, extendPacket9 0x2b002b001e000c, extendPacket9 0x441144114c806006⟩,
      ⟨extendPacket9 0x5a005a00de00e9, extendPacket9 0x2e002e00330007, extendPacket9 0x10a410a40c0c5005⟩,
      ⟨extendPacket9 0x2b002b006e0023, extendPacket9 0x2f002f001b002d, extendPacket9 0x4b004b000000000⟩,
      ⟨extendPacket9 0x640064006e0023, extendPacket9 0x300030001b002d, extendPacket9 0x7800780000000000⟩], [
      ⟨0, 1, extendPacket9 0x6893689301824209⟩,
      ⟨0, 2, extendPacket9 0x1bc01bc4e02030e⟩,
      ⟨0, 3, extendPacket9 0x51945194182b050f⟩,
      ⟨0, 4, extendPacket9 0x5002500251800000⟩,
      ⟨0, 5, extendPacket9 0x182b2707⟩,
      ⟨1, 2, extendPacket9 0x170417040182030e⟩,
      ⟨1, 3, extendPacket9 0x210621060000530c⟩,
      ⟨1, 4, extendPacket9 0x2802280200000000⟩,
      ⟨1, 5, extendPacket9 0x1105⟩,
      ⟨2, 3, extendPacket9 0x9040904140a01c5⟩,
      ⟨2, 4, extendPacket9 0x51800000⟩,
      ⟨2, 5, extendPacket9 0x2980298140a0000⟩,
      ⟨3, 4, extendPacket9 0x2c0000⟩,
      ⟨3, 5, extendPacket9 0x30e⟩,
      ⟨4, 5, extendPacket9 0x2c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x800080017001c, extendPacket9 0x20002003d0036, extendPacket9 0x5500550048030528⟩,
      ⟨extendPacket9 0x3100310023003e, extendPacket9 0x90009003c003e, extendPacket9 0x550055003003410a⟩,
      ⟨extendPacket9 0x8200820004008a, extendPacket9 0xc000c0009002e, extendPacket9 0x66006678004422⟩,
      ⟨extendPacket9 0x8a008a0017001c, extendPacket9 0xe000e003d0036, extendPacket9 0x66006600000000⟩], [
      ⟨0, 1, extendPacket9 0x4408440800000000⟩,
      ⟨0, 2, extendPacket9 0x159c159c6a210000⟩,
      ⟨0, 3, extendPacket9 0x5002500200000000⟩,
      ⟨0, 4, extendPacket9 0x28020000⟩,
      ⟨0, 5, extendPacket9 0x78000000⟩,
      ⟨1, 2, extendPacket9 0x1462146200000000⟩,
      ⟨1, 3, extendPacket9 0x50f050f00000525⟩,
      ⟨1, 4, extendPacket9 0x4422⟩,
      ⟨2, 4, extendPacket9 0x50280000⟩,
      ⟨3, 4, extendPacket9 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xca00ca00520009, extendPacket9 0x6000600380027, extendPacket9 0x66006600442208c4⟩,
      ⟨extendPacket9 0xc500c5006600c2, extendPacket9 0x11001100390028, extendPacket9 0x42094209140a1860⟩,
      ⟨extendPacket9 0xcd00cd008c006a, extendPacket9 0x130013000b000e, extendPacket9 0x24092409502810a4⟩], [
      ⟨0, 1, extendPacket9 0x630f630f50280ec0⟩,
      ⟨0, 2, extendPacket9 0x45b445b414200904⟩,
      ⟨0, 3, extendPacket9 0x904⟩,
      ⟨0, 4, extendPacket9 0x44224422002a0000⟩,
      ⟨0, 5, extendPacket9 0x502807c4⟩,
      ⟨1, 2, extendPacket9 0x220822080000120b⟩,
      ⟨1, 3, extendPacket9 0x2e1⟩,
      ⟨1, 4, extendPacket9 0x2208220800000000⟩,
      ⟨1, 5, extendPacket9 0x10c0⟩,
      ⟨2, 3, extendPacket9 0x324⟩,
      ⟨2, 4, extendPacket9 0x50280000⟩,
      ⟨2, 5, extendPacket9 0x1c5⟩,
      ⟨3, 5, extendPacket9 0x2e1⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x48004800da0008, extendPacket9 0xa000a003a0002, extendPacket9 0x6600660044225280⟩,
      ⟨extendPacket9 0x85008500ee001d, extendPacket9 0x190019003b0013, extendPacket9 0x42094209140a5280⟩,
      ⟨extendPacket9 0x8d008d00c50008, extendPacket9 0x1b001b00250002, extendPacket9 0x2409240950280000⟩], [
      ⟨0, 1, extendPacket9 0x630f630f502854c8⟩,
      ⟨0, 2, extendPacket9 0x1bc01bc44080000⟩,
      ⟨0, 3, extendPacket9 0x502804e0⟩,
      ⟨0, 4, extendPacket9 0x44224422002a0324⟩,
      ⟨1, 4, extendPacket9 0x22082208000051c7⟩,
      ⟨2, 4, extendPacket9 0x50280000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x7000700cd0048, extendPacket9 0x15001500070006, extendPacket9 0x4b004b2d005280⟩,
      ⟨extendPacket9 0xf000f0008005d, extendPacket9 0x17001700220017, extendPacket9 0x4b004b2d005280⟩], [
      ⟨0, 1, extendPacket9 0x11051105000054c8⟩,
      ⟨0, 2, extendPacket9 0x159c159c28020000⟩,
      ⟨0, 3, extendPacket9 0x4e0⟩,
      ⟨0, 4, extendPacket9 0x51800324⟩,
      ⟨0, 5, extendPacket9 0x3c220000⟩,
      ⟨1, 2, extendPacket9 0x1462146200000000⟩,
      ⟨1, 4, extendPacket9 0x2a002a000051c7⟩,
      ⟨2, 4, extendPacket9 0x51800000⟩,
      ⟨2, 5, extendPacket9 0x140a0000⟩,
      ⟨4, 5, extendPacket9 0x1a80000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x470047003800e0, extendPacket9 0x1d001d002a0020, extendPacket9 0x4b004b52804b00⟩,
      ⟨extendPacket9 0x4f004f004d0037, extendPacket9 0x1f001f00270019, extendPacket9 0x4b004b52804b00⟩], [
      ⟨0, 1, extendPacket9 0x1105110501824706⟩,
      ⟨0, 2, extendPacket9 0x159c159c4e020000⟩,
      ⟨0, 3, extendPacket9 0x42230de4⟩,
      ⟨0, 4, extendPacket9 0x51800a20⟩,
      ⟨0, 5, extendPacket9 0x6010a0a⟩,
      ⟨1, 2, extendPacket9 0x1462146201820000⟩,
      ⟨1, 3, extendPacket9 0x1824209⟩,
      ⟨1, 4, extendPacket9 0x2a002a00004107⟩,
      ⟨1, 5, extendPacket9 0x4107⟩,
      ⟨2, 3, extendPacket9 0x140a0000⟩,
      ⟨2, 4, extendPacket9 0x51800000⟩,
      ⟨2, 5, extendPacket9 0xa0a0000⟩,
      ⟨3, 4, extendPacket9 0x1a80000⟩,
      ⟨3, 5, extendPacket9 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xd700d7000c00df, extendPacket9 0x350035002b003b, extendPacket9 0x4b004b05500909⟩,
      ⟨extendPacket9 0xdf00df00c90015, extendPacket9 0x370037000e0011, extendPacket9 0x4b004b05500909⟩], [
      ⟨0, 1, extendPacket9 0x1105110500000f05⟩,
      ⟨0, 2, extendPacket9 0x159c159c00000000⟩,
      ⟨0, 3, extendPacket9 0x500be5⟩,
      ⟨0, 4, extendPacket9 0x51802222⟩,
      ⟨0, 5, extendPacket9 0x14200f05⟩,
      ⟨1, 2, extendPacket9 0x1462146200000000⟩,
      ⟨1, 3, extendPacket9 0x324⟩,
      ⟨1, 4, extendPacket9 0x2a002a0000002a⟩,
      ⟨2, 3, extendPacket9 0x500000⟩,
      ⟨2, 4, extendPacket9 0x51800000⟩,
      ⟨2, 5, extendPacket9 0x140a0000⟩,
      ⟨3, 4, extendPacket9 0x2208⟩,
      ⟨3, 5, extendPacket9 0x500324⟩,
      ⟨4, 5, extendPacket9 0x1a8002a⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0xfb00fb00f90083, extendPacket9 0xf000f00060009, extendPacket9 0x1122112255004803⟩,
      ⟨extendPacket9 0x76007600fd008b, extendPacket9 0x140014000f000b, extendPacket9 0xa0a0a0a05283003⟩,
      ⟨extendPacket9 0xf400f4003400bc, extendPacket9 0x18001800010012, extendPacket9 0x528052850287800⟩,
      ⟨extendPacket9 0x97009700f90083, extendPacket9 0x3d003d00060009, extendPacket9 0x1441144100000000⟩,
      ⟨extendPacket9 0x9f009f00f90083, extendPacket9 0x3f003f00060009, extendPacket9 0xa410a4100000000⟩], [
      ⟨0, 1, extendPacket9 0xf050f0550285c09⟩,
      ⟨0, 2, extendPacket9 0x140a140a44080000⟩,
      ⟨0, 3, extendPacket9 0x120b2cc8⟩,
      ⟨0, 4, extendPacket9 0x1420142051802802⟩,
      ⟨0, 5, extendPacket9 0x140a140a00000000⟩,
      ⟨1, 2, extendPacket9 0x1147114700000000⟩,
      ⟨1, 3, extendPacket9 0xa0a0a0a00005002⟩,
      ⟨1, 4, extendPacket9 0x525052500005002⟩,
      ⟨1, 5, extendPacket9 0xa0a0a0a00000000⟩,
      ⟨2, 3, extendPacket9 0x2a002a140a0000⟩,
      ⟨2, 4, extendPacket9 0x2a002a50280000⟩,
      ⟨3, 4, extendPacket9 0x2a002a01a80000⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x2c002c0027002b, extendPacket9 0x3a003a0035002f, extendPacket9 0x618061848030c21⟩,
      ⟨extendPacket9 0x5d005d00130063, extendPacket9 0x3b003b00340029, extendPacket9 0x5028502830031221⟩,
      ⟨extendPacket9 0xee00ee00bc009e, extendPacket9 0x3e003e0003001a, extendPacket9 0x1212121278001e00⟩,
      ⟨extendPacket9 0xf300f30027002b, extendPacket9 0xd000d0035002f, extendPacket9 0x4422442200000000⟩], [
      ⟨0, 1, extendPacket9 0x440844087800120b⟩,
      ⟨0, 2, extendPacket9 0x500250026a2108c1⟩,
      ⟨0, 3, extendPacket9 0x4e0⟩,
      ⟨0, 4, extendPacket9 0x4408440828020a20⟩,
      ⟨0, 5, extendPacket9 0x4408440878000a0a⟩,
      ⟨1, 2, extendPacket9 0x62b062b00000601⟩,
      ⟨1, 4, extendPacket9 0x1420⟩,
      ⟨1, 5, extendPacket9 0x140a⟩,
      ⟨2, 3, extendPacket9 0x2e1⟩,
      ⟨2, 4, extendPacket9 0x2b202b250280000⟩,
      ⟨2, 5, extendPacket9 0x2b202b200000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0xa100a1008000d7, extendPacket9 0x21002100200039, extendPacket9 0x221122111e003003⟩,
      ⟨extendPacket9 0xa900a9009b00d6, extendPacket9 0x2300230036001c, extendPacket9 0x4411441112216006⟩,
      ⟨extendPacket9 0xa600a6004500b5, extendPacket9 0x34003400050035, extendPacket9 0x601860180c215005⟩,
      ⟨extendPacket9 0xae00ae008000d7, extendPacket9 0x36003600200039, extendPacket9 0x618061800000000⟩], [
      ⟨0, 1, extendPacket9 0x630f630f12214706⟩,
      ⟨0, 2, extendPacket9 0x45b445b4180123cd⟩,
      ⟨0, 3, extendPacket9 0x50f⟩,
      ⟨0, 4, extendPacket9 0x4422442212210000⟩,
      ⟨0, 5, extendPacket9 0xc212208⟩,
      ⟨1, 2, extendPacket9 0x220822080601120b⟩,
      ⟨1, 3, extendPacket9 0x530c⟩,
      ⟨1, 4, extendPacket9 0x2208220800000000⟩,
      ⟨1, 5, extendPacket9 0x6014107⟩,
      ⟨2, 3, extendPacket9 0x30e⟩,
      ⟨2, 4, extendPacket9 0x6010000⟩,
      ⟨2, 5, extendPacket9 0x601030e⟩,
      ⟨3, 5, extendPacket9 0x30e⟩,
      ⟨4, 5, extendPacket9 0x6010000⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0xb300b3007900fc, extendPacket9 0x5000500260016, extendPacket9 0x480348032a805028⟩,
      ⟨extendPacket9 0xbb00bb003c00f4, extendPacket9 0x7000700230014, extendPacket9 0x3003300302a80528⟩,
      ⟨extendPacket9 0xbc00bc00750001, extendPacket9 0x120012000d0025, extendPacket9 0x7800780028285500⟩], [
      ⟨0, 1, extendPacket9 0x6905690529aa530c⟩,
      ⟨0, 2, extendPacket9 0x519451941e2a0000⟩,
      ⟨0, 3, extendPacket9 0x282807c4⟩,
      ⟨0, 4, extendPacket9 0x5002500251800000⟩,
      ⟨0, 5, extendPacket9 0x2e290000⟩,
      ⟨1, 2, extendPacket9 0x2802280201820000⟩,
      ⟨1, 3, extendPacket9 0x324⟩,
      ⟨1, 4, extendPacket9 0x280228020000550d⟩,
      ⟨1, 5, extendPacket9 0x550d⟩,
      ⟨2, 4, extendPacket9 0x51800000⟩,
      ⟨2, 5, extendPacket9 0xa0a0000⟩]⟩]⟩

private theorem packet9_ok : packet9.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet9 = true)

private def block9 : Section.Block 4 2119 := ⟨ledger0, packet9, ⟨packet9_ok⟩⟩

private theorem paid9 : Section.Scores.paid block9 = true :=
  by kernel_check_true

private def extendPacket10 := widen 8 0 0

private def packet10 : Section.Packet :=
  ⟨0, masks 8 0 [0x91, 0x32], 6, ![
    ⟨extendPacket10 0xb4, extendPacket10 0x628⟩,
    ⟨extendPacket10 0x8, extendPacket10 0x7f80⟩,
    ⟨extendPacket10 0x71, extendPacket10 0x5401⟩,
    ⟨extendPacket10 0x22, extendPacket10 0x6622⟩,
    ⟨extendPacket10 0x40, extendPacket10 0x104⟩,
    ⟨extendPacket10 0xb0, extendPacket10 0x7e50⟩], [
    ⟨16, [
      ⟨extendPacket10 0xc5, extendPacket10 0x5, extendPacket10 0x4209⟩,
      ⟨extendPacket10 0xe7, extendPacket10 0xd, extendPacket10 0x2409⟩,
      ⟨extendPacket10 0x8, extendPacket10 0x2, extendPacket10 0x6600⟩], [
      ⟨0, 1, extendPacket10 0x5002⟩,
      ⟨0, 2, extendPacket10 0x1420⟩,
      ⟨0, 3, extendPacket10 0x2208⟩,
      ⟨1, 2, extendPacket10 0x6600⟩,
      ⟨1, 3, extendPacket10 0x2208⟩,
      ⟨2, 3, extendPacket10 0x4b1⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x13, extendPacket10 0x1c, extendPacket10 0x1221⟩,
      ⟨extendPacket10 0x1b, extendPacket10 0x1e, extendPacket10 0xc21⟩,
      ⟨extendPacket10 0xde, extendPacket10 0x1b, extendPacket10 0x1e00⟩], [
      ⟨0, 1, extendPacket10 0xa20⟩,
      ⟨0, 2, extendPacket10 0x1690⟩,
      ⟨1, 2, extendPacket10 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x6a, extendPacket10 0x1a, extendPacket10 0x1806⟩,
      ⟨extendPacket10 0xd2, extendPacket10 0x38, extendPacket10 0x924⟩,
      ⟨extendPacket10 0x2a, extendPacket10 0xa, extendPacket10 0x1122⟩], [
      ⟨0, 1, extendPacket10 0xa20⟩,
      ⟨0, 5, extendPacket10 0xa20⟩,
      ⟨1, 4, extendPacket10 0x1115⟩,
      ⟨1, 5, extendPacket10 0xa0a⟩,
      ⟨3, 4, extendPacket10 0x2a⟩,
      ⟨4, 5, extendPacket10 0x184⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xcd, extendPacket10 0x7, extendPacket10 0x909⟩,
      ⟨extendPacket10 0xef, extendPacket10 0xf, extendPacket10 0x909⟩], [
      ⟨0, 1, extendPacket10 0x3003⟩,
      ⟨0, 2, extendPacket10 0x1420⟩,
      ⟨0, 3, extendPacket10 0x2409⟩,
      ⟨1, 3, extendPacket10 0x914⟩,
      ⟨2, 3, extendPacket10 0x4b1⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x85, extendPacket10 0x15, extendPacket10 0x4224⟩,
      ⟨extendPacket10 0x62, extendPacket10 0x18, extendPacket10 0x4224⟩], [
      ⟨0, 1, extendPacket10 0x5537⟩,
      ⟨0, 2, extendPacket10 0x1420⟩,
      ⟨0, 3, extendPacket10 0x2b0⟩,
      ⟨0, 4, extendPacket10 0x184⟩,
      ⟨1, 2, extendPacket10 0x4716⟩,
      ⟨1, 3, extendPacket10 0x413d⟩,
      ⟨2, 4, extendPacket10 0x184⟩,
      ⟨3, 4, extendPacket10 0x184⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x4, extendPacket10 0x21, extendPacket10 0x1818⟩,
      ⟨extendPacket10 0x26, extendPacket10 0x29, extendPacket10 0x1818⟩], [
      ⟨0, 1, extendPacket10 0x2802⟩,
      ⟨0, 3, extendPacket10 0x2208⟩,
      ⟨0, 5, extendPacket10 0xa20⟩,
      ⟨1, 3, extendPacket10 0x1801⟩,
      ⟨3, 5, extendPacket10 0x2b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x44, extendPacket10 0x31, extendPacket10 0x1818⟩,
      ⟨extendPacket10 0x66, extendPacket10 0x39, extendPacket10 0x1818⟩], [
      ⟨0, 1, extendPacket10 0x2802⟩,
      ⟨0, 3, extendPacket10 0x2208⟩,
      ⟨0, 5, extendPacket10 0xa20⟩,
      ⟨1, 3, extendPacket10 0x1801⟩,
      ⟨3, 5, extendPacket10 0x2b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0xc, extendPacket10 0x23, extendPacket10 0x550⟩,
      ⟨extendPacket10 0xc9, extendPacket10 0x26, extendPacket10 0x550⟩], [
      ⟨0, 1, extendPacket10 0x1115⟩,
      ⟨0, 2, extendPacket10 0x1690⟩,
      ⟨0, 5, extendPacket10 0x50⟩,
      ⟨1, 2, extendPacket10 0x31e⟩,
      ⟨2, 5, extendPacket10 0x50⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x5f, extendPacket10 0x2f, extendPacket10 0x1089⟩,
      ⟨extendPacket10 0x3d, extendPacket10 0x37, extendPacket10 0x1089⟩], [
      ⟨0, 1, extendPacket10 0x3003⟩,
      ⟨0, 2, extendPacket10 0x1420⟩,
      ⟨0, 3, extendPacket10 0x2409⟩,
      ⟨0, 4, extendPacket10 0x49b⟩,
      ⟨1, 3, extendPacket10 0x1091⟩,
      ⟨1, 4, extendPacket10 0x1091⟩,
      ⟨2, 3, extendPacket10 0x4b1⟩,
      ⟨2, 4, extendPacket10 0x49b⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x1f, extendPacket10 0x3f, extendPacket10 0x2442⟩,
      ⟨extendPacket10 0xda, extendPacket10 0x3a, extendPacket10 0x2442⟩], [
      ⟨0, 1, extendPacket10 0x1801⟩,
      ⟨0, 2, extendPacket10 0x1420⟩,
      ⟨0, 3, extendPacket10 0x2092⟩,
      ⟨0, 5, extendPacket10 0x8c0⟩,
      ⟨1, 2, extendPacket10 0x2208⟩,
      ⟨2, 3, extendPacket10 0x2a⟩,
      ⟨2, 5, extendPacket10 0x2ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket10 0x35, extendPacket10 0x35, extendPacket10 0x909⟩,
      ⟨extendPacket10 0x17, extendPacket10 0x3d, extendPacket10 0x909⟩], [
      ⟨0, 1, extendPacket10 0x3003⟩,
      ⟨0, 2, extendPacket10 0x1420⟩,
      ⟨0, 3, extendPacket10 0x2409⟩,
      ⟨1, 3, extendPacket10 0x914⟩,
      ⟨2, 3, extendPacket10 0x4b1⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0xaf, extendPacket10 0x1f, extendPacket10 0x4209⟩,
      ⟨extendPacket10 0x8d, extendPacket10 0x17, extendPacket10 0x2409⟩,
      ⟨extendPacket10 0x48, extendPacket10 0x12, extendPacket10 0x6600⟩], [
      ⟨0, 1, extendPacket10 0x5603⟩,
      ⟨0, 2, extendPacket10 0x1420⟩,
      ⟨0, 3, extendPacket10 0x2409⟩,
      ⟨1, 2, extendPacket10 0x6600⟩,
      ⟨1, 3, extendPacket10 0x4209⟩,
      ⟨2, 3, extendPacket10 0x4b1⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x57, extendPacket10 0x2d, extendPacket10 0x4209⟩,
      ⟨extendPacket10 0xa7, extendPacket10 0x1d, extendPacket10 0x2409⟩,
      ⟨extendPacket10 0x22, extendPacket10 0x8, extendPacket10 0x6600⟩], [
      ⟨0, 1, extendPacket10 0x7e01⟩,
      ⟨0, 2, extendPacket10 0x1690⟩,
      ⟨0, 4, extendPacket10 0x29a⟩,
      ⟨0, 5, extendPacket10 0xc0b⟩,
      ⟨1, 2, extendPacket10 0x6600⟩,
      ⟨1, 4, extendPacket10 0x2208⟩,
      ⟨1, 5, extendPacket10 0x4209⟩,
      ⟨2, 4, extendPacket10 0x49b⟩,
      ⟨2, 5, extendPacket10 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0x53, extendPacket10 0xc, extendPacket10 0x1221⟩,
      ⟨extendPacket10 0x5b, extendPacket10 0xe, extendPacket10 0xc21⟩,
      ⟨extendPacket10 0x9e, extendPacket10 0xb, extendPacket10 0x1e00⟩], [
      ⟨0, 1, extendPacket10 0xa20⟩,
      ⟨0, 2, extendPacket10 0x1690⟩,
      ⟨1, 2, extendPacket10 0x1801⟩]⟩,
    ⟨8, [
      ⟨extendPacket10 0xfc, extendPacket10 0x13, extendPacket10 0x5028⟩,
      ⟨extendPacket10 0x31, extendPacket10 0x14, extendPacket10 0x5500⟩,
      ⟨extendPacket10 0xf4, extendPacket10 0x11, extendPacket10 0x528⟩], [
      ⟨0, 1, extendPacket10 0x413d⟩,
      ⟨0, 2, extendPacket10 0x1690⟩,
      ⟨1, 2, extendPacket10 0x531c⟩]⟩]⟩

private theorem packet10_ok : packet10.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet10 = true)

private def block10 : Section.Block 4 2119 := ⟨ledger0, packet10, ⟨packet10_ok⟩⟩

private theorem paid10 : Section.Scores.paid block10 = true :=
  by kernel_check_true

private def extendPacket11 := widen 8 1 0

private def packet11 : Section.Packet :=
  ⟨1, masks 8 1 [0xb10091, 0x320052], 6, ![
    ⟨extendPacket11 0x3400d4, extendPacket11 0x78280768⟩,
    ⟨extendPacket11 0x80008, extendPacket11 0x7f807f80⟩,
    ⟨extendPacket11 0xf10071, extendPacket11 0x2a015401⟩,
    ⟨extendPacket11 0x300020, extendPacket11 0x500044⟩,
    ⟨extendPacket11 0x400042, extendPacket11 0x1046762⟩,
    ⟨extendPacket11 0xa200d0, extendPacket11 0x18227f10⟩], [
    ⟨16, [
      ⟨extendPacket11 0x3c0042, extendPacket11 0x30010, extendPacket11 0x2a82442⟩,
      ⟨extendPacket11 0x4004a, extendPacket11 0x90012, extendPacket11 0x303010c2⟩,
      ⟨extendPacket11 0xc00c7, extendPacket11 0xb001d, extendPacket11 0x1983003⟩,
      ⟨extendPacket11 0xc1001b, extendPacket11 0xc001e, extendPacket11 0x22110483⟩,
      ⟨extendPacket11 0xc90042, extendPacket11 0xe0010, extendPacket11 0x11110000⟩], [
      ⟨0, 1, extendPacket11 0x11241444⟩,
      ⟨0, 2, extendPacket11 0x32820501⟩,
      ⟨0, 3, extendPacket11 0x2a0501⟩,
      ⟨0, 4, extendPacket11 0x2092⟩,
      ⟨1, 2, extendPacket11 0x3053199⟩,
      ⟨1, 3, extendPacket11 0x2813199⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x480062, extendPacket11 0x120018, extendPacket11 0x78002222⟩,
      ⟨extendPacket11 0x44006a, extendPacket11 0x19001a, extendPacket11 0x18181806⟩,
      ⟨extendPacket11 0x4c0004, extendPacket11 0x1b0021, extendPacket11 0x6181860⟩,
      ⟨extendPacket11 0x810081, extendPacket11 0x1c002c, extendPacket11 0x22112244⟩,
      ⟨extendPacket11 0x890062, extendPacket11 0x1e0018, extendPacket11 0x44110000⟩], [
      ⟨0, 1, extendPacket11 0x3c081865⟩,
      ⟨0, 2, extendPacket11 0x62800300⟩,
      ⟨0, 3, extendPacket11 0x78000000⟩,
      ⟨0, 4, extendPacket11 0x364⟩,
      ⟨0, 5, extendPacket11 0x364⟩,
      ⟨1, 2, extendPacket11 0x6012108⟩,
      ⟨1, 3, extendPacket11 0x184f⟩,
      ⟨1, 4, extendPacket11 0x3923⟩,
      ⟨1, 5, extendPacket11 0x3909⟩,
      ⟨2, 3, extendPacket11 0x4e⟩,
      ⟨3, 4, extendPacket11 0x64⟩,
      ⟨3, 5, extendPacket11 0x4e⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x34000c, extendPacket11 0x10023, extendPacket11 0x78000780⟩,
      ⟨extendPacket11 0x80089, extendPacket11 0x2002e, extendPacket11 0x33004411⟩,
      ⟨extendPacket11 0xc5004e, extendPacket11 0x50033, extendPacket11 0x42094092⟩,
      ⟨extendPacket11 0xcd0037, extendPacket11 0x70035, extendPacket11 0x9090303⟩], [
      ⟨0, 1, extendPacket11 0x390c5302⟩,
      ⟨0, 2, extendPacket11 0x4a821391⟩,
      ⟨0, 4, extendPacket11 0x601⟩,
      ⟨0, 5, extendPacket11 0x1b0⟩,
      ⟨1, 2, extendPacket11 0x3054109⟩,
      ⟨1, 3, extendPacket11 0x4109⟩,
      ⟨1, 4, extendPacket11 0x4093⟩,
      ⟨2, 3, extendPacket11 0x49b⟩,
      ⟨2, 4, extendPacket11 0x49b⟩,
      ⟨2, 5, extendPacket11 0x19a⟩,
      ⟨3, 5, extendPacket11 0x19a⟩,
      ⟨4, 5, extendPacket11 0x1b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x530008, extendPacket11 0x240002, extendPacket11 0x12215280⟩,
      ⟨extendPacket11 0x670051, extendPacket11 0x25000c, extendPacket11 0x42095005⟩,
      ⟨extendPacket11 0xe20059, extendPacket11 0x30000e, extendPacket11 0x11220285⟩,
      ⟨extendPacket11 0xd60008, extendPacket11 0x310002, extendPacket11 0x410a0000⟩], [
      ⟨0, 1, extendPacket11 0x9251444⟩,
      ⟨0, 2, extendPacket11 0x52a91690⟩,
      ⟨0, 3, extendPacket11 0x300⟩,
      ⟨0, 4, extendPacket11 0x50280000⟩,
      ⟨0, 5, extendPacket11 0x28020000⟩,
      ⟨1, 2, extendPacket11 0x5499⟩,
      ⟨1, 3, extendPacket11 0x51d6⟩,
      ⟨1, 5, extendPacket11 0x28280000⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x6300d4, extendPacket11 0x2c0001, extendPacket11 0x12210348⟩,
      ⟨extendPacket11 0x5700dc, extendPacket11 0x2d0003, extendPacket11 0x42093048⟩,
      ⟨extendPacket11 0xd20033, extendPacket11 0x380014, extendPacket11 0x11223300⟩,
      ⟨extendPacket11 0xe600d4, extendPacket11 0x390001, extendPacket11 0x410a0000⟩], [
      ⟨0, 1, extendPacket11 0x925246d⟩,
      ⟨0, 2, extendPacket11 0x52a91690⟩,
      ⟨0, 4, extendPacket11 0x50280300⟩,
      ⟨0, 5, extendPacket11 0x28020000⟩,
      ⟨1, 2, extendPacket11 0x3502⟩,
      ⟨1, 4, extendPacket11 0x3029⟩,
      ⟨1, 5, extendPacket11 0x28280000⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x380028, extendPacket11 0xa000a, extendPacket11 0x66003480⟩,
      ⟨extendPacket11 0x8500e7, extendPacket11 0x150015, extendPacket11 0x42093003⟩,
      ⟨extendPacket11 0x8d003b, extendPacket11 0x170016, extendPacket11 0x24090483⟩], [
      ⟨0, 1, extendPacket11 0x44081121⟩,
      ⟨0, 2, extendPacket11 0x62800501⟩,
      ⟨0, 3, extendPacket11 0x60010501⟩,
      ⟨0, 4, extendPacket11 0x60012593⟩,
      ⟨1, 2, extendPacket11 0x6013199⟩,
      ⟨1, 3, extendPacket11 0x6013199⟩,
      ⟨1, 4, extendPacket11 0x60131b3⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x5b002c, extendPacket11 0x26002b, extendPacket11 0x48304b0⟩,
      ⟨extendPacket11 0x6f00eb, extendPacket11 0x270036, extendPacket11 0x4830033⟩,
      ⟨extendPacket11 0x5b003f, extendPacket11 0x260037, extendPacket11 0x483⟩], [
      ⟨0, 1, extendPacket11 0xea02122⟩,
      ⟨0, 2, extendPacket11 0x28104b1⟩,
      ⟨0, 3, extendPacket11 0x4b1⟩,
      ⟨0, 4, extendPacket11 0x2423⟩,
      ⟨0, 5, extendPacket11 0x280201b0⟩,
      ⟨1, 2, extendPacket11 0x19a⟩,
      ⟨1, 3, extendPacket11 0x19a⟩,
      ⟨1, 4, extendPacket11 0x1b0⟩,
      ⟨1, 5, extendPacket11 0x28280000⟩,
      ⟨2, 5, extendPacket11 0x19a⟩,
      ⟨3, 5, extendPacket11 0x19a⟩,
      ⟨4, 5, extendPacket11 0x1b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x6b0085, extendPacket11 0x2e000d, extendPacket11 0x483002d⟩,
      ⟨extendPacket11 0x5f008d, extendPacket11 0x2f000f, extendPacket11 0x483002d⟩], [
      ⟨0, 1, extendPacket11 0xea0146e⟩,
      ⟨0, 2, extendPacket11 0x2811590⟩,
      ⟨0, 5, extendPacket11 0x28020000⟩,
      ⟨1, 2, extendPacket11 0x501⟩,
      ⟨1, 3, extendPacket11 0x4e⟩,
      ⟨1, 5, extendPacket11 0x28280000⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0xea00ef, extendPacket11 0x320017, extendPacket11 0x6060303⟩,
      ⟨extendPacket11 0xde0013, extendPacket11 0x33001c, extendPacket11 0x6060303⟩], [
      ⟨0, 1, extendPacket11 0xf242723⟩,
      ⟨0, 2, extendPacket11 0x501⟩,
      ⟨0, 3, extendPacket11 0x7b1⟩,
      ⟨0, 4, extendPacket11 0x1842092⟩,
      ⟨0, 5, extendPacket11 0x28020000⟩,
      ⟨1, 2, extendPacket11 0x501⟩,
      ⟨1, 4, extendPacket11 0x2a⟩,
      ⟨1, 5, extendPacket11 0x28280000⟩,
      ⟨2, 3, extendPacket11 0x49b⟩,
      ⟨3, 4, extendPacket11 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x1300cf, extendPacket11 0x34001f, extendPacket11 0x3034b00⟩,
      ⟨extendPacket11 0x2700d0, extendPacket11 0x350020, extendPacket11 0x3034b00⟩], [
      ⟨0, 1, extendPacket11 0x9255f23⟩,
      ⟨0, 2, extendPacket11 0x2811690⟩,
      ⟨0, 3, extendPacket11 0x300⟩,
      ⟨0, 4, extendPacket11 0x300⟩,
      ⟨0, 5, extendPacket11 0x28020300⟩,
      ⟨1, 2, extendPacket11 0x4d02⟩,
      ⟨1, 3, extendPacket11 0x4803⟩,
      ⟨1, 4, extendPacket11 0x4829⟩,
      ⟨1, 5, extendPacket11 0x28284803⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0x1b0055, extendPacket11 0x36002d, extendPacket11 0x483002d⟩,
      ⟨extendPacket11 0x2f005d, extendPacket11 0x37002f, extendPacket11 0x483002d⟩], [
      ⟨0, 1, extendPacket11 0xea0146e⟩,
      ⟨0, 2, extendPacket11 0x2811590⟩,
      ⟨0, 5, extendPacket11 0x28020000⟩,
      ⟨1, 2, extendPacket11 0x501⟩,
      ⟨1, 3, extendPacket11 0x4e⟩,
      ⟨1, 5, extendPacket11 0x28280000⟩]⟩,
    ⟨16, [
      ⟨extendPacket11 0xda0024, extendPacket11 0x3a0029, extendPacket11 0x6061818⟩,
      ⟨extendPacket11 0xee0046, extendPacket11 0x3b0031, extendPacket11 0x6061818⟩], [
      ⟨0, 1, extendPacket11 0xf242802⟩,
      ⟨0, 3, extendPacket11 0x19a⟩,
      ⟨0, 4, extendPacket11 0x1842108⟩,
      ⟨0, 5, extendPacket11 0x28020920⟩,
      ⟨1, 3, extendPacket11 0x1801⟩,
      ⟨1, 4, extendPacket11 0x1801⟩,
      ⟨1, 5, extendPacket11 0x28280000⟩,
      ⟨3, 5, extendPacket11 0x19a⟩,
      ⟨4, 5, extendPacket11 0x1b0⟩]⟩]⟩

private theorem packet11_ok : packet11.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet11 = true)

private def block11 : Section.Block 4 2119 := ⟨ledger0, packet11, ⟨packet11_ok⟩⟩

private theorem paid11 : Section.Scores.paid block11 = true :=
  by kernel_check_true

private def extendPacket12 := widen 8 2 0

private def packet12 : Section.Packet :=
  ⟨2, masks 8 2 [0x91008200130011, 0x72003400450052], 6, ![
    ⟨extendPacket12 0xb4007100710004, extendPacket12 0x628540154017878⟩,
    ⟨extendPacket12 0x8000800880088, extendPacket12 0x7f807f8001800180⟩,
    ⟨extendPacket12 0x31004000920071, extendPacket12 0x5505010418725401⟩,
    ⟨extendPacket12 0x22003000200020, extendPacket12 0x6622005000440044⟩,
    ⟨extendPacket12 0x600054006400c2, extendPacket12 0x140796879381962⟩,
    ⟨extendPacket12 0xd000c200800080, extendPacket12 0x7f1019627e007e00⟩], [
    ⟨16, [
      ⟨extendPacket12 0x22002400e300d9, extendPacket12 0x8001c0005000e, extendPacket12 0x4422181844225500⟩,
      ⟨extendPacket12 0x2a002c001a000c, extendPacket12 0xa001e00060023, extendPacket12 0x1122019811220528⟩,
      ⟨extendPacket12 0xd4005d00510004, extendPacket12 0x11001f00090001, extendPacket12 0x34810a450055028⟩,
      ⟨extendPacket12 0x5100c200d900d9, extendPacket12 0x140020000b000e, extendPacket12 0x1441094205050000⟩,
      ⟨extendPacket12 0xe5008200e300d9, extendPacket12 0x1500240005000e, extendPacket12 0x4209006600000000⟩], [
      ⟨0, 1, extendPacket12 0x4743018e06015028⟩,
      ⟨0, 2, extendPacket12 0x34b018e143a5002⟩,
      ⟨0, 3, extendPacket12 0x601000044084223⟩,
      ⟨0, 4, extendPacket12 0x1d1142001925180⟩,
      ⟨0, 5, extendPacket12 0x140a⟩,
      ⟨1, 2, extendPacket12 0x5548090412670000⟩,
      ⟨1, 3, extendPacket12 0x5363095e00460000⟩,
      ⟨1, 4, extendPacket12 0x50021d7e00000000⟩,
      ⟨1, 5, extendPacket12 0x90400000000⟩,
      ⟨2, 3, extendPacket12 0x18e1211140a⟩,
      ⟨2, 4, extendPacket12 0x54a01d443815180⟩,
      ⟨2, 5, extendPacket12 0x18e0000140a⟩,
      ⟨3, 4, extendPacket12 0x1a4019201a8⟩,
      ⟨4, 5, extendPacket12 0x1a4000001a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x680031003a0051, extendPacket12 0x120005000e000c, extendPacket12 0x6600550008a25005⟩,
      ⟨extendPacket12 0xdc0048004b00d1, extendPacket12 0x130006000f002c, extendPacket12 0x28284c804cb32805⟩,
      ⟨extendPacket12 0x59000100870024, extendPacket12 0x16000d00150009, extendPacket12 0x2244111124097800⟩,
      ⟨extendPacket12 0xed000900440051, extendPacket12 0x17000f0018000c, extendPacket12 0xc0c089160180000⟩,
      ⟨extendPacket12 0x420031003a0051, extendPacket12 0x180005000e000c, extendPacket12 0x6060000000000000⟩], [
      ⟨0, 1, extendPacket12 0x27425d87578b0000⟩,
      ⟨0, 2, extendPacket12 0x34e00005a226600⟩,
      ⟨0, 3, extendPacket12 0x2b0140a06010000⟩,
      ⟨0, 4, extendPacket12 0x601158475990000⟩,
      ⟨0, 5, extendPacket12 0x3c46⟩,
      ⟨1, 2, extendPacket12 0x2d48000012110000⟩,
      ⟨1, 3, extendPacket12 0x63600ddf00000000⟩,
      ⟨1, 4, extendPacket12 0x34b145000000000⟩,
      ⟨2, 4, extendPacket12 0x54a000030190000⟩,
      ⟨2, 5, extendPacket12 0x1801⟩,
      ⟨3, 4, extendPacket12 0x1d1000022080000⟩,
      ⟨3, 5, extendPacket12 0x4e⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x310054000f00c6, extendPacket12 0x4001000170011, extendPacket12 0x5053048004b410a⟩,
      ⟨extendPacket12 0x39005c0035004e, extendPacket12 0x6001200190013, extendPacket12 0x28504c8002d4092⟩,
      ⟨extendPacket12 0x13002d00cc002c, extendPacket12 0xc0013001a002b, extendPacket12 0x303108960600198⟩,
      ⟨extendPacket12 0x1b006500d600c6, extendPacket12 0xe0015001c0011, extendPacket12 0x483240960060000⟩], [
      ⟨0, 1, extendPacket12 0x361258742094209⟩,
      ⟨0, 2, extendPacket12 0x7d0048142230000⟩,
      ⟨0, 3, extendPacket12 0x6010000124d0018⟩,
      ⟨0, 4, extendPacket12 0x158400000018⟩,
      ⟨0, 5, extendPacket12 0x18⟩,
      ⟨1, 2, extendPacket12 0x6042802002a0000⟩,
      ⟨1, 3, extendPacket12 0x1fb000000000182⟩,
      ⟨1, 4, extendPacket12 0x145022080182⟩,
      ⟨1, 5, extendPacket12 0x182⟩,
      ⟨2, 3, extendPacket12 0x12570000⟩,
      ⟨2, 4, extendPacket12 0x88a22080000⟩,
      ⟨3, 4, extendPacket12 0x1a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x640014002f004a, extendPacket12 0x210014001f0012, extendPacket12 0x18183048300310c2⟩,
      ⟨extendPacket12 0x6c001c0080003f, extendPacket12 0x23001600200017, extendPacket12 0x61804c81e003480⟩,
      ⟨extendPacket12 0xe1006d00080042, extendPacket12 0x24001700220030, extendPacket12 0xa1410892d002442⟩,
      ⟨extendPacket12 0xe9001500eb004a, extendPacket12 0x26001900270012, extendPacket12 0x1414240903030000⟩], [
      ⟨0, 1, extendPacket12 0x1b4a2587000031e5⟩,
      ⟨0, 2, extendPacket12 0x7d0048144083602⟩,
      ⟨0, 3, extendPacket12 0x481120b0000⟩,
      ⟨0, 4, extendPacket12 0x158425815180⟩,
      ⟨0, 5, extendPacket12 0x120b3067⟩,
      ⟨1, 2, extendPacket12 0x1804280218011588⟩,
      ⟨1, 3, extendPacket12 0x210600000000⟩,
      ⟨1, 4, extendPacket12 0x14500000002a⟩,
      ⟨1, 5, extendPacket12 0x6010000⟩,
      ⟨2, 3, extendPacket12 0x1a0000⟩,
      ⟨2, 4, extendPacket12 0x88a73825180⟩,
      ⟨2, 5, extendPacket12 0x61b140a⟩,
      ⟨3, 4, extendPacket12 0x18e22120000⟩,
      ⟨4, 5, extendPacket12 0x2413002a⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0xcb00640032006e, extendPacket12 0x2e0018002c001b, extendPacket12 0x3030303044224092⟩,
      ⟨extendPacket12 0x4006c0043003b, extendPacket12 0x31001a002d0016, extendPacket12 0x181804b000334c80⟩,
      ⟨extendPacket12 0xc001d00e40046, extendPacket12 0x33001b00300031, extendPacket12 0x78108906180c12⟩,
      ⟨extendPacket12 0x810055001d006e, extendPacket12 0x34001d0033001b, extendPacket12 0x2850240942090000⟩], [
      ⟨0, 1, extendPacket12 0x1b4a2587560319b1⟩,
      ⟨0, 2, extendPacket12 0x2b004815c234e02⟩,
      ⟨0, 3, extendPacket12 0x2b0000056034211⟩,
      ⟨0, 4, extendPacket12 0x560158456195180⟩,
      ⟨0, 5, extendPacket12 0xa0a1833⟩,
      ⟨1, 2, extendPacket12 0x1b4a280212111588⟩,
      ⟨1, 3, extendPacket12 0x3348005a00000182⟩,
      ⟨1, 4, extendPacket12 0x3348147a001a002a⟩,
      ⟨1, 5, extendPacket12 0x6010000⟩,
      ⟨2, 3, extendPacket12 0x12110000⟩,
      ⟨2, 4, extendPacket12 0x54a088a12115180⟩,
      ⟨2, 5, extendPacket12 0x140a⟩,
      ⟨3, 4, extendPacket12 0x182⟩,
      ⟨3, 5, extendPacket12 0x1d1000000000000⟩,
      ⟨4, 5, extendPacket12 0x29a00000000002a⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x800080059001b, extendPacket12 0x20002002b001e, extendPacket12 0x66004c800a414803⟩,
      ⟨extendPacket12 0x850041006c00e6, extendPacket12 0x5000900320019, extendPacket12 0x4209441106186006⟩,
      ⟨extendPacket12 0x8d004900070059, extendPacket12 0x7000b0035002e, extendPacket12 0x2409089109092805⟩,
      ⟨extendPacket12 0x8000800c4001b, extendPacket12 0x200020038001e, extendPacket12 0x5500000⟩], [
      ⟨0, 1, extendPacket12 0x634a5d8706016065⟩,
      ⟨0, 2, extendPacket12 0x7d0000048456c44⟩,
      ⟨0, 3, extendPacket12 0x4408120b0064⟩,
      ⟨0, 4, extendPacket12 0x158407893a47⟩,
      ⟨0, 5, extendPacket12 0xa0a3c46⟩,
      ⟨1, 2, extendPacket12 0x600100000a4c0000⟩,
      ⟨1, 3, extendPacket12 0x8d00000004e⟩,
      ⟨1, 4, extendPacket12 0x1450001a002a⟩,
      ⟨2, 3, extendPacket12 0x1801004e⟩,
      ⟨2, 4, extendPacket12 0x49cd120b⟩,
      ⟨2, 5, extendPacket12 0x1801⟩,
      ⟨3, 4, extendPacket12 0x1920064⟩,
      ⟨3, 5, extendPacket12 0x601004e⟩,
      ⟨4, 5, extendPacket12 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0xc70039008f0037, extendPacket12 0x1d000700370035, extendPacket12 0x4b2a80004b4b00⟩,
      ⟨extendPacket12 0xcf0038004c0062, extendPacket12 0x1f000a003a0038, extendPacket12 0x4b4b078006604224⟩,
      ⟨extendPacket12 0xd00025003d00e2, extendPacket12 0x200011003b0018, extendPacket12 0x4b002d00002d0924⟩,
      ⟨extendPacket12 0xc7003900560037, extendPacket12 0x1d0007003c0035, extendPacket12 0x6060000⟩], [
      ⟨0, 1, extendPacket12 0x4e28168a00000000⟩,
      ⟨0, 2, extendPacket12 0x7d0000042235002⟩,
      ⟨0, 3, extendPacket12 0x124d5a22⟩,
      ⟨0, 4, extendPacket12 0x158400005180⟩,
      ⟨0, 5, extendPacket12 0xa44⟩,
      ⟨1, 2, extendPacket12 0x4d492a8200460000⟩,
      ⟨1, 3, extendPacket12 0x4b62078f00460000⟩,
      ⟨1, 4, extendPacket12 0x4b48390700000000⟩,
      ⟨1, 5, extendPacket12 0x4b48000006010000⟩,
      ⟨2, 3, extendPacket12 0x1257140a⟩,
      ⟨2, 4, extendPacket12 0x42095180⟩,
      ⟨2, 5, extendPacket12 0x6010a0a⟩,
      ⟨3, 4, extendPacket12 0x1a01a8⟩,
      ⟨3, 5, extendPacket12 0x64f⟩,
      ⟨4, 5, extendPacket12 0x1a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x5500ca00c300dd, extendPacket12 0x250022000d000f, extendPacket12 0xc0c660044112d00⟩,
      ⟨extendPacket12 0x5d00e700150008, extendPacket12 0x27003100110022, extendPacket12 0x120c240924092d00⟩,
      ⟨extendPacket12 0x4600ef00ec00dd, extendPacket12 0x2900330012000f, extendPacket12 0x1e00420960180000⟩], [
      ⟨0, 1, extendPacket12 0x34b270750020000⟩,
      ⟨0, 2, extendPacket12 0x7d0000056192802⟩,
      ⟨0, 3, extendPacket12 0x601000056033a23⟩,
      ⟨0, 4, extendPacket12 0x4586740b5180⟩,
      ⟨0, 5, extendPacket12 0x3c22⟩,
      ⟨1, 2, extendPacket12 0x1804000012110000⟩,
      ⟨1, 3, extendPacket12 0x1801000000000000⟩,
      ⟨1, 4, extendPacket12 0x220822080000⟩,
      ⟨2, 3, extendPacket12 0x1211140a⟩,
      ⟨2, 4, extendPacket12 0x12115180⟩,
      ⟨2, 5, extendPacket12 0x140a⟩,
      ⟨3, 4, extendPacket12 0x1a8⟩,
      ⟨4, 5, extendPacket12 0x1a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x4a0083005e0028, extendPacket12 0x1a0029001e002a, extendPacket12 0x8a2003360065280⟩,
      ⟨extendPacket12 0x4e008b0012005d, extendPacket12 0x2b002b0024002f, extendPacket12 0x4092003342425280⟩,
      ⟨extendPacket12 0xc3008300d10028, extendPacket12 0x2c00290029002a, extendPacket12 0x4830000022440000⟩], [
      ⟨0, 1, extendPacket12 0x64b0110550020182⟩,
      ⟨0, 2, extendPacket12 0x56000005a084e02⟩,
      ⟨0, 3, extendPacket12 0x20920000444e0000⟩,
      ⟨0, 4, extendPacket12 0x158466005180⟩,
      ⟨0, 5, extendPacket12 0x1d100005a080601⟩,
      ⟨1, 2, extendPacket12 0x4e02000012570182⟩,
      ⟨1, 3, extendPacket12 0x5a00460000⟩,
      ⟨1, 4, extendPacket12 0x890145022120000⟩,
      ⟨1, 5, extendPacket12 0x890002a00000000⟩,
      ⟨2, 3, extendPacket12 0x460000⟩,
      ⟨2, 4, extendPacket12 0x60475180⟩,
      ⟨2, 5, extendPacket12 0x29a000012570a0a⟩,
      ⟨3, 4, extendPacket12 0x2a000000460000⟩,
      ⟨3, 5, extendPacket12 0x2a000006470000⟩,
      ⟨4, 5, extendPacket12 0x24130000⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x3500c3006300d5, extendPacket12 0x35002d0025002d, extendPacket12 0xc0c00333003002d⟩,
      ⟨extendPacket12 0x3d00cb00280055, extendPacket12 0x37002f002a000d, extendPacket12 0x120c00333300002d⟩,
      ⟨extendPacket12 0x2600c300cb00d5, extendPacket12 0x39002d002f002d, extendPacket12 0x1e00000003030000⟩], [
      ⟨0, 1, extendPacket12 0x34b1105120b0000⟩,
      ⟨0, 2, extendPacket12 0x7d000001e001e00⟩,
      ⟨0, 3, extendPacket12 0x6010000120b0000⟩,
      ⟨0, 4, extendPacket12 0x158423800000⟩,
      ⟨0, 5, extendPacket12 0xa0a146e⟩,
      ⟨1, 2, extendPacket12 0x18040000001a0000⟩,
      ⟨1, 3, extendPacket12 0x1801005a00000000⟩,
      ⟨1, 4, extendPacket12 0x145022120000⟩,
      ⟨1, 5, extendPacket12 0x2a00000000⟩,
      ⟨2, 3, extendPacket12 0x1a0000⟩,
      ⟨2, 4, extendPacket12 0x23800000⟩,
      ⟨2, 5, extendPacket12 0x6011801⟩,
      ⟨3, 4, extendPacket12 0x22120000⟩,
      ⟨3, 5, extendPacket12 0x4e⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x8900d7006b0017, extendPacket12 0x3600390007003d, extendPacket12 0x4411004b4830004b⟩,
      ⟨extendPacket12 0x2e00df0064001f, extendPacket12 0x3b003b0010001f, extendPacket12 0x4092004b4830004b⟩,
      ⟨extendPacket12 0x1f00d7006b0017, extendPacket12 0x3f00390007003d, extendPacket12 0x483000000000000⟩], [
      ⟨0, 1, extendPacket12 0x474311055002126f⟩,
      ⟨0, 2, extendPacket12 0x4b100005a381e00⟩,
      ⟨0, 3, extendPacket12 0x601000000000000⟩,
      ⟨0, 4, extendPacket12 0x158450020000⟩,
      ⟨0, 5, extendPacket12 0x1d100000000146e⟩,
      ⟨1, 2, extendPacket12 0x469200001831120b⟩,
      ⟨1, 3, extendPacket12 0x4209000000000000⟩,
      ⟨1, 4, extendPacket12 0x147a0000002a⟩,
      ⟨1, 5, extendPacket12 0x2a00000000⟩,
      ⟨2, 3, extendPacket12 0x1fb000000000000⟩,
      ⟨2, 4, extendPacket12 0x18310000⟩,
      ⟨2, 5, extendPacket12 0x29a000000001801⟩,
      ⟨3, 5, extendPacket12 0x1d1000000000000⟩,
      ⟨4, 5, extendPacket12 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket12 0x7b008a002700f9, extendPacket12 0x1e0026003d0006, extendPacket12 0x8a26600410a5500⟩,
      ⟨extendPacket12 0xfa00de00de00fd, extendPacket12 0x2a0036003e0007, extendPacket12 0x44221e001e000528⟩,
      ⟨extendPacket12 0x7700b300f9008c, extendPacket12 0x2d002100030003, extendPacket12 0xa0a480355005028⟩,
      ⟨extendPacket12 0x7f00bb007e00f9, extendPacket12 0x2f002300160006, extendPacket12 0x208a3003208a0000⟩,
      ⟨extendPacket12 0xa3008a007900f9, extendPacket12 0x3c002600230006, extendPacket12 0x441100002a800000⟩,
      ⟨extendPacket12 0xab008a002700f9, extendPacket12 0x3e0026003d0006, extendPacket12 0x2211000000000000⟩], [
      ⟨0, 1, extendPacket12 0x2ff86905518a0000⟩,
      ⟨0, 2, extendPacket12 0x7d05002140a4408⟩,
      ⟨0, 3, extendPacket12 0x50020000⟩,
      ⟨0, 4, extendPacket12 0x601158467885180⟩,
      ⟨0, 5, extendPacket12 0x4e020000⟩,
      ⟨1, 2, extendPacket12 0x4209280213830000⟩,
      ⟨1, 3, extendPacket12 0x2a000000000000⟩,
      ⟨1, 4, extendPacket12 0x68910a2001880000⟩,
      ⟨1, 5, extendPacket12 0x890002a01880000⟩,
      ⟨2, 3, extendPacket12 0x2a00000a0a0000⟩,
      ⟨2, 4, extendPacket12 0x78005028⟩,
      ⟨2, 5, extendPacket12 0x120b0000⟩,
      ⟨3, 4, extendPacket12 0x2a000001880000⟩,
      ⟨3, 5, extendPacket12 0x2a000006010000⟩,
      ⟨4, 5, extendPacket12 0x22080000⟩]⟩,
    ⟨8, [
      ⟨extendPacket12 0x1700d6009200b3, extendPacket12 0x3d003400040014, extendPacket12 0x4209410a18604803⟩,
      ⟨extendPacket12 0xbc00ee009d00b7, extendPacket12 0x3003e00130015, extendPacket12 0x7800140a0c213003⟩,
      ⟨extendPacket12 0x9e00f3009a0080, extendPacket12 0xb002500260020, extendPacket12 0x1e00442206607800⟩,
      ⟨extendPacket12 0xa700fb009500b3, extendPacket12 0xd002700310014, extendPacket12 0x2409112212210000⟩], [
      ⟨0, 1, extendPacket12 0x601140a06010000⟩,
      ⟨0, 2, extendPacket12 0x7d000001e006a21⟩,
      ⟨0, 3, extendPacket12 0x140a00000000⟩,
      ⟨0, 4, extendPacket12 0x49b458600002802⟩,
      ⟨0, 5, extendPacket12 0x34b000006017800⟩,
      ⟨1, 2, extendPacket12 0x634a00000a4c0000⟩,
      ⟨1, 3, extendPacket12 0x7800000000000000⟩,
      ⟨1, 4, extendPacket12 0x4209112f00000000⟩,
      ⟨1, 5, extendPacket12 0x4142000006010000⟩,
      ⟨2, 4, extendPacket12 0x49b000018015028⟩,
      ⟨2, 5, extendPacket12 0x34b0000124d0000⟩,
      ⟨3, 4, extendPacket12 0x2a00000000⟩,
      ⟨3, 5, extendPacket12 0x2a00000000⟩,
      ⟨4, 5, extendPacket12 0x6010000⟩]⟩]⟩

private theorem packet12_ok : packet12.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet12 = true)

private def block12 : Section.Block 4 2119 := ⟨ledger0, packet12, ⟨packet12_ok⟩⟩

private theorem paid12 : Section.Scores.paid block12 = true :=
  by kernel_check_true

private def extendPacket13 := widen 8 2 0

private def packet13 : Section.Packet :=
  ⟨2, masks 8 2 [0x71001300110091, 0x52007500820082], 6, ![
    ⟨extendPacket13 0x54007100640064, extendPacket13 0x7968540179387938⟩,
    ⟨extendPacket13 0x88008800080008, extendPacket13 0x18001807f807f80⟩,
    ⟨extendPacket13 0x71009600710071, extendPacket13 0x5401600a54015401⟩,
    ⟨extendPacket13 0xe2002400400040, extendPacket13 0x1926783c01040104⟩,
    ⟨extendPacket13 0x50006000600060, extendPacket13 0x110014001400140⟩,
    ⟨extendPacket13 0x80008000a200f2, extendPacket13 0x7e007e0018221932⟩], [
    ⟨16, [
      ⟨extendPacket13 0x3a000800480048, extendPacket13 0x1a0022000a000a, extendPacket13 0x180678004c803480⟩,
      ⟨extendPacket13 0x6e0067000c006c, extendPacket13 0x1b002500130003, extendPacket13 0x408c4803078004b0⟩,
      ⟨extendPacket13 0x1f008700df00cb, extendPacket13 0x1f00150037002e, extendPacket13 0x48330034b003030⟩,
      ⟨extendPacket13 0x80000800480048, extendPacket13 0x200022000a000a, extendPacket13 0x1e00000000000000⟩,
      ⟨extendPacket13 0x2d000800480048, extendPacket13 0x270022000a000a, extendPacket13 0x4209000000000000⟩], [
      ⟨0, 1, extendPacket13 0x1801500208a001d4⟩,
      ⟨0, 2, extendPacket13 0x45b866004c8234b2⟩,
      ⟨0, 3, extendPacket13 0x5a0e000048030030⟩,
      ⟨0, 4, extendPacket13 0x5a08120548030000⟩,
      ⟨0, 5, extendPacket13 0x5a08180141451175⟩,
      ⟨1, 2, extendPacket13 0x19a2208034c0000⟩,
      ⟨1, 3, extendPacket13 0xa0a04810481⟩,
      ⟨1, 4, extendPacket13 0x4810000⟩,
      ⟨1, 5, extendPacket13 0x60100000a20215c⟩,
      ⟨2, 3, extendPacket13 0x62b180100000000⟩,
      ⟨2, 4, extendPacket13 0x601220600000000⟩,
      ⟨2, 5, extendPacket13 0x601240700000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xea00e000550068, extendPacket13 0x2a0030000d0012, extendPacket13 0x2222780024093480⟩,
      ⟨extendPacket13 0xcf00ef001d002c, extendPacket13 0x2f00270007000b, extendPacket13 0x42424803108904b0⟩,
      ⟨extendPacket13 0xd0006f006800eb, extendPacket13 0x30000700120036, extendPacket13 0x4b00300334803030⟩,
      ⟨extendPacket13 0x5800e000550068, extendPacket13 0x320030000d0012, extendPacket13 0x2a80000000000000⟩,
      ⟨extendPacket13 0xc00e000550068, extendPacket13 0x330030000d0012, extendPacket13 0x1e0000000000000⟩], [
      ⟨0, 1, extendPacket13 0x5b925002208801d4⟩,
      ⟨0, 2, extendPacket13 0x4e606600348234b2⟩,
      ⟨0, 3, extendPacket13 0x6063000020880030⟩,
      ⟨0, 4, extendPacket13 0x6063500230030030⟩,
      ⟨0, 5, extendPacket13 0x601180100001175⟩,
      ⟨1, 2, extendPacket13 0x140a220804810000⟩,
      ⟨1, 3, extendPacket13 0xa0a00000481⟩,
      ⟨1, 4, extendPacket13 0x4810481⟩,
      ⟨1, 5, extendPacket13 0x60100000000215c⟩,
      ⟨2, 3, extendPacket13 0x2a180104810000⟩,
      ⟨2, 4, extendPacket13 0x220800000000⟩,
      ⟨2, 5, extendPacket13 0xa0a240700000000⟩,
      ⟨3, 4, extendPacket13 0xa0a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x84006800d30039, extendPacket13 0x3100320024000e, extendPacket13 0x66078000c210285⟩,
      ⟨extendPacket13 0x29000700db00de, extendPacket13 0x3600350026002b, extendPacket13 0x221148031221120c⟩,
      ⟨extendPacket13 0x32000f00ce005d, extendPacket13 0x3800170023000f, extendPacket13 0x242430031e001089⟩,
      ⟨extendPacket13 0xee006800d30039, extendPacket13 0x3b00320024000e, extendPacket13 0x1e000000000000⟩,
      ⟨extendPacket13 0x17006800d30039, extendPacket13 0x3d00320024000e, extendPacket13 0x4b000000000000⟩], [
      ⟨0, 1, extendPacket13 0x220842070a200280⟩,
      ⟨0, 2, extendPacket13 0x3bdb66001c80108b⟩,
      ⟨0, 3, extendPacket13 0x73f40000000001d4⟩,
      ⟨0, 4, extendPacket13 0x1b0000000000000⟩,
      ⟨0, 5, extendPacket13 0x6011801000031cd⟩,
      ⟨1, 2, extendPacket13 0x601000e0601034e⟩,
      ⟨1, 3, extendPacket13 0x60a0a00000000⟩,
      ⟨1, 5, extendPacket13 0x601000000002208⟩,
      ⟨2, 3, extendPacket13 0x56031801000001ce⟩,
      ⟨2, 4, extendPacket13 0x19a000000000000⟩,
      ⟨2, 5, extendPacket13 0xa0a240700000000⟩,
      ⟨3, 4, extendPacket13 0x1b0000000000000⟩,
      ⟨3, 5, extendPacket13 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x62005a002c008f, extendPacket13 0x28001e000b0037, extendPacket13 0x600610c205284848⟩,
      ⟨extendPacket13 0x3600d20031000c, extendPacket13 0x29001c000c0013, extendPacket13 0x1806094255000348⟩,
      ⟨extendPacket13 0x13003a006400ef, extendPacket13 0x2c000e00010027, extendPacket13 0x3003198050284b00⟩,
      ⟨extendPacket13 0x47005a002c008f, extendPacket13 0x2d001e000b0037, extendPacket13 0x4803000000000000⟩], [
      ⟨0, 1, extendPacket13 0x116d0000⟩,
      ⟨0, 2, extendPacket13 0x6a21000045c401ce⟩,
      ⟨0, 3, extendPacket13 0x5004000050280000⟩,
      ⟨0, 4, extendPacket13 0x500200004093⟩,
      ⟨0, 5, extendPacket13 0x2088⟩,
      ⟨1, 2, extendPacket13 0xe140a034e⟩,
      ⟨1, 3, extendPacket13 0xa0a00000000⟩,
      ⟨1, 4, extendPacket13 0x1c000000a0a⟩,
      ⟨1, 5, extendPacket13 0x2208⟩,
      ⟨2, 3, extendPacket13 0x5028000000000000⟩,
      ⟨2, 4, extendPacket13 0x4209000001ce⟩,
      ⟨3, 4, extendPacket13 0xa0a00000000⟩,
      ⟨4, 5, extendPacket13 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xe2004c004c0015, extendPacket13 0x8003a001b0005, extendPacket13 0x92404c800782d00⟩,
      ⟨extendPacket13 0x6a00c400820008, extendPacket13 0xa003800380002, extendPacket13 0x8a2055018602d00⟩,
      ⟨extendPacket13 0x3e002c00240015, extendPacket13 0xb002a00090005, extendPacket13 0x186019818180000⟩], [
      ⟨0, 1, extendPacket13 0xb904406095e3947⟩,
      ⟨0, 2, extendPacket13 0x3dc6⟩,
      ⟨0, 3, extendPacket13 0x6000000000000⟩,
      ⟨0, 4, extendPacket13 0x115f0000⟩,
      ⟨0, 5, extendPacket13 0x10a10000⟩,
      ⟨1, 2, extendPacket13 0x42090000140a⟩,
      ⟨1, 3, extendPacket13 0x2c001a00000000⟩,
      ⟨1, 4, extendPacket13 0x1c009460000⟩,
      ⟨1, 5, extendPacket13 0x96c0000⟩,
      ⟨3, 4, extendPacket13 0x1a00000000⟩,
      ⟨4, 5, extendPacket13 0x1cc0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xdc002400150035, extendPacket13 0x300080005001d, extendPacket13 0x780048302d002d00⟩,
      ⟨extendPacket13 0x1b00c300080028, extendPacket13 0xe000d0002001a, extendPacket13 0x480348302d002d00⟩,
      ⟨extendPacket13 0x4f002400150035, extendPacket13 0xf00080005001d, extendPacket13 0x3003000000000000⟩], [
      ⟨0, 1, extendPacket13 0x39453947⟩,
      ⟨0, 2, extendPacket13 0x6a21500c3dc43dc6⟩,
      ⟨0, 3, extendPacket13 0x28020a3a00000000⟩,
      ⟨1, 2, extendPacket13 0x140a140a⟩,
      ⟨2, 3, extendPacket13 0x5028183100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x2500440035003d, extendPacket13 0x50018001d001f, extendPacket13 0x240948302d004224⟩,
      ⟨extendPacket13 0x21004b002800da, extendPacket13 0x14000f001a003a, extendPacket13 0x441148302d004224⟩,
      ⟨extendPacket13 0xe600440035003d, extendPacket13 0x190018001d001f, extendPacket13 0x6018000000000000⟩], [
      ⟨0, 1, extendPacket13 0x39450601⟩,
      ⟨0, 2, extendPacket13 0x75bb500c3dc44422⟩,
      ⟨0, 3, extendPacket13 0x31990a3a000001d4⟩,
      ⟨0, 4, extendPacket13 0x23b8000000000000⟩,
      ⟨0, 5, extendPacket13 0x61e5⟩,
      ⟨1, 2, extendPacket13 0x4209140a034e⟩,
      ⟨1, 3, extendPacket13 0xa3a00000000⟩,
      ⟨1, 5, extendPacket13 0x2208⟩,
      ⟨2, 3, extendPacket13 0x50281831000001ce⟩,
      ⟨2, 4, extendPacket13 0x79b420900000000⟩,
      ⟨3, 4, extendPacket13 0x1b00a3a00000000⟩,
      ⟨3, 5, extendPacket13 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0xd400cc003d0083, extendPacket13 0x21001a001f0024, extendPacket13 0x5284830120c4830⟩,
      ⟨extendPacket13 0x8002b00ee0064, extendPacket13 0x22001f003b0001, extendPacket13 0x7804830120c4830⟩,
      ⟨extendPacket13 0x5c00cc003d0083, extendPacket13 0x23001a001f0024, extendPacket13 0x2a8000000000000⟩], [
      ⟨0, 1, extendPacket13 0x13bb00000c210555⟩,
      ⟨0, 2, extendPacket13 0x500c140a4cb2⟩,
      ⟨0, 3, extendPacket13 0xa3a00000000⟩,
      ⟨0, 5, extendPacket13 0x601000019cd6975⟩,
      ⟨1, 2, extendPacket13 0x140a0000034c0000⟩,
      ⟨1, 5, extendPacket13 0xa20215c⟩,
      ⟨2, 3, extendPacket13 0x183101cc0000⟩,
      ⟨3, 5, extendPacket13 0x1cc0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x5400d5008e00c3, extendPacket13 0x10029002b002c, extendPacket13 0x3048002d120c4830⟩,
      ⟨extendPacket13 0xc70055005d0024, extendPacket13 0xd0009000f0009, extendPacket13 0x3048002d120c4830⟩], [
      ⟨0, 1, extendPacket13 0xc210555⟩,
      ⟨0, 2, extendPacket13 0x226a4408140a4cb2⟩,
      ⟨0, 3, extendPacket13 0x60490a0a00000000⟩,
      ⟨0, 5, extendPacket13 0x480319cd6975⟩,
      ⟨1, 2, extendPacket13 0x34c0000⟩,
      ⟨1, 5, extendPacket13 0xa20215c⟩,
      ⟨2, 3, extendPacket13 0x5028000001cc0000⟩,
      ⟨2, 5, extendPacket13 0x440800000000⟩,
      ⟨3, 5, extendPacket13 0x2401cc0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x4005d00ca00e3, extendPacket13 0x11002b00320034, extendPacket13 0x4830002d24424830⟩,
      ⟨extendPacket13 0xc300dd00d70004, extendPacket13 0x1c000b00350011, extendPacket13 0x4830002d24424830⟩], [
      ⟨0, 1, extendPacket13 0x39450555⟩,
      ⟨0, 2, extendPacket13 0x5b92440835644cb2⟩,
      ⟨0, 3, extendPacket13 0x19b10a0a00000000⟩,
      ⟨0, 4, extendPacket13 0x1b0000009460000⟩,
      ⟨0, 5, extendPacket13 0x480309466975⟩,
      ⟨1, 2, extendPacket13 0x140a0000⟩,
      ⟨1, 4, extendPacket13 0x9460000⟩,
      ⟨1, 5, extendPacket13 0x946215c⟩,
      ⟨2, 3, extendPacket13 0x5028000000000000⟩,
      ⟨2, 4, extendPacket13 0x19a000001cc0000⟩,
      ⟨2, 5, extendPacket13 0x4408002a0000⟩,
      ⟨3, 4, extendPacket13 0x1b0000000000000⟩,
      ⟨3, 5, extendPacket13 0x2400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x8c003d008a008b, extendPacket13 0x13003b003a0026, extendPacket13 0x4830002d60603030⟩,
      ⟨extendPacket13 0x4b003500440044, extendPacket13 0x1e001900190019, extendPacket13 0x4830002d60603030⟩], [
      ⟨0, 1, extendPacket13 0x420769473566⟩,
      ⟨0, 2, extendPacket13 0x5b924408000034b2⟩,
      ⟨0, 3, extendPacket13 0x19b10a0a00003033⟩,
      ⟨0, 4, extendPacket13 0x1b0000009463033⟩,
      ⟨0, 5, extendPacket13 0x480368a11175⟩,
      ⟨1, 2, extendPacket13 0x420900000000⟩,
      ⟨1, 3, extendPacket13 0x2400000000⟩,
      ⟨1, 4, extendPacket13 0x9460000⟩,
      ⟨1, 5, extendPacket13 0x96c215c⟩,
      ⟨2, 3, extendPacket13 0x5028000000000000⟩,
      ⟨2, 4, extendPacket13 0x19a000000000000⟩,
      ⟨2, 5, extendPacket13 0x440800000000⟩,
      ⟨3, 4, extendPacket13 0x1b0000000000000⟩,
      ⟨3, 5, extendPacket13 0x2400000000⟩,
      ⟨4, 5, extendPacket13 0x1cc0000⟩]⟩]⟩

private theorem packet13_ok : packet13.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet13 = true)

private def block13 : Section.Block 4 2119 := ⟨ledger0, packet13, ⟨packet13_ok⟩⟩

private theorem paid13 : Section.Scores.paid block13 = true :=
  by kernel_check_true

private def extendPacket14 := widen 8 0 0

private def packet14 : Section.Packet :=
  ⟨0, masks 8 0 [0x52, 0x34], 6, ![
    ⟨extendPacket14 0x71, extendPacket14 0x5401⟩,
    ⟨extendPacket14 0x88, extendPacket14 0x180⟩,
    ⟨extendPacket14 0xc2, extendPacket14 0x1962⟩,
    ⟨extendPacket14 0x70, extendPacket14 0x154⟩,
    ⟨extendPacket14 0x54, extendPacket14 0x7968⟩,
    ⟨extendPacket14 0x80, extendPacket14 0x7e00⟩], [
    ⟨16, [
      ⟨extendPacket14 0xc2, extendPacket14 0x4, extendPacket14 0x942⟩,
      ⟨extendPacket14 0x3a, extendPacket14 0xe, extendPacket14 0x1980⟩,
      ⟨extendPacket14 0x4a, extendPacket14 0x6, extendPacket14 0x10c2⟩], [
      ⟨1, 2, extendPacket14 0xa0a⟩,
      ⟨1, 3, extendPacket14 0x1c0⟩,
      ⟨2, 3, extendPacket14 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x54, extendPacket14 0x10, extendPacket14 0x5028⟩,
      ⟨extendPacket14 0xe7, extendPacket14 0x15, extendPacket14 0x140a⟩,
      ⟨extendPacket14 0x3b, extendPacket14 0x7, extendPacket14 0x4422⟩], [
      ⟨0, 1, extendPacket14 0x4408⟩,
      ⟨0, 2, extendPacket14 0x5028⟩,
      ⟨0, 4, extendPacket14 0x4408⟩,
      ⟨1, 2, extendPacket14 0x2a⟩,
      ⟨2, 4, extendPacket14 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0xdc, extendPacket14 0x12, extendPacket14 0x5028⟩,
      ⟨extendPacket14 0x16, extendPacket14 0x34, extendPacket14 0x140a⟩,
      ⟨extendPacket14 0x42, extendPacket14 0x24, extendPacket14 0x4422⟩], [
      ⟨0, 1, extendPacket14 0x5002⟩,
      ⟨0, 2, extendPacket14 0x5028⟩,
      ⟨0, 4, extendPacket14 0x4422⟩,
      ⟨0, 5, extendPacket14 0x5002⟩,
      ⟨1, 4, extendPacket14 0x2a⟩,
      ⟨2, 4, extendPacket14 0x2a⟩,
      ⟨4, 5, extendPacket14 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x2d, extendPacket14 0x33, extendPacket14 0x5028⟩,
      ⟨extendPacket14 0xee, extendPacket14 0x3e, extendPacket14 0x140a⟩,
      ⟨extendPacket14 0xca, extendPacket14 0x26, extendPacket14 0x4422⟩], [
      ⟨0, 2, extendPacket14 0x5028⟩,
      ⟨0, 3, extendPacket14 0x140a⟩,
      ⟨0, 4, extendPacket14 0x4408⟩,
      ⟨2, 3, extendPacket14 0x2a⟩,
      ⟨2, 4, extendPacket14 0x2a⟩,
      ⟨3, 4, extendPacket14 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x80, extendPacket14 0x20, extendPacket14 0x7800⟩,
      ⟨extendPacket14 0x33, extendPacket14 0x25, extendPacket14 0x3003⟩,
      ⟨extendPacket14 0x67, extendPacket14 0x35, extendPacket14 0x4803⟩], [
      ⟨0, 2, extendPacket14 0x5a08⟩,
      ⟨0, 4, extendPacket14 0x6001⟩,
      ⟨2, 4, extendPacket14 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x1, extendPacket14 0x9, extendPacket14 0x55⟩,
      ⟨extendPacket14 0x81, extendPacket14 0x29, extendPacket14 0x55⟩], [
      ⟨0, 2, extendPacket14 0x1e00⟩,
      ⟨0, 5, extendPacket14 0x1801⟩,
      ⟨2, 5, extendPacket14 0x1444⟩,
      ⟨3, 5, extendPacket14 0x14⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x89, extendPacket14 0xb, extendPacket14 0x55⟩,
      ⟨extendPacket14 0x9, extendPacket14 0x2b, extendPacket14 0x55⟩], [
      ⟨0, 2, extendPacket14 0x1e00⟩,
      ⟨0, 5, extendPacket14 0x1801⟩,
      ⟨2, 5, extendPacket14 0x1444⟩,
      ⟨3, 5, extendPacket14 0x14⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x24, extendPacket14 0x18, extendPacket14 0x4830⟩,
      ⟨extendPacket14 0xc3, extendPacket14 0xd, extendPacket14 0x4830⟩], [
      ⟨0, 2, extendPacket14 0x5a6c⟩,
      ⟨0, 3, extendPacket14 0x5a⟩,
      ⟨0, 4, extendPacket14 0x5002⟩,
      ⟨2, 3, extendPacket14 0x70⟩,
      ⟨2, 4, extendPacket14 0x1865⟩,
      ⟨3, 4, extendPacket14 0x70⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x8, extendPacket14 0x22, extendPacket14 0x3480⟩,
      ⟨extendPacket14 0x6f, extendPacket14 0x17, extendPacket14 0x3480⟩], [
      ⟨0, 1, extendPacket14 0x18e⟩,
      ⟨0, 2, extendPacket14 0x45ac⟩,
      ⟨0, 4, extendPacket14 0x2222⟩,
      ⟨0, 5, extendPacket14 0x140a⟩,
      ⟨1, 2, extendPacket14 0x1a4⟩,
      ⟨1, 4, extendPacket14 0x1a4⟩,
      ⟨1, 5, extendPacket14 0x18e⟩,
      ⟨2, 4, extendPacket14 0x7384⟩,
      ⟨2, 5, extendPacket14 0x1a4⟩,
      ⟨4, 5, extendPacket14 0x2423⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x32, extendPacket14 0x2c, extendPacket14 0x4224⟩,
      ⟨extendPacket14 0xd5, extendPacket14 0x39, extendPacket14 0x4224⟩], [
      ⟨0, 2, extendPacket14 0x4e4c⟩,
      ⟨0, 3, extendPacket14 0x4e⟩,
      ⟨0, 4, extendPacket14 0x4422⟩,
      ⟨0, 5, extendPacket14 0xa0a⟩,
      ⟨2, 3, extendPacket14 0x64⟩,
      ⟨2, 4, extendPacket14 0x64⟩,
      ⟨2, 5, extendPacket14 0x601⟩,
      ⟨3, 4, extendPacket14 0x64⟩,
      ⟨4, 5, extendPacket14 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x43, extendPacket14 0x2d, extendPacket14 0x33⟩,
      ⟨extendPacket14 0x4b, extendPacket14 0xf, extendPacket14 0x33⟩], [
      ⟨0, 1, extendPacket14 0x120b⟩,
      ⟨0, 2, extendPacket14 0x1e00⟩,
      ⟨0, 5, extendPacket14 0x1801⟩,
      ⟨1, 2, extendPacket14 0x126f⟩,
      ⟨1, 3, extendPacket14 0x5a⟩,
      ⟨2, 5, extendPacket14 0x146e⟩,
      ⟨3, 5, extendPacket14 0x5a⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x5d, extendPacket14 0x3b, extendPacket14 0x2d⟩,
      ⟨extendPacket14 0x55, extendPacket14 0x19, extendPacket14 0x2d⟩], [
      ⟨0, 1, extendPacket14 0x120b⟩,
      ⟨0, 2, extendPacket14 0x1e00⟩,
      ⟨0, 5, extendPacket14 0x1801⟩,
      ⟨1, 2, extendPacket14 0x1245⟩,
      ⟨1, 3, extendPacket14 0x4e⟩,
      ⟨1, 4, extendPacket14 0x2a⟩,
      ⟨2, 5, extendPacket14 0x1444⟩,
      ⟨3, 5, extendPacket14 0x4e⟩,
      ⟨4, 5, extendPacket14 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket14 0x17, extendPacket14 0x3d, extendPacket14 0x4b⟩,
      ⟨extendPacket14 0x1f, extendPacket14 0x1f, extendPacket14 0x4b⟩], [
      ⟨0, 1, extendPacket14 0x120b⟩,
      ⟨0, 2, extendPacket14 0x1e00⟩,
      ⟨0, 5, extendPacket14 0x1801⟩,
      ⟨1, 2, extendPacket14 0x126f⟩,
      ⟨1, 4, extendPacket14 0x2a⟩,
      ⟨2, 5, extendPacket14 0x146e⟩,
      ⟨4, 5, extendPacket14 0x2a⟩]⟩]⟩

private theorem packet14_ok : packet14.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet14 = true)

private def block14 : Section.Block 4 2119 := ⟨ledger0, packet14, ⟨packet14_ok⟩⟩

private theorem paid14 : Section.Scores.paid block14 = true :=
  by kernel_check_true

private def extendPacket15 := widen 8 1 0

private def packet15 : Section.Packet :=
  ⟨1, masks 8 1 [0x930082, 0x550054], 6, ![
    ⟨extendPacket15 0x110071, extendPacket15 0x55415401⟩,
    ⟨extendPacket15 0x80008, extendPacket15 0x7f807f80⟩,
    ⟨extendPacket15 0xa20020, extendPacket15 0x18220044⟩,
    ⟨extendPacket15 0x200034, extendPacket15 0x447828⟩,
    ⟨extendPacket15 0xb40050, extendPacket15 0x6280110⟩,
    ⟨extendPacket15 0xd000a2, extendPacket15 0x7f101822⟩], [
    ⟨16, [
      ⟨extendPacket15 0x110059, extendPacket15 0x10007, extendPacket15 0x14412244⟩,
      ⟨extendPacket15 0x19001c, extendPacket15 0x3000e, extendPacket15 0xa410528⟩,
      ⟨extendPacket15 0x31006c, extendPacket15 0x9001a, extendPacket15 0x5050618⟩,
      ⟨extendPacket15 0xe10082, extendPacket15 0x290024, extendPacket15 0xa140066⟩,
      ⟨extendPacket15 0xc600e6, extendPacket15 0x34003c, extendPacket15 0x21122112⟩,
      ⟨extendPacket15 0xd70059, extendPacket15 0x350007, extendPacket15 0x30030000⟩], [
      ⟨0, 1, extendPacket15 0x224d2208⟩,
      ⟨0, 2, extendPacket15 0x10930044⟩,
      ⟨0, 3, extendPacket15 0x4990000⟩,
      ⟨0, 4, extendPacket15 0x10930000⟩,
      ⟨0, 5, extendPacket15 0x13df0000⟩,
      ⟨1, 2, extendPacket15 0xf5f⟩,
      ⟨1, 3, extendPacket15 0xa0a2222⟩,
      ⟨1, 4, extendPacket15 0x2719⟩,
      ⟨1, 5, extendPacket15 0xa0a0000⟩,
      ⟨2, 3, extendPacket15 0x88a⟩,
      ⟨2, 4, extendPacket15 0x190⟩,
      ⟨2, 5, extendPacket15 0x1910044⟩,
      ⟨3, 4, extendPacket15 0x2a⟩,
      ⟨3, 5, extendPacket15 0x1d420a2⟩,
      ⟨4, 5, extendPacket15 0x19101ba⟩]⟩,
    ⟨16, [
      ⟨extendPacket15 0x390058, extendPacket15 0xb0012, extendPacket15 0x2853480⟩,
      ⟨extendPacket15 0x1e00db, extendPacket15 0x160023, extendPacket15 0x208a3300⟩,
      ⟨extendPacket15 0x8d003c, extendPacket15 0x1b000a, extendPacket15 0x2d0780⟩,
      ⟨extendPacket15 0xc10058, extendPacket15 0x210012, extendPacket15 0x22110000⟩,
      ⟨extendPacket15 0x430058, extendPacket15 0x2d0012, extendPacket15 0x330000⟩], [
      ⟨0, 1, extendPacket15 0x20902b12⟩,
      ⟨0, 2, extendPacket15 0x1bb0000⟩,
      ⟨0, 3, extendPacket15 0x19108a0⟩,
      ⟨0, 4, extendPacket15 0x6f140a⟩,
      ⟨0, 5, extendPacket15 0x1420⟩,
      ⟨1, 2, extendPacket15 0x20ba0000⟩,
      ⟨1, 3, extendPacket15 0x2980791⟩,
      ⟨1, 4, extendPacket15 0x20902088⟩,
      ⟨1, 5, extendPacket15 0x22082719⟩,
      ⟨2, 3, extendPacket15 0x2a0000⟩,
      ⟨2, 4, extendPacket15 0x2a0000⟩,
      ⟨2, 5, extendPacket15 0x1bb0000⟩,
      ⟨3, 4, extendPacket15 0x6f0000⟩,
      ⟨3, 5, extendPacket15 0x1910000⟩]⟩,
    ⟨16, [
      ⟨extendPacket15 0x270065, extendPacket15 0x1d000d, extendPacket15 0x48032409⟩,
      ⟨extendPacket15 0x2f006d, extendPacket15 0x1f000f, extendPacket15 0x30034209⟩,
      ⟨extendPacket15 0xd0008a, extendPacket15 0x200026, extendPacket15 0x78006600⟩], [
      ⟨0, 1, extendPacket15 0x30032e03⟩,
      ⟨0, 2, extendPacket15 0x58900000⟩,
      ⟨0, 3, extendPacket15 0x50024c82⟩,
      ⟨0, 4, extendPacket15 0x50020000⟩,
      ⟨0, 5, extendPacket15 0x50024408⟩,
      ⟨1, 2, extendPacket15 0x28020000⟩,
      ⟨1, 3, extendPacket15 0x28022208⟩,
      ⟨1, 4, extendPacket15 0x28020000⟩,
      ⟨1, 5, extendPacket15 0x28022208⟩]⟩,
    ⟨16, [
      ⟨extendPacket15 0xdf0015, extendPacket15 0x370019, extendPacket15 0x48032409⟩,
      ⟨extendPacket15 0x63001d, extendPacket15 0x25001b, extendPacket15 0x30034209⟩,
      ⟨extendPacket15 0x800da, extendPacket15 0x20036, extendPacket15 0x78006600⟩], [
      ⟨0, 1, extendPacket15 0x30032e03⟩,
      ⟨0, 2, extendPacket15 0x58904408⟩,
      ⟨0, 3, extendPacket15 0x4c82⟩,
      ⟨0, 4, extendPacket15 0x40910000⟩,
      ⟨0, 5, extendPacket15 0x50024408⟩,
      ⟨1, 2, extendPacket15 0x28022208⟩,
      ⟨1, 3, extendPacket15 0x2208⟩,
      ⟨1, 5, extendPacket15 0x28022208⟩,
      ⟨2, 4, extendPacket15 0x8920000⟩]⟩,
    ⟨16, [
      ⟨extendPacket15 0x5a00d3, extendPacket15 0x2e0021, extendPacket15 0x18060c21⟩,
      ⟨extendPacket15 0xe6008b, extendPacket15 0x3c0033, extendPacket15 0x60061221⟩,
      ⟨extendPacket15 0x6400ce, extendPacket15 0x30003a, extendPacket15 0x78001e00⟩], [
      ⟨0, 1, extendPacket15 0x18440601⟩,
      ⟨0, 2, extendPacket15 0x58900000⟩,
      ⟨0, 3, extendPacket15 0x50021c80⟩,
      ⟨0, 4, extendPacket15 0x10d60481⟩,
      ⟨1, 2, extendPacket15 0x28020000⟩,
      ⟨1, 3, extendPacket15 0x28470a20⟩,
      ⟨2, 4, extendPacket15 0x8920000⟩,
      ⟨3, 4, extendPacket15 0x4508a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket15 0xc90021, extendPacket15 0x230011, extendPacket15 0x44114411⟩,
      ⟨extendPacket15 0x6c0044, extendPacket15 0x32001c, extendPacket15 0x6186018⟩,
      ⟨extendPacket15 0x8500e7, extendPacket15 0x190029, extendPacket15 0x42092409⟩], [
      ⟨0, 1, extendPacket15 0x42092118⟩,
      ⟨0, 2, extendPacket15 0x4408⟩,
      ⟨0, 3, extendPacket15 0x40914089⟩,
      ⟨0, 4, extendPacket15 0x45990511⟩,
      ⟨0, 5, extendPacket15 0x40910481⟩,
      ⟨1, 2, extendPacket15 0x9292d13⟩,
      ⟨1, 3, extendPacket15 0xa0a0511⟩,
      ⟨1, 4, extendPacket15 0x2a2802⟩,
      ⟨1, 5, extendPacket15 0xa0a0000⟩,
      ⟨2, 3, extendPacket15 0x8b8088a⟩,
      ⟨2, 4, extendPacket15 0x190⟩,
      ⟨2, 5, extendPacket15 0x9290000⟩,
      ⟨3, 4, extendPacket15 0x2a091a⟩,
      ⟨3, 5, extendPacket15 0x2088⟩,
      ⟨4, 5, extendPacket15 0x1bb0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket15 0x8a0008, extendPacket15 0xe0002, extendPacket15 0x60604b00⟩,
      ⟨extendPacket15 0x4400ef, extendPacket15 0x38002b, extendPacket15 0x60604b00⟩], [
      ⟨0, 1, extendPacket15 0x424c0310⟩,
      ⟨0, 2, extendPacket15 0x40d40000⟩,
      ⟨0, 3, extendPacket15 0x4c82⟩,
      ⟨0, 4, extendPacket15 0x40d40000⟩,
      ⟨0, 5, extendPacket15 0x424c4408⟩,
      ⟨1, 2, extendPacket15 0x2b210000⟩,
      ⟨1, 3, extendPacket15 0xf31⟩,
      ⟨1, 4, extendPacket15 0x28020000⟩,
      ⟨1, 5, extendPacket15 0x28020f31⟩,
      ⟨2, 4, extendPacket15 0xa200000⟩,
      ⟨2, 5, extendPacket15 0x9290000⟩]⟩,
    ⟨16, [
      ⟨extendPacket15 0x360028, extendPacket15 0x1c0006, extendPacket15 0x6064b00⟩,
      ⟨extendPacket15 0x5200cf, extendPacket15 0x2c002f, extendPacket15 0x6064b00⟩], [
      ⟨0, 1, extendPacket15 0xa0a0310⟩,
      ⟨0, 2, extendPacket15 0x8b80000⟩,
      ⟨0, 3, extendPacket15 0x4c82⟩,
      ⟨0, 4, extendPacket15 0x4f60000⟩,
      ⟨0, 5, extendPacket15 0x6444408⟩,
      ⟨1, 2, extendPacket15 0x9290000⟩,
      ⟨1, 3, extendPacket15 0xf31⟩,
      ⟨1, 4, extendPacket15 0xa200000⟩,
      ⟨1, 5, extendPacket15 0xa0a0f31⟩,
      ⟨2, 4, extendPacket15 0x8920000⟩,
      ⟨2, 5, extendPacket15 0x9030000⟩,
      ⟨3, 4, extendPacket15 0x450000⟩,
      ⟨3, 5, extendPacket15 0x450000⟩]⟩,
    ⟨16, [
      ⟨extendPacket15 0x6b0001, extendPacket15 0x270015, extendPacket15 0x40a11144⟩,
      ⟨extendPacket15 0x5d00d2, extendPacket15 0x3b0034, extendPacket15 0x40a11144⟩], [
      ⟨0, 1, extendPacket15 0x91a⟩,
      ⟨0, 2, extendPacket15 0x40910044⟩,
      ⟨0, 3, extendPacket15 0x409108a0⟩,
      ⟨0, 4, extendPacket15 0x40910000⟩,
      ⟨0, 5, extendPacket15 0x1420⟩,
      ⟨1, 2, extendPacket15 0x2980000⟩,
      ⟨1, 3, extendPacket15 0x8920000⟩,
      ⟨1, 4, extendPacket15 0x8920000⟩,
      ⟨1, 5, extendPacket15 0x511⟩,
      ⟨2, 3, extendPacket15 0x8b80000⟩,
      ⟨2, 4, extendPacket15 0xa200000⟩,
      ⟨2, 5, extendPacket15 0x44⟩]⟩,
    ⟨16, [
      ⟨extendPacket15 0xce0064, extendPacket15 0x360018, extendPacket15 0xc124830⟩,
      ⟨extendPacket15 0x4b0083, extendPacket15 0x2f0031, extendPacket15 0xc124830⟩], [
      ⟨0, 1, extendPacket15 0xa0a091a⟩,
      ⟨0, 2, extendPacket15 0x2a0000⟩,
      ⟨0, 3, extendPacket15 0x5084422⟩,
      ⟨0, 4, extendPacket15 0x5220190⟩,
      ⟨0, 5, extendPacket15 0x2984408⟩,
      ⟨1, 3, extendPacket15 0x511⟩,
      ⟨1, 5, extendPacket15 0x511⟩,
      ⟨2, 3, extendPacket15 0x8920000⟩,
      ⟨2, 4, extendPacket15 0x8920000⟩,
      ⟨3, 4, extendPacket15 0x190⟩,
      ⟨3, 5, extendPacket15 0x19108a0⟩,
      ⟨4, 5, extendPacket15 0x1910190⟩]⟩,
    ⟨8, [
      ⟨extendPacket15 0xb30045, extendPacket15 0x50009, extendPacket15 0x48032409⟩,
      ⟨extendPacket15 0xbb004d, extendPacket15 0x7000b, extendPacket15 0x30034209⟩,
      ⟨extendPacket15 0x2800aa, extendPacket15 0xa0022, extendPacket15 0x78006600⟩], [
      ⟨0, 1, extendPacket15 0x60012e03⟩,
      ⟨0, 2, extendPacket15 0x58900000⟩,
      ⟨0, 3, extendPacket15 0x50024c82⟩,
      ⟨0, 5, extendPacket15 0x4408⟩,
      ⟨1, 2, extendPacket15 0x28020000⟩,
      ⟨1, 3, extendPacket15 0x28022208⟩,
      ⟨1, 5, extendPacket15 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket15 0x70035, extendPacket15 0x15001d, extendPacket15 0x48030c21⟩,
      ⟨extendPacket15 0xf003d, extendPacket15 0x17001f, extendPacket15 0x30031221⟩,
      ⟨extendPacket15 0xbc009e, extendPacket15 0x12002a, extendPacket15 0x78001e00⟩], [
      ⟨0, 1, extendPacket15 0x60010601⟩,
      ⟨0, 2, extendPacket15 0x5890140a⟩,
      ⟨0, 3, extendPacket15 0x8a0⟩,
      ⟨0, 4, extendPacket15 0x140a⟩,
      ⟨0, 5, extendPacket15 0x1420⟩,
      ⟨1, 2, extendPacket15 0x28020a0a⟩,
      ⟨1, 4, extendPacket15 0xa0a⟩,
      ⟨1, 5, extendPacket15 0xa20⟩]⟩,
    ⟨8, [
      ⟨extendPacket15 0x8200a3, extendPacket15 0xc0035, extendPacket15 0x664411⟩,
      ⟨extendPacket15 0xee00c6, extendPacket15 0x3e0038, extendPacket15 0x6066018⟩,
      ⟨extendPacket15 0x9400c7, extendPacket15 0x18002d, extendPacket15 0x6602409⟩], [
      ⟨0, 1, extendPacket15 0x6442118⟩,
      ⟨0, 2, extendPacket15 0x4dc4408⟩,
      ⟨0, 3, extendPacket15 0x4089⟩,
      ⟨0, 4, extendPacket15 0x511⟩,
      ⟨0, 5, extendPacket15 0x6440000⟩,
      ⟨1, 2, extendPacket15 0x9032d13⟩,
      ⟨1, 3, extendPacket15 0x450511⟩,
      ⟨1, 4, extendPacket15 0x2802⟩,
      ⟨1, 5, extendPacket15 0xa0a0000⟩,
      ⟨2, 3, extendPacket15 0x88a⟩,
      ⟨2, 4, extendPacket15 0x2b20190⟩,
      ⟨2, 5, extendPacket15 0x9030000⟩,
      ⟨3, 4, extendPacket15 0x45091a⟩,
      ⟨3, 5, extendPacket15 0x450000⟩]⟩,
    ⟨8, [
      ⟨extendPacket15 0x9c00bf, extendPacket15 0x1a003b, extendPacket15 0x18604803⟩,
      ⟨extendPacket15 0x4c00b7, extendPacket15 0x3a0039, extendPacket15 0x6603003⟩,
      ⟨extendPacket15 0x160034, extendPacket15 0x140008, extendPacket15 0x1e007800⟩], [
      ⟨0, 1, extendPacket15 0x1e006001⟩,
      ⟨0, 2, extendPacket15 0x1c980000⟩,
      ⟨0, 3, extendPacket15 0x140a08a0⟩,
      ⟨0, 4, extendPacket15 0x5002⟩,
      ⟨0, 5, extendPacket15 0x6445028⟩,
      ⟨1, 2, extendPacket15 0x3090000⟩,
      ⟨1, 3, extendPacket15 0xa0a0000⟩,
      ⟨1, 4, extendPacket15 0x2802⟩,
      ⟨1, 5, extendPacket15 0xa0a2802⟩,
      ⟨2, 5, extendPacket15 0x9290000⟩]⟩,
    ⟨8, [
      ⟨extendPacket15 0xa500f3, extendPacket15 0x110025, extendPacket15 0x42094422⟩,
      ⟨extendPacket15 0xad00ee, extendPacket15 0x13003e, extendPacket15 0x2409140a⟩,
      ⟨extendPacket15 0xaa0014, extendPacket15 0x6000c, extendPacket15 0x66005028⟩], [
      ⟨0, 1, extendPacket15 0x6a0b140a⟩,
      ⟨0, 2, extendPacket15 0x4cb00000⟩,
      ⟨0, 3, extendPacket15 0x4422⟩,
      ⟨0, 4, extendPacket15 0x4422140a⟩,
      ⟨0, 5, extendPacket15 0x5002⟩,
      ⟨1, 2, extendPacket15 0x22080000⟩,
      ⟨1, 3, extendPacket15 0x2a⟩,
      ⟨1, 4, extendPacket15 0x22080000⟩,
      ⟨1, 5, extendPacket15 0x2a⟩,
      ⟨3, 4, extendPacket15 0x2a⟩,
      ⟨3, 5, extendPacket15 0x2a⟩,
      ⟨4, 5, extendPacket15 0x2a⟩]⟩]⟩

private theorem packet15_ok : packet15.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet15 = true)

private def block15 : Section.Block 4 2119 := ⟨ledger0, packet15, ⟨packet15_ok⟩⟩

private theorem paid15 : Section.Scores.paid block15 = true :=
  by kernel_check_true

private def extendPacket16 := widen 8 1 0

private def packet16 : Section.Packet :=
  ⟨1, masks 8 1 [0x3300a2, 0x550054], 6, ![
    ⟨extendPacket16 0x1100f1, extendPacket16 0x55412a01⟩,
    ⟨extendPacket16 0x880008, extendPacket16 0x1807f80⟩,
    ⟨extendPacket16 0xa200a0, extendPacket16 0x18227e44⟩,
    ⟨extendPacket16 0x340022, extendPacket16 0x78286622⟩,
    ⟨extendPacket16 0x700050, extendPacket16 0x1540110⟩,
    ⟨extendPacket16 0x8000b4, extendPacket16 0x7e000628⟩], [
    ⟨16, [
      ⟨extendPacket16 0x2a00db, extendPacket16 0x6000b, extendPacket16 0x19803300⟩,
      ⟨extendPacket16 0xd2003f, extendPacket16 0x14003b, extendPacket16 0x9423480⟩,
      ⟨extendPacket16 0x5a001c, extendPacket16 0x160026, extendPacket16 0x10c20780⟩], [
      ⟨0, 1, extendPacket16 0x190⟩,
      ⟨0, 3, extendPacket16 0x4a4⟩,
      ⟨0, 4, extendPacket16 0x2208⟩,
      ⟨0, 5, extendPacket16 0x2222⟩,
      ⟨1, 2, extendPacket16 0xa0a0791⟩,
      ⟨1, 3, extendPacket16 0x791⟩,
      ⟨1, 4, extendPacket16 0x1c01685⟩,
      ⟨1, 5, extendPacket16 0x1114⟩,
      ⟨2, 4, extendPacket16 0x18010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket16 0x340022, extendPacket16 0x80008, extendPacket16 0x50284422⟩,
      ⟨extendPacket16 0x870014, extendPacket16 0xd0024, extendPacket16 0x140a6060⟩,
      ⟨extendPacket16 0xc300c7, extendPacket16 0x15002d, extendPacket16 0x44222442⟩], [
      ⟨0, 2, extendPacket16 0x502804ca⟩,
      ⟨0, 3, extendPacket16 0x44082222⟩,
      ⟨0, 4, extendPacket16 0x44080000⟩,
      ⟨0, 5, extendPacket16 0x2222⟩,
      ⟨1, 2, extendPacket16 0x4408⟩,
      ⟨1, 3, extendPacket16 0x4829⟩,
      ⟨1, 5, extendPacket16 0x4422⟩,
      ⟨2, 3, extendPacket16 0x2a08eb⟩,
      ⟨2, 4, extendPacket16 0x2a0000⟩,
      ⟨3, 5, extendPacket16 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket16 0xd50083, extendPacket16 0x390019, extendPacket16 0x50284422⟩,
      ⟨extendPacket16 0x1600e5, extendPacket16 0x2c0025, extendPacket16 0x140a4224⟩,
      ⟨extendPacket16 0x520036, extendPacket16 0x34002c, extendPacket16 0x44220606⟩], [
      ⟨0, 2, extendPacket16 0x5028048e⟩,
      ⟨0, 3, extendPacket16 0x4408002a⟩,
      ⟨0, 4, extendPacket16 0x140a0000⟩,
      ⟨0, 5, extendPacket16 0x2222⟩,
      ⟨1, 2, extendPacket16 0x4408⟩,
      ⟨1, 3, extendPacket16 0x4829⟩,
      ⟨1, 4, extendPacket16 0x4408⟩,
      ⟨1, 5, extendPacket16 0x4422⟩,
      ⟨2, 3, extendPacket16 0x2a08af⟩,
      ⟨2, 4, extendPacket16 0x2a0000⟩,
      ⟨3, 4, extendPacket16 0x2a002a⟩,
      ⟨3, 5, extendPacket16 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket16 0x80002b, extendPacket16 0x20001f, extendPacket16 0x78004803⟩,
      ⟨extendPacket16 0x43006e, extendPacket16 0x35003e, extendPacket16 0x30036006⟩,
      ⟨extendPacket16 0x8f0059, extendPacket16 0x2f0007, extendPacket16 0x48032805⟩], [
      ⟨0, 1, extendPacket16 0x42094408⟩,
      ⟨0, 2, extendPacket16 0x5a08048e⟩,
      ⟨0, 3, extendPacket16 0x60012087⟩,
      ⟨0, 4, extendPacket16 0x120b2a8d⟩,
      ⟨1, 2, extendPacket16 0xa0a0000⟩,
      ⟨1, 3, extendPacket16 0xa20⟩,
      ⟨1, 5, extendPacket16 0x4223⟩,
      ⟨2, 3, extendPacket16 0x280202a5⟩,
      ⟨2, 4, extendPacket16 0x2a028f⟩,
      ⟨2, 5, extendPacket16 0x2a5⟩,
      ⟨3, 4, extendPacket16 0x22220000⟩,
      ⟨3, 5, extendPacket16 0x2087⟩]⟩,
    ⟨16, [
      ⟨extendPacket16 0x1e0008, extendPacket16 0xe0002, extendPacket16 0x410a5280⟩,
      ⟨extendPacket16 0x3c004d, extendPacket16 0x2a0023, extendPacket16 0x5285280⟩,
      ⟨extendPacket16 0xda0008, extendPacket16 0x360002, extendPacket16 0x44220000⟩], [
      ⟨0, 1, extendPacket16 0x548c⟩,
      ⟨0, 2, extendPacket16 0xda40000⟩,
      ⟨0, 3, extendPacket16 0x44220e84⟩,
      ⟨0, 4, extendPacket16 0x44080000⟩,
      ⟨0, 5, extendPacket16 0x49860000⟩,
      ⟨1, 3, extendPacket16 0xa20⟩,
      ⟨1, 5, extendPacket16 0x52a7⟩,
      ⟨2, 3, extendPacket16 0x2a0000⟩,
      ⟨2, 4, extendPacket16 0x2a0000⟩,
      ⟨2, 5, extendPacket16 0x2a0000⟩,
      ⟨3, 5, extendPacket16 0x2a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket16 0x80058, extendPacket16 0x220012, extendPacket16 0x61805280⟩,
      ⟨extendPacket16 0x6e001d, extendPacket16 0x1e0033, extendPacket16 0x208a5280⟩,
      ⟨extendPacket16 0xe60058, extendPacket16 0x1c0012, extendPacket16 0x410a0000⟩], [
      ⟨0, 1, extendPacket16 0x424c548c⟩,
      ⟨0, 2, extendPacket16 0x14200000⟩,
      ⟨0, 3, extendPacket16 0x44220e84⟩,
      ⟨0, 4, extendPacket16 0x50020000⟩,
      ⟨0, 5, extendPacket16 0x50020000⟩,
      ⟨1, 2, extendPacket16 0x1af0000⟩,
      ⟨1, 3, extendPacket16 0x1af0a20⟩,
      ⟨1, 4, extendPacket16 0x1c00000⟩,
      ⟨1, 5, extendPacket16 0x18552a7⟩,
      ⟨2, 3, extendPacket16 0x60010000⟩,
      ⟨2, 4, extendPacket16 0x12210000⟩,
      ⟨2, 5, extendPacket16 0x14200000⟩,
      ⟨3, 4, extendPacket16 0x22220000⟩,
      ⟨3, 5, extendPacket16 0x24230000⟩]⟩,
    ⟨16, [
      ⟨extendPacket16 0xf008a, extendPacket16 0xf000e, extendPacket16 0x4834242⟩,
      ⟨extendPacket16 0x3b00cf, extendPacket16 0x7002f, extendPacket16 0x4834242⟩], [
      ⟨0, 1, extendPacket16 0x4408⟩,
      ⟨0, 2, extendPacket16 0x502804ca⟩,
      ⟨0, 3, extendPacket16 0x15a5002a⟩,
      ⟨0, 5, extendPacket16 0x2222⟩,
      ⟨1, 3, extendPacket16 0x1850a20⟩,
      ⟨1, 5, extendPacket16 0x4223⟩,
      ⟨2, 3, extendPacket16 0x50020a20⟩,
      ⟨2, 5, extendPacket16 0x2e1⟩,
      ⟨3, 5, extendPacket16 0x2087⟩]⟩,
    ⟨16, [
      ⟨extendPacket16 0x4b00da, extendPacket16 0x17001e, extendPacket16 0x40a12424⟩,
      ⟨extendPacket16 0x5d00ed, extendPacket16 0x3b0027, extendPacket16 0x40a12424⟩], [
      ⟨0, 2, extendPacket16 0x458d048e⟩,
      ⟨0, 3, extendPacket16 0x51872208⟩,
      ⟨0, 4, extendPacket16 0x2208⟩,
      ⟨0, 5, extendPacket16 0x51872222⟩,
      ⟨1, 2, extendPacket16 0x1850000⟩,
      ⟨1, 3, extendPacket16 0x1850601⟩,
      ⟨1, 4, extendPacket16 0x601⟩,
      ⟨1, 5, extendPacket16 0x1850601⟩,
      ⟨2, 3, extendPacket16 0x122102a5⟩,
      ⟨2, 4, extendPacket16 0x28f⟩,
      ⟨2, 5, extendPacket16 0x142002a5⟩,
      ⟨3, 4, extendPacket16 0x2a5⟩,
      ⟨3, 5, extendPacket16 0x2a5⟩]⟩,
    ⟨16, [
      ⟨extendPacket16 0x44008b, extendPacket16 0x18001b, extendPacket16 0x18181212⟩,
      ⟨extendPacket16 0x6600ce, extendPacket16 0x3c003a, extendPacket16 0x18181212⟩], [
      ⟨0, 1, extendPacket16 0x1114⟩,
      ⟨0, 2, extendPacket16 0x5c4c0000⟩,
      ⟨0, 3, extendPacket16 0x2a⟩,
      ⟨0, 4, extendPacket16 0x190⟩,
      ⟨0, 5, extendPacket16 0x18442222⟩,
      ⟨1, 5, extendPacket16 0x1114⟩,
      ⟨2, 3, extendPacket16 0x42090000⟩,
      ⟨2, 4, extendPacket16 0x510000⟩,
      ⟨2, 5, extendPacket16 0xc210000⟩,
      ⟨3, 5, extendPacket16 0x2a2087⟩,
      ⟨4, 5, extendPacket16 0x510190⟩]⟩,
    ⟨16, [
      ⟨extendPacket16 0xcc0015, extendPacket16 0x1a0031, extendPacket16 0x18180909⟩,
      ⟨extendPacket16 0xee0037, extendPacket16 0x3e0039, extendPacket16 0x18180909⟩], [
      ⟨0, 2, extendPacket16 0x5c4c0000⟩,
      ⟨0, 3, extendPacket16 0x2a5⟩,
      ⟨0, 5, extendPacket16 0x18442222⟩,
      ⟨1, 3, extendPacket16 0x915⟩,
      ⟨2, 3, extendPacket16 0x42090000⟩,
      ⟨2, 4, extendPacket16 0x510000⟩,
      ⟨2, 5, extendPacket16 0xc210000⟩,
      ⟨3, 5, extendPacket16 0x2a2208⟩,
      ⟨4, 5, extendPacket16 0x510000⟩]⟩,
    ⟨16, [
      ⟨extendPacket16 0x330044, extendPacket16 0x250034, extendPacket16 0x3031818⟩,
      ⟨extendPacket16 0x70066, extendPacket16 0x2d003c, extendPacket16 0x3031818⟩], [
      ⟨0, 2, extendPacket16 0x50280000⟩,
      ⟨0, 3, extendPacket16 0x15a50a20⟩,
      ⟨0, 5, extendPacket16 0x2222⟩,
      ⟨1, 3, extendPacket16 0x1114⟩,
      ⟨2, 3, extendPacket16 0x50020000⟩,
      ⟨3, 4, extendPacket16 0x190⟩,
      ⟨3, 5, extendPacket16 0x6012208⟩]⟩,
    ⟨16, [
      ⟨extendPacket16 0xcb004c, extendPacket16 0x370036, extendPacket16 0x212102d0⟩,
      ⟨extendPacket16 0xdd0009, extendPacket16 0x1b0017, extendPacket16 0x212102d0⟩], [
      ⟨0, 1, extendPacket16 0x190⟩,
      ⟨0, 2, extendPacket16 0x51ad04ca⟩,
      ⟨0, 3, extendPacket16 0x15a50e84⟩,
      ⟨0, 4, extendPacket16 0x190⟩,
      ⟨0, 5, extendPacket16 0x1850000⟩,
      ⟨1, 5, extendPacket16 0x190⟩,
      ⟨2, 3, extendPacket16 0x72200a20⟩,
      ⟨2, 5, extendPacket16 0x2e1⟩,
      ⟨3, 5, extendPacket16 0x24230000⟩,
      ⟨4, 5, extendPacket16 0x190⟩]⟩,
    ⟨8, [
      ⟨extendPacket16 0x2d003e, extendPacket16 0x2b002e, extendPacket16 0x50286180⟩,
      ⟨extendPacket16 0xf700f9, extendPacket16 0x1d0003, extendPacket16 0x140a5500⟩,
      ⟨extendPacket16 0x22006f, extendPacket16 0x24002b, extendPacket16 0x44223480⟩], [
      ⟨0, 1, extendPacket16 0x50024598⟩,
      ⟨0, 2, extendPacket16 0x50022208⟩,
      ⟨0, 3, extendPacket16 0x44220e84⟩,
      ⟨0, 4, extendPacket16 0x140a0000⟩,
      ⟨0, 5, extendPacket16 0x140a0000⟩,
      ⟨1, 2, extendPacket16 0x4399⟩,
      ⟨1, 3, extendPacket16 0x2a5f3c⟩,
      ⟨1, 5, extendPacket16 0x5536⟩,
      ⟨2, 3, extendPacket16 0x2a0000⟩,
      ⟨2, 4, extendPacket16 0x2a0000⟩,
      ⟨2, 5, extendPacket16 0x2a0000⟩,
      ⟨3, 4, extendPacket16 0x2a0000⟩,
      ⟨3, 5, extendPacket16 0x2a0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket16 0xbc00d3, extendPacket16 0xa0009, extendPacket16 0x78004803⟩,
      ⟨extendPacket16 0xbb0023, extendPacket16 0x27001d, extendPacket16 0x30033003⟩,
      ⟨extendPacket16 0xb300bc, extendPacket16 0x50022, extendPacket16 0x48037800⟩], [
      ⟨0, 1, extendPacket16 0x42097800⟩,
      ⟨0, 2, extendPacket16 0x2409⟩,
      ⟨0, 3, extendPacket16 0x66002c8c⟩,
      ⟨0, 4, extendPacket16 0x2087⟩,
      ⟨0, 5, extendPacket16 0x18012802⟩,
      ⟨1, 2, extendPacket16 0xa0a120b⟩,
      ⟨1, 3, extendPacket16 0x5a08⟩,
      ⟨1, 4, extendPacket16 0x120b⟩,
      ⟨1, 5, extendPacket16 0x5002⟩,
      ⟨2, 3, extendPacket16 0x78000a0a⟩,
      ⟨2, 5, extendPacket16 0x2a0000⟩,
      ⟨3, 4, extendPacket16 0x28f⟩,
      ⟨3, 5, extendPacket16 0x24230000⟩]⟩]⟩

private theorem packet16_ok : packet16.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet16 = true)

private def block16 : Section.Block 4 2119 := ⟨ledger0, packet16, ⟨packet16_ok⟩⟩

private theorem paid16 : Section.Scores.paid block16 = true :=
  by kernel_check_true

private def extendPacket17 := widen 8 0 0

private def packet17 : Section.Packet :=
  ⟨0, masks 8 0 [0x43, 0x25], 6, ![
    ⟨extendPacket17 0x71, extendPacket17 0x5401⟩,
    ⟨extendPacket17 0x88, extendPacket17 0x180⟩,
    ⟨extendPacket17 0x10, extendPacket17 0x14⟩,
    ⟨extendPacket17 0x34, extendPacket17 0x7828⟩,
    ⟨extendPacket17 0xc2, extendPacket17 0x1962⟩,
    ⟨extendPacket17 0x80, extendPacket17 0x7e00⟩], [
    ⟨16, [
      ⟨extendPacket17 0xc2, extendPacket17 0x10, extendPacket17 0x942⟩,
      ⟨extendPacket17 0x5a, extendPacket17 0x16, extendPacket17 0x66⟩,
      ⟨extendPacket17 0xe6, extendPacket17 0x1c, extendPacket17 0x210c⟩,
      ⟨extendPacket17 0xe1, extendPacket17 0x25, extendPacket17 0x2805⟩,
      ⟨extendPacket17 0x5d, extendPacket17 0x2f, extendPacket17 0x2d⟩], [
      ⟨0, 1, extendPacket17 0x120b⟩,
      ⟨0, 3, extendPacket17 0x3a09⟩,
      ⟨0, 4, extendPacket17 0x5028⟩,
      ⟨1, 3, extendPacket17 0x120b⟩,
      ⟨1, 4, extendPacket17 0x42⟩,
      ⟨2, 3, extendPacket17 0xa20⟩,
      ⟨2, 4, extendPacket17 0x1ea⟩,
      ⟨3, 4, extendPacket17 0x79a8⟩,
      ⟨3, 5, extendPacket17 0x2828⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0x24, extendPacket17 0xc, extendPacket17 0x5028⟩,
      ⟨extendPacket17 0x2c, extendPacket17 0x2e, extendPacket17 0x528⟩,
      ⟨extendPacket17 0xe9, extendPacket17 0x7, extendPacket17 0x5500⟩], [
      ⟨0, 1, extendPacket17 0x5002⟩,
      ⟨0, 3, extendPacket17 0x5002⟩,
      ⟨0, 4, extendPacket17 0x5180⟩,
      ⟨0, 5, extendPacket17 0x140a⟩,
      ⟨1, 3, extendPacket17 0x2a⟩,
      ⟨3, 4, extendPacket17 0x5180⟩,
      ⟨3, 5, extendPacket17 0x140a⟩,
      ⟨4, 5, extendPacket17 0x1a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0x66, extendPacket17 0x3c, extendPacket17 0x1e00⟩,
      ⟨extendPacket17 0xd5, extendPacket17 0x2d, extendPacket17 0x1221⟩,
      ⟨extendPacket17 0x55, extendPacket17 0xd, extendPacket17 0xc21⟩], [
      ⟨0, 3, extendPacket17 0x1e00⟩,
      ⟨0, 5, extendPacket17 0x601⟩,
      ⟨3, 4, extendPacket17 0x1801⟩,
      ⟨3, 5, extendPacket17 0xc21⟩,
      ⟨4, 5, extendPacket17 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0xcd, extendPacket17 0xb, extendPacket17 0x2d00⟩,
      ⟨extendPacket17 0x8, extendPacket17 0x22, extendPacket17 0x2d00⟩], [
      ⟨0, 3, extendPacket17 0x2802⟩,
      ⟨0, 4, extendPacket17 0x5180⟩,
      ⟨0, 5, extendPacket17 0x140a⟩,
      ⟨3, 4, extendPacket17 0x5180⟩,
      ⟨3, 5, extendPacket17 0x3c22⟩,
      ⟨4, 5, extendPacket17 0x1a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0xdd, extendPacket17 0xf, extendPacket17 0x2d00⟩,
      ⟨extendPacket17 0x18, extendPacket17 0x26, extendPacket17 0x2d00⟩], [
      ⟨0, 3, extendPacket17 0x2802⟩,
      ⟨0, 4, extendPacket17 0x5180⟩,
      ⟨0, 5, extendPacket17 0x140a⟩,
      ⟨3, 4, extendPacket17 0x5180⟩,
      ⟨3, 5, extendPacket17 0x3c22⟩,
      ⟨4, 5, extendPacket17 0x1a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0x42, extendPacket17 0x30, extendPacket17 0x4242⟩,
      ⟨extendPacket17 0x7, extendPacket17 0x39, extendPacket17 0x4242⟩], [
      ⟨0, 3, extendPacket17 0x4e02⟩,
      ⟨0, 4, extendPacket17 0x42⟩,
      ⟨0, 5, extendPacket17 0xa0a⟩,
      ⟨3, 4, extendPacket17 0x42⟩,
      ⟨3, 5, extendPacket17 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0xca, extendPacket17 0x32, extendPacket17 0x4242⟩,
      ⟨extendPacket17 0x8f, extendPacket17 0x3b, extendPacket17 0x4242⟩], [
      ⟨0, 3, extendPacket17 0x4e02⟩,
      ⟨0, 4, extendPacket17 0x42⟩,
      ⟨0, 5, extendPacket17 0xa0a⟩,
      ⟨3, 4, extendPacket17 0x42⟩,
      ⟨3, 5, extendPacket17 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0x52, extendPacket17 0x34, extendPacket17 0x4242⟩,
      ⟨extendPacket17 0x17, extendPacket17 0x3d, extendPacket17 0x4242⟩], [
      ⟨0, 3, extendPacket17 0x4e02⟩,
      ⟨0, 4, extendPacket17 0x42⟩,
      ⟨0, 5, extendPacket17 0xa0a⟩,
      ⟨3, 4, extendPacket17 0x42⟩,
      ⟨3, 5, extendPacket17 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket17 0xda, extendPacket17 0x36, extendPacket17 0x2442⟩,
      ⟨extendPacket17 0x87, extendPacket17 0x19, extendPacket17 0x2442⟩], [
      ⟨0, 1, extendPacket17 0x140a⟩,
      ⟨0, 2, extendPacket17 0x140a⟩,
      ⟨0, 3, extendPacket17 0x3602⟩,
      ⟨0, 4, extendPacket17 0x42⟩,
      ⟨0, 5, extendPacket17 0x140a⟩,
      ⟨1, 3, extendPacket17 0x3003⟩,
      ⟨1, 4, extendPacket17 0x42⟩,
      ⟨2, 3, extendPacket17 0x3003⟩,
      ⟨2, 4, extendPacket17 0x42⟩,
      ⟨3, 4, extendPacket17 0x42⟩,
      ⟨3, 5, extendPacket17 0x3003⟩,
      ⟨4, 5, extendPacket17 0x42⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x34, extendPacket17 0x8, extendPacket17 0x5028⟩,
      ⟨extendPacket17 0x3c, extendPacket17 0x2a, extendPacket17 0x528⟩,
      ⟨extendPacket17 0xf9, extendPacket17 0x3, extendPacket17 0x5500⟩], [
      ⟨0, 1, extendPacket17 0x5002⟩,
      ⟨0, 3, extendPacket17 0x5002⟩,
      ⟨0, 4, extendPacket17 0x5180⟩,
      ⟨0, 5, extendPacket17 0x140a⟩,
      ⟨1, 3, extendPacket17 0x2a⟩,
      ⟨3, 4, extendPacket17 0x5180⟩,
      ⟨3, 5, extendPacket17 0x140a⟩,
      ⟨4, 5, extendPacket17 0x1a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0xb3, extendPacket17 0x11, extendPacket17 0x4803⟩,
      ⟨extendPacket17 0xf, extendPacket17 0x1b, extendPacket17 0x3003⟩,
      ⟨extendPacket17 0x80, extendPacket17 0x20, extendPacket17 0x7800⟩], [
      ⟨0, 1, extendPacket17 0x120b⟩,
      ⟨0, 3, extendPacket17 0x3a23⟩,
      ⟨0, 4, extendPacket17 0x5028⟩,
      ⟨0, 5, extendPacket17 0x5002⟩,
      ⟨1, 3, extendPacket17 0x2222⟩,
      ⟨1, 4, extendPacket17 0x2a⟩,
      ⟨3, 4, extendPacket17 0x2802⟩,
      ⟨3, 5, extendPacket17 0x2802⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x3b, extendPacket17 0x13, extendPacket17 0x4803⟩,
      ⟨extendPacket17 0x1f, extendPacket17 0x1f, extendPacket17 0x3003⟩,
      ⟨extendPacket17 0xbc, extendPacket17 0xa, extendPacket17 0x7800⟩], [
      ⟨0, 2, extendPacket17 0x120b⟩,
      ⟨0, 3, extendPacket17 0x6a21⟩,
      ⟨0, 4, extendPacket17 0x5028⟩,
      ⟨2, 3, extendPacket17 0x2222⟩,
      ⟨2, 4, extendPacket17 0x2a⟩,
      ⟨3, 4, extendPacket17 0x2802⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x2b, extendPacket17 0x17, extendPacket17 0x4422⟩,
      ⟨extendPacket17 0xfe, extendPacket17 0x3a, extendPacket17 0x140a⟩,
      ⟨extendPacket17 0xc5, extendPacket17 0x29, extendPacket17 0x5028⟩], [
      ⟨0, 1, extendPacket17 0x5002⟩,
      ⟨0, 2, extendPacket17 0x4408⟩,
      ⟨0, 3, extendPacket17 0x4408⟩,
      ⟨0, 4, extendPacket17 0x5002⟩,
      ⟨0, 5, extendPacket17 0x4408⟩,
      ⟨1, 3, extendPacket17 0x2a⟩,
      ⟨2, 4, extendPacket17 0x2a⟩,
      ⟨3, 4, extendPacket17 0x2a⟩,
      ⟨4, 5, extendPacket17 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0x90, extendPacket17 0x24, extendPacket17 0x1e00⟩,
      ⟨extendPacket17 0x4d, extendPacket17 0x2b, extendPacket17 0x1221⟩,
      ⟨extendPacket17 0x45, extendPacket17 0x9, extendPacket17 0xc21⟩], [
      ⟨0, 1, extendPacket17 0x601⟩,
      ⟨0, 3, extendPacket17 0x1e00⟩,
      ⟨0, 5, extendPacket17 0x601⟩,
      ⟨1, 3, extendPacket17 0x1221⟩,
      ⟨1, 5, extendPacket17 0x601⟩,
      ⟨2, 3, extendPacket17 0x1801⟩,
      ⟨2, 5, extendPacket17 0x601⟩,
      ⟨3, 5, extendPacket17 0xa20⟩]⟩,
    ⟨8, [
      ⟨extendPacket17 0xee, extendPacket17 0x3e, extendPacket17 0x1e00⟩,
      ⟨extendPacket17 0x9f, extendPacket17 0x3f, extendPacket17 0xa41⟩,
      ⟨extendPacket17 0x97, extendPacket17 0x1d, extendPacket17 0x1441⟩], [
      ⟨0, 1, extendPacket17 0x601⟩,
      ⟨0, 3, extendPacket17 0x1e00⟩,
      ⟨0, 5, extendPacket17 0x601⟩,
      ⟨1, 3, extendPacket17 0x1221⟩,
      ⟨1, 4, extendPacket17 0x68⟩,
      ⟨3, 5, extendPacket17 0x1420⟩,
      ⟨4, 5, extendPacket17 0x68⟩]⟩]⟩

private theorem packet17_ok : packet17.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet17 = true)

private def block17 : Section.Block 4 2119 := ⟨ledger0, packet17, ⟨packet17_ok⟩⟩

private theorem paid17 : Section.Scores.paid block17 = true :=
  by kernel_check_true

private def extendPacket18 := widen 8 1 0

private def packet18 : Section.Packet :=
  ⟨1, masks 8 1 [0x130011], 7, ![
    ⟨extendPacket18 0x7100a2, extendPacket18 0x54011822⟩,
    ⟨extendPacket18 0x640064, extendPacket18 0x79387938⟩,
    ⟨extendPacket18 0x880088, extendPacket18 0x1800180⟩,
    ⟨extendPacket18 0xf20071, extendPacket18 0x19325401⟩,
    ⟨extendPacket18 0x400040, extendPacket18 0x1040104⟩,
    ⟨extendPacket18 0x600060, extendPacket18 0x1400140⟩,
    ⟨extendPacket18 0x800080, extendPacket18 0x7e007e00⟩], [
    ⟨16, [
      ⟨extendPacket18 0x510037, extendPacket18 0x31004b, extendPacket18 0x14414803⟩,
      ⟨extendPacket18 0x350053, extendPacket18 0x330049, extendPacket18 0x28053003⟩,
      ⟨extendPacket18 0xd90024, extendPacket18 0x350012, extendPacket18 0x44447800⟩,
      ⟨extendPacket18 0xcc0037, extendPacket18 0x36004b, extendPacket18 0x18600000⟩,
      ⟨extendPacket18 0xd20037, extendPacket18 0x38004b, extendPacket18 0x660000⟩,
      ⟨extendPacket18 0x3e0037, extendPacket18 0x3e004b, extendPacket18 0x60060000⟩], [
      ⟨0, 1, extendPacket18 0x6a113003⟩,
      ⟨0, 2, extendPacket18 0x140a0000⟩,
      ⟨0, 3, extendPacket18 0x50185a08⟩,
      ⟨0, 4, extendPacket18 0x1801⟩,
      ⟨0, 6, extendPacket18 0x1801⟩,
      ⟨1, 2, extendPacket18 0x28320000⟩,
      ⟨1, 3, extendPacket18 0x31e76001⟩,
      ⟨1, 4, extendPacket18 0x6001⟩,
      ⟨1, 5, extendPacket18 0x1d40000⟩,
      ⟨1, 6, extendPacket18 0x6001⟩,
      ⟨2, 3, extendPacket18 0x1a0000⟩,
      ⟨3, 5, extendPacket18 0x1d40000⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x5a0062, extendPacket18 0x3c0051, extendPacket18 0x664422⟩,
      ⟨extendPacket18 0xde0046, extendPacket18 0x5e0043, extendPacket18 0xc0c140a⟩,
      ⟨extendPacket18 0x84001d, extendPacket18 0x62004e, extendPacket18 0x6185028⟩,
      ⟨extendPacket18 0x680062, extendPacket18 0x640051, extendPacket18 0x2a800000⟩,
      ⟨extendPacket18 0x190062, extendPacket18 0x650051, extendPacket18 0x20c10000⟩,
      ⟨extendPacket18 0x630062, extendPacket18 0x690051, extendPacket18 0x330000⟩], [
      ⟨0, 1, extendPacket18 0x3632002a⟩,
      ⟨0, 2, extendPacket18 0x13c51221⟩,
      ⟨0, 3, extendPacket18 0x56035028⟩,
      ⟨0, 4, extendPacket18 0x140a120b⟩,
      ⟨0, 5, extendPacket18 0x15c40000⟩,
      ⟨1, 2, extendPacket18 0x123b4209⟩,
      ⟨1, 3, extendPacket18 0x5bdc4408⟩,
      ⟨1, 4, extendPacket18 0x19ff4223⟩,
      ⟨1, 5, extendPacket18 0x181b0000⟩,
      ⟨1, 6, extendPacket18 0x6310000⟩,
      ⟨2, 3, extendPacket18 0x1a0000⟩,
      ⟨2, 6, extendPacket18 0x6010000⟩,
      ⟨3, 4, extendPacket18 0x1a140a⟩,
      ⟨3, 5, extendPacket18 0x1d40000⟩,
      ⟨3, 6, extendPacket18 0x1a0000⟩,
      ⟨4, 5, extendPacket18 0x1ce0000⟩,
      ⟨4, 6, extendPacket18 0x1ce0000⟩,
      ⟨5, 6, extendPacket18 0x1ce0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0xd600ea, extendPacket18 0x1a0055, extendPacket18 0x410a4422⟩,
      ⟨extendPacket18 0x3a00ce, extendPacket18 0x1c0047, extendPacket18 0x1122140a⟩,
      ⟨extendPacket18 0x4b00d5, extendPacket18 0x1d005a, extendPacket18 0x4b05028⟩,
      ⟨extendPacket18 0x2f00ea, extendPacket18 0x1f0055, extendPacket18 0x34800000⟩,
      ⟨extendPacket18 0x400ea, extendPacket18 0x220055, extendPacket18 0x60180000⟩], [
      ⟨0, 1, extendPacket18 0x3632002a⟩,
      ⟨0, 2, extendPacket18 0x1221⟩,
      ⟨0, 3, extendPacket18 0x5028⟩,
      ⟨0, 4, extendPacket18 0x5002002a⟩,
      ⟨0, 5, extendPacket18 0x50020000⟩,
      ⟨1, 2, extendPacket18 0x23c64209⟩,
      ⟨1, 3, extendPacket18 0x601b4408⟩,
      ⟨1, 4, extendPacket18 0x3019002a⟩,
      ⟨1, 5, extendPacket18 0x30190000⟩,
      ⟨2, 3, extendPacket18 0x1a0000⟩,
      ⟨3, 4, extendPacket18 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x160042, extendPacket18 0x4a0061, extendPacket18 0x1e004422⟩,
      ⟨extendPacket18 0x390026, extendPacket18 0x550063, extendPacket18 0x2a80140a⟩,
      ⟨extendPacket18 0x2c005d, extendPacket18 0x56005e, extendPacket18 0x7805028⟩,
      ⟨extendPacket18 0x430042, extendPacket18 0x590061, extendPacket18 0x30030000⟩,
      ⟨extendPacket18 0x270042, extendPacket18 0x5b0061, extendPacket18 0x3030000⟩], [
      ⟨0, 1, extendPacket18 0xc11002a⟩,
      ⟨0, 2, extendPacket18 0x15c41221⟩,
      ⟨0, 3, extendPacket18 0x14105028⟩,
      ⟨0, 4, extendPacket18 0x1221⟩,
      ⟨0, 5, extendPacket18 0x1221⟩,
      ⟨1, 2, extendPacket18 0x3bc74209⟩,
      ⟨1, 3, extendPacket18 0x3bc74408⟩,
      ⟨1, 4, extendPacket18 0x18014209⟩,
      ⟨1, 5, extendPacket18 0x4209⟩,
      ⟨1, 6, extendPacket18 0x6010000⟩,
      ⟨4, 6, extendPacket18 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x8f00ca, extendPacket18 0x6f0065, extendPacket18 0x42094422⟩,
      ⟨extendPacket18 0xd10031, extendPacket18 0x710018, extendPacket18 0x28055500⟩,
      ⟨extendPacket18 0x5900e2, extendPacket18 0x750011, extendPacket18 0x28051122⟩,
      ⟨extendPacket18 0x3d00ca, extendPacket18 0x770065, extendPacket18 0x2d0000⟩,
      ⟨extendPacket18 0x5200ca, extendPacket18 0x780065, extendPacket18 0x42240000⟩], [
      ⟨0, 1, extendPacket18 0x4fe643c5⟩,
      ⟨0, 2, extendPacket18 0x5603120b⟩,
      ⟨0, 3, extendPacket18 0x42090000⟩,
      ⟨0, 4, extendPacket18 0x57cd120b⟩,
      ⟨0, 5, extendPacket18 0x120b⟩,
      ⟨0, 6, extendPacket18 0xa0a140a⟩,
      ⟨1, 2, extendPacket18 0x3a234223⟩,
      ⟨1, 3, extendPacket18 0x43ed45c4⟩,
      ⟨1, 4, extendPacket18 0x13df4223⟩,
      ⟨1, 5, extendPacket18 0x4223⟩,
      ⟨1, 6, extendPacket18 0x6014422⟩,
      ⟨2, 3, extendPacket18 0x140a⟩,
      ⟨2, 6, extendPacket18 0x6010000⟩,
      ⟨3, 4, extendPacket18 0x1d4140a⟩,
      ⟨3, 5, extendPacket18 0x140a⟩,
      ⟨3, 6, extendPacket18 0x140a⟩,
      ⟨4, 6, extendPacket18 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x110002, extendPacket18 0x210071, extendPacket18 0x55004422⟩,
      ⟨extendPacket18 0x1a0011, extendPacket18 0x2c0028, extendPacket18 0x19805500⟩,
      ⟨extendPacket18 0x6b00c2, extendPacket18 0x2d0021, extendPacket18 0x48031122⟩,
      ⟨extendPacket18 0xf0002, extendPacket18 0x2f0071, extendPacket18 0x4830000⟩], [
      ⟨0, 1, extendPacket18 0xc1143c5⟩,
      ⟨0, 2, extendPacket18 0x45c60000⟩,
      ⟨0, 3, extendPacket18 0x14100000⟩,
      ⟨0, 4, extendPacket18 0x120b⟩,
      ⟨0, 6, extendPacket18 0x140a⟩,
      ⟨1, 2, extendPacket18 0x13c50000⟩,
      ⟨1, 3, extendPacket18 0x43c745c4⟩,
      ⟨1, 4, extendPacket18 0x4223⟩,
      ⟨1, 6, extendPacket18 0x4422⟩,
      ⟨3, 4, extendPacket18 0x140a⟩,
      ⟨3, 6, extendPacket18 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x5d00e6, extendPacket18 0x570033, extendPacket18 0x4209210c⟩,
      ⟨extendPacket18 0x56006e, extendPacket18 0x5a0037, extendPacket18 0xa0a408c⟩,
      ⟨extendPacket18 0xcb002e, extendPacket18 0x5d0027, extendPacket18 0x30036180⟩,
      ⟨extendPacket18 0xe000e6, extendPacket18 0x600033, extendPacket18 0x78000000⟩], [
      ⟨0, 1, extendPacket18 0x6a0b0000⟩,
      ⟨0, 2, extendPacket18 0x44080000⟩,
      ⟨0, 3, extendPacket18 0x56030000⟩,
      ⟨0, 4, extendPacket18 0x50020000⟩,
      ⟨0, 5, extendPacket18 0x50020000⟩,
      ⟨0, 6, extendPacket18 0xa0a0000⟩,
      ⟨1, 2, extendPacket18 0x30192208⟩,
      ⟨1, 3, extendPacket18 0x6a0b0000⟩,
      ⟨1, 4, extendPacket18 0x28026001⟩,
      ⟨1, 5, extendPacket18 0x28020000⟩,
      ⟨2, 3, extendPacket18 0x1a0000⟩,
      ⟨2, 4, extendPacket18 0x1cc⟩,
      ⟨2, 6, extendPacket18 0x6010000⟩,
      ⟨3, 6, extendPacket18 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0xc004c, extendPacket18 0x660076, extendPacket18 0x61804c8⟩,
      ⟨extendPacket18 0x1200c4, extendPacket18 0x680072, extendPacket18 0x44220550⟩,
      ⟨extendPacket18 0x7000e, extendPacket18 0x6b0017, extendPacket18 0x42090198⟩,
      ⟨extendPacket18 0xeb004c, extendPacket18 0x6d0076, extendPacket18 0x330000⟩], [
      ⟨0, 1, extendPacket18 0x5c390018⟩,
      ⟨0, 2, extendPacket18 0x120b13ed⟩,
      ⟨0, 3, extendPacket18 0x50020000⟩,
      ⟨0, 6, extendPacket18 0xa0a0000⟩,
      ⟨1, 2, extendPacket18 0x123b0032⟩,
      ⟨1, 3, extendPacket18 0x50180000⟩,
      ⟨1, 5, extendPacket18 0x18⟩,
      ⟨1, 6, extendPacket18 0x18⟩,
      ⟨2, 3, extendPacket18 0x1a140a⟩,
      ⟨2, 5, extendPacket18 0x1cc⟩,
      ⟨2, 6, extendPacket18 0x60101cc⟩,
      ⟨3, 6, extendPacket18 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x23005b, extendPacket18 0x79000d, extendPacket18 0x30034c80⟩,
      ⟨extendPacket18 0x360008, extendPacket18 0x7a0044, extendPacket18 0x1e004c80⟩,
      ⟨extendPacket18 0x47005b, extendPacket18 0x7b000d, extendPacket18 0x48030000⟩,
      ⟨extendPacket18 0xda005b, extendPacket18 0x7c000d, extendPacket18 0x66000000⟩], [
      ⟨0, 1, extendPacket18 0x6a1143c5⟩,
      ⟨0, 2, extendPacket18 0x500201cc⟩,
      ⟨0, 3, extendPacket18 0x50181e00⟩,
      ⟨0, 6, extendPacket18 0x1801⟩,
      ⟨1, 2, extendPacket18 0x30030000⟩,
      ⟨1, 3, extendPacket18 0x500245c4⟩,
      ⟨1, 6, extendPacket18 0x60145c4⟩,
      ⟨2, 3, extendPacket18 0x1cc⟩,
      ⟨2, 6, extendPacket18 0x60101cc⟩,
      ⟨3, 6, extendPacket18 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0xec00d7, extendPacket18 0x6002b, extendPacket18 0x7800004b⟩,
      ⟨extendPacket18 0xe70057, extendPacket18 0xb006b, extendPacket18 0x3003004b⟩,
      ⟨extendPacket18 0xb00d7, extendPacket18 0xd002b, extendPacket18 0x48030000⟩], [
      ⟨0, 1, extendPacket18 0x6a110000⟩,
      ⟨0, 2, extendPacket18 0x120b0000⟩,
      ⟨0, 3, extendPacket18 0x50181e00⟩,
      ⟨0, 6, extendPacket18 0x140a⟩,
      ⟨1, 2, extendPacket18 0x22120000⟩,
      ⟨1, 3, extendPacket18 0x28020000⟩,
      ⟨1, 6, extendPacket18 0x1cc⟩,
      ⟨2, 3, extendPacket18 0x1a0000⟩,
      ⟨3, 6, extendPacket18 0x1801⟩,
      ⟨5, 6, extendPacket18 0x1cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x15005f, extendPacket18 0x3002f, extendPacket18 0x528004b⟩,
      ⟨extendPacket18 0x3100df, extendPacket18 0x11006f, extendPacket18 0x505004b⟩,
      ⟨extendPacket18 0x55005f, extendPacket18 0x13002f, extendPacket18 0x2d0000⟩], [
      ⟨0, 1, extendPacket18 0x6010000⟩,
      ⟨0, 3, extendPacket18 0x1e00⟩,
      ⟨0, 4, extendPacket18 0x140a0000⟩,
      ⟨0, 6, extendPacket18 0x140a⟩,
      ⟨1, 4, extendPacket18 0x13ef0000⟩,
      ⟨1, 6, extendPacket18 0x1cc⟩,
      ⟨3, 6, extendPacket18 0x1801⟩,
      ⟨5, 6, extendPacket18 0x1cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x6f000a, extendPacket18 0xf0035, extendPacket18 0x300308c4⟩,
      ⟨extendPacket18 0x240059, extendPacket18 0x12007c, extendPacket18 0x780008c4⟩,
      ⟨extendPacket18 0xc3000a, extendPacket18 0x190035, extendPacket18 0x48030000⟩], [
      ⟨0, 1, extendPacket18 0x6a1143c5⟩,
      ⟨0, 2, extendPacket18 0x120b01cc⟩,
      ⟨0, 3, extendPacket18 0x50184e28⟩,
      ⟨0, 4, extendPacket18 0x120b01cc⟩,
      ⟨0, 5, extendPacket18 0x1cc⟩,
      ⟨0, 6, extendPacket18 0xc21⟩,
      ⟨1, 2, extendPacket18 0x22120000⟩,
      ⟨1, 3, extendPacket18 0x280201e6⟩,
      ⟨1, 4, extendPacket18 0x22120000⟩,
      ⟨1, 6, extendPacket18 0x1e6⟩,
      ⟨2, 3, extendPacket18 0x1a01cc⟩,
      ⟨2, 6, extendPacket18 0x1cc⟩,
      ⟨3, 4, extendPacket18 0x1a01cc⟩,
      ⟨3, 5, extendPacket18 0x1cc⟩,
      ⟨4, 6, extendPacket18 0x1cc⟩,
      ⟨5, 6, extendPacket18 0x1cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x1e0035, extendPacket18 0xe003a, extendPacket18 0x410a0c0c⟩,
      ⟨extendPacket18 0xdd0066, extendPacket18 0x170073, extendPacket18 0x210c0c0c⟩,
      ⟨extendPacket18 0x5e0035, extendPacket18 0x1e003a, extendPacket18 0x60060000⟩], [
      ⟨0, 1, extendPacket18 0x220801cc⟩,
      ⟨0, 3, extendPacket18 0x1e00⟩,
      ⟨0, 4, extendPacket18 0x51cc01cc⟩,
      ⟨0, 6, extendPacket18 0x1801⟩,
      ⟨1, 3, extendPacket18 0x220801cc⟩,
      ⟨1, 4, extendPacket18 0x120b0000⟩,
      ⟨1, 6, extendPacket18 0x1cc⟩,
      ⟨3, 4, extendPacket18 0x1ce01cc⟩,
      ⟨3, 6, extendPacket18 0x140a⟩,
      ⟨4, 6, extendPacket18 0x1cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x87001f, extendPacket18 0x2b003f, extendPacket18 0x30033048⟩,
      ⟨extendPacket18 0x4400cc, extendPacket18 0x320036, extendPacket18 0x78003048⟩,
      ⟨extendPacket18 0x2b001f, extendPacket18 0x3d003f, extendPacket18 0x48030000⟩], [
      ⟨0, 1, extendPacket18 0x6a1161cd⟩,
      ⟨0, 2, extendPacket18 0x42090000⟩,
      ⟨0, 3, extendPacket18 0x50185028⟩,
      ⟨0, 4, extendPacket18 0x120b0000⟩,
      ⟨0, 5, extendPacket18 0x1cc⟩,
      ⟨1, 2, extendPacket18 0xa100000⟩,
      ⟨1, 3, extendPacket18 0x280223ee⟩,
      ⟨1, 4, extendPacket18 0x22120000⟩,
      ⟨2, 3, extendPacket18 0x1a0000⟩,
      ⟨3, 4, extendPacket18 0x1a0000⟩,
      ⟨3, 5, extendPacket18 0x1cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0xe40006, extendPacket18 0x420053, extendPacket18 0x5280c0c⟩,
      ⟨extendPacket18 0x80055, extendPacket18 0x44001a, extendPacket18 0x7800c0c⟩,
      ⟨extendPacket18 0x6c0006, extendPacket18 0x460053, extendPacket18 0x2a80000⟩], [
      ⟨0, 1, extendPacket18 0x1cc⟩,
      ⟨0, 2, extendPacket18 0x140a0000⟩,
      ⟨0, 3, extendPacket18 0x1e00⟩,
      ⟨0, 4, extendPacket18 0x1cc⟩,
      ⟨0, 6, extendPacket18 0x1801⟩,
      ⟨1, 2, extendPacket18 0x13ef0000⟩,
      ⟨1, 3, extendPacket18 0x1cc⟩,
      ⟨1, 6, extendPacket18 0x60101cc⟩,
      ⟨3, 4, extendPacket18 0x1cc⟩,
      ⟨3, 6, extendPacket18 0x140a⟩,
      ⟨4, 6, extendPacket18 0x1cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0xc70048, extendPacket18 0x3b0054, extendPacket18 0x24094c80⟩,
      ⟨extendPacket18 0x80001b, extendPacket18 0x40001d, extendPacket18 0x66004c80⟩,
      ⟨extendPacket18 0x1d0048, extendPacket18 0x470054, extendPacket18 0x42090000⟩], [
      ⟨0, 1, extendPacket18 0x660043c5⟩,
      ⟨0, 2, extendPacket18 0x560301cc⟩,
      ⟨0, 3, extendPacket18 0x6011e00⟩,
      ⟨0, 4, extendPacket18 0x6010000⟩,
      ⟨0, 5, extendPacket18 0x6010000⟩,
      ⟨0, 6, extendPacket18 0x6011801⟩,
      ⟨1, 2, extendPacket18 0x120b0000⟩,
      ⟨1, 3, extendPacket18 0x220845c4⟩,
      ⟨1, 4, extendPacket18 0x22080000⟩,
      ⟨1, 5, extendPacket18 0x22080000⟩,
      ⟨1, 6, extendPacket18 0x220845c4⟩,
      ⟨2, 3, extendPacket18 0x1cc⟩,
      ⟨2, 6, extendPacket18 0x60101cc⟩,
      ⟨3, 6, extendPacket18 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x4f008e, extendPacket18 0x3f0057, extendPacket18 0x30030c0c⟩,
      ⟨extendPacket18 0x6700dd, extendPacket18 0x4b001e, extendPacket18 0x48030c0c⟩,
      ⟨extendPacket18 0xc0008e, extendPacket18 0x500057, extendPacket18 0x78000000⟩], [
      ⟨0, 1, extendPacket18 0x660001cc⟩,
      ⟨0, 2, extendPacket18 0x120b0000⟩,
      ⟨0, 3, extendPacket18 0x1e00⟩,
      ⟨0, 4, extendPacket18 0x420901cc⟩,
      ⟨0, 5, extendPacket18 0x120b0000⟩,
      ⟨0, 6, extendPacket18 0x18011801⟩,
      ⟨1, 2, extendPacket18 0x22120000⟩,
      ⟨1, 3, extendPacket18 0x780001cc⟩,
      ⟨1, 4, extendPacket18 0xa100000⟩,
      ⟨1, 5, extendPacket18 0x22120000⟩,
      ⟨1, 6, extendPacket18 0x241301cc⟩,
      ⟨2, 3, extendPacket18 0x1a0000⟩,
      ⟨3, 4, extendPacket18 0x1a01cc⟩,
      ⟨3, 5, extendPacket18 0x1a0000⟩,
      ⟨3, 6, extendPacket18 0x1a140a⟩,
      ⟨4, 6, extendPacket18 0x1cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x30013, extendPacket18 0x490059, extendPacket18 0x30033300⟩,
      ⟨extendPacket18 0xef00c0, extendPacket18 0x4f0050, extendPacket18 0x48033300⟩,
      ⟨extendPacket18 0x480013, extendPacket18 0x540059, extendPacket18 0x78000000⟩], [
      ⟨0, 1, extendPacket18 0x6a1123c4⟩,
      ⟨0, 2, extendPacket18 0x120b0000⟩,
      ⟨0, 3, extendPacket18 0x50181e00⟩,
      ⟨0, 4, extendPacket18 0x50020000⟩,
      ⟨0, 6, extendPacket18 0x601⟩,
      ⟨1, 2, extendPacket18 0x22120000⟩,
      ⟨1, 3, extendPacket18 0x280223c4⟩,
      ⟨1, 4, extendPacket18 0x28020000⟩,
      ⟨2, 3, extendPacket18 0x1a0000⟩,
      ⟨3, 6, extendPacket18 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x8b0068, extendPacket18 0x4d0064, extendPacket18 0x30034c80⟩,
      ⟨extendPacket18 0xd5003b, extendPacket18 0x53002d, extendPacket18 0x50054c80⟩,
      ⟨extendPacket18 0x320068, extendPacket18 0x580064, extendPacket18 0x60060000⟩], [
      ⟨0, 1, extendPacket18 0x61d543c5⟩,
      ⟨0, 2, extendPacket18 0x120b01cc⟩,
      ⟨0, 3, extendPacket18 0x42131e00⟩,
      ⟨0, 4, extendPacket18 0x13c50000⟩,
      ⟨0, 6, extendPacket18 0x1801⟩,
      ⟨1, 2, extendPacket18 0x22120000⟩,
      ⟨1, 3, extendPacket18 0x13c545c4⟩,
      ⟨1, 4, extendPacket18 0x23c60000⟩,
      ⟨1, 6, extendPacket18 0x45c4⟩,
      ⟨2, 3, extendPacket18 0x1a01cc⟩,
      ⟨2, 6, extendPacket18 0x1cc⟩,
      ⟨3, 4, extendPacket18 0x1ce0000⟩,
      ⟨3, 6, extendPacket18 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0xc40033, extendPacket18 0x720069, extendPacket18 0x5283300⟩,
      ⟨extendPacket18 0x2800e0, extendPacket18 0x740060, extendPacket18 0x7803300⟩,
      ⟨extendPacket18 0x4c0033, extendPacket18 0x760069, extendPacket18 0x2a80000⟩], [
      ⟨0, 1, extendPacket18 0x23c4⟩,
      ⟨0, 2, extendPacket18 0x140a0000⟩,
      ⟨0, 3, extendPacket18 0x1e00⟩,
      ⟨0, 6, extendPacket18 0x601⟩,
      ⟨1, 2, extendPacket18 0x13ef0000⟩,
      ⟨1, 3, extendPacket18 0x23c4⟩,
      ⟨1, 6, extendPacket18 0x6010000⟩,
      ⟨3, 6, extendPacket18 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x6400ee, extendPacket18 0x20077, extendPacket18 0x4830120c⟩,
      ⟨extendPacket18 0x83003d, extendPacket18 0x9007e, extendPacket18 0x4830120c⟩], [
      ⟨0, 1, extendPacket18 0x5a2201cc⟩,
      ⟨0, 3, extendPacket18 0x50181e00⟩,
      ⟨0, 4, extendPacket18 0x1cc⟩,
      ⟨0, 6, extendPacket18 0x601⟩,
      ⟨1, 3, extendPacket18 0x183101cc⟩,
      ⟨3, 4, extendPacket18 0x1cc⟩,
      ⟨3, 6, extendPacket18 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket18 0x8c0017, extendPacket18 0x26007b, extendPacket18 0x48304848⟩,
      ⟨extendPacket18 0xe30044, extendPacket18 0x290032, extendPacket18 0x48304848⟩], [
      ⟨0, 1, extendPacket18 0x5a2201cc⟩,
      ⟨0, 2, extendPacket18 0x50020000⟩,
      ⟨0, 3, extendPacket18 0x50184e28⟩,
      ⟨0, 5, extendPacket18 0x1cc⟩,
      ⟨0, 6, extendPacket18 0xc21⟩,
      ⟨1, 2, extendPacket18 0x18310000⟩,
      ⟨1, 3, extendPacket18 0x183145ee⟩,
      ⟨1, 6, extendPacket18 0x45ee⟩,
      ⟨3, 5, extendPacket18 0x1cc⟩,
      ⟨5, 6, extendPacket18 0x1cc⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0x7a00d3, extendPacket18 0xc0009, extendPacket18 0x8a24803⟩,
      ⟨extendPacket18 0xa700b7, extendPacket18 0x1b000b, extendPacket18 0x24093003⟩,
      ⟨extendPacket18 0x9900ec, extendPacket18 0x250006, extendPacket18 0x14417800⟩,
      ⟨extendPacket18 0x9200d3, extendPacket18 0x280009, extendPacket18 0x18600000⟩,
      ⟨extendPacket18 0x7e00d3, extendPacket18 0x2e0009, extendPacket18 0x208a0000⟩], [
      ⟨0, 1, extendPacket18 0x25dd2802⟩,
      ⟨0, 2, extendPacket18 0x6011801⟩,
      ⟨0, 3, extendPacket18 0x56195a08⟩,
      ⟨0, 4, extendPacket18 0x6010000⟩,
      ⟨0, 5, extendPacket18 0x7cf0000⟩,
      ⟨1, 2, extendPacket18 0x3bed6001⟩,
      ⟨1, 3, extendPacket18 0x43c76001⟩,
      ⟨1, 4, extendPacket18 0x22080000⟩,
      ⟨1, 5, extendPacket18 0x28280000⟩,
      ⟨2, 5, extendPacket18 0x1ce0000⟩,
      ⟨3, 5, extendPacket18 0x1ce0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0xf900b3, extendPacket18 0x50029, extendPacket18 0x55004803⟩,
      ⟨extendPacket18 0xf2003f, extendPacket18 0x8000f, extendPacket18 0x11223003⟩,
      ⟨extendPacket18 0xfd0064, extendPacket18 0x270002, extendPacket18 0x5287800⟩,
      ⟨extendPacket18 0xf600b3, extendPacket18 0x2a0029, extendPacket18 0x410a0000⟩], [
      ⟨0, 1, extendPacket18 0x44382802⟩,
      ⟨0, 2, extendPacket18 0x5002002a⟩,
      ⟨0, 3, extendPacket18 0x50185a08⟩,
      ⟨0, 5, extendPacket18 0x4408182b⟩,
      ⟨1, 2, extendPacket18 0x2a2222⟩,
      ⟨1, 3, extendPacket18 0x2a6001⟩,
      ⟨1, 5, extendPacket18 0x304223⟩,
      ⟨2, 3, extendPacket18 0x120b⟩,
      ⟨3, 5, extendPacket18 0x1a120b⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0x9d00bf, extendPacket18 0x7004f, extendPacket18 0xc214803⟩,
      ⟨extendPacket18 0xac00db, extendPacket18 0x16004d, extendPacket18 0x60183003⟩,
      ⟨extendPacket18 0x750004, extendPacket18 0x230022, extendPacket18 0x28287800⟩,
      ⟨extendPacket18 0xa300bf, extendPacket18 0x39004f, extendPacket18 0x44110000⟩], [
      ⟨0, 1, extendPacket18 0x740b3003⟩,
      ⟨0, 2, extendPacket18 0x56031801⟩,
      ⟨0, 3, extendPacket18 0x56195a08⟩,
      ⟨0, 4, extendPacket18 0x6010000⟩,
      ⟨0, 5, extendPacket18 0x56031801⟩,
      ⟨0, 6, extendPacket18 0x1801⟩,
      ⟨1, 2, extendPacket18 0x3a396001⟩,
      ⟨1, 3, extendPacket18 0x12116001⟩,
      ⟨1, 4, extendPacket18 0x22080000⟩,
      ⟨1, 5, extendPacket18 0x3a396001⟩,
      ⟨1, 6, extendPacket18 0x6001⟩]⟩,
    ⟨8, [
      ⟨extendPacket18 0xb900f3, extendPacket18 0x150039, extendPacket18 0x50054422⟩,
      ⟨extendPacket18 0xb200f9, extendPacket18 0x18000c, extendPacket18 0x18065500⟩,
      ⟨extendPacket18 0xbd002a, extendPacket18 0x370005, extendPacket18 0x28051122⟩,
      ⟨extendPacket18 0xb600f3, extendPacket18 0x3a0039, extendPacket18 0x60060000⟩], [
      ⟨0, 1, extendPacket18 0x6a1143c5⟩,
      ⟨0, 2, extendPacket18 0x5002120b⟩,
      ⟨0, 3, extendPacket18 0x5018140a⟩,
      ⟨0, 4, extendPacket18 0x120b⟩,
      ⟨0, 5, extendPacket18 0x4209120b⟩,
      ⟨1, 2, extendPacket18 0x28024223⟩,
      ⟨1, 3, extendPacket18 0x280201e6⟩,
      ⟨1, 4, extendPacket18 0x4223⟩,
      ⟨1, 5, extendPacket18 0xa104223⟩,
      ⟨2, 3, extendPacket18 0x140a⟩,
      ⟨3, 4, extendPacket18 0x140a⟩,
      ⟨3, 5, extendPacket18 0x1a140a⟩]⟩]⟩

private theorem packet18_ok : packet18.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet18 = true)

private def block18 : Section.Block 4 2119 := ⟨ledger0, packet18, ⟨packet18_ok⟩⟩

private theorem paid18 : Section.Scores.paid block18 = true :=
  by kernel_check_true

private def extendPacket19 := widen 8 0 0

private def packet19 : Section.Packet :=
  ⟨0, masks 8 0 [0x91], 7, ![
    ⟨extendPacket19 0x22, extendPacket19 0x6622⟩,
    ⟨extendPacket19 0xb4, extendPacket19 0x628⟩,
    ⟨extendPacket19 0x8, extendPacket19 0x7f80⟩,
    ⟨extendPacket19 0x71, extendPacket19 0x5401⟩,
    ⟨extendPacket19 0x40, extendPacket19 0x104⟩,
    ⟨extendPacket19 0x60, extendPacket19 0x140⟩,
    ⟨extendPacket19 0xd0, extendPacket19 0x7f10⟩], [
    ⟨16, [
      ⟨extendPacket19 0xc1, extendPacket19 0x68, extendPacket19 0xa41⟩,
      ⟨extendPacket19 0xe3, extendPacket19 0x69, extendPacket19 0x4803⟩,
      ⟨extendPacket19 0x57, extendPacket19 0x6b, extendPacket19 0x4b⟩,
      ⟨extendPacket19 0xc9, extendPacket19 0x6c, extendPacket19 0x4141⟩,
      ⟨extendPacket19 0xeb, extendPacket19 0x6d, extendPacket19 0x303⟩,
      ⟨extendPacket19 0x5f, extendPacket19 0x6f, extendPacket19 0x4b⟩], [
      ⟨0, 2, extendPacket19 0x5f6d⟩,
      ⟨0, 3, extendPacket19 0x1690⟩,
      ⟨1, 2, extendPacket19 0x2a⟩,
      ⟨2, 3, extendPacket19 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x2a, extendPacket19 0x5, extendPacket19 0x1980⟩,
      ⟨extendPacket19 0x62, extendPacket19 0x11, extendPacket19 0x606⟩,
      ⟨extendPacket19 0x48, extendPacket19 0x14, extendPacket19 0x5280⟩,
      ⟨extendPacket19 0x6a, extendPacket19 0x15, extendPacket19 0x1806⟩,
      ⟨extendPacket19 0x31, extendPacket19 0x18, extendPacket19 0x5500⟩], [
      ⟨0, 2, extendPacket19 0x57d7⟩,
      ⟨0, 3, extendPacket19 0x5298⟩,
      ⟨2, 3, extendPacket19 0x1744⟩,
      ⟨2, 4, extendPacket19 0x19d5⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x68, extendPacket19 0x24, extendPacket19 0x3480⟩,
      ⟨extendPacket19 0x4a, extendPacket19 0x25, extendPacket19 0x8a2⟩,
      ⟨extendPacket19 0xdc, extendPacket19 0x26, extendPacket19 0x2828⟩,
      ⟨extendPacket19 0x33, extendPacket19 0x29, extendPacket19 0x3003⟩,
      ⟨extendPacket19 0x87, extendPacket19 0x2b, extendPacket19 0x2409⟩], [
      ⟨0, 1, extendPacket19 0x20b8⟩,
      ⟨0, 2, extendPacket19 0x8ba⟩,
      ⟨0, 3, extendPacket19 0x140a⟩,
      ⟨1, 2, extendPacket19 0x2828⟩,
      ⟨1, 3, extendPacket19 0x49b⟩,
      ⟨2, 3, extendPacket19 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x19, extendPacket19 0x2c, extendPacket19 0xa41⟩,
      ⟨extendPacket19 0x3b, extendPacket19 0x2d, extendPacket19 0xc21⟩,
      ⟨extendPacket19 0x8f, extendPacket19 0x2f, extendPacket19 0x4b⟩,
      ⟨extendPacket19 0x2, extendPacket19 0x31, extendPacket19 0x606⟩,
      ⟨extendPacket19 0xe5, extendPacket19 0x3a, extendPacket19 0x2d⟩], [
      ⟨0, 1, extendPacket19 0x2a⟩,
      ⟨0, 2, extendPacket19 0xa0a⟩,
      ⟨0, 3, extendPacket19 0x29a⟩,
      ⟨0, 4, extendPacket19 0x34e⟩,
      ⟨0, 5, extendPacket19 0x1d4⟩,
      ⟨1, 2, extendPacket19 0x2a⟩,
      ⟨1, 4, extendPacket19 0x1fe⟩,
      ⟨1, 5, extendPacket19 0x1d4⟩,
      ⟨2, 3, extendPacket19 0x54f⟩,
      ⟨3, 4, extendPacket19 0x54f⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x28, extendPacket19 0x34, extendPacket19 0x2d00⟩,
      ⟨extendPacket19 0xa, extendPacket19 0x35, extendPacket19 0x924⟩,
      ⟨extendPacket19 0x51, extendPacket19 0x38, extendPacket19 0x1441⟩,
      ⟨extendPacket19 0xc7, extendPacket19 0x3b, extendPacket19 0x3048⟩,
      ⟨extendPacket19 0xed, extendPacket19 0x3e, extendPacket19 0x2d⟩], [
      ⟨0, 1, extendPacket19 0x26b9⟩,
      ⟨0, 2, extendPacket19 0x2b4c⟩,
      ⟨0, 3, extendPacket19 0x3498⟩,
      ⟨0, 4, extendPacket19 0x1d4⟩,
      ⟨0, 5, extendPacket19 0x1d4⟩,
      ⟨1, 2, extendPacket19 0x120b⟩,
      ⟨1, 3, extendPacket19 0x4b1⟩,
      ⟨1, 4, extendPacket19 0x1d4⟩,
      ⟨1, 5, extendPacket19 0x1d4⟩,
      ⟨2, 3, extendPacket19 0x54f⟩,
      ⟨3, 4, extendPacket19 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x8d, extendPacket19 0x1e, extendPacket19 0x2409⟩,
      ⟨extendPacket19 0x42, extendPacket19 0x21, extendPacket19 0x6060⟩,
      ⟨extendPacket19 0xd4, extendPacket19 0x22, extendPacket19 0x528⟩,
      ⟨extendPacket19 0x11, extendPacket19 0x28, extendPacket19 0x4141⟩], [
      ⟨0, 1, extendPacket19 0x4b1⟩,
      ⟨0, 2, extendPacket19 0x216c⟩,
      ⟨0, 3, extendPacket19 0x6600⟩,
      ⟨0, 4, extendPacket19 0x20b8⟩,
      ⟨0, 5, extendPacket19 0x216c⟩,
      ⟨1, 2, extendPacket19 0x216c⟩,
      ⟨1, 3, extendPacket19 0x49b⟩,
      ⟨1, 4, extendPacket19 0x2a⟩,
      ⟨1, 5, extendPacket19 0x2a⟩,
      ⟨2, 3, extendPacket19 0x601⟩,
      ⟨3, 4, extendPacket19 0x49b⟩,
      ⟨3, 5, extendPacket19 0x54f⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x59, extendPacket19 0x3c, extendPacket19 0xa41⟩,
      ⟨extendPacket19 0xcf, extendPacket19 0x3f, extendPacket19 0x4b⟩,
      ⟨extendPacket19 0x64, extendPacket19 0x42, extendPacket19 0x1818⟩,
      ⟨extendPacket19 0x46, extendPacket19 0x43, extendPacket19 0x1212⟩], [
      ⟨0, 1, extendPacket19 0x2409⟩,
      ⟨0, 2, extendPacket19 0x120b⟩,
      ⟨0, 3, extendPacket19 0x49b⟩,
      ⟨0, 4, extendPacket19 0x2a⟩,
      ⟨0, 5, extendPacket19 0x1fe⟩,
      ⟨0, 6, extendPacket19 0x1fe⟩,
      ⟨1, 2, extendPacket19 0x2b4c⟩,
      ⟨1, 3, extendPacket19 0x49b⟩,
      ⟨1, 4, extendPacket19 0x2a⟩,
      ⟨1, 5, extendPacket19 0x1fe⟩,
      ⟨1, 6, extendPacket19 0x2a⟩,
      ⟨2, 3, extendPacket19 0xa0a⟩,
      ⟨2, 4, extendPacket19 0xa0a⟩,
      ⟨2, 5, extendPacket19 0xa0a⟩,
      ⟨2, 6, extendPacket19 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x55, extendPacket19 0x5a, extendPacket19 0x2409⟩,
      ⟨extendPacket19 0xe9, extendPacket19 0x5c, extendPacket19 0x1414⟩,
      ⟨extendPacket19 0xcb, extendPacket19 0x5d, extendPacket19 0x3030⟩,
      ⟨extendPacket19 0x5d, extendPacket19 0x5e, extendPacket19 0x2d⟩], [
      ⟨0, 1, extendPacket19 0x4b1⟩,
      ⟨0, 2, extendPacket19 0x216c⟩,
      ⟨0, 3, extendPacket19 0x1690⟩,
      ⟨0, 6, extendPacket19 0x1d4⟩,
      ⟨1, 2, extendPacket19 0x216c⟩,
      ⟨1, 4, extendPacket19 0x1d4⟩,
      ⟨2, 3, extendPacket19 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0xe1, extendPacket19 0x58, extendPacket19 0x2211⟩,
      ⟨extendPacket19 0x81, extendPacket19 0x78, extendPacket19 0x2850⟩,
      ⟨extendPacket19 0x35, extendPacket19 0x7a, extendPacket19 0x909⟩,
      ⟨extendPacket19 0x17, extendPacket19 0x7b, extendPacket19 0x348⟩], [
      ⟨0, 1, extendPacket19 0x2409⟩,
      ⟨0, 2, extendPacket19 0x1221⟩,
      ⟨0, 3, extendPacket19 0x1420⟩,
      ⟨0, 5, extendPacket19 0x25dd⟩,
      ⟨1, 2, extendPacket19 0x2b66⟩,
      ⟨1, 3, extendPacket19 0x4b1⟩,
      ⟨1, 5, extendPacket19 0x1d4⟩,
      ⟨3, 5, extendPacket19 0x49b⟩,
      ⟨5, 6, extendPacket19 0x29a⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x22, extendPacket19 0x1, extendPacket19 0x6600⟩,
      ⟨extendPacket19 0xc5, extendPacket19 0xa, extendPacket19 0x4209⟩,
      ⟨extendPacket19 0xe7, extendPacket19 0xb, extendPacket19 0x2409⟩], [
      ⟨0, 1, extendPacket19 0x4408⟩,
      ⟨0, 2, extendPacket19 0x1221⟩,
      ⟨0, 3, extendPacket19 0x7691⟩,
      ⟨1, 2, extendPacket19 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x8, extendPacket19 0x4, extendPacket19 0x3480⟩,
      ⟨extendPacket19 0x53, extendPacket19 0x9, extendPacket19 0x3003⟩,
      ⟨extendPacket19 0x5b, extendPacket19 0xd, extendPacket19 0x483⟩], [
      ⟨0, 2, extendPacket19 0x2092⟩,
      ⟨0, 3, extendPacket19 0x3498⟩,
      ⟨2, 3, extendPacket19 0x1091⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0xd6, extendPacket19 0x13, extendPacket19 0x210c⟩,
      ⟨extendPacket19 0x13, extendPacket19 0x19, extendPacket19 0x2121⟩,
      ⟨extendPacket19 0x85, extendPacket19 0x1a, extendPacket19 0x2d⟩], [
      ⟨0, 1, extendPacket19 0x26b9⟩,
      ⟨0, 2, extendPacket19 0x364⟩,
      ⟨0, 3, extendPacket19 0x2409⟩,
      ⟨0, 4, extendPacket19 0x1d4⟩,
      ⟨1, 2, extendPacket19 0x364⟩,
      ⟨1, 3, extendPacket19 0x49b⟩,
      ⟨3, 4, extendPacket19 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0xde, extendPacket19 0x17, extendPacket19 0x606⟩,
      ⟨extendPacket19 0x39, extendPacket19 0x1c, extendPacket19 0x285⟩,
      ⟨extendPacket19 0x1b, extendPacket19 0x1d, extendPacket19 0x483⟩], [
      ⟨0, 1, extendPacket19 0x2693⟩,
      ⟨0, 2, extendPacket19 0x1d4⟩,
      ⟨0, 3, extendPacket19 0x49b⟩,
      ⟨0, 4, extendPacket19 0x1d4⟩,
      ⟨1, 2, extendPacket19 0x2146⟩,
      ⟨1, 4, extendPacket19 0x1d4⟩,
      ⟨2, 3, extendPacket19 0x34e⟩,
      ⟨3, 4, extendPacket19 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0xd0, extendPacket19 0x40, extendPacket19 0x6600⟩,
      ⟨extendPacket19 0x6c, extendPacket19 0x46, extendPacket19 0x618⟩,
      ⟨extendPacket19 0x4e, extendPacket19 0x47, extendPacket19 0x6018⟩], [
      ⟨0, 1, extendPacket19 0x4408⟩,
      ⟨0, 2, extendPacket19 0x6564⟩,
      ⟨0, 6, extendPacket19 0x1d4⟩,
      ⟨1, 2, extendPacket19 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x83, extendPacket19 0x49, extendPacket19 0x4803⟩,
      ⟨extendPacket19 0x8b, extendPacket19 0x4d, extendPacket19 0x3003⟩,
      ⟨extendPacket19 0x24, extendPacket19 0x52, extendPacket19 0x7800⟩], [
      ⟨0, 1, extendPacket19 0x6001⟩,
      ⟨0, 2, extendPacket19 0x2802⟩,
      ⟨0, 3, extendPacket19 0x7090⟩,
      ⟨0, 4, extendPacket19 0x6001⟩,
      ⟨1, 2, extendPacket19 0x1801⟩,
      ⟨2, 3, extendPacket19 0x1801⟩,
      ⟨2, 4, extendPacket19 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0xd2, extendPacket19 0x71, extendPacket19 0x66⟩,
      ⟨extendPacket19 0x44, extendPacket19 0x72, extendPacket19 0x78⟩,
      ⟨extendPacket19 0x66, extendPacket19 0x73, extendPacket19 0x1e⟩], [
      ⟨0, 1, extendPacket19 0x2a⟩,
      ⟨0, 5, extendPacket19 0x1d4⟩,
      ⟨0, 6, extendPacket19 0x1d4⟩,
      ⟨1, 4, extendPacket19 0x1d4⟩,
      ⟨1, 5, extendPacket19 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0xda, extendPacket19 0x75, extendPacket19 0x66⟩,
      ⟨extendPacket19 0x4c, extendPacket19 0x76, extendPacket19 0x78⟩,
      ⟨extendPacket19 0x6e, extendPacket19 0x77, extendPacket19 0x1e⟩], [
      ⟨0, 1, extendPacket19 0x2a⟩,
      ⟨0, 5, extendPacket19 0x1d4⟩,
      ⟨0, 6, extendPacket19 0x1d4⟩,
      ⟨1, 4, extendPacket19 0x1d4⟩,
      ⟨1, 5, extendPacket19 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x89, extendPacket19 0x7c, extendPacket19 0x1441⟩,
      ⟨extendPacket19 0x3d, extendPacket19 0x7e, extendPacket19 0x1089⟩,
      ⟨extendPacket19 0x1f, extendPacket19 0x7f, extendPacket19 0x4c8⟩], [
      ⟨0, 1, extendPacket19 0x2208⟩,
      ⟨0, 2, extendPacket19 0x13f5⟩,
      ⟨0, 3, extendPacket19 0x1420⟩,
      ⟨0, 5, extendPacket19 0x1d4⟩,
      ⟨1, 2, extendPacket19 0x3367⟩,
      ⟨1, 3, extendPacket19 0x4b1⟩,
      ⟨1, 5, extendPacket19 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0xcd, extendPacket19 0xe, extendPacket19 0x909⟩,
      ⟨extendPacket19 0xef, extendPacket19 0xf, extendPacket19 0x909⟩], [
      ⟨0, 1, extendPacket19 0x2208⟩,
      ⟨0, 2, extendPacket19 0x1b65⟩,
      ⟨0, 3, extendPacket19 0x1091⟩,
      ⟨1, 2, extendPacket19 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x15, extendPacket19 0x4a, extendPacket19 0x909⟩,
      ⟨extendPacket19 0x37, extendPacket19 0x4b, extendPacket19 0x909⟩], [
      ⟨0, 1, extendPacket19 0x2208⟩,
      ⟨0, 2, extendPacket19 0x1b65⟩,
      ⟨0, 3, extendPacket19 0x1091⟩,
      ⟨1, 2, extendPacket19 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x1d, extendPacket19 0x4e, extendPacket19 0x1089⟩,
      ⟨extendPacket19 0x3f, extendPacket19 0x4f, extendPacket19 0x1089⟩], [
      ⟨0, 1, extendPacket19 0x2208⟩,
      ⟨0, 2, extendPacket19 0x2b0⟩,
      ⟨0, 3, extendPacket19 0x1091⟩,
      ⟨1, 2, extendPacket19 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x2c, extendPacket19 0x56, extendPacket19 0x198⟩,
      ⟨extendPacket19 0xe, extendPacket19 0x57, extendPacket19 0x198⟩], [
      ⟨0, 1, extendPacket19 0x2208⟩,
      ⟨0, 2, extendPacket19 0x2b0⟩,
      ⟨0, 6, extendPacket19 0x1d4⟩,
      ⟨1, 2, extendPacket19 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x6, extendPacket19 0x53, extendPacket19 0xc12⟩,
      ⟨extendPacket19 0xc3, extendPacket19 0x59, extendPacket19 0xc12⟩], [
      ⟨0, 1, extendPacket19 0x2693⟩,
      ⟨0, 2, extendPacket19 0x1221⟩,
      ⟨0, 3, extendPacket19 0x140a⟩,
      ⟨1, 2, extendPacket19 0x2b66⟩,
      ⟨1, 6, extendPacket19 0x1d4⟩,
      ⟨2, 3, extendPacket19 0x944⟩,
      ⟨3, 6, extendPacket19 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0x4, extendPacket19 0x62, extendPacket19 0x1818⟩,
      ⟨extendPacket19 0x26, extendPacket19 0x63, extendPacket19 0x1818⟩], [
      ⟨0, 1, extendPacket19 0x2208⟩,
      ⟨0, 2, extendPacket19 0x1b65⟩,
      ⟨0, 6, extendPacket19 0x1d4⟩,
      ⟨1, 2, extendPacket19 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket19 0xc, extendPacket19 0x66, extendPacket19 0x198⟩,
      ⟨extendPacket19 0x2e, extendPacket19 0x67, extendPacket19 0x198⟩], [
      ⟨0, 1, extendPacket19 0x2208⟩,
      ⟨0, 2, extendPacket19 0x2b0⟩,
      ⟨0, 6, extendPacket19 0x1d4⟩,
      ⟨1, 2, extendPacket19 0x2222⟩]⟩,
    ⟨8, [
      ⟨extendPacket19 0xf4, extendPacket19 0x12, extendPacket19 0x528⟩,
      ⟨extendPacket19 0xfc, extendPacket19 0x16, extendPacket19 0x5028⟩,
      ⟨extendPacket19 0xf6, extendPacket19 0x23, extendPacket19 0x410a⟩,
      ⟨extendPacket19 0xfe, extendPacket19 0x27, extendPacket19 0x140a⟩,
      ⟨extendPacket19 0xa5, extendPacket19 0x2a, extendPacket19 0x4209⟩,
      ⟨extendPacket19 0xad, extendPacket19 0x2e, extendPacket19 0x2409⟩,
      ⟨extendPacket19 0x94, extendPacket19 0x32, extendPacket19 0x660⟩,
      ⟨extendPacket19 0xb6, extendPacket19 0x33, extendPacket19 0x6006⟩,
      ⟨extendPacket19 0x9c, extendPacket19 0x36, extendPacket19 0x1860⟩,
      ⟨extendPacket19 0xbe, extendPacket19 0x37, extendPacket19 0x1806⟩], [
      ⟨0, 2, extendPacket19 0x7d65⟩,
      ⟨0, 3, extendPacket19 0x7090⟩,
      ⟨0, 4, extendPacket19 0x2208⟩,
      ⟨0, 5, extendPacket19 0x4408⟩,
      ⟨1, 2, extendPacket19 0x2a⟩,
      ⟨2, 3, extendPacket19 0x601⟩,
      ⟨2, 4, extendPacket19 0x1145⟩,
      ⟨2, 5, extendPacket19 0x1145⟩]⟩,
    ⟨8, [
      ⟨extendPacket19 0xbc, extendPacket19 0x6, extendPacket19 0x7800⟩,
      ⟨extendPacket19 0x9e, extendPacket19 0x7, extendPacket19 0x1e00⟩,
      ⟨extendPacket19 0xa7, extendPacket19 0x1b, extendPacket19 0x2409⟩,
      ⟨extendPacket19 0xaf, extendPacket19 0x1f, extendPacket19 0x4209⟩], [
      ⟨0, 2, extendPacket19 0x2828⟩,
      ⟨0, 3, extendPacket19 0x7090⟩,
      ⟨0, 4, extendPacket19 0x6600⟩,
      ⟨1, 2, extendPacket19 0x2a⟩,
      ⟨2, 3, extendPacket19 0x601⟩]⟩]⟩

private theorem packet19_ok : packet19.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet19 = true)

private def block19 : Section.Block 4 2119 := ⟨ledger0, packet19, ⟨packet19_ok⟩⟩

private theorem paid19 : Section.Scores.paid block19 = true :=
  by kernel_check_true

private def extendPacket20 := widen 8 0 0

private def packet20 : Section.Packet :=
  ⟨0, masks 8 0 [0x33], 7, ![
    ⟨extendPacket20 0x11, extendPacket20 0x5541⟩,
    ⟨extendPacket20 0x34, extendPacket20 0x7828⟩,
    ⟨extendPacket20 0x88, extendPacket20 0x180⟩,
    ⟨extendPacket20 0xa2, extendPacket20 0x1822⟩,
    ⟨extendPacket20 0x30, extendPacket20 0x50⟩,
    ⟨extendPacket20 0x40, extendPacket20 0x104⟩,
    ⟨extendPacket20 0x80, extendPacket20 0x7e00⟩], [
    ⟨16, [
      ⟨extendPacket20 0xdd, extendPacket20 0x37, extendPacket20 0x2d00⟩,
      ⟨extendPacket20 0xd2, extendPacket20 0x38, extendPacket20 0x924⟩,
      ⟨extendPacket20 0xc3, extendPacket20 0x39, extendPacket20 0x4803⟩,
      ⟨extendPacket20 0xe6, extendPacket20 0x3a, extendPacket20 0x6006⟩,
      ⟨extendPacket20 0x5a, extendPacket20 0x3c, extendPacket20 0x8a2⟩,
      ⟨extendPacket20 0x4b, extendPacket20 0x3d, extendPacket20 0x483⟩], [
      ⟨0, 1, extendPacket20 0x6600⟩,
      ⟨0, 2, extendPacket20 0x185⟩,
      ⟨0, 3, extendPacket20 0x784⟩,
      ⟨1, 2, extendPacket20 0x2222⟩,
      ⟨1, 3, extendPacket20 0x2802⟩,
      ⟨1, 5, extendPacket20 0x185⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0xc0, extendPacket20 0x60, extendPacket20 0x3300⟩,
      ⟨extendPacket20 0x48, extendPacket20 0x64, extendPacket20 0x2a80⟩,
      ⟨extendPacket20 0xcf, extendPacket20 0x6f, extendPacket20 0x4141⟩,
      ⟨extendPacket20 0xd5, extendPacket20 0x73, extendPacket20 0x5028⟩,
      ⟨extendPacket20 0x69, extendPacket20 0x75, extendPacket20 0x891⟩,
      ⟨extendPacket20 0x4c, extendPacket20 0x76, extendPacket20 0x78⟩], [
      ⟨0, 1, extendPacket20 0x19ff⟩,
      ⟨0, 2, extendPacket20 0x5786⟩,
      ⟨0, 3, extendPacket20 0x43dd⟩,
      ⟨0, 4, extendPacket20 0x43dd⟩,
      ⟨1, 2, extendPacket20 0x3029⟩,
      ⟨1, 4, extendPacket20 0x1850⟩,
      ⟨2, 4, extendPacket20 0x185⟩,
      ⟨2, 6, extendPacket20 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x11, extendPacket20 0x1, extendPacket20 0x1441⟩,
      ⟨extendPacket20 0x25, extendPacket20 0x3, extendPacket20 0x909⟩,
      ⟨extendPacket20 0x87, extendPacket20 0xb, extendPacket20 0x4b⟩,
      ⟨extendPacket20 0x2a, extendPacket20 0xc, extendPacket20 0x1980⟩,
      ⟨extendPacket20 0x3b, extendPacket20 0xd, extendPacket20 0x483⟩], [
      ⟨0, 1, extendPacket20 0xbf4⟩,
      ⟨0, 2, extendPacket20 0x158f⟩,
      ⟨0, 3, extendPacket20 0x15f4⟩,
      ⟨1, 2, extendPacket20 0xa20⟩,
      ⟨1, 3, extendPacket20 0xa0a⟩,
      ⟨2, 3, extendPacket20 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x34, extendPacket20 0x2, extendPacket20 0x5028⟩,
      ⟨extendPacket20 0x1e, extendPacket20 0xe, extendPacket20 0x6180⟩,
      ⟨extendPacket20 0xf, extendPacket20 0xf, extendPacket20 0x20c1⟩,
      ⟨extendPacket20 0x21, extendPacket20 0x11, extendPacket20 0x1111⟩,
      ⟨extendPacket20 0x4, extendPacket20 0x12, extendPacket20 0x78⟩], [
      ⟨0, 1, extendPacket20 0x31d7⟩,
      ⟨0, 2, extendPacket20 0x43dd⟩,
      ⟨0, 3, extendPacket20 0x43dd⟩,
      ⟨0, 4, extendPacket20 0x13df⟩,
      ⟨1, 4, extendPacket20 0x7b⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x65, extendPacket20 0x23, extendPacket20 0x2828⟩,
      ⟨extendPacket20 0xd9, extendPacket20 0x25, extendPacket20 0x5005⟩,
      ⟨extendPacket20 0xed, extendPacket20 0x27, extendPacket20 0x2d⟩,
      ⟨extendPacket20 0xe2, extendPacket20 0x28, extendPacket20 0x1806⟩,
      ⟨extendPacket20 0xd6, extendPacket20 0x2a, extendPacket20 0x6006⟩], [
      ⟨0, 1, extendPacket20 0x6a21⟩,
      ⟨0, 2, extendPacket20 0x5002⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨1, 2, extendPacket20 0x2a⟩,
      ⟨1, 3, extendPacket20 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0xc7, extendPacket20 0x2b, extendPacket20 0x1441⟩,
      ⟨extendPacket20 0x6a, extendPacket20 0x2c, extendPacket20 0x10a4⟩,
      ⟨extendPacket20 0x5e, extendPacket20 0x2e, extendPacket20 0x408c⟩,
      ⟨extendPacket20 0x61, extendPacket20 0x31, extendPacket20 0x4411⟩,
      ⟨extendPacket20 0x44, extendPacket20 0x32, extendPacket20 0x78⟩], [
      ⟨0, 1, extendPacket20 0x4473⟩,
      ⟨0, 2, extendPacket20 0x5002⟩,
      ⟨0, 3, extendPacket20 0x1471⟩,
      ⟨0, 4, extendPacket20 0x4459⟩,
      ⟨1, 2, extendPacket20 0x1af⟩,
      ⟨1, 3, extendPacket20 0x5028⟩,
      ⟨1, 4, extendPacket20 0x7b⟩,
      ⟨1, 5, extendPacket20 0x185⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x4f, extendPacket20 0x2f, extendPacket20 0x1441⟩,
      ⟨extendPacket20 0x55, extendPacket20 0x33, extendPacket20 0x2828⟩,
      ⟨extendPacket20 0xe9, extendPacket20 0x35, extendPacket20 0x4411⟩,
      ⟨extendPacket20 0xcc, extendPacket20 0x36, extendPacket20 0x7878⟩], [
      ⟨0, 1, extendPacket20 0x6c5b⟩,
      ⟨0, 3, extendPacket20 0x1471⟩,
      ⟨0, 4, extendPacket20 0x145b⟩,
      ⟨1, 2, extendPacket20 0x2828⟩,
      ⟨1, 4, extendPacket20 0x51⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x8, extendPacket20 0x44, extendPacket20 0x2a80⟩,
      ⟨extendPacket20 0x3c, extendPacket20 0x46, extendPacket20 0x2a8⟩,
      ⟨extendPacket20 0x22, extendPacket20 0x48, extendPacket20 0x2222⟩,
      ⟨extendPacket20 0x16, extendPacket20 0x4a, extendPacket20 0xa0a⟩], [
      ⟨0, 1, extendPacket20 0x13a4⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨1, 2, extendPacket20 0x29ad⟩,
      ⟨1, 3, extendPacket20 0x782a⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x19, extendPacket20 0x45, extendPacket20 0x20c1⟩,
      ⟨extendPacket20 0x2d, extendPacket20 0x47, extendPacket20 0x1089⟩,
      ⟨extendPacket20 0x33, extendPacket20 0x49, extendPacket20 0x3003⟩,
      ⟨extendPacket20 0x7, extendPacket20 0x4b, extendPacket20 0x4b⟩], [
      ⟨0, 1, extendPacket20 0x1d4⟩,
      ⟨0, 2, extendPacket20 0x125a⟩,
      ⟨0, 3, extendPacket20 0x4258⟩,
      ⟨1, 2, extendPacket20 0x238d⟩,
      ⟨1, 3, extendPacket20 0x720a⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x8f, extendPacket20 0x4f, extendPacket20 0xa41⟩,
      ⟨extendPacket20 0x38, extendPacket20 0x54, extendPacket20 0x2a80⟩,
      ⟨extendPacket20 0x29, extendPacket20 0x55, extendPacket20 0x2211⟩,
      ⟨extendPacket20 0xc, extendPacket20 0x56, extendPacket20 0x2d0⟩], [
      ⟨0, 1, extendPacket20 0x3bf7⟩,
      ⟨0, 3, extendPacket20 0x1471⟩,
      ⟨0, 4, extendPacket20 0x145b⟩,
      ⟨1, 2, extendPacket20 0x185⟩,
      ⟨1, 3, extendPacket20 0x1801⟩,
      ⟨1, 4, extendPacket20 0x1850⟩,
      ⟨3, 6, extendPacket20 0x601⟩,
      ⟨4, 6, extendPacket20 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x8b, extendPacket20 0x5d, extendPacket20 0x2222⟩,
      ⟨extendPacket20 0xd1, extendPacket20 0x61, extendPacket20 0x2244⟩,
      ⟨extendPacket20 0xe5, extendPacket20 0x63, extendPacket20 0x2d⟩,
      ⟨extendPacket20 0x47, extendPacket20 0x6b, extendPacket20 0x4b⟩], [
      ⟨0, 1, extendPacket20 0x1d4⟩,
      ⟨0, 2, extendPacket20 0x140a⟩,
      ⟨0, 3, extendPacket20 0x4459⟩,
      ⟨0, 4, extendPacket20 0x140a⟩,
      ⟨0, 5, extendPacket20 0x140a⟩,
      ⟨1, 2, extendPacket20 0x3003⟩,
      ⟨1, 3, extendPacket20 0x602b⟩,
      ⟨1, 4, extendPacket20 0x3003⟩,
      ⟨1, 5, extendPacket20 0x3186⟩,
      ⟨2, 3, extendPacket20 0x2a⟩,
      ⟨2, 6, extendPacket20 0x601⟩,
      ⟨3, 4, extendPacket20 0x2a⟩,
      ⟨3, 5, extendPacket20 0x2a⟩,
      ⟨3, 6, extendPacket20 0x601⟩,
      ⟨4, 6, extendPacket20 0x601⟩,
      ⟨5, 6, extendPacket20 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x59, extendPacket20 0x65, extendPacket20 0x2244⟩,
      ⟨extendPacket20 0x6d, extendPacket20 0x67, extendPacket20 0x2d⟩,
      ⟨extendPacket20 0xe1, extendPacket20 0x71, extendPacket20 0x2211⟩,
      ⟨extendPacket20 0xc4, extendPacket20 0x72, extendPacket20 0x78⟩], [
      ⟨0, 1, extendPacket20 0x1af⟩,
      ⟨0, 2, extendPacket20 0x145b⟩,
      ⟨0, 4, extendPacket20 0x145b⟩,
      ⟨1, 2, extendPacket20 0x3029⟩,
      ⟨1, 4, extendPacket20 0x3078⟩,
      ⟨1, 5, extendPacket20 0x185⟩,
      ⟨2, 6, extendPacket20 0x601⟩,
      ⟨4, 6, extendPacket20 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x15, extendPacket20 0x13, extendPacket20 0x2828⟩,
      ⟨extendPacket20 0x1a, extendPacket20 0x1c, extendPacket20 0x8a2⟩,
      ⟨extendPacket20 0x2e, extendPacket20 0x1e, extendPacket20 0x208a⟩], [
      ⟨0, 1, extendPacket20 0x3b8c⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨1, 2, extendPacket20 0x29ad⟩,
      ⟨1, 3, extendPacket20 0x782a⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x8c, extendPacket20 0x16, extendPacket20 0x5050⟩,
      ⟨extendPacket20 0x83, extendPacket20 0x19, extendPacket20 0x4411⟩,
      ⟨extendPacket20 0x51, extendPacket20 0x21, extendPacket20 0x1441⟩], [
      ⟨0, 1, extendPacket20 0x5002⟩,
      ⟨0, 2, extendPacket20 0x5002⟩,
      ⟨0, 3, extendPacket20 0x4459⟩,
      ⟨0, 4, extendPacket20 0x145b⟩,
      ⟨0, 5, extendPacket20 0x145b⟩,
      ⟨1, 4, extendPacket20 0x51⟩,
      ⟨2, 4, extendPacket20 0x51⟩,
      ⟨3, 4, extendPacket20 0x51⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x6e, extendPacket20 0x3e, extendPacket20 0x6018⟩,
      ⟨extendPacket20 0x80, extendPacket20 0x40, extendPacket20 0x6600⟩,
      ⟨extendPacket20 0x84, extendPacket20 0x52, extendPacket20 0x618⟩], [
      ⟨0, 1, extendPacket20 0x4e02⟩,
      ⟨0, 2, extendPacket20 0x4258⟩,
      ⟨0, 3, extendPacket20 0x4258⟩,
      ⟨0, 4, extendPacket20 0x5002⟩,
      ⟨0, 5, extendPacket20 0x4258⟩,
      ⟨0, 6, extendPacket20 0x4852⟩,
      ⟨1, 2, extendPacket20 0x2208⟩,
      ⟨1, 3, extendPacket20 0x2208⟩,
      ⟨1, 4, extendPacket20 0x3003⟩,
      ⟨1, 5, extendPacket20 0x2208⟩,
      ⟨1, 6, extendPacket20 0x2208⟩,
      ⟨2, 4, extendPacket20 0x51⟩,
      ⟨3, 4, extendPacket20 0x51⟩,
      ⟨4, 5, extendPacket20 0x51⟩,
      ⟨4, 6, extendPacket20 0x650⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x1d, extendPacket20 0x57, extendPacket20 0x5028⟩,
      ⟨extendPacket20 0x12, extendPacket20 0x58, extendPacket20 0x4422⟩,
      ⟨extendPacket20 0x26, extendPacket20 0x5a, extendPacket20 0x140a⟩], [
      ⟨0, 1, extendPacket20 0x4408⟩,
      ⟨0, 2, extendPacket20 0x5002⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨1, 2, extendPacket20 0x2a⟩,
      ⟨1, 3, extendPacket20 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0xb, extendPacket20 0x1d, extendPacket20 0x483⟩,
      ⟨extendPacket20 0x3f, extendPacket20 0x1f, extendPacket20 0x483⟩], [
      ⟨0, 1, extendPacket20 0x15a5⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨1, 2, extendPacket20 0x185⟩,
      ⟨1, 3, extendPacket20 0x5002⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x3, extendPacket20 0x59, extendPacket20 0x303⟩,
      ⟨extendPacket20 0x37, extendPacket20 0x5b, extendPacket20 0x303⟩], [
      ⟨0, 1, extendPacket20 0x15a5⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨1, 3, extendPacket20 0x5002⟩,
      ⟨1, 6, extendPacket20 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x62, extendPacket20 0x68, extendPacket20 0x606⟩,
      ⟨extendPacket20 0x56, extendPacket20 0x6a, extendPacket20 0x606⟩], [
      ⟨0, 1, extendPacket20 0x13a4⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨1, 3, extendPacket20 0x5002⟩,
      ⟨1, 5, extendPacket20 0x185⟩,
      ⟨1, 6, extendPacket20 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0xea, extendPacket20 0x6c, extendPacket20 0x606⟩,
      ⟨extendPacket20 0xde, extendPacket20 0x6e, extendPacket20 0x606⟩], [
      ⟨0, 1, extendPacket20 0x13a4⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨1, 3, extendPacket20 0x5002⟩,
      ⟨1, 5, extendPacket20 0x185⟩,
      ⟨1, 6, extendPacket20 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0x52, extendPacket20 0x78, extendPacket20 0x606⟩,
      ⟨extendPacket20 0x66, extendPacket20 0x7a, extendPacket20 0x606⟩], [
      ⟨0, 1, extendPacket20 0x13a4⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨1, 3, extendPacket20 0x5002⟩,
      ⟨1, 5, extendPacket20 0x185⟩,
      ⟨1, 6, extendPacket20 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket20 0xda, extendPacket20 0x7c, extendPacket20 0x606⟩,
      ⟨extendPacket20 0xee, extendPacket20 0x7e, extendPacket20 0x606⟩], [
      ⟨0, 1, extendPacket20 0x13a4⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨1, 3, extendPacket20 0x5002⟩,
      ⟨1, 5, extendPacket20 0x185⟩,
      ⟨1, 6, extendPacket20 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket20 0x9d, extendPacket20 0x17, extendPacket20 0xc21⟩,
      ⟨extendPacket20 0xb7, extendPacket20 0x1b, extendPacket20 0x3003⟩,
      ⟨extendPacket20 0x74, extendPacket20 0x22, extendPacket20 0x2828⟩,
      ⟨extendPacket20 0xfc, extendPacket20 0x26, extendPacket20 0x5028⟩,
      ⟨extendPacket20 0xf3, extendPacket20 0x29, extendPacket20 0x4422⟩], [
      ⟨0, 1, extendPacket20 0x6c20⟩,
      ⟨0, 2, extendPacket20 0x5603⟩,
      ⟨0, 3, extendPacket20 0x5629⟩,
      ⟨0, 4, extendPacket20 0x140a⟩,
      ⟨0, 5, extendPacket20 0x140a⟩,
      ⟨1, 2, extendPacket20 0xa0a⟩,
      ⟨1, 3, extendPacket20 0x2222⟩,
      ⟨1, 4, extendPacket20 0x2802⟩,
      ⟨1, 5, extendPacket20 0x2802⟩,
      ⟨3, 4, extendPacket20 0x2a⟩,
      ⟨3, 5, extendPacket20 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket20 0x5d, extendPacket20 0x77, extendPacket20 0x5028⟩,
      ⟨extendPacket20 0xcb, extendPacket20 0x7d, extendPacket20 0x3030⟩,
      ⟨extendPacket20 0xad, extendPacket20 0x7, extendPacket20 0x2409⟩,
      ⟨extendPacket20 0xa9, extendPacket20 0x15, extendPacket20 0x4411⟩], [
      ⟨0, 1, extendPacket20 0x4803⟩,
      ⟨0, 3, extendPacket20 0x4258⟩,
      ⟨0, 4, extendPacket20 0x601⟩,
      ⟨0, 5, extendPacket20 0x4258⟩,
      ⟨0, 6, extendPacket20 0x4852⟩,
      ⟨1, 3, extendPacket20 0x7220⟩,
      ⟨1, 4, extendPacket20 0x2208⟩,
      ⟨1, 5, extendPacket20 0x2208⟩,
      ⟨1, 6, extendPacket20 0x2409⟩,
      ⟨3, 4, extendPacket20 0x51⟩,
      ⟨4, 5, extendPacket20 0x51⟩,
      ⟨4, 6, extendPacket20 0x51⟩]⟩,
    ⟨8, [
      ⟨extendPacket20 0xf7, extendPacket20 0x3b, extendPacket20 0x140a⟩,
      ⟨extendPacket20 0xa5, extendPacket20 0x43, extendPacket20 0x4209⟩,
      ⟨extendPacket20 0xaa, extendPacket20 0x4c, extendPacket20 0x6600⟩,
      ⟨extendPacket20 0xbb, extendPacket20 0x4d, extendPacket20 0x3003⟩], [
      ⟨0, 1, extendPacket20 0x6a21⟩,
      ⟨0, 2, extendPacket20 0x4209⟩,
      ⟨0, 3, extendPacket20 0x5629⟩,
      ⟨0, 4, extendPacket20 0x140a⟩,
      ⟨0, 5, extendPacket20 0x140a⟩,
      ⟨0, 6, extendPacket20 0x1e00⟩,
      ⟨1, 2, extendPacket20 0x1221⟩,
      ⟨1, 3, extendPacket20 0x120b⟩,
      ⟨1, 4, extendPacket20 0x2a⟩,
      ⟨1, 5, extendPacket20 0x2a⟩,
      ⟨1, 6, extendPacket20 0x62b⟩,
      ⟨2, 3, extendPacket20 0x2a⟩,
      ⟨2, 6, extendPacket20 0x601⟩,
      ⟨3, 4, extendPacket20 0x2a⟩,
      ⟨3, 5, extendPacket20 0x2a⟩,
      ⟨3, 6, extendPacket20 0x62b⟩]⟩,
    ⟨8, [
      ⟨extendPacket20 0x99, extendPacket20 0x5, extendPacket20 0x1441⟩,
      ⟨extendPacket20 0x92, extendPacket20 0x18, extendPacket20 0x1860⟩,
      ⟨extendPacket20 0x91, extendPacket20 0x41, extendPacket20 0xa41⟩,
      ⟨extendPacket20 0x9a, extendPacket20 0x5c, extendPacket20 0x660⟩], [
      ⟨0, 1, extendPacket20 0x1e00⟩,
      ⟨0, 2, extendPacket20 0x601⟩,
      ⟨0, 6, extendPacket20 0x601⟩,
      ⟨1, 2, extendPacket20 0x1221⟩,
      ⟨1, 3, extendPacket20 0x1801⟩,
      ⟨1, 4, extendPacket20 0x1801⟩,
      ⟨1, 6, extendPacket20 0xc21⟩,
      ⟨2, 6, extendPacket20 0x601⟩,
      ⟨3, 6, extendPacket20 0x601⟩,
      ⟨4, 6, extendPacket20 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket20 0xa6, extendPacket20 0x1a, extendPacket20 0x6018⟩,
      ⟨extendPacket20 0x9e, extendPacket20 0x4e, extendPacket20 0x1e00⟩,
      ⟨extendPacket20 0xb0, extendPacket20 0x50, extendPacket20 0x7800⟩,
      ⟨extendPacket20 0xae, extendPacket20 0x5e, extendPacket20 0x618⟩], [
      ⟨0, 1, extendPacket20 0x4e02⟩,
      ⟨0, 2, extendPacket20 0x125a⟩,
      ⟨0, 6, extendPacket20 0x4852⟩,
      ⟨1, 2, extendPacket20 0xa0a⟩,
      ⟨1, 3, extendPacket20 0x7800⟩,
      ⟨1, 4, extendPacket20 0x1801⟩,
      ⟨1, 6, extendPacket20 0x2409⟩,
      ⟨2, 4, extendPacket20 0x51⟩,
      ⟨4, 6, extendPacket20 0x650⟩]⟩,
    ⟨8, [
      ⟨extendPacket20 0x7b, extendPacket20 0x2d, extendPacket20 0x8a2⟩,
      ⟨extendPacket20 0x7f, extendPacket20 0x3f, extendPacket20 0x208a⟩,
      ⟨extendPacket20 0x7c, extendPacket20 0x66, extendPacket20 0x2a8⟩,
      ⟨extendPacket20 0x78, extendPacket20 0x74, extendPacket20 0x2a80⟩], [
      ⟨0, 1, extendPacket20 0x3c08⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨0, 4, extendPacket20 0x140a⟩,
      ⟨1, 3, extendPacket20 0x782a⟩,
      ⟨1, 4, extendPacket20 0x182b⟩,
      ⟨1, 6, extendPacket20 0x2e29⟩,
      ⟨3, 4, extendPacket20 0x2a⟩,
      ⟨4, 6, extendPacket20 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket20 0xf4, extendPacket20 0x62, extendPacket20 0x528⟩,
      ⟨extendPacket20 0xfb, extendPacket20 0x6d, extendPacket20 0x1122⟩,
      ⟨extendPacket20 0xf0, extendPacket20 0x70, extendPacket20 0x5500⟩,
      ⟨extendPacket20 0xff, extendPacket20 0x7f, extendPacket20 0x410a⟩], [
      ⟨0, 1, extendPacket20 0x4408⟩,
      ⟨0, 2, extendPacket20 0x5002⟩,
      ⟨0, 3, extendPacket20 0x5028⟩,
      ⟨0, 4, extendPacket20 0x140a⟩,
      ⟨1, 2, extendPacket20 0x2a⟩,
      ⟨1, 3, extendPacket20 0x2a⟩,
      ⟨1, 4, extendPacket20 0x2a⟩,
      ⟨3, 4, extendPacket20 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket20 0x43, extendPacket20 0x79, extendPacket20 0x3003⟩,
      ⟨extendPacket20 0xbc, extendPacket20 0x6, extendPacket20 0x7800⟩,
      ⟨extendPacket20 0xb3, extendPacket20 0x9, extendPacket20 0x4803⟩], [
      ⟨0, 1, extendPacket20 0x6600⟩,
      ⟨0, 2, extendPacket20 0x5002⟩,
      ⟨0, 4, extendPacket20 0x120b⟩,
      ⟨0, 5, extendPacket20 0x120b⟩,
      ⟨0, 6, extendPacket20 0x1801⟩,
      ⟨1, 2, extendPacket20 0x2802⟩,
      ⟨1, 3, extendPacket20 0x7800⟩,
      ⟨1, 4, extendPacket20 0x2222⟩,
      ⟨1, 5, extendPacket20 0x2222⟩,
      ⟨1, 6, extendPacket20 0x2423⟩,
      ⟨3, 4, extendPacket20 0x2a⟩,
      ⟨3, 5, extendPacket20 0x2a⟩,
      ⟨3, 6, extendPacket20 0x2a⟩]⟩]⟩

private theorem packet20_ok : packet20.valid 4 2119 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2119 ledger0.rates packet20 = true)

private def block20 : Section.Block 4 2119 := ⟨ledger0, packet20, ⟨packet20_ok⟩⟩

private theorem paid20 : Section.Scores.paid block20 = true :=
  by kernel_check_true

private def packets : List (Section.Scores.Priced 4 2119) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩, ⟨block5, ⟨paid5⟩⟩, ⟨block6, ⟨paid6⟩⟩, ⟨block7, ⟨paid7⟩⟩, ⟨block8, ⟨paid8⟩⟩, ⟨block9, ⟨paid9⟩⟩, ⟨block10, ⟨paid10⟩⟩, ⟨block11, ⟨paid11⟩⟩, ⟨block12, ⟨paid12⟩⟩, ⟨block13, ⟨paid13⟩⟩, ⟨block14, ⟨paid14⟩⟩, ⟨block15, ⟨paid15⟩⟩, ⟨block16, ⟨paid16⟩⟩, ⟨block17, ⟨paid17⟩⟩, ⟨block18, ⟨paid18⟩⟩, ⟨block19, ⟨paid19⟩⟩, ⟨block20, ⟨paid20⟩⟩]

private def guard := Section.Scores.guard packets

private theorem guard_ok : Pivot.Spaces.Safe 4 2119 guard :=
  Section.Scores.safe patterns4 packets

end Remainder

private def fixed0 := Pivot.Spaces.alternate (GraphCutSpan.Fixed.gate FixedSpaces.Row4_2119_113_50_67_20_101_38_87_24_105_42_91_12_125_62_79.target) (GraphCutSpan.Fixed.gate FixedSpaces.Row4_2119_241_178_67_20_229_166_87_24_233_170_91_12_253_190_79.target)

private theorem fixed0_ok : Pivot.Spaces.Safe 4 2119 fixed0 :=
  Pivot.Spaces.Safe.alternate FixedSpaces.Row4_2119_113_50_67_20_101_38_87_24_105_42_91_12_125_62_79.safe FixedSpaces.Row4_2119_241_178_67_20_229_166_87_24_233_170_91_12_253_190_79.safe

private def fixed1 := Pivot.Spaces.alternate (GraphCutSpan.Fixed.gate FixedSpaces.Row4_2119_113_194_179_20_101_214_167_24_105_218_171_12_125_206_191.target) (GraphCutSpan.Fixed.gate FixedSpaces.Row4_2119_17_130_147_68_85_198_215_56_41_186_171_124_109_254_239.target)

private theorem fixed1_ok : Pivot.Spaces.Safe 4 2119 fixed1 :=
  Pivot.Spaces.Safe.alternate FixedSpaces.Row4_2119_113_194_179_20_101_214_167_24_105_218_171_12_125_206_191.safe FixedSpaces.Row4_2119_17_130_147_68_85_198_215_56_41_186_171_124_109_254_239.safe

private def fixed2 := Pivot.Spaces.alternate (GraphCutSpan.Fixed.gate FixedSpaces.Row4_2119_50_84_102.target) (GraphCutSpan.Fixed.gate FixedSpaces.Row4_2119_65.target)

private theorem fixed2_ok : Pivot.Spaces.Safe 4 2119 fixed2 :=
  Pivot.Spaces.Safe.alternate FixedSpaces.Row4_2119_50_84_102.safe FixedSpaces.Row4_2119_65.safe

private def fixed3 := Pivot.Spaces.alternate fixed0 fixed1

private theorem fixed3_ok : Pivot.Spaces.Safe 4 2119 fixed3 :=
  Pivot.Spaces.Safe.alternate fixed0_ok fixed1_ok

private def fixed4 := Pivot.Spaces.alternate fixed3 fixed2

private theorem fixed4_ok : Pivot.Spaces.Safe 4 2119 fixed4 :=
  Pivot.Spaces.Safe.alternate fixed3_ok fixed2_ok

private def guard := Pivot.Spaces.alternate Remainder.guard fixed4

private theorem guard_ok : Pivot.Spaces.Safe 4 2119 guard :=
  Pivot.Spaces.Safe.alternate Remainder.guard_ok fixed4_ok

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 1, 0, 3, 0, 1, 0], [(6, 5), (4, 5), (2, 1)]⟩,
  ⟨[1, 0, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 1), (5, 7), (5, 1), (7, 5), (4, 6), (6, 4), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (3, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 1, 3, 1], [(7, 4), (7, 3), (7, 1), (6, 7), (6, 5), (6, 4), (6, 1), (7, 6), (5, 7), (5, 1), (7, 5), (4, 7), (4, 6), (4, 1), (6, 4), (3, 2), (3, 0), (2, 3), (2, 0), (1, 3), (3, 1), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[3, 0, 1, 0, 2, 3, 1, 2, 3, 1], [(7, 5), (7, 4), (7, 3), (7, 1), (6, 7), (6, 5), (6, 4), (6, 1), (7, 6), (5, 7), (5, 1), (7, 5), (4, 6), (6, 4), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (1, 3), (3, 1), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 2, 3, 0, 1, 0, 3, 1], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 1), (6, 5), (5, 7), (5, 1), (7, 5), (4, 7), (4, 6), (4, 1), (6, 4), (3, 2), (3, 0), (2, 3), (2, 0), (3, 2), (1, 3), (3, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 1, 3], [(7, 5), (7, 3), (7, 1), (6, 7), (6, 1), (5, 7), (5, 1), (7, 5), (4, 7), (4, 6), (4, 1), (3, 1), (2, 3), (2, 0), (1, 3), (3, 1), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2], [(7, 6), (7, 2), (7, 0), (5, 6), (4, 6), (3, 2), (3, 0), (1, 2), (1, 0)]⟩,
  ⟨[0, 1, 3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0, 1], [(7, 4), (7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 6), (5, 4), (6, 5), (4, 5), (5, 4), (3, 1), (2, 3), (2, 1), (2, 0), (3, 2), (1, 2), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3], [(7, 6), (7, 2), (7, 0), (6, 7), (6, 5), (6, 4), (6, 3), (6, 2), (6, 0), (5, 7), (5, 6), (5, 3), (5, 2), (5, 0), (6, 5), (4, 7), (4, 6), (4, 5), (4, 3), (4, 2), (4, 0), (5, 4), (3, 2), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3)]⟩,
  ⟨[3, 1, 0, 2, 1, 3, 0, 1, 3, 1, 0], [(7, 4), (7, 3), (7, 1), (6, 7), (6, 5), (6, 4), (6, 1), (7, 6), (5, 7), (5, 1), (7, 5), (4, 7), (4, 6), (4, 5), (4, 1), (5, 4), (3, 0), (2, 3), (2, 1), (1, 3), (3, 1), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[1, 2, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 3, 1], [(7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 6), (4, 6), (2, 3), (2, 0), (3, 2), (1, 2), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 7), (6, 4), (6, 3), (6, 1), (6, 0), (5, 7), (5, 6), (5, 4), (5, 3), (5, 1), (5, 0), (4, 7), (4, 6), (4, 3), (4, 1), (4, 0), (3, 1), (3, 0), (2, 0), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[1, 0, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0, 3], [(7, 5), (7, 4), (7, 3), (7, 1), (6, 7), (6, 5), (6, 4), (6, 1), (7, 6), (5, 7), (5, 1), (7, 5), (4, 6), (4, 5), (5, 4), (3, 0), (2, 3), (1, 3), (3, 1), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[1, 0, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 7), (6, 4), (6, 3), (6, 1), (6, 0), (4, 7), (4, 6), (4, 5), (4, 3), (4, 1), (4, 0), (5, 4), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[0, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1, 0], [(7, 6), (7, 2), (7, 0), (5, 6), (6, 5), (4, 6), (3, 2), (3, 0), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[3, 0, 1, 0, 2, 3, 1, 2, 3], [(7, 5), (7, 3), (7, 1), (6, 7), (6, 5), (6, 1), (5, 7), (5, 1), (7, 5), (4, 6), (3, 1), (2, 3), (2, 1), (2, 0), (1, 3), (3, 1), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[0, 1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 0], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 5), (5, 6), (4, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0)]⟩,
  ⟨[1, 2, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 3], [(7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 4), (4, 6), (6, 4), (3, 1), (2, 3), (2, 0), (3, 2), (1, 2), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[3, 0, 1, 3, 0, 1, 2, 3, 1, 2, 3, 0, 1, 2, 3], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 4), (6, 3), (6, 2), (6, 1), (6, 0), (5, 7), (5, 6), (5, 3), (5, 2), (5, 1), (5, 0), (6, 5), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3)]⟩,
  ⟨[0, 1, 3, 1, 0, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0], [(7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 6), (4, 5), (2, 3), (2, 1), (2, 0), (3, 2), (1, 2), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[1, 3, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 3, 1], [(7, 6), (7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 4), (4, 7), (4, 6), (4, 5), (4, 2), (4, 0), (5, 4), (3, 2), (3, 0), (2, 3), (2, 0), (3, 2), (1, 2), (1, 0), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0, 3, 1], [(7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 6), (6, 5), (4, 6), (3, 2), (3, 1), (2, 3), (2, 0), (3, 2), (1, 3), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 2, 3, 0, 1, 0, 3], [(7, 5), (7, 3), (7, 1), (6, 5), (5, 7), (5, 1), (7, 5), (4, 7), (4, 6), (4, 1), (3, 2), (3, 0), (2, 3), (2, 1), (3, 2), (1, 3), (3, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(6, 7), (6, 3), (5, 4), (4, 5), (5, 4), (1, 2), (0, 3)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 2), (7, 0), (6, 7), (6, 3), (6, 2), (6, 0), (5, 4), (4, 7), (4, 6), (4, 5), (4, 3), (4, 2), (4, 0), (5, 4), (3, 2), (3, 0), (1, 0), (0, 3)]⟩,
  ⟨[3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], [(7, 6), (7, 5), (7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 7), (5, 6), (5, 2), (5, 1), (5, 0), (6, 5), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 3, 1, 0, 3, 1, 0, 2, 3, 1, 0, 2, 3, 1, 0, 3, 0], [(7, 6), (7, 5), (7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 7), (5, 6), (5, 2), (5, 1), (5, 0), (4, 5), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[1, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3], [(7, 6), (7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 4), (4, 7), (4, 6), (4, 2), (4, 0), (6, 4), (3, 1), (2, 3), (2, 0), (3, 2), (1, 3), (1, 2), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[1, 0, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 7), (6, 5), (6, 4), (6, 3), (6, 1), (6, 0), (5, 7), (5, 6), (5, 4), (5, 3), (5, 1), (5, 0), (6, 5), (4, 7), (4, 6), (4, 5), (4, 3), (4, 1), (4, 0), (5, 4), (3, 1), (3, 0), (2, 0), (0, 3)]⟩,
  ⟨[1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0], [(7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 4), (4, 6), (4, 5), (5, 4), (2, 3), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[3, 1, 2, 3, 1, 0, 3, 1, 0, 2, 3, 0, 1, 3, 0, 1, 3], [(7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 6), (5, 4), (6, 5), (3, 1), (2, 3), (2, 1), (2, 0), (3, 2), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], [(7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 6), (5, 4), (4, 5), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0, 3], [(7, 5), (7, 4), (7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 6), (6, 5), (4, 6), (6, 4), (3, 1), (2, 3), (2, 0), (3, 2), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 7), (6, 4), (6, 3), (6, 1), (6, 0), (4, 7), (4, 6), (4, 3), (4, 1), (4, 0), (6, 4), (3, 1), (3, 0), (2, 1), (2, 0), (0, 3)]⟩,
  ⟨[1, 0, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3, 1, 0], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 7), (6, 4), (6, 3), (6, 1), (6, 0), (5, 7), (5, 6), (5, 4), (5, 3), (5, 1), (5, 0), (6, 5), (4, 7), (4, 6), (4, 3), (4, 1), (4, 0), (3, 1), (3, 0), (2, 0), (1, 2), (0, 3)]⟩,
  ⟨[0, 1, 3, 0, 1, 0, 2, 1, 3, 1, 2], [(6, 7), (6, 5), (6, 3), (5, 4), (4, 5), (2, 1), (1, 2), (0, 3)]⟩,
  ⟨[3, 0, 1, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 3, 1], [(7, 6), (7, 5), (7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 7), (5, 6), (5, 4), (5, 2), (5, 1), (5, 0), (4, 5), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 2), (1, 0), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[1, 3, 1, 0, 3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 7), (6, 5), (6, 4), (6, 3), (6, 1), (6, 0), (5, 7), (5, 6), (5, 4), (5, 3), (5, 1), (5, 0), (6, 5), (4, 7), (4, 6), (4, 3), (4, 1), (4, 0), (6, 4), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (0, 3)]⟩,
  ⟨[1, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 1], [(7, 6), (7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 7), (5, 6), (5, 2), (5, 0), (4, 7), (4, 6), (4, 2), (4, 0), (3, 2), (3, 0), (2, 3), (2, 0), (3, 2), (1, 3), (1, 2), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[1, 3, 0, 1, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 7), (5, 6), (5, 4), (5, 2), (5, 1), (5, 0), (6, 5), (4, 5), (5, 4), (3, 1), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[3, 0, 1, 3, 0, 1, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 3), (6, 2), (6, 1), (6, 0), (5, 7), (5, 6), (5, 4), (5, 3), (5, 2), (5, 1), (5, 0), (4, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 0), (0, 3)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 3, 0, 1, 3, 0], [(7, 6), (7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 7), (5, 6), (5, 2), (5, 0), (6, 5), (4, 7), (4, 6), (4, 2), (4, 0), (3, 2), (3, 1), (2, 3), (2, 0), (3, 2), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 1, 0, 3, 0], [(7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 6), (6, 5), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 0, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1], [(7, 5), (7, 3), (7, 1), (5, 7), (5, 1), (7, 5), (4, 6), (3, 2), (3, 1), (3, 0), (2, 3), (3, 2), (1, 3), (3, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 1, 3, 1, 0], [(5, 4), (4, 5), (5, 4), (1, 2)]⟩,
  ⟨[2, 1, 3, 1, 2], [(6, 7), (6, 3), (0, 3)]⟩,
  ⟨[3, 1, 3, 0, 1, 2, 3, 0, 1, 2, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (7, 1), (5, 7), (5, 6), (5, 4), (5, 2), (5, 1), (6, 5), (4, 7), (4, 2), (4, 1), (7, 4), (3, 1), (3, 0), (2, 3), (2, 1), (3, 2), (1, 3), (1, 2), (1, 0), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 0, 3, 0], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 4), (4, 6), (4, 5), (5, 4), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (2, 1)]⟩,
  ⟨[1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0, 1], [(7, 5), (7, 4), (7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 6), (6, 5), (4, 6), (4, 5), (5, 4), (3, 2), (3, 1), (2, 3), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0], [(7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (4, 6), (4, 5), (5, 4), (3, 2), (3, 1), (2, 3), (2, 0), (1, 3), (1, 0), (3, 1), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[0, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 0, 3], [(7, 5), (7, 4), (7, 3), (7, 2), (7, 1), (6, 7), (6, 5), (6, 4), (6, 2), (6, 1), (7, 6), (5, 7), (5, 6), (5, 4), (5, 2), (5, 1), (6, 5), (4, 7), (4, 2), (4, 1), (7, 4), (3, 0), (2, 3), (2, 1), (3, 2), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 1, 0, 3, 1, 0], [(6, 4), (4, 5), (5, 4), (1, 2), (2, 1)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 3, 0], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2)]⟩,
  ⟨[1, 3, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 7), (5, 6), (5, 2), (5, 0), (6, 5), (4, 7), (4, 6), (4, 5), (4, 2), (4, 0), (5, 4), (3, 2), (3, 1), (2, 3), (2, 0), (3, 2), (1, 2), (1, 0), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0, 3], [(7, 5), (7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 0), (3, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 1, 0, 2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 0, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (7, 0), (6, 7), (6, 2), (6, 0), (7, 6), (5, 7), (5, 6), (5, 2), (5, 0), (6, 5), (4, 7), (4, 6), (4, 2), (4, 0), (6, 4), (3, 1), (2, 3), (2, 0), (3, 2), (1, 3), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 1, 3, 1, 0, 3, 1, 0, 2, 1, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (7, 1), (6, 4), (5, 7), (5, 6), (5, 2), (5, 1), (6, 5), (4, 7), (4, 2), (4, 1), (7, 4), (3, 2), (3, 0), (2, 3), (2, 1), (3, 2), (1, 2), (1, 0), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 3, 0], [(7, 6), (7, 2), (7, 0), (6, 5), (6, 4), (5, 6), (6, 5), (4, 6), (6, 4), (3, 2), (3, 0), (2, 1), (2, 0), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 1], [(7, 6), (7, 4), (7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (5, 7), (5, 6), (5, 4), (5, 1), (5, 0), (4, 7), (4, 6), (4, 1), (4, 0), (3, 2), (2, 3), (1, 3), (1, 0), (3, 1), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[3, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 3, 1], [(7, 6), (7, 4), (7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (4, 7), (4, 6), (4, 5), (4, 1), (4, 0), (5, 4), (3, 2), (3, 1), (2, 3), (2, 1), (1, 3), (1, 0), (3, 1), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 3, 1], [(7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (5, 6), (5, 4), (4, 6), (3, 2), (2, 3), (2, 1), (2, 0), (1, 3), (1, 0), (3, 1), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 2), (7, 0), (5, 4), (4, 6), (4, 5), (5, 4), (3, 2), (3, 0), (1, 0)]⟩,
  ⟨[0, 3, 0, 1, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 3), (6, 2), (6, 1), (6, 0), (5, 7), (5, 6), (5, 3), (5, 2), (5, 1), (5, 0), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1), (0, 3)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0, 3, 1], [(7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (5, 6), (5, 4), (6, 5), (4, 6), (2, 3), (2, 0), (3, 2), (1, 3), (1, 0), (3, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (5, 7), (5, 6), (5, 4), (5, 1), (5, 0), (6, 5), (4, 7), (4, 6), (4, 5), (4, 1), (4, 0), (5, 4), (3, 1), (3, 0), (2, 3), (2, 1), (1, 3), (1, 0), (3, 1), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[1, 2, 1, 3, 1, 2], [(6, 7), (6, 4), (6, 3), (5, 4), (2, 1), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 0, 1], [(7, 5), (7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (5, 6), (5, 4), (6, 5), (4, 6), (4, 5), (5, 4), (2, 3), (2, 0), (1, 3), (1, 0), (3, 1), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[0, 1, 3, 1, 0, 3, 1, 0, 2, 1, 3, 1], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (7, 1), (6, 4), (5, 6), (5, 4), (6, 5), (4, 7), (4, 2), (4, 1), (7, 4), (3, 2), (3, 1), (2, 3), (2, 1), (3, 2), (1, 2), (1, 0), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 3, 0, 1, 2, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (7, 1), (5, 6), (6, 5), (4, 7), (4, 2), (4, 1), (7, 4), (3, 2), (3, 1), (2, 3), (2, 1), (3, 2), (1, 3), (1, 2), (1, 0), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 3, 1, 0, 2, 3, 0, 1, 3, 0, 1, 2, 3, 1, 3], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 3), (6, 2), (6, 1), (6, 0), (5, 7), (5, 6), (5, 4), (5, 3), (5, 2), (5, 1), (5, 0), (6, 5), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0), (0, 3)]⟩,
  ⟨[3, 0, 1, 3, 0, 1, 2, 3, 1, 0, 3, 1, 0, 3], [(7, 4), (7, 3), (7, 2), (7, 1), (6, 7), (6, 2), (6, 1), (5, 6), (5, 4), (4, 7), (4, 2), (4, 1), (7, 4), (3, 2), (3, 0), (2, 3), (2, 1), (3, 2), (1, 3), (1, 2), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[3, 1, 0, 2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 0, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (5, 7), (5, 6), (5, 4), (5, 1), (5, 0), (6, 5), (4, 7), (4, 6), (4, 1), (4, 0), (6, 4), (3, 1), (3, 0), (2, 3), (3, 2), (1, 3), (1, 0), (3, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 1, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 0, 3], [(7, 5), (7, 3), (7, 2), (7, 1), (6, 7), (6, 5), (6, 4), (6, 2), (6, 1), (7, 6), (5, 7), (5, 6), (5, 2), (5, 1), (6, 5), (4, 7), (4, 2), (4, 1), (7, 4), (3, 0), (2, 3), (2, 1), (3, 2), (1, 3), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 0, 1, 3, 0, 1, 2, 3, 1, 0, 3, 1, 0, 3], [(7, 4), (7, 3), (7, 2), (7, 1), (6, 7), (6, 4), (6, 2), (6, 1), (5, 6), (4, 7), (4, 2), (4, 1), (7, 4), (3, 1), (3, 0), (2, 3), (2, 1), (3, 2), (1, 2), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[0, 1, 3, 0, 1, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 4), (6, 3), (6, 2), (6, 1), (6, 0), (5, 7), (5, 6), (5, 4), (5, 3), (5, 2), (5, 1), (5, 0), (6, 5), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 2), (1, 0), (0, 3)]⟩,
  ⟨[1, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 2), (7, 0), (6, 7), (6, 3), (6, 2), (6, 0), (5, 7), (5, 6), (5, 3), (5, 2), (5, 0), (4, 7), (4, 6), (4, 3), (4, 2), (4, 0), (3, 2), (3, 0), (1, 2), (1, 0), (0, 3)]⟩,
  ⟨[0, 1, 3, 0, 1, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 3), (6, 2), (6, 1), (6, 0), (5, 7), (5, 6), (5, 3), (5, 2), (5, 1), (5, 0), (4, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (0, 3)]⟩,
  ⟨[1, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3], [(7, 6), (7, 2), (7, 0), (6, 7), (6, 3), (6, 2), (6, 0), (5, 4), (4, 7), (4, 6), (4, 3), (4, 2), (4, 0), (6, 4), (3, 2), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (0, 3)]⟩,
  ⟨[1, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], [(7, 6), (7, 5), (7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 7), (5, 6), (5, 4), (5, 2), (5, 1), (5, 0), (6, 5), (3, 1), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3, 1], [(7, 4), (7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 6), (6, 5), (4, 5), (5, 4), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 1), (6, 5), (5, 7), (5, 1), (7, 5), (4, 7), (4, 6), (4, 5), (4, 1), (5, 4), (3, 2), (3, 0), (2, 3), (2, 1), (1, 3), (3, 1), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[1, 0, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0, 3, 1], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 1), (5, 7), (5, 1), (7, 5), (4, 6), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 3), (1, 3), (3, 1), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (6, 5), (5, 7), (5, 4), (5, 2), (7, 5), (4, 7), (4, 6), (4, 2), (6, 4), (3, 2), (2, 3), (3, 2), (1, 3), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1], [(7, 5), (7, 4), (7, 3), (7, 2), (6, 4), (5, 7), (5, 4), (5, 2), (7, 5), (4, 6), (3, 0), (2, 3), (3, 2), (1, 3), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 3, 0, 1, 2, 3, 0, 1, 3, 1, 0], [(7, 6), (7, 2), (7, 0), (6, 7), (6, 3), (6, 2), (6, 0), (5, 7), (5, 6), (5, 3), (5, 2), (5, 0), (6, 5), (4, 7), (4, 6), (4, 3), (4, 2), (4, 0), (3, 2), (3, 0), (1, 2), (1, 0), (2, 1), (0, 3)]⟩,
  ⟨[3, 1, 0, 3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3], [(7, 6), (7, 2), (7, 0), (6, 7), (6, 5), (6, 4), (6, 3), (6, 2), (6, 0), (5, 7), (5, 6), (5, 3), (5, 2), (5, 0), (6, 5), (4, 7), (4, 6), (4, 3), (4, 2), (4, 0), (6, 4), (3, 2), (3, 0), (2, 1), (2, 0), (1, 0), (0, 3)]⟩,
  ⟨[3, 0, 1, 3, 0, 1, 2, 3, 1, 0, 3, 1, 0, 3, 1], [(7, 4), (7, 3), (7, 2), (7, 1), (6, 4), (5, 6), (5, 4), (4, 7), (4, 2), (4, 1), (7, 4), (3, 0), (2, 3), (2, 1), (3, 2), (1, 3), (1, 2), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[3, 0, 1, 3, 0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 2), (6, 1), (6, 0), (7, 6), (5, 7), (5, 6), (5, 2), (5, 1), (5, 0), (6, 5), (4, 5), (5, 4), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 2), (1, 0), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[0, 1, 0, 3, 0, 1, 0, 2, 1, 3, 1, 2], [(6, 7), (6, 5), (6, 3), (4, 5), (2, 1), (0, 3)]⟩,
  ⟨[0, 1, 0, 3, 1, 0, 2, 1, 3, 1, 2], [(6, 7), (6, 4), (6, 3), (4, 5), (5, 4), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[1, 3, 0, 1, 3, 0, 1, 2, 3, 1, 0, 3, 1, 0, 3, 1], [(7, 4), (7, 3), (7, 2), (7, 1), (5, 6), (4, 7), (4, 2), (4, 1), (7, 4), (3, 0), (2, 3), (2, 1), (3, 2), (1, 2), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 3], [(7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (4, 6), (6, 4), (2, 3), (2, 1), (2, 0), (1, 3), (1, 0), (3, 1), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 0, 1, 2, 3, 0, 1, 2, 3, 1, 0, 3, 0], [(7, 5), (7, 4), (7, 3), (7, 2), (7, 1), (6, 7), (6, 5), (6, 4), (6, 2), (6, 1), (7, 6), (5, 6), (6, 5), (4, 7), (4, 2), (4, 1), (7, 4), (3, 2), (3, 1), (2, 3), (2, 1), (3, 2), (1, 3), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 0, 3, 1], [(7, 6), (7, 4), (7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (5, 7), (5, 6), (5, 4), (5, 1), (5, 0), (6, 5), (4, 7), (4, 6), (4, 1), (4, 0), (3, 1), (3, 0), (2, 3), (2, 1), (3, 2), (1, 3), (1, 0), (3, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3], [(7, 6), (7, 4), (7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (7, 6), (4, 7), (4, 6), (4, 1), (4, 0), (6, 4), (3, 1), (3, 0), (2, 3), (1, 3), (1, 0), (3, 1), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0, 3, 1], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (6, 4), (5, 7), (5, 4), (5, 2), (7, 5), (4, 6), (4, 5), (5, 4), (3, 0), (2, 3), (3, 2), (1, 3), (1, 2), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 1, 0, 2, 1, 3, 1], [(7, 4), (7, 3), (7, 2), (6, 7), (6, 5), (6, 4), (6, 2), (7, 6), (5, 7), (5, 4), (5, 2), (7, 5), (4, 7), (4, 6), (4, 2), (6, 4), (3, 2), (2, 3), (3, 2), (1, 3), (1, 2), (1, 0), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[1, 2, 3, 1, 2, 3, 0, 1, 0, 3], [(7, 5), (7, 4), (7, 3), (7, 2), (6, 5), (5, 7), (5, 4), (5, 2), (7, 5), (4, 7), (4, 6), (4, 2), (3, 0), (2, 3), (3, 2), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (6, 4), (5, 7), (5, 4), (5, 2), (7, 5), (4, 6), (6, 4), (3, 2), (2, 3), (3, 2), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (6, 5), (5, 7), (5, 4), (5, 2), (7, 5), (4, 7), (4, 6), (4, 5), (4, 2), (5, 4), (3, 0), (2, 3), (3, 2), (1, 2), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 0, 1, 0, 2, 3, 1, 2, 3, 1], [(7, 5), (7, 3), (7, 2), (6, 7), (6, 5), (6, 4), (6, 2), (7, 6), (5, 7), (5, 4), (5, 2), (7, 5), (4, 6), (6, 4), (3, 2), (2, 3), (3, 2), (1, 2), (1, 0), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 0, 1, 0, 2, 3, 1, 2, 3], [(7, 5), (7, 4), (7, 3), (7, 2), (6, 7), (6, 5), (6, 2), (5, 7), (5, 4), (5, 2), (7, 5), (4, 6), (3, 2), (3, 1), (3, 0), (2, 3), (3, 2), (1, 2), (1, 0), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[1, 3, 1, 0, 2, 1, 3], [(7, 5), (7, 4), (7, 3), (7, 2), (6, 7), (6, 4), (6, 2), (5, 7), (5, 4), (5, 2), (7, 5), (4, 7), (4, 6), (4, 2), (3, 1), (3, 0), (2, 3), (3, 2), (1, 3), (1, 2), (1, 0), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[0, 1, 3, 0, 1, 0], [(6, 5), (5, 4), (4, 5), (2, 1), (1, 2)]⟩,
  ⟨[3, 0, 1, 2, 3, 0, 1, 2, 3, 1, 0, 3, 0], [(7, 5), (7, 3), (7, 2), (7, 1), (6, 7), (6, 5), (6, 4), (6, 2), (6, 1), (7, 6), (5, 6), (5, 4), (6, 5), (4, 7), (4, 2), (4, 1), (7, 4), (3, 2), (3, 1), (2, 3), (2, 1), (3, 2), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1], [(6, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[2, 1, 0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3, 0], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 4), (5, 6), (5, 4), (4, 6), (3, 1), (3, 0), (2, 0), (1, 2), (2, 1)]⟩,
  ⟨[1, 3, 1, 0, 2, 1, 3, 0, 1, 3, 1, 0], [(7, 4), (7, 3), (7, 2), (6, 7), (6, 5), (6, 4), (6, 2), (7, 6), (5, 7), (5, 4), (5, 2), (7, 5), (4, 7), (4, 6), (4, 5), (4, 2), (5, 4), (3, 1), (3, 0), (2, 3), (3, 2), (1, 2), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0, 3], [(7, 5), (7, 3), (7, 2), (6, 7), (6, 5), (6, 4), (6, 2), (7, 6), (5, 7), (5, 4), (5, 2), (7, 5), (4, 6), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 3), (3, 2), (1, 3), (1, 2), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[0, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 5), (5, 6), (5, 4), (4, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 0)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 5), (5, 6), (5, 4), (6, 5), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 3, 0, 1], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (3, 1), (3, 0), (2, 0), (1, 2)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 4), (4, 6), (6, 4), (3, 1), (3, 0), (2, 1), (2, 0)]⟩,
  ⟨[1, 0, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 2), (1, 0)]⟩,
  ⟨[1, 0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (4, 5), (5, 4), (3, 1), (3, 0), (2, 0)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3], [(7, 6), (7, 2), (7, 0), (6, 5), (6, 4), (5, 6), (6, 5), (4, 6), (4, 5), (5, 4), (3, 2), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[0, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 5), (6, 4), (5, 6), (6, 5), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3, 0, 1, 2], [(7, 6), (7, 2), (7, 0), (5, 4), (4, 6), (6, 4), (3, 2), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0)]⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 2119) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 2119 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def columns : LocalDoubleCut.Full.Table 4 16 := ⟨![0, 0, 7, 0, 1, 0, 2, 0, 4, 8, 8, 8, 8, 8, 8], ![
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[3], [(0, 12), (1, 13), (2, 14), (3, 15), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 3], [(12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[1, 3], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 1, 3], [(4, 0), (5, 1), (6, 2), (7, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[2, 3], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 2, 3], [(8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[1, 2, 3], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 1, 2, 3], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩]⟩

private def complete : Sparse.Entry 16 := ⟨⟨[1, 2, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[3], [(0, 12), (1, 13), (2, 14), (3, 15), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 3], [(12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[1, 3], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 1, 3], [(4, 0), (5, 1), (6, 2), (7, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[2, 3], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 2, 3], [(8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[1, 2, 3], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 1, 2, 3], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩]⟩, [0], fun j => readGuide #[0x3c6900003d1d0000002580003ca5000000000000000000000000000000000000000780003d2c0000004380003d3b00003d7700003c3c00000000000000000000000000003c2d00003c7800003c1e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003cf0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c0000000000000000000000000000003d680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003c4b0000000000000000000000000000000000000000000000000000000000000000000000000000000000003cd200003c960000000000003cc30000000000003c870000000000003d0e00000000000000618000000000000000000000000000000000000000000000000000000000003d5900003ce100000000000000000000000000003cff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003cb40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003d4a0000000000003c5a0000000000003c0f0] (j % 138)⟩

section
set_option exponentiation.threshold 32768

private theorem graphicMask :
    LocalDoubleCut.Full.residual grid4.rotate 2119 columns complete (pool.extend plan 66)
      66 0x5a242400000000242400000000243c005a00002466000000000000000000000020045000000004000024240000002c000000440060000000000000425a802000000000000000008020000000000000425a8022806000000000000002248050000000000000c00400004224000040148012426642660000000000000000000000000000000000000000000000000000000000000000000000000000000080040000c004000000008004425a00008014425a80448006000000000000242400000020000000000004000000000000003c00120022000600000000000000002424000024240000005a000000000000243c005a2466000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000424200004242a00200004242a00242420000e00000000000e00000000000000000000040800242420000804000022442000084000000000000000000000000000442004080404242000080020002000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243c003c8030023000000000001c243c00000000a2000000860000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000100000000000000000283c000000000080088000000000000000000000001400aa0014000000000000003c000000820000008200000000000000a0001400000000000000000000001400000000828240028282000000000000001000aa00000000000000000010000040180000400282824080000000000000000000140000000000000000000a00148018000082824080828200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000a000000000000283c000020020002000000000000000000000000001400000014000000000000003c00000082288200820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082828240028282000020020082e000000000000000000000000000000000800000400282824080000000022882c800000000000000000000000000000008800082828240808282000000000082000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000283c003c0230403000000000283c003c00000000000062004a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000005a20802080000000000000005a00000000208020800000000000000000000000842050000000040000008400000084000000040084000000000000485a8484000000008484000000000000485a8484000000008484000000000000088004500000000000004004000048848018400400004884088000000000000000800000008400000000000000000084201800840000008000840000000000000000200400002004000000000000005a005a2004000020040000000000000000000000000000000000000000000000000000000000000000000000000000000000008484000084848484485a00000000485a8484000084848484000000000000000000000000000000000000000000000000000000000000000000000000000000000012001200100012001000000012000000000000640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100012001200100012000000000012a8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000c000cc00cc000c000c00000000e0000000000000002c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0224400000004000000000000008020800000000000000000000000000000004022aa20400000000000000042000000080000000000000000000004a0084000000000000000000000000080244008000000000000000000000000444488aa00000000000000008844000044668888448800000000000000000000000000400000000000000000000a00002266000820080000000000000000000020040000000000000000000000040000002422880080000000000000000000000000000000004444040a08040000000080424080888800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004002000000202222402088220002000000000000680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002222002008204422000000020802000000006800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c000c088cc44cc020c000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004500606080400000606004200900090000000000000000000000000000000000000060600000802060600240090009000000000000000000000000008500000000000000804080206060066001000100000000000000000000000000006000600000000000000f0000000660090009000000000000000000000000000040000400400000000000060f000240010000000000000000000000000000000000002200260f0000000000000004200000010000000000000000000000000000600066006000000f0000000000000009000900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600064004060608040000060600000000000000000000000000000000000000060006200206060000080206062c0000000000000000000000000000000000000400026006000008040802060600004c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000830023060f000f000f060f04a0000002a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000049004880a5a048200000a5a0480000004800c80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000028000004020a5a0a5a00200000040000000000000000000890000000000000000002aa04120aaa04180aa000000aa00c80000000000000008800000028000000000000000000f08018002000000080a0a0000000000000005a00000000a0aa00000000a0f00000005aa0a000000000a0a00000000000000082000000222012000000f0000000000000008000000000a0a000000000000000000000005aa0aaa0f0000000000000005a00000000a0a0a0a00000000000000000000000000000000000000000000000000000000000000000000000000000000200000008a00a04080a0a0402000000000000000000002c000000000000000a0a00000a0a240200000a0a24020a0a00002c00000000002c00000000000000000000000002a00a0408000004020a0a8c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002300430a0f000f0a0d000f08600000000002600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020802040c0c0000003c000000800080028000000000000000000000000002500208020400000c0c003c000000400040000000000000000000000000000000000000000000000000000000000000000000000000000000000000045000000000000042040c0c0c0c80180000c0c0c0c00a8000000000000000080008000000000000000000f000000218000002400280c0c0000000000000000400040000420400000000000000f00000000002800240c0c00000000000000c0c00000000c00cc0f00000000000000c3c00000cc00000c0c000000000000000000c0c0000c00c0000c0f0000000000c3c000000000cc0c0c00000000000000000000000000000000000000000000000000000000000000000000000000000003c003c00004014000002140c3c0c3c00000000000046004a00000000000000008400480000c0cc0248028404cc000086000000000000004a00000000000000008000440000c0cc0288020400000ccc000000000000000000000000000000000890000000000290c0f0c0f000f000f08a0000004a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040a0000000a000004a5200a04a5200a200000000000000000000049000000000000040800010000044220010008242420000000000000000000020004080000000000000008000002244000000c0000000000000000000000000008400004084000000000000000000000084000000c40000000000000000000000000002200204020000000000002c3400000010000000000000000000000000242448126426000048120000000000002c3400002424000000000000000000000000000000000000000000000000000000000000000000000000000000000000281440004004000000100000000000000000000044000000000000000000000020804242208220c0000020800000424200000000000000000000000000000000000400826246000000c000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000029000000204008028140000242400000080220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828200000000041080200410828200420000000000000000089000000000000000008aa200000aa080500aa000528aa208c00000000000000088000082820000000000000000028000000280000000c08282000000000000200000000000a28a00000000000000000040000000c0000000420000000000002828000000222012000008000000000000000c30000000200802000000000000000000008002a00a04100000000000000c3000000410000080020000000000000000000000000000000000000000000000000000000000000000000000000000241800008002a00a0410000000000000000000000410000080020000000000002080000082822042000000c00000028000000280000000008282000000000000000800000042a28a00c00000000000000040000000000000000000000000000000000000000000d082820042000004108800041082820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000250020800400000241828280000220000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b000a0000000a000000a5000a00a5000a008a000000000000000000000000004300210000000000480002002100480004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000088004000000000000000000000210803000000210000080040000000000004218002400004024000000000024421800000034000000240024000000000000008000000000c00c0408000000000000804000000cc000000804000000000000000084840000c48c84840000000000000000848400008cc4848400000000000000000000000000000000000000000000000000000000000000000000000000000000800400004014000000000000021000000000021000208004000000000000484884840000c48c848400008cc4000048488484000000008484000000000000008800440000c00c0000000000000cc08800400000000000000000000000000008900000000000000210000008000480002002100480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000900000000000100082000022220010208024420000000000000000000000000830000000000aa000002aa200520aa020502aa2086000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000622620184028000000000000001a4224000040300000422462260000000000002004a00a0000000000000000001022220034000000100000000600000000000000820000c88c000000000004000000000000408000004cc408060000000000000000a88ac00c00000000888800000000444400000cc00000644600000000000000000000000000000000000000000000000000000000000000000000000000004002a00a4018000000000000001000000000000000102222600000000000000020842048488c00000000008400004cc4a40048000000000068000000000000006446a88ac00c0000000000000cc000004444888800000000000000000000000000000850000000000000001008022442222200102800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d0000000000000001c88884444c2000000888844440e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000c000a00000000000020000000264600000000000000000000020400000000000c0000060600000204000000440606000000000000042080100000000000000000000a06060000000080100000060600000000000042240418000000000000400c001a4626000040140000422446260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040020000002000000000c030000000000000400020120022606000000000000000000402801000000000c0300000000000008010040224420000000000000000000000000000000000000000000000000000000000000000000000000000000000008010000000000000001c000a06060000000080104400060600000000000020040000020400000000000c200a06060000020400000000060600000000000000000040000000000000000c000a264600000008000000000000000000000000244204028010000000000000a0500000000080100402000000000000000000000000000000000000000000000000000000000000000000000000000000000000024000080218000000000000a05000000000000000082200606000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000084008c000000000000000000000000008408840000000000000000000000002288000c000000000000000400002000000008040000000000004a1a0024000000000000000000264a1a0000000000000024082400000000000000108822000000000000000000060a0a80140000001000000804000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010e0b000000000000080020000200200020000000000000000000000000000a0a0e0b0000000000000481200004812a8a2a0a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200400002004200c000020060a0a0a0a00000000000000000000000000000080000000000000000c000000062a8a0004000000000000000000000000000008800800000000100000000000006090880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000028000040000021400000000000060900000000022000004a0a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020010000a0000000000002814000000000000080200000000000000000000080004120000000600000c0c000028140000000408020000000000000480000000000000400a0000000000008004000000000000084200000000000008800000000000000000400600004c8c000040040000c8c40882000000000000008000004002000000000000000060908012400000000082c0c000000000000000000000000040020000000000006090000200100000004200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000a000600002c1c000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0c0008a004600000c0c880044000000000000000000000000000010000000420082e0d00000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c1c000088444488e0d00000000000000c0c000000000000c0c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 = true := by kernel_check_true

private theorem region16_0 :
    LocalDoubleCut.Full.part complete guard 16 0 0x80000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000004020000000000000000000000000000000020000000000000000000000000000000000000100002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000001000000000000000002200200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000004400000000000000000000000000000000000002000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004480e0c00000000000000000000000000000c0c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 = true :=
  by kernel_check_true

private def residualMask : ℕ := 0x5a242400000000242400000000243c005a00002466000000000000000000000020045000000004000024240000002c000000440060000000000000425a802000000000000000008020000000000000425a8022806000000000000002248050000000000000c00400004224000040148012426642660000000000000000000000000000000000000000000000000000000000000000000000000000000080040000c004000000008004425a00008014425a80448006000000000000242400000020000000000004000000000000003c00120022000600000000000000002424000024240000005a000000000000243c005a2466000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000424200004242a00200004242a00242420000e00000000000e00000000000000000000040800242420000804000022442000084000000000000000000000000000442004080404242000080020002000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000243c003c8030023000000000001c243c00000000a2000000860000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000100000000000000000283c000000000080088000000000000000000000001400aa0014000000000000003c000000820000008200000000000000a0001400000000000000000000001400000000828240028282000000000000001000aa00000000000000000010000040180000400282824080000000000000000000140000000000000000000a00148018000082824080828200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000a000000000000283c000020020002000000000000000000000000001400000014000000000000003c00000082288200820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082828240028282000020020082e000000000000000000000000000000000800000400282824080000000022882c800000000000000000000000000000008800082828240808282000000000082000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000283c003c0230403000000000283c003c00000000000062004a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000005a20802080000000000000005a00000000208020800000000000000000000000842050000000040000008400000084000000040084000000000000485a8484000000008484000000000000485a8484000000008484000000000000088004500000000000004004000048848018400400004884088000000000000000800000008400000000000000000084201800840000008000840000000000000000200400002004000000000000005a005a2004000020040000000000000000000000000000000000000000000000000000000000000000000000000000000000008484000084848484485a00000000485a8484000084848484000000000000000000000000000000000000000000000000000000000000000000000000000000000012001200100012001000000012000000000000640000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100012001200100012000000000012a8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000c000cc00cc000c000c00000000e0000000000000002c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0224400000004000000000000008020800000000000000000000000000000004022aa20400000000000000042000000080000000000000000000004a0084000000000000000000000000080244008000000000000000000000000444488aa00000000000000008844000044668888448800000000000000000000000000400000000000000000000a00002266000820080000000000000000000020040000000000000000000000040000002422880080000000000000000000000000000000004444040a08040000000080424080888800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004002000000202222402088220002000000000000680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002222002008204422000000020802000000006800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c000c088cc44cc020c000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004500606080400000606004200900090000000000000000000000000000000000000060600000802060600240090009000000000000000000000000008500000000000000804080206060066001000100000000000000000000000000006000600000000000000f0000000660090009000000000000000000000000000040000400400000000000060f000240010000000000000000000000000000000000002200260f0000000000000004200000010000000000000000000000000000600066006000000f0000000000000009000900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600064004060608040000060600000000000000000000000000000000000000060006200206060000080206062c0000000000000000000000000000000000000400026006000008040802060600004c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000830023060f000f000f060f04a0000002a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000049004880a5a048200000a5a0480000004800c80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000028000004020a5a0a5a00200000040000000000000000000890000000000000000002aa04120aaa04180aa000000aa00c80000000000000008800000028000000000000000000f08018002000000080a0a0000000000000005a00000000a0aa00000000a0f00000005aa0a000000000a0a00000000000000082000000222012000000f0000000000000008000000000a0a000000000000000000000005aa0aaa0f0000000000000005a00000000a0a0a0a00000000000000000000000000000000000000000000000000000000000000000000000000000000200000008a00a04080a0a0402000000000000000000002c000000000000000a0a00000a0a240200000a0a24020a0a00002c00000000002c00000000000000000000000002a00a0408000004020a0a8c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002300430a0f000f0a0d000f08600000000002600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020802040c0c0000003c000000800080028000000000000000000000000002500208020400000c0c003c000000400040000000000000000000000000000000000000000000000000000000000000000000000000000000000000045000000000000042040c0c0c0c80180000c0c0c0c00a8000000000000000080008000000000000000000f000000218000002400280c0c0000000000000000400040000420400000000000000f00000000002800240c0c00000000000000c0c00000000c00cc0f00000000000000c3c00000cc00000c0c000000000000000000c0c0000c00c0000c0f0000000000c3c000000000cc0c0c00000000000000000000000000000000000000000000000000000000000000000000000000000003c003c00004014000002140c3c0c3c00000000000046004a00000000000000008400480000c0cc0248028404cc000086000000000000004a00000000000000008000440000c0cc0288020400000ccc000000000000000000000000000000000890000000000290c0f0c0f000f000f08a0000004a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040a0000000a000004a5200a04a5200a200000000000000000000049000000000000040800010000044220010008242420000000000000000000020004080000000000000008000002244000000c0000000000000000000000000008400004084000000000000000000000084000000c40000000000000000000000000002200204020000000000002c3400000010000000000000000000000000242448126426000048120000000000002c3400002424000000000000000000000000000000000000000000000000000000000000000000000000000000000000281440004004000000100000000000000000000044000000000000000000000020804242208220c0000020800000424200000000000000000000000000000000000400826246000000c000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000029000000204008028140000242400000080220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000828200000000041080200410828200420000000000000000089000000000000000008aa200000aa080500aa000528aa208c00000000000000088000082820000000000000000028000000280000000c08282000000000000200000000000a28a00000000000000000040000000c0000000420000000000002828000000222012000008000000000000000c30000000200802000000000000000000008002a00a04100000000000000c3000000410000080020000000000000000000000000000000000000000000000000000000000000000000000000000241800008002a00a0410000000000000000000000410000080020000000000002080000082822042000000c00000028000000280000000008282000000000000000800000042a28a00c00000000000000040000000000000000000000000000000000000000000d082820042000004108800041082820000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000250020800400000241828280000220000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b000a0000000a000000a5000a00a5000a008a000000000000000000000000004300210000000000480002002100480004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000088004000000000000000000000210803000000210000080040000000000004218002400004024000000000024421800000034000000240024000000000000008000000000c00c0408000000000000804000000cc000000804000000000000000084840000c48c84840000000000000000848400008cc4848400000000000000000000000000000000000000000000000000000000000000000000000000000000800400004014000000000000021000000000021000208004000000000000484884840000c48c848400008cc4000048488484000000008484000000000000008800440000c00c0000000000000cc08800400000000000000000000000000008900000000000000210000008000480002002100480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000900000000000100082000022220010208024420000000000000000000000000830000000000aa000002aa200520aa020502aa2086000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000622620184028000000000000001a4224000040300000422462260000000000002004a00a0000000000000000001022220034000000100000000600000000000000820000c88c000000000004000000000000408000004cc408060000000000000000a88ac00c00000000888800000000444400000cc00000644600000000000000000000000000000000000000000000000000000000000000000000000000004002a00a4018000000000000001000000000000000102222600000000000000020842048488c00000000008400004cc4a40048000000000068000000000000006446a88ac00c0000000000000cc000004444888800000000000000000000000000000850000000000000001008022442222200102800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d0000000000000001c88884444c2000000888844440e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000c000a00000000000020000000264600000000000000000000020400000000000c0000060600000204000000440606000000000000042080100000000000000000000a06060000000080100000060600000000000042240418000000000000400c001a4626000040140000422446260000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040020000002000000000c030000000000000400020120022606000000000000000000402801000000000c0300000000000008010040224420000000000000000000000000000000000000000000000000000000000000000000000000000000000008010000000000000001c000a06060000000080104400060600000000000020040000020400000000000c200a06060000020400000000060600000000000000000040000000000000000c000a264600000008000000000000000000000000244204028010000000000000a0500000000080100402000000000000000000000000000000000000000000000000000000000000000000000000000000000000024000080218000000000000a05000000000000000082200606000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000084008c000000000000000000000000008408840000000000000000000000002288000c000000000000000400002000000008040000000000004a1a0024000000000000000000264a1a0000000000000024082400000000000000108822000000000000000000060a0a80140000001000000804000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010e0b000000000000080020000200200020000000000000000000000000000a0a0e0b0000000000000481200004812a8a2a0a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200400002004200c000020060a0a0a0a00000000000000000000000000000080000000000000000c000000062a8a0004000000000000000000000000000008800800000000100000000000006090880000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000028000040000021400000000000060900000000022000004a0a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020010000a0000000000002814000000000000080200000000000000000000080004120000000600000c0c000028140000000408020000000000000480000000000000400a0000000000008004000000000000084200000000000008800000000000000000400600004c8c000040040000c8c40882000000000000008000004002000000000000000060908012400000000082c0c000000000000000000000000040020000000000006090000200100000004200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000a000600002c1c000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0c0008a004600000c0c880044000000000000000000000000000010000000420082e0d00000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c1c000088444488e0d00000000000000c0c000000000000c0c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000

open GraphCutSpan.Fixed.Symmetry

private def lift0 : Lift 4 16 :=
  ⟨⟨[0, 1, 0, 3, 0, 1, 0], [(6, 5), (4, 5), (2, 1)]⟩, [(13, 14), (13, 12), (11, 7), (10, 6), (9, 10), (9, 8), (9, 5), (9, 4), (8, 4), (5, 6), (5, 4), (1, 2), (1, 0)], []⟩

private def lift1 : Lift 4 16 :=
  ⟨⟨[1], [(6, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩, [(12, 14), (12, 13), (11, 7), (10, 6), (9, 5), (8, 10), (8, 9), (8, 4), (7, 11), (11, 7), (6, 10), (10, 6), (5, 9), (9, 5), (4, 10), (4, 9), (4, 8), (8, 4), (0, 2), (0, 1)], []⟩

private def lift2 : Lift 4 16 :=
  ⟨⟨[2, 1, 3, 1, 2], [(6, 7), (6, 3), (0, 3)]⟩, [(15, 14), (11, 10), (7, 6), (3, 15), (3, 2), (2, 14), (1, 13), (0, 12)], [14]⟩

private def lift3 : Lift 4 16 :=
  ⟨⟨[0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2], [(7, 6), (7, 2), (7, 0), (5, 6), (4, 6), (3, 2), (3, 0), (1, 2), (1, 0)]⟩, [(15, 11), (15, 3), (14, 15), (14, 13), (14, 12), (14, 10), (14, 9), (14, 8), (14, 2), (14, 1), (14, 0), (13, 9), (13, 1), (12, 8), (12, 0), (10, 11), (10, 9), (10, 8), (7, 11), (7, 3), (6, 11), (6, 10), (6, 7), (6, 5), (6, 4), (6, 2), (6, 1), (6, 0), (5, 9), (5, 1), (4, 8), (4, 0), (2, 3), (2, 1), (2, 0)], [3, 11]⟩

private def lift4 : Lift 4 16 :=
  ⟨⟨[1, 2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (6, 5), (5, 7), (5, 4), (5, 2), (7, 5), (4, 7), (4, 6), (4, 5), (4, 2), (5, 4), (3, 0), (2, 3), (3, 2), (1, 2), (0, 3), (0, 1), (1, 0)]⟩, [(15, 11), (15, 8), (15, 3), (14, 13), (14, 12), (14, 10), (14, 2), (14, 1), (14, 0), (13, 12), (13, 10), (13, 1), (13, 0), (12, 11), (12, 8), (12, 0), (11, 12), (12, 11), (10, 13), (10, 9), (10, 8), (13, 10), (9, 14), (9, 8), (14, 9), (8, 15), (15, 8), (7, 15), (7, 12), (7, 8), (7, 3), (7, 0), (6, 14), (6, 13), (6, 9), (6, 5), (6, 4), (6, 2), (5, 14), (5, 13), (5, 10), (5, 4), (5, 2), (4, 15), (4, 12), (4, 11), (4, 3), (4, 0), (3, 12), (3, 4), (4, 3), (2, 13), (2, 5), (2, 1), (2, 0), (5, 2), (1, 14), (1, 6), (1, 0), (6, 1), (0, 15), (0, 7), (7, 0)], [4, 8, 15]⟩

private def moves : List (Lift 4 16) := [lift0, lift1, lift2, lift3, lift0, lift2, lift1, lift4, lift0]
private def seeds : ℕ := 0x80000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000004020000000000000000000000000000000020000000000000000000000000000000000000100002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000001000000000000000002200200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000004400000000000000000000000000000000000002000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004480e0c00000000000000000000000000000c0c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000

private theorem lift_ok : moves.all (Lift.valid 2119 complete.scheme) = true :=
  by kernel_check_true

private theorem reaches : GraphCutSpan.Fixed.Symmetry.done 16 seeds residualMask moves = true :=
  by kernel_check_true

private def affineGuard := covered seeds moves complete

private theorem affineGuard_ok : Pivot.Spaces.Safe 4 2119 affineGuard :=
  covered_safe patterns4 guard_ok region16_0 lift_ok

private theorem graphics :
    LocalDoubleCut.Full.test grid4.rotate 2119 columns (direct complete)
      (pool.extend plan 66) affineGuard 66 = true :=
  test_of_done patterns4 graphicMask reaches

private theorem full : Star.Resolved 4 2119 (pool.extend plan 66) affineGuard 66 :=
  LocalDoubleCut.Full.resolved (rot:=grid4.rotate) layout4.rotate patterns4 columns (direct complete)
    (pool.extend plan 66) affineGuard 66 graphics

end

private def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun j => readGuide #[0x4740190047402f00000000004740430047402e00474000000000000043806b000000000000000000000348000000000043802e004380000047406b] (j % 15)

private def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr3 : ℕ → ℕ := fun j => readGuide #[0x4b000c0043816200000000004b005d004b002c0043814d000000000000000000000000004b0064004b00000043811e004380f0004b0072] (j % 14)

private def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr16 : ℕ → ℕ := fun j => readGuide #[0x2d02e9002d02ff000000000030c336002d02fe002d02d0000000000000000000000000000000000021c1540000000000000000000000000029406400000000002940190000000000000000000000000029402e00000000002d03340030c2fe0000000000258064002941540030c064002d002e000000000029405400000000000000000029402f00000000000000000000000000294000002d03240030c2d0000000000025805400294144000000000030c054002d0000002d00640030c0190030c02f0000000000000000000000000000000000000000000000000000000000000000001e0154000000000030c1090030c11f00000000000000000029411f002580190025802f00000000002940f00025802e00258000000000000021c0f000000000000000000000000000000000001e011e001e00f00000000000000000000000000000000000294066000000000000000000000000002d0336000000000000000000258066000000000030c06600000000000000000000000000000000000000000000000000294062000000000000000000000000002d033200000000000000000025806200000000000000000030c0620000000000000000000000000000000000000000002d00660030c02e0030c00000000000000000000000000000000000001e0156000000000030c11e0030c0f0000000000030c334] (j % 127)

private def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr18 : ℕ → ℕ := fun j => readGuide #[0x384035002d02150000000000000000001e03f50000000000000000001e042b00000000002d024b000000000038406b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002d01e1000000000000000000000000002d023a000000000000000000000000000000000021c035002d01f90034800100000000003c002e00000000001e0429003c002f003840010038402f00384025003c00000038405a00384000001e033b0034802e00000000001e03d90000016800000000000000000038402e0021c069002d02490000000000000000003c00430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002d020f000000000000000000000000002d01e000000000001e041b0034800000000000000000000038405b002d023b00000000001e040300000000002d022300000000003840430000000000000000000000000000000000000000003c00190000000000000000000000000021c02e002d020e001e03e50021c02f001e041a001e03ef003840690021c000001e03c1001e03c0001e02d1000000000000000000384019001e02d00000000000000000001e03ee0021c06b002d02050000000000000000003c006b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000] (j % 152)

private def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr19 : ℕ → ℕ := fun j => readGuide #[0x3fc02c0021c20c0000000000000000001e01fb0000000000000000000000000000000000000000001e020c0021c1fb00000000001e002c0000000000000000002d011000000000001e007000000000002d016000000000001e0020000000000000000000000000002d015b00000000001e006b0030c1e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003841600021c2500038411f0021c227003c011000000000003840f00021c23000000000000000000038415b0021c24b003c00f000000000000000000000000000000000001e022700000000001e025000000000003fc02000000000001e0200000000000000000000000000001e0223002d011c003fc06b002d00f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e022000000000001e020f0021c20f003fc00c0021c1ec001e01e00021c1e00000000000000000001e01ec0021c220003fc000001e000c00000000001e000000000000003c0160000000000000000000000000003840fc0021c20000000000000000000000000000000000003841330021c2230000000000000000000000000000000000000000003fc070000000000000000000000000001e02300000000000000000000000000000000000000000001e024b002d00fc000000000000000000000000] (j % 158)

private def scheme51 : Scheme 12 := ⟨[1, 2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr51 : ℕ → ℕ := fun j => readGuide #[0xf051900000000000000000000000000000000000000000000000000000000000f15f900000000000f15090000000000000000000f07e900000000000f1aa900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001688b3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a4043001687a5001687c3000000000000000000000000000000000000000000000000000f0a93000f0a750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f11e9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f0109000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f12ee0000000000000000000f0d550000000000000000000000000000000000000000000f0d4e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f021500000000000000000000000000000000000f16b50000000000000000000f1115000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0x12c159000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001688d9000000000000000000000000000000000000000000000000000f123b000000000000000000000000000f04b1000f1ef1000f015b001683ef000f1f1f000f04df0000000000000000000f221a0000000000000000000000000007832a0000000000000000000000000012c14a00000000000f141b000f203a000f1c7a00000000000000000000000000000000000782ff0000000000000000000f0985000f21ef000f1795001685c500000000000f1c4f000f22d5000f200f000000000012c11f00000000000f1d35000f10150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f050a000f1f4a00000000001683c0000f1ef0000f04b00000000000000000000782d1000000000000000000000000000f21c10000000000000000000000000012c0f10000000000000000000f1fe1000f1c2100000000000000000000000000000000000f21c0000000000000000000000000000782d0000000000000000000000000000f1c2000000000000f1fe0000000000012c0f0000000000000000000078069000f00010007805a0000000000078025000f005a00078001000000000000000000000000000785a10000000000078609000b40010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016888900000000000000000000000000000000000f0b9a00000000000782e900000000000f0b4100000000000f21d9000000000000000000000000000f1c39000f1ff900000000000000000012c10900000000000f0b6f000000000000000000000000000f0b4000000000000f122b000000000000000000000000000000000000000000000000000f014b000f002f000780190007802f00000000000f00000007802e0007800000000000000b4000000785ce000785a000000000000000000000000000000000000f13de00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001685ce000f179e000f098e00000000000f1d3e00000000000000000000000000000000000f22de000f101e00000000000000000000000000000000000000000000000000000000000000000000000000000000000f1f59000f1f330016842900000000000f04f3,
    0xf04e500000000000f1f25001683f5000f1f0900000000000f04c9000000000000000000000000000f15a90000000000000000000000000000000000000000000f1a590000000000000000000f079900000000000f14b90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001688a5000000000000000000000000000000000000000000000000001687b500000000001687ae001a402e0000000000000000000f0a850000000000000000000000000000000000000000000f0a7e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f222900000000000000000000000000078339000000000000000000000000000f1c89000f20490000000000000000,
    0xf020f000000000000000000000000000f110f0000000000000000000f16af0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016889f00000000000000000000000000000000000f11ff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f011f0000000000000000000f15bf000000000000000000000000000000000000000000000000000f1a6f0000000000000000000f07af0000000000000000000f14cf00000000000f01e000000000000000000000000000000000000000000000000000000000000f10e00000000000000000000f1680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001688700000000000000000000000000000000000000000000000000000000000000000000f11d0000000000000000000000000000000000000000000000000000000000000000000000000000f00f0000000000000000000000000000000000000000000000000000f15900000000000000000000f1a400000000000000000000f07800000000000000000000f14a000000000000f0ba9000000000000000000000000000f0b6500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000783c000000000000000000000000000000000001686fb00000000001686bf00000000001686d3000000000016869000000000000f19bb0000000000000000000000000000000000000000000f1950000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0xf13df00000000000f0691000f06bf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f089f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f13b00000000000000000000000000000000000000000000f06ea000f06900000000000000000000000000000000000000000000000000000000000000000000f087000000000000f0bab000000000000000000000000000f0b83000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f0b9b000000000000000000000000000f0b7500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0xf12ef0000000000000000000000000000000000000000000f0d7a00000000000000000000000000000000000f0d4f0000000000000000001687af00000000001a402f0000000000000000001687da0000000000000000000f0aaa00000000000000000000000000000000000f0a7f0000000000000000000f0961001685a100000000000000000000000000000000000f177100000000000f0ff100000000000000000000000000000000000f1d11000f22b100000000001685cf000f098f000f179f0000000000000000000000000000000000000000000f1d3f00000000000000000000000000000000000f101f000f22df00000000000000000000000000000000000000000000000000000000000f12c000000000000f0d2100000000000000000000000000000000000f0d200000000000000000000000000016878100000000000000000016878000000000001a400000000000000f0a5100000000000000000000000000000000000f0a5000000000000000000000000000000000000f17ca00000000000f09ba001685fa0000000000000000000f104a00000000000000000000000000000000000f1d6a000f230a0000000000000000000000000000000000000000001685a0000f0960000f177000000000000f1d1000000000000000000000000000000000000f0ff0000f22b0000000000007806b0007805b000f006b000000000007804300078035000f00430000000000000000000785d500000000000000000007860b00000000000b406b00000000001686f9001686a90000000000000000001686b5001686be0000000000000000000f19b900000000000000000000000000000000000f197e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016824b001681f90016820f00000000001682230016820e001681e000000000000f033b00000000000000000000000000000000000f02fe000f02d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0xf11d1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f00f100000000000f159100000000000000000000000000000000000000000000000000000000000000000000000000000000000f078100000000000f1a41000f14a1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001688ca0000000000000000000000000000000000000000000f023a000000000000000000000000000000000000000000000000000000000000000000000000000f16da00000000000f113a00000000000000000000000000000000000000000000000000000000000f122a0000000000000000000000000000000000000000000000000000000000000000000f014a0000000000000000000000000000000000000000000f15ea000000000000000000000000000000000000000000000000000f07da00000000000f1a9a000f14fa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000168871000000000000000000000000000000000000000000000000000000000000000000000000000f01e10000000000000000000000000000000000000000000f168100000000000f10e1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000783c10000000000000000000000000000000000000000000f0b59000000000000000000000000000f0b6e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001686eb001686ea0000000000000000001686c500168691000000000000000000000000000000000000000000000000000f1985000f195100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0x0,
    0xf099500000000001685d50000000000000000000f17a50000000000000000000f102500000000000000000000000000000000000f22e5000f1d4500000000000f15c500000000000000000000000000000000000000000000000000000000000000000000000000000000000f07b500000000000f14d5000f1a7500000000000f06c500000000000f06a900000000000000000000000000000000000000000000000000000000000000000000000000000000000f08a50000000000000000000f020e00000000000000000000000000000000000000000000000000000000000f110e0000000000000000000f16ae0000000000000000000000000000000000078305000000000000000000000000000f21f50000000000000000000000000012c1250000000000000000000f2015000f1c55000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f222b0000000000000000000000000007833b000000000000000000000000000f1c8b00000000000f204b000000000012c15b00000000000000000000000000000000000000000000000000000000000f02490000000000000000000000000000000000000000000f16e900000000000f114900000000000000000000000000000000000000000000000000000000000f15fb0000000000000000000f150b0000000000000000000f07eb0000000000000000000f1aab000000000000000000000000000f06b50000000000000000000f06fb0000000000000000000f08db00000000000000000000000000000000000000000000000000000000000f17db000000000016860b0000000000000000000f09cb0000000000000000000f231b00000000000000000000000000000000000f105b000f1d7b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0xf12d9000000000000000000000000000000000000000000000000000f0d7b0000000000000000000000000000000000000000000f0d390000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f023b0000000000000000000000000000000000000000000000000000000000000000000f16db0000000000000000000f113b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f11fe0000000000000000000000000000000000000000000000000000000000000000000f011e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f1239000000000000000000000000000000000000000000000000000f0159000000000000000000000000000000000000000000000000000000000000000000000000000f02230000000000000000000000000000000000000000000000000000000000000000000f16c30000000000000000000f1123000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f13030000000000000000000000000000000000000000000000000000000000000000000f0d63000f0d4500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0xf120500000000000000000000000000000000000000000000000000000000000000000000000000000000000f0125000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f13e5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001685b9000f1789000f09790000000000000000000000000000000000000000000f1d2900000000000000000000000000000000000f22c9000f100900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016889e000000000000000000000000000000000000000000000000000f21ee000000000000000000000000000782fe000000000000000000000000000f1c4e000f200e00000000000000000012c11e00000000000000000000000000000000000000000000000000000000000000000000000000000000000f1f15000f1f5b0016842b00000000000f051b000f04d5000000000000000000000000000f15b50000000000000000000000000000000000000000000f14c50000000000000000000f07a500000000000f1a6500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001688db0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a406b001687e9001687eb00000000000000000000000000000000000000000000000000000000000000000000000000000000000f0abb000f0ab900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0x1688cb0000000000000000000000000000000000168799001a401900000000000000000000000000000000001687db00000000000f0aab0000000000000000000000000000000000000000000f0a69000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f050b00000000000f1f4b001683ee000f1f1e00000000000f04de00000000000000000000000000000000000000000000000000000000000f15be00000000000f1a6e0000000000000000000f07ae00000000000f14ce00000000000000000000000000000000000782f5000000000000000000000000000f21e5000000000000000000000000000f1c45000f200500000000000000000012c1150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016889500000000000000000000000000000000000000000000000000000000000000000000000000000000000f121300000000000f0133000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f141900000000000000000000000000000000000000000000000000000000000f17d90016860900000000000000000000000000000000000f09c900000000000f231900000000000000000000000000000000000f1d79000f105900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0xf01f9000000000000000000000000000f10f90000000000000000000f169900000000000000000000000000000000000f221b0000000000000000000000000007832b0000000000000000000000000012c14b0000000000000000000f203b000f1c7b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f17cb0000000000000000000f09bb00000000001685fb00000000000f104b00000000000000000000000000000000000f230b000f1d6b0000000000000000000000000000000000000000000f15eb000000000000000000000000000000000000000000000000000f07db00000000000f14fb000f1a9b0000000000000000000000000000000000000000000f06eb00000000000f06be000000000000000000000000000000000000000000000000000f089e00000000000000000000000000078313000000000000000000000000000f2203000000000000000000000000000f1c6300000000000f2023000000000012c133000000000000000000000000000f0205000000000000000000000000000000000000000000000000000000000000000000000000000f16a500000000000f1105000000000000000000000000000f15d3000000000000000000000000000000000000000000000000000f14e30000000000000000000f07c30000000000000000000f1a830000000000000000000f06d300000000000000000000000000000000000f06f900000000000f08d90000000000000000000000000000000000000000000000000000000000000000000f09a30000000000000000000f17b300000000001685e300000000000f22f300000000000000000000000000000000000f1033000f1d5300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0xf11f50000000000000000000f011500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f024b00000000000000000000000000000000000f16eb0000000000000000000f114b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f132b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f0d8b000f0d8900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000] (j % 3442)

private def scheme54 : Scheme 12 := ⟨[1, 6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr54 : ℕ → ℕ := fun j => readGuide #[0xf0f0d000f0c88000000000000000000000000000f0f5800000000000000000000000000000000000000000012c00b000000000007823800000000000000000000000000000000000000000000000000000000000f1e3e0000000000000000000000000000000000000000000f23ab00000000000f186700000000000000000000000000000000000000000000000000000000000f18600000000000000000000f23c800000000000000000000000000000000000f1e480000000000168a980000000000000000000f0c8d00000000000000000007823d00000000000000000012c02800000000000000000000000000000000000f0f5d00000000000000000000000000000000000000000000000000000000000780f700168a5b00000000000784b700000000000000000012c0070000000000000000000f0f070000000000000000000f1e07000f0e1700000000000f1b3700000000000f0c43000781f3000f05a70000000000000000000f23a70000000000000000000781e7000f0f130012c03c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f189e00000000000000000016897d001680580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001689b8000784ee00000000001680f70000000000000000000f20d70012c04f00000000000f03c70000000000000000000000000000000000078697000f0c370000000000000000001680f000000000000000000000000000078690000f0c3000000000000000000000000000000000000f03c000000000000f20d00012c043000000000000000000000000001689d7000f210e00168ac70000000000168527000000000000000000000000000f1b7d00000000000f23ef0000000000000000000000000007812c0000000000000000000000000000000000000000000f0f00000000000012c0000000000000000000000784b000000000000780f0000000000000000000000000000f0e10000f1e00000000000000000000000000000781e000000000000f23a00000000000000000000f05a0000f1b30000000000000000000000000000000000000000000000000001681480000000000000000000f0c730000000000000000000000000000000000000000000f1e1d0000000000000000000f0e680000000000000000001689a300000000000000000000000000168a7f000f0e5300000000000000000000000000000000000f1883000000000000000000000000,
    0xf188800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f0e1b000000000007821e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007815c0000000000000000000f0f6c00000000000000000012c06c00000000000000000007851c0000000000000000000000000000000000000000000f0e23001681030000000000000000000f1e5d0000000000000000000f0c53000000000000000000000000000000000000000000000000000000000000000000000000001680230000000000000000000f211d000000000000000000168113000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f21420016816200000000000000000000000000000000000f0ca200000000000787020000000000000000000f043200000000000000000012c00d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016812e0016807200000000000000000000000000168342001680fb000000000007813d0000000000000000000000000000000000000000000780fd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016804300000000000000000000000000000000001681330000000000000000000000000000000000000000000f20f30000000000000000000000000000000000000000000f212800000000000000000007822300078148000f1e2f00000000000000000000000000000000000786b3000f187d00000000,
    0xf1b4d000000000000000000168a8c000000000000000000000000000000000000000000000000000000000000000000000000000f1e0b000000000000000000000000000f1b4300000000000f23de00000000000f18cc00000000000000000000000000000000000000000000000000000000000000000016896b000000000000000000000000000000000016899c00000000001689a800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f1b8d0000000000000000000000000000000000168a6d00000000000000000000000000000000000f0c780000000000000000000f0c580000000000000000001684ee000f189c00168aa8000f0e87000782570000000000000000000f24170000000000000000000000000000000000000000000f0617000f1ba70000000000000000000f1e770000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000078527000000000012c07700000000000000000007816700000000000f0f77000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f18ab00000000000000000016811f0016802f00000000000000000000000000000000000f211f00000000000000000007824b000f0e7b0000000000000000000f1e6b0000000000000000000000000000000000000000000f1b9b000f060b0000000000000000000f240b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007820800000000000000000000000000000000000f0e580000000000000000000000000000000000168a930000000000000000000f0e3f0016898f00000000000f0f28000000000000000000000000000f18af00000000,
    0x16805c00000000000000000000000000000000001689c000000000000784bb00000000000000000000000000000000001689bc0000000000000000000000000000000000000000000000000000000000000000000f1b6e00000000000f05ab00000000000000000000000000000000000f1b7800000000000000000000000000000000000000000000000000000000000f0c7b00168ab000000000000000000000000000000000001684bb0000000000168aac000f0c6c000000000000000000000000000784c300000000000000000012c058000f23fd000000000000000000000000000f05b3000f03d300000000000f23f80012c05d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000168a570007812e001689670000000000000000000000000000000000000000000f23ed00000000000f1b7f001684b70000000000000000000f210c00000000000f0ca70016816700000000000000000000000000000000000f2147000000000012c04d0000000000000000000f04370000000000000000000787070000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001684c30016832c000000000000000000000000000f040b0016850d00000000000f03cb000000000000000000000000000000000016850c000f03fe0000000000000000000000000016800000000000000000000016813b0007813f00000000000000000000000000000000001682d000000000000781330016812c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f0c9b0016815b000000000000000000000000000786fb00000000000000000012c02f0000000000000000000f042b00000000000f213b000000000000000000168a5000078138001689600000000000000000000f211b0000000000000000000f23cf00000000000f1b73001684b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0x0,
    0xf18a3000000000000000000168a9f000000000000000000000000000f0e5d0000000000000000001689ad0000000000000000000f0f0b00000000000f0e4e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000781eb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016899e000000000000000000000000000000000000000000000000000000000000000000000000000000000016898800000000001689ab000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f1b8800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000168a9b0000000000000000000f18d200000000000000000000000000000000000000000000000000000000000f1e2800000000000000000000000000000000000f23e800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000168aad000000000000000000000000000000000000000000168a6300000000000f0c6e00000000000000000000000000000000001684fb000f0c3b00000000000f0f6b000000000000000000000000000000000000000000000000000000000000000000000000000000000007851b000000000007815b0012c06b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016813d00000000000000000016804d00000000000f21130000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0x16804f00000000000000000000000000000000000000000016813f0000000000000000000f20dd00000000000f0f2300000000000f187300000000000f212d000000000000000000000000000f1e4d000000000007822f0007814d0000000000000000000786a3000000000000000000000000000000000000000000000000000000000000000000000000000f0e380000000000000000000000000000000000078228000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f186b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f0e2d0016810d00000000000f1e58000f0c3d0000000000078522000000000000000000000000000000000000000000000000000000000000000000000000000000000007816200000000000f0f720012c07200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012c0230000000000000000000000000016815c000f213c0000000000000000000f0c9c00000000000000000000000000000000000786fc000f042c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016800d00000000000f20ff001680fd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000781130000000000000000000000000016806b0016813800000000000000000016811800000000000000000016833b000000000007811f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0xf0f4b0000000000000000001689af0000000000000000000000000000000000000000000f0e5f00168a9d0000000000000000000f186d000000000000000000000000000f0e6d00000000000000000016814d0000000000000000000000000000000000000000000f0c7f0000000000000000000f1e1300000000000000000000000000168a8e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000168a7800000000000000000000000000000000000000000012c04b000f0f1d00000000000000000000000000000000000000000000000000000000000781fd000f0c4d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000784fb001689bd000000000016897300168013000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f18a8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007813b0000000000000000001689cb000f211800168abb000000000000000000000000000000000016851b000f1b5f00000000000f23e3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0x0,
    0xf0c7d000000000000000000168150000f0e70000f1e5c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f23b30000000000000000000000000007850d0012c05c00000000000000000012c0130000000000000000000f041d000f05fd000f23fc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f1b9000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f1b8c000000000000000000000000000f0c8c000000000000000000000000000f0f5c00000000000000000000000000000000000000000012c03e000000000007823c0000000000000000000000000012c0480000000000000000000f0f60000000000000000000000000000000000000000000000000000f0c90000782400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f041c0012c01d000000000012c0600007850c00000000000000000000000000000000000f23bd00000000000f2400000f05fc0000000000000000000000000016814c000f0c5f000000000000000000000000000000000000000000000000000000000000000000000000000f1e60000f0e6c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f18bc000786d3000f0f2f00000000000781500000000000000000000000000007822d00000000000f1e4f000f213000000000000000000000000000000000000f1e43000f212c0007820f00000000000000000007814c0000000000000000000f0f4d00000000000f18c0000786df000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0x780fb0000000000000000001689cc0000000000168abc00000000000f20f800000000000000000016851c000f1b5300000000000f23ad0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f20e300000000000f18bd00000000000f0f4f00000000000786ed0000000000000000000781030007820300000000000f1e0d0000000000000000000f0f48001689830000000000000000000000000000000000000000000f18ad000000000000000000168a5d000f0e3300000000000000000000000000000000000f1e6c000f1b9c00000000000f0e7c0000000000000000000000000007824c0000000000000000000f240c0000000000000000000f060c0000000000000000000f188f00168a730000000000000000000000000000000000000000000f0f3e00000000000000000016896d0000000000000000000f0e1d000000000000000000078252000f2412000000000000000000000000000f0e8200000000000f1e720000000000000000000f1ba2000f06120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f20db001685220000000000168ac200000000001689d20000000000078118000000000000000000000000000f23c300000000000f1b3d0000000000000000000786bf0007810d00000000000f0f4300000000000f18b800000000000000000000000000000000000f20ed000f1e2300000000000781ed000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0xf1b3b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f1b7b000f05de00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007822b000f0e4c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f18cb00000000000000000000000000000000000000000000000000000000000f1e4b000f23dc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f18d7000000000000000000000000000000000000000000000000000f23eb000f1e3c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f1b5800000000000000000000000000000000000f05eb000f1b6c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f0e5b0007821c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    0xf0f3c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000] (j % 3106)

private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 7, 0, 1, 0, 2, 0, 4, 8, 8, 8, 8, 8, 8], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(8, 4), (7, 4), (4, 4), (6, 1)]⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [], addr54⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 7, 0, 1, 0, 2, 0, 4, 8, 8, 8, 8, 8, 8], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(8, 4), (7, 4), (6, 1), (6, 0), (4, 0)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [], addr51⟩
private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![2, 2, 7, 2, 1, 0, 0, 0, 6, 10, 8, 10, 8, 8, 10], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![6, 8], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![2, 2, 7, 2, 1, 0, 0, 6, 0, 12, 14, 12, 14, 14, 12], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![7, 8], ![[0, 1], [0, 1], [], [0, 1], [], [], [0, 1], [0], [1], [1], [0], [1], [0], [0], [1]], ⟨![4, 4, 7, 4, 1, 0, 6, 0, 0, 12, 8, 12, 8, 8, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 7, 0, 1, 0, 2, 0, 4, 8, 8, 8, 8, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 8], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 7, 0, 1, 0, 2, 4, 0, 12, 12, 12, 12, 12, 12], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![2, 2, 7, 2, 1, 0, 0, 10, 12, 0, 2, 0, 2, 2, 0], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 7, 0, 1, 0, 2, 0, 4, 8, 8, 8, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 8], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 7, 0, 1, 0, 2, 4, 0, 12, 12, 12, 12, 12, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 14], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![2, 2, 7, 2, 1, 0, 0, 10, 12, 0, 2, 0, 2, 2, 0], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 8], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 7, 0, 1, 0, 2, 4, 0, 12, 12, 12, 12, 12, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![7, 0, 0, 0, 6, 0, 5, 0, 3, 8, 15, 8, 15, 8, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 8], ![[0], [], [0], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1]], ⟨![1, 0, 6, 0, 0, 0, 3, 5, 0, 13, 12, 13, 12, 13, 12], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![7, 10], ![[0, 1], [], [0, 1], [], [0, 1], [], [0, 1], [0], [1], [0], [1], [0], [1], [0], [1]], ⟨![8, 0, 15, 0, 9, 0, 10, 0, 12, 8, 0, 8, 0, 8, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![8, 11], ![[0, 1], [], [0, 1], [], [0, 1], [], [0, 1], [1], [0], [1], [0], [1], [0], [1], [0]], ⟨![12, 0, 11, 0, 13, 0, 14, 8, 0, 0, 12, 0, 12, 0, 12], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 9], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![7, 0, 0, 0, 6, 0, 5, 8, 11, 0, 7, 0, 7, 0, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 11], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![7, 0, 0, 0, 6, 0, 5, 8, 11, 0, 7, 0, 7, 0, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 13], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![7, 0, 0, 0, 6, 0, 5, 8, 11, 0, 7, 0, 7, 0, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [3], addr18⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 1, 0, 1, 3, 0, 4, 8, 8, 9, 9, 9, 9], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![6, 8], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 2, 3, 2, 0, 4, 0, 12, 12, 14, 14, 14, 14], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 14], ![[], [], [], [0], [0], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [1], [1]], ⟨![0, 0, 7, 1, 0, 1, 3, 9, 13, 1, 1, 0, 0, 0, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![6, 11], ![[], [], [], [0], [0], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [1], [1]], ⟨![0, 0, 7, 2, 3, 2, 0, 10, 14, 2, 2, 0, 0, 0, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 9], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 0, 1, 0, 2, 8, 12, 0, 0, 0, 0, 0, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 12], ![[], [], [], [0], [0], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [1], [1]], ⟨![0, 0, 7, 0, 1, 0, 2, 8, 12, 0, 0, 0, 0, 0, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 8], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 1, 0, 1, 3, 4, 0, 12, 12, 13, 13, 13, 13], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 2, 3, 2, 0, 0, 4, 8, 8, 10, 10, 10, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [1, 2], addr16⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![4, 6, 7], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [2], [0, 1, 2], [0, 1, 2], [2], [1, 2], [0, 2], [0, 2], [1, 2]], ⟨![3, 3, 7, 2, 0, 1, 0, 0, 7, 11, 8, 10, 9, 9, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [1], addr3⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 7, 0, 1, 0, 6, 4, 0, 4, 15, 15, 9, 9, 14, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [2], addr1⟩

private theorem shared54 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 2119 five54 entry54 (pool.extend plan 54) guard 54 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 2119 five51 entry51 (pool.extend plan 51) guard 51) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 2119 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 2119 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 2119 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared54).2

private theorem resolved51 : Star.Resolved 4 2119 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared19 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2119 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2119 frames18 entry18
      (pool.extend plan 18) guard 18 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2119 frames16 entry16
      (pool.extend plan 16) guard 16)) = true := by kernel_check_true

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 2119 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared19).1

private theorem resolved19 : Star.Resolved 4 2119 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 2119 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared19).2).1

private theorem resolved18 : Star.Resolved 4 2119 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 2119 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared19).2).2

private theorem resolved16 : Star.Resolved 4 2119 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared3 :
    (LocalDoubleCut.Contraction.sparseTest grid4.rotate 2119 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 2119 frames1 entry1
      (pool.extend plan 1) guard 1) = true := by kernel_check_true

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 2119 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp shared3).1

private theorem resolved3 : Star.Resolved 4 2119 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 2119 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp shared3).2

private theorem resolved1 : Star.Resolved 4 2119 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [2], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [1], addr3⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 2], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [3], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [], addr51⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [], addr54⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0, 3, 1, 0, 2, 1, 3, 1, 2], [(6, 7), (6, 4), (6, 3), (4, 5), (5, 4), (1, 2), (2, 1), (0, 3)]⟩
private theorem descent0_ok : descent0.valid 2119 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 0, 3], [(7, 5), (7, 3), (7, 2), (7, 1), (6, 7), (6, 5), (6, 4), (6, 2), (6, 1), (7, 6), (5, 7), (5, 6), (5, 2), (5, 1), (6, 5), (4, 7), (4, 2), (4, 1), (7, 4), (3, 0), (2, 3), (2, 1), (3, 2), (1, 3), (0, 3), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent1_ok : descent1.valid 2119 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0, 3, 1], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (6, 4), (5, 7), (5, 4), (5, 2), (7, 5), (4, 6), (4, 5), (5, 4), (3, 0), (2, 3), (3, 2), (1, 3), (1, 2), (0, 3), (0, 1), (1, 0)]⟩
private theorem descent2_ok : descent2.valid 2119 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 3, 0], [(7, 6), (7, 4), (7, 1), (7, 0), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2)]⟩
private theorem descent3_ok : descent3.valid 2119 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 2119 (pool.extend plan p) guard p) ∨ Star.Redirect 4 2119 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=24) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=25) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=56) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inr (Star.Redirect.other affineGuard_ok full))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 2119) :=
  Star.checked_of_descent (Archive.dims4 2119 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_2119
