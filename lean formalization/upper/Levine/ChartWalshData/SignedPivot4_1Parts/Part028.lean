import Levine.ChartWalshData.SignedPivot4_1Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem packet68_ok : packet68.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet68 = true)

def block68 : Section.Block 4 1 := ⟨ledger0, packet68, ⟨packet68_ok⟩⟩

def extendPacket69 := widen 8 1 0

def packet69 : Section.Packet :=
  ⟨1, masks 8 1 [0xc100c1, 0x60006, 0x9a00d8], 5, ![
    ⟨extendPacket69 0x36003e, extendPacket69 0x1e0a618a⟩,
    ⟨extendPacket69 0x180018, extendPacket69 0x7f847f84⟩,
    ⟨extendPacket69 0x200020, extendPacket69 0x100010⟩,
    ⟨extendPacket69 0xb100b1, extendPacket69 0x54015401⟩,
    ⟨extendPacket69 0xc800c0, extendPacket69 0x7ee00160⟩], [
    ⟨8, [
      ⟨extendPacket69 0x36003e, extendPacket69 0x10001, extendPacket69 0x140a208a⟩,
      ⟨extendPacket69 0x18001e, extendPacket69 0x20005, extendPacket69 0x2a804092⟩,
      ⟨extendPacket69 0x160006, extendPacket69 0x50007, extendPacket69 0x1212001e⟩,
      ⟨extendPacket69 0xe0089, extendPacket69 0x7000e, extendPacket69 0x1e2094⟩,
      ⟨extendPacket69 0x89008f, extendPacket69 0xe0009, extendPacket69 0x20940483⟩,
      ⟨extendPacket69 0x870091, extendPacket69 0x9000c, extendPacket69 0x48034411⟩,
      ⟨extendPacket69 0x91003e, extendPacket69 0xc0001, extendPacket69 0x44110000⟩], [
      ⟨0, 1, extendPacket69 0x4a2f248f⟩,
      ⟨0, 2, extendPacket69 0x102d200c⟩,
      ⟨0, 3, extendPacket69 0xe276087⟩,
      ⟨1, 2, extendPacket69 0x62830000⟩,
      ⟨1, 3, extendPacket69 0x22a60086⟩,
      ⟨2, 3, extendPacket69 0x4270405⟩]⟩,
    ⟨8, [
      ⟨extendPacket69 0x2e0018, extendPacket69 0x30002, extendPacket69 0x61806180⟩,
      ⟨extendPacket69 0x4f004f, extendPacket69 0x190019, extendPacket69 0x10c210c2⟩,
      ⟨extendPacket69 0xfe00fe, extendPacket69 0x110011, extendPacket69 0x60606060⟩,
      ⟨extendPacket69 0xe600e6, extendPacket69 0x130013, extendPacket69 0x11221122⟩], [
      ⟨0, 1, extendPacket69 0x500225a3⟩,
      ⟨0, 3, extendPacket69 0x500245a2⟩,
      ⟨0, 4, extendPacket69 0x6001⟩,
      ⟨1, 3, extendPacket69 0x5002⟩,
      ⟨1, 4, extendPacket69 0x61a101a0⟩,
      ⟨3, 4, extendPacket69 0xc40146⟩]⟩,
    ⟨4, [
      ⟨extendPacket69 0x380026, extendPacket69 0x60003, extendPacket69 0x7800606⟩,
      ⟨extendPacket69 0x410038, extendPacket69 0x1e0006, extendPacket69 0x5056600⟩,
      ⟨extendPacket69 0xa90049, extendPacket69 0xa001e, extendPacket69 0x2852805⟩,
      ⟨extendPacket69 0x380097, extendPacket69 0x6000b, extendPacket69 0x4803⟩], [
      ⟨0, 1, extendPacket69 0xe05⟩,
      ⟨0, 2, extendPacket69 0x6014081⟩,
      ⟨0, 3, extendPacket69 0x6087⟩,
      ⟨0, 4, extendPacket69 0x2080⟩,
      ⟨1, 2, extendPacket69 0xa40a86⟩,
      ⟨1, 3, extendPacket69 0x3220086⟩,
      ⟨1, 4, extendPacket69 0x1040c87⟩,
      ⟨2, 3, extendPacket69 0x4270405⟩,
      ⟨3, 4, extendPacket69 0x4830405⟩]⟩,
    ⟨4, [
      ⟨extendPacket69 0xe800d8, extendPacket69 0x140012, extendPacket69 0x78006600⟩,
      ⟨extendPacket69 0x9f00af, extendPacket69 0xb000d, extendPacket69 0x30033003⟩,
      ⟨extendPacket69 0xa70071, extendPacket69 0xd0018, extendPacket69 0x48035500⟩,
      ⟨extendPacket69 0xe80057, extendPacket69 0x14001b, extendPacket69 0x303⟩], [
      ⟨0, 1, extendPacket69 0x30037723⟩,
      ⟨0, 2, extendPacket69 0x16262006⟩,
      ⟨0, 3, extendPacket69 0x58246404⟩,
      ⟨0, 4, extendPacket69 0x18012006⟩,
      ⟨1, 2, extendPacket69 0x22021400⟩,
      ⟨1, 3, extendPacket69 0x60010601⟩,
      ⟨1, 4, extendPacket69 0x60011400⟩,
      ⟨2, 3, extendPacket69 0x4270405⟩,
      ⟨3, 4, extendPacket69 0x405⟩]⟩]⟩

theorem packet69_ok : packet69.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet69 = true)

def block69 : Section.Block 4 1 := ⟨ledger0, packet69, ⟨packet69_ok⟩⟩

def extendPacket70 := widen 8 4 0

def packet70 : Section.Packet :=
  ⟨4, masks 8 4 [0xe200e200e20021009200e200d20011001100a200d20042004200d100e100d1, 0xe400e400e40006009400e400d40006000600a400d400440044000600060006, 0x290029002900e800d900c900c900da00d800e9001900e80098009800aa009a], 5, ![
    ⟨extendPacket70 0xb100b100b1001600b900b100b1002e002600b900b100b100b100b600be00be, extendPacket70 0x5401540154011e1a2b8154015401618e1e0e2b815401540154011f4a60ca60ca⟩,
    ⟨extendPacket70 0x10001000100010003e0010003600b100b10010003e00100018003900100039, extendPacket70 0x4000400040004618a00041e0a540154010004618a00047f842ac100042ac1⟩,
    ⟨extendPacket70 0x3e003e003e00b100200036002000200020003e002000280020002000390020, extendPacket70 0x618a618a618a540100101e0a001000100010618a00107f90001000102ac10010⟩,
    ⟨extendPacket70 0xa800a800a80048004800a8009800480048004800980076007e009000a00090, extendPacket70 0x7ed07ed07ed07fa07fa07ed07ec47fa07fa07fa07ec41e2a61aa014401500144⟩,
    ⟨extendPacket70 0xc000c000c00088009000c000c00088008800a000c00088008800c800c800c8, extendPacket70 0x160016001607ec00144016001607ec07ec0015001607ec07ec07ee07ee07ee0⟩], [
    ⟨8, [
      ⟨extendPacket70 0x3e003e003e0016003e00360036002e0006003e003e0028001800390039002e, extendPacket70 0x4000400040001000200040002000100050004000200040002000200040009, extendPacket70 0x410a410a410a1e00208a140a140a6180001e6180208a1e001e002a802a806180⟩,
      ⟨extendPacket70 0x2e002e002e0006008700260016000e0048002e001e004e00460026001e0017, extendPacket70 0x60006000600030003000600060005000800060006000e000e00090009000b, extendPacket70 0x18601860186001e0a0a06061212001e66000186409201860c120a0a410a0942⟩,
      ⟨extendPacket70 0x19001900190048001e00190029004800190048000900290021001f0027004f, extendPacket70 0x9000900090008000600090009000800160008000d00130013000b000d0013, extendPacket70 0x2a802a802a80660040922a802a80078002d00780209408c4114410c2094210c2⟩,
      ⟨extendPacket70 0x90009000900290048000900090019008e00090086001100190047004f00e8, extendPacket70 0xb000b000b00160008000b000d001600150013000e00150015001300150014, extendPacket70 0x20942094209408c419802094209402d0001e2094001e505002d0484804c87800⟩,
      ⟨extendPacket70 0x4600460046008e0009008e008e008600910041008f0001000100e800d8002e, extendPacket70 0x1e001e001e00130015000e000e00150006001b000300170017001400120009, extendPacket70 0x1e001e001e00001e2094001e001e001e44114114048341144114780066000000⟩,
      ⟨extendPacket70 0x860086008600a1004100a1008700910039006600910066005e00390039002e, extendPacket70 0xe000e000e0006001d0003000300060012000e0005000a000c000200040009, extendPacket70 0x1e001e001e5005411450054803441120c10606441106064092000000000000⟩,
      ⟨extendPacket70 0xa100a100a1003900560087009100390006003e003e0028001800390039002e, extendPacket70 0x3000300030014000e00050005001200050004000200040002000200040009, extendPacket70 0x50055005500520c112124803441120c100000000000000000000000000000000⟩,
      ⟨extendPacket70 0x8f008f008f0016003e00360036002e0006003e003e0028001800390039002e, extendPacket70 0x5000500050001000200040002000100050004000200040002000200040009, extendPacket70 0x483048304830000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket70 0x411041104111801682a54110407646046602202608744020282178e600148a0⟩,
      ⟨0, 2, extendPacket70 0x541354135413586023861013540540810601622004050bc000001801682a6001⟩,
      ⟨0, 3, extendPacket70 0x1e921e921e9240810b84021202064740408101900086465000001a28402860a2⟩,
      ⟨0, 4, extendPacket70 0x1400140014000e9b208000000000628f048f2080000014005002500864887082⟩,
      ⟨1, 2, extendPacket70 0x612961296129406100000218020c046140614081200c0ad00f85204602520846⟩,
      ⟨1, 3, extendPacket70 0xa000a000a000000500220804a0f468064820483248f00004e0201c000000942⟩,
      ⟨1, 4, extendPacket70 0xe0408100000000408104830000000000d00342644404535844⟩,
      ⟨2, 3, extendPacket70 0xe1b0e1b0e1b648210834a1b2080028200004402000043c30000000009420000⟩,
      ⟨2, 4, extendPacket70 0x48300000000000000e200e0408100000dc100c6404746501047⟩,
      ⟨3, 4, extendPacket70 0xa000a000a002202018400000000028222020190000000000384000000000000⟩]⟩]⟩

theorem packet70_ok : packet70.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet70 = true)

def block70 : Section.Block 4 1 := ⟨ledger0, packet70, ⟨packet70_ok⟩⟩

def extendPacket71 := widen 8 1 0

def packet71 : Section.Packet :=
  ⟨1, masks 8 1 [0xc100c1, 0x60006, 0x9800aa], 5, ![
    ⟨extendPacket71 0x3e0036, extendPacket71 0x618a1e0a⟩,
    ⟨extendPacket71 0x180010, extendPacket71 0x7f840004⟩,
    ⟨extendPacket71 0x200028, extendPacket71 0x107f90⟩,
    ⟨extendPacket71 0xb100b1, extendPacket71 0x54015401⟩,
    ⟨extendPacket71 0xc800c8, extendPacket71 0x7ee07ee0⟩], [
    ⟨8, [
      ⟨extendPacket71 0x3e0036, extendPacket71 0x10001, extendPacket71 0x208a140a⟩,
      ⟨extendPacket71 0x180026, extendPacket71 0x20003, extendPacket71 0x2a800606⟩,
      ⟨extendPacket71 0x26001e, extendPacket71 0x30005, extendPacket71 0x6064092⟩,
      ⟨extendPacket71 0x1e000e, extendPacket71 0x50007, extendPacket71 0x4092001e⟩,
      ⟨extendPacket71 0x600a1, extendPacket71 0x7000a, extendPacket71 0x1e5005⟩,
      ⟨extendPacket71 0x910089, extendPacket71 0xc000e, extendPacket71 0x44110285⟩,
      ⟨extendPacket71 0x890036, extendPacket71 0xe0001, extendPacket71 0x8910000⟩], [
      ⟨0, 1, extendPacket71 0x22081638⟩,
      ⟨0, 2, extendPacket71 0xac0288⟩,
      ⟨0, 3, extendPacket71 0x44a45230⟩,
      ⟨1, 2, extendPacket71 0xca742b3⟩,
      ⟨1, 3, extendPacket71 0xc010000⟩,
      ⟨2, 3, extendPacket71 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket71 0x380028, extendPacket71 0x60004, extendPacket71 0x7804c80⟩,
      ⟨extendPacket71 0x8f0087, extendPacket71 0x90009, extendPacket71 0x4834803⟩,
      ⟨extendPacket71 0x47004f, extendPacket71 0x190019, extendPacket71 0x3030483⟩], [
      ⟨0, 1, extendPacket71 0x7a10000⟩,
      ⟨0, 2, extendPacket71 0x1a00a00⟩,
      ⟨0, 3, extendPacket71 0x1a04c30⟩,
      ⟨0, 4, extendPacket71 0x1060282⟩,
      ⟨1, 2, extendPacket71 0x6010000⟩,
      ⟨1, 3, extendPacket71 0x2820000⟩,
      ⟨1, 4, extendPacket71 0x6010000⟩,
      ⟨2, 3, extendPacket71 0x4402⟩,
      ⟨2, 4, extendPacket71 0x282⟩,
      ⟨3, 4, extendPacket71 0x4830483⟩]⟩]⟩

theorem packet71_ok : packet71.valid 4 1 ledger3.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger3.rates packet71 = true)

def block71 : Section.Block 4 1 := ⟨ledger3, packet71, ⟨packet71_ok⟩⟩

def extendPacket72 := widen 8 2 0

def packet72 : Section.Packet :=
  ⟨2, masks 8 2 [0xc100c100c100c1, 0x6000600060006, 0xda00da00e800ea], 5, ![
    ⟨extendPacket72 0x360036003e0036, extendPacket72 0x1e0a1e0a618a1e0a⟩,
    ⟨extendPacket72 0x18001800100010, extendPacket72 0x7f847f8400040004⟩,
    ⟨extendPacket72 0x20002000280028, extendPacket72 0x1000107f907f90⟩,
    ⟨extendPacket72 0xb100b100b100b1, extendPacket72 0x5401540154015401⟩,
    ⟨extendPacket72 0xc000c000c000c0, extendPacket72 0x160016001600160⟩], [
    ⟨8, [
      ⟨extendPacket72 0x360036003e0036, extendPacket72 0x1000100010001, extendPacket72 0x140a140a410a140a⟩,
      ⟨extendPacket72 0x180018002e0026, extendPacket72 0x2000200030003, extendPacket72 0x4b004b0001860606⟩,
      ⟨extendPacket72 0x2e002e0016001e, extendPacket72 0x3000300050005, extendPacket72 0x186018612124092⟩,
      ⟨extendPacket72 0x1600160006000e, extendPacket72 0x5000500070007, extendPacket72 0x12121212001e001e⟩,
      ⟨extendPacket72 0xe000e00a100a1, extendPacket72 0x70007000a000a, extendPacket72 0x1e001e50055005⟩,
      ⟨extendPacket72 0x91009100890089, extendPacket72 0xc000c000e000e, extendPacket72 0x4411441102850285⟩,
      ⟨extendPacket72 0x890089003e0036, extendPacket72 0xe000e00010001, extendPacket72 0x891089100000000⟩], [
      ⟨0, 1, extendPacket72 0x43a943a941b91618⟩,
      ⟨0, 2, extendPacket72 0x1c0c1c0c16880288⟩,
      ⟨0, 3, extendPacket72 0x4c044c0444905210⟩,
      ⟨1, 2, extendPacket72 0x4287428712934293⟩,
      ⟨1, 3, extendPacket72 0x4081408100000000⟩,
      ⟨2, 3, extendPacket72 0x12014081⟩]⟩,
    ⟨4, [
      ⟨extendPacket72 0x38003800280028, extendPacket72 0x6000600040004, extendPacket72 0x4c804c804c804c80⟩,
      ⟨extendPacket72 0x870087008f0087, extendPacket72 0x9000900090009, extendPacket72 0x4803480304834803⟩,
      ⟨extendPacket72 0x9f009f00a700af, extendPacket72 0xb000b000d000d, extendPacket72 0x483048348030483⟩], [
      ⟨0, 1, extendPacket72 0x882088200000000⟩,
      ⟨0, 2, extendPacket72 0xc010c0108820882⟩,
      ⟨0, 3, extendPacket72 0x4c044c0444904c10⟩,
      ⟨1, 2, extendPacket72 0x4081408100000000⟩,
      ⟨1, 3, extendPacket72 0x4081408100000000⟩,
      ⟨2, 3, extendPacket72 0xc014081⟩]⟩]⟩

theorem packet72_ok : packet72.valid 4 1 ledger3.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger3.rates packet72 = true)

def block72 : Section.Block 4 1 := ⟨ledger3, packet72, ⟨packet72_ok⟩⟩

def extendPacket73 := widen 8 3 0

def packet73 : Section.Packet :=
  ⟨3, masks 8 3 [0xe200e200b100d300b1005300f100d3, 0xe400e4000600d500060055000600d5, 0xd800d800ea00a800e800c800380079], 5, ![
    ⟨extendPacket73 0xb100b100360039003e00b900360039, extendPacket73 0x540154011e0a2ac1618a2b811e0a2ac1⟩,
    ⟨extendPacket73 0x18001800b1003e00b1003600b10036, extendPacket73 0x7f847f845401618a54011e0a54011e0a⟩,
    ⟨extendPacket73 0x3e003e009800280098002000980028, extendPacket73 0x618a618a7ec47f907ec400107ec47f90⟩,
    ⟨extendPacket73 0xa800a8004800980048005800a80098, extendPacket73 0x7ed07ed07fa07ec47fa07fa47ed07ec4⟩,
    ⟨extendPacket73 0xc000c000a000c800a0008800c000c8, extendPacket73 0x160016001507ee001507ec001607ee0⟩], [
    ⟨8, [
      ⟨extendPacket73 0x3e003e00870039003e003600360036, extendPacket73 0x40004000300010001000200010002, extendPacket73 0x208a208a42092a8061800a0a0a0a1e00⟩,
      ⟨extendPacket73 0x260026007e003e00a600c100290011, extendPacket73 0x60006000900020005000d00060005, extendPacket73 0x120c120c208a61801806500502854411⟩,
      ⟨extendPacket73 0x8e008e006f00110029004e001900a1, extendPacket73 0xe000e001b00050006000e000a0009, extendPacket73 0x60066006348011112a80408c08915005⟩,
      ⟨extendPacket73 0x690069004600a10067008800060089, extendPacket73 0x130013001d0009001b0010000d000d, extendPacket73 0x28502850606500503035280001e0a14⟩,
      ⟨extendPacket73 0xc100c100c1008900c1000700360036, extendPacket73 0x1b001b001e000d001e001300010002, extendPacket73 0x5005500550050a145005480300000000⟩], [
      ⟨0, 1, extendPacket73 0x2820282042d61a4753316470a001e00⟩,
      ⟨0, 2, extendPacket73 0x5094509456a70e832de700c5067f0c01⟩,
      ⟨0, 3, extendPacket73 0x1083108302880e83031600c50c7f0c01⟩,
      ⟨0, 4, extendPacket73 0x500250020226000001660e8300000000⟩,
      ⟨1, 2, extendPacket73 0xa000a622701a548a5104c04170601⟩,
      ⟨1, 3, extendPacket73 0x20802080408140815002104c04171201⟩,
      ⟨1, 4, extendPacket73 0x2820282402500005002108300000000⟩,
      ⟨2, 3, extendPacket73 0x2820282000010340316000000944034⟩,
      ⟨2, 4, extendPacket73 0x208000000224000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket73 0x71007100ae00690076008f00870069, extendPacket73 0x110011000500190009000300030019, extendPacket73 0x1441144160060285140a348042090285⟩,
      ⟨extendPacket73 0x4f004f0029006e0061006e001f0066, extendPacket73 0x1500150006001a000e000a0007001a, extendPacket73 0x4b004b028501860505618004c80606⟩,
      ⟨extendPacket73 0x680068001f00410011003100710041, extendPacket73 0x1800180007001d001200110012001d, extendPacket73 0x7800780048305051111550041410505⟩,
      ⟨extendPacket73 0x560056004800460006008f0068004e, extendPacket73 0x1c001c0008001e001500030018001e, extendPacket73 0x1212121266000606001e000007800186⟩,
      ⟨extendPacket73 0x4e004e00ae00690076008f00870069, extendPacket73 0x1e001e000500190009000300030019, extendPacket73 0x1980198000000000000000000000000⟩], [
      ⟨0, 1, extendPacket73 0x4270390140001c0060106b4⟩,
      ⟨0, 2, extendPacket73 0x101f101f60a50601019e000044e801a5⟩,
      ⟨0, 3, extendPacket73 0x1400140000000000019e654206010000⟩,
      ⟨0, 4, extendPacket73 0x19e058606010000⟩,
      ⟨1, 2, extendPacket73 0x33803384624052604d7000000e00526⟩,
      ⟨1, 3, extendPacket73 0x1b001b0440200001083408100000000⟩,
      ⟨1, 4, extendPacket73 0x1071140041410000⟩,
      ⟨2, 3, extendPacket73 0x1ca01ca220200000194000000e00000⟩,
      ⟨2, 4, extendPacket73 0x194000000000000⟩,
      ⟨3, 4, extendPacket73 0x408101c00000⟩]⟩,
    ⟨8, [
      ⟨extendPacket73 0xa900a900360007008f001600ae000f, extendPacket73 0x30003000100030003000600050003, extendPacket73 0x28052805140a030304831e0060060483⟩,
      ⟨extendPacket73 0x1900190061002800170011002f0028, extendPacket73 0x90009000e000400070015000b0004, extendPacket73 0x28502850050507800303144134800780⟩,
      ⟨extendPacket73 0x100010011002f0048006900810027, extendPacket73 0xb000b0012000700080019000e0007, extendPacket73 0x5500551111048307800a4114140303⟩,
      ⟨extendPacket73 0xa900a9000e0007008f0016005e000f, extendPacket73 0x30003001500030003000600190003, extendPacket73 0x1e00000000000040920000⟩], [
      ⟨0, 1, extendPacket73 0x440244021400039001941e00000006b4⟩,
      ⟨0, 2, extendPacket73 0x44944494005e060147b20ac5101701a5⟩,
      ⟨0, 3, extendPacket73 0x48304830000000041150e8304170000⟩,
      ⟨0, 4, extendPacket73 0x145e000000000f8604170000⟩,
      ⟨1, 2, extendPacket73 0x4680468004d705264203000064f60526⟩,
      ⟨1, 3, extendPacket73 0x2dd72dd7048300004402000044760000⟩,
      ⟨1, 4, extendPacket73 0x47300000000140044020000⟩,
      ⟨2, 3, extendPacket73 0x3a403a4005400000282000020140000⟩,
      ⟨2, 4, extendPacket73 0x1940000000000c500000000⟩,
      ⟨3, 4, extendPacket73 0x1c00000000001c000940000⟩]⟩,
    ⟨8, [
      ⟨extendPacket73 0x18001800890016008900270047001e, extendPacket73 0x20002001600060016001700130006, extendPacket73 0x78007800891181808910a4148036018⟩,
      ⟨extendPacket73 0x8f008f005900a60059004900c600ae, extendPacket73 0x50005001a000a001a001d001d000a, extendPacket73 0x48304830891180608910a4118066006⟩,
      ⟨extendPacket73 0x2700270089008e0089002700410086, extendPacket73 0xd000d0016000e00160017001e000e, extendPacket73 0x30303030000001e000000005005001e⟩], [
      ⟨0, 1, extendPacket73 0x33203320000025000000ac51a1700d0⟩,
      ⟨0, 2, extendPacket73 0xc0108824081000048772202⟩,
      ⟨0, 3, extendPacket73 0x48304830c01088240810e8308622202⟩,
      ⟨0, 4, extendPacket73 0x58600000000⟩,
      ⟨1, 2, extendPacket73 0x7b107b1048302824081000042770282⟩,
      ⟨1, 3, extendPacket73 0x6010601048300d84081000040610258⟩,
      ⟨1, 4, extendPacket73 0xc500000000⟩,
      ⟨2, 3, extendPacket73 0x126012601c010340942000000004034⟩,
      ⟨2, 4, extendPacket73 0x13000000132000000000000⟩,
      ⟨3, 4, extendPacket73 0x540000005401c000000000⟩]⟩,
    ⟨4, [
      ⟨extendPacket73 0xa800a8002700c8002f00c6006e0039, extendPacket73 0x80008001300100013001e00150001, extendPacket73 0x4c804c8042094c80208a1806408c2a80⟩,
      ⟨extendPacket73 0x3f003f00cf00cf004e00b9009e00c8, extendPacket73 0xf000f000b0013001d000100090010, extendPacket73 0x48304832409048360182a8040925280⟩,
      ⟨extendPacket73 0x570057003800e7009e00af00b700c7, extendPacket73 0x1700170014001700110007000f0013, extendPacket73 0x480348036600480340920483001e4803⟩,
      ⟨extendPacket73 0xa800a8002700c8002f0058006e00ef, extendPacket73 0x80008001300100013000800150017, extendPacket73 0x660000003003⟩,
      ⟨extendPacket73 0xa800a8002700c8002f00e1006e0039, extendPacket73 0x80008001300100013000900150001, extendPacket73 0x500500000000⟩], [
      ⟨0, 1, extendPacket73 0x4c804c80462448b4208a1c47000a3834⟩,
      ⟨0, 2, extendPacket73 0x4494449420800c016289084704636001⟩,
      ⟨0, 3, extendPacket73 0x408140810288000062896e4704690000⟩,
      ⟨0, 4, extendPacket73 0x40174017022c000000000d04041d2a80⟩,
      ⟨1, 2, extendPacket73 0xa000a00648244020000140044765002⟩,
      ⟨1, 3, extendPacket73 0x8820882048300000000044644760000⟩,
      ⟨1, 4, extendPacket73 0x8820882042700000000108344020000⟩,
      ⟨2, 3, extendPacket73 0x28202822202000001c000c500940000⟩,
      ⟨2, 4, extendPacket73 0x960096220200000132000000940000⟩,
      ⟨3, 4, extendPacket73 0x54010500000000⟩]⟩]⟩

end Levine.ChartWalshPrice.SignedPivot4_1
