import Levine.ChartWalshData.SignedPivot4_1Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem packet73_ok : packet73.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet73 = true)

def block73 : Section.Block 4 1 := ⟨ledger2, packet73, ⟨packet73_ok⟩⟩

def extendPacket74 := widen 8 1 0

def packet74 : Section.Packet :=
  ⟨1, masks 8 1 [0xc100c1, 0x60006, 0xf800fa], 5, ![
    ⟨extendPacket74 0x36003e, extendPacket74 0x1e0a618a⟩,
    ⟨extendPacket74 0x180018, extendPacket74 0x7f847f84⟩,
    ⟨extendPacket74 0x280028, extendPacket74 0x7f907f90⟩,
    ⟨extendPacket74 0xb900b9, extendPacket74 0x2b812b81⟩,
    ⟨extendPacket74 0xc000c0, extendPacket74 0x1600160⟩], [
    ⟨16, [
      ⟨extendPacket74 0x36003e, extendPacket74 0x10001, extendPacket74 0xa0a208a⟩,
      ⟨extendPacket74 0x180018, extendPacket74 0x20002, extendPacket74 0x4b003480⟩,
      ⟨extendPacket74 0x2e0026, extendPacket74 0x30003, extendPacket74 0x1860606⟩,
      ⟨extendPacket74 0x1e0016, extendPacket74 0x50005, extendPacket74 0x40921212⟩,
      ⟨extendPacket74 0x6000e, extendPacket74 0x70007, extendPacket74 0x1e001e⟩], [
      ⟨0, 1, extendPacket74 0x49a93608⟩,
      ⟨0, 2, extendPacket74 0x2880288⟩,
      ⟨1, 2, extendPacket74 0x42961296⟩]⟩,
    ⟨8, [
      ⟨extendPacket74 0x280028, extendPacket74 0x40004, extendPacket74 0x34803480⟩,
      ⟨extendPacket74 0x890089, extendPacket74 0xe000e, extendPacket74 0x20942094⟩,
      ⟨extendPacket74 0xa100a1, extendPacket74 0xa000a, extendPacket74 0x50055005⟩,
      ⟨extendPacket74 0x910091, extendPacket74 0xc000c, extendPacket74 0x44114411⟩], [
      ⟨0, 1, extendPacket74 0x12016001⟩,
      ⟨0, 2, extendPacket74 0x12014081⟩,
      ⟨0, 3, extendPacket74 0x14002080⟩,
      ⟨1, 2, extendPacket74 0x42961014⟩,
      ⟨1, 3, extendPacket74 0x24031083⟩,
      ⟨2, 3, extendPacket74 0x4830483⟩]⟩,
    ⟨8, [
      ⟨extendPacket74 0x8f00b9, extendPacket74 0x90008, extendPacket74 0x34802a80⟩,
      ⟨extendPacket74 0x4f0049, extendPacket74 0x19001e, extendPacket74 0x10c22094⟩,
      ⟨extendPacket74 0xd800d8, extendPacket74 0x120012, extendPacket74 0x24244224⟩,
      ⟨extendPacket74 0xee00e8, extendPacket74 0x130014, extendPacket74 0x664830⟩], [
      ⟨0, 1, extendPacket74 0x253661a1⟩,
      ⟨0, 2, extendPacket74 0x61a1⟩,
      ⟨0, 3, extendPacket74 0x4160000⟩,
      ⟨0, 4, extendPacket74 0x15352080⟩,
      ⟨1, 2, extendPacket74 0x815⟩,
      ⟨1, 3, extendPacket74 0x21200e14⟩,
      ⟨1, 4, extendPacket74 0x21400ba0⟩,
      ⟨2, 3, extendPacket74 0x414⟩,
      ⟨2, 4, extendPacket74 0x1a0⟩,
      ⟨3, 4, extendPacket74 0x1c00000⟩]⟩,
    ⟨4, [
      ⟨extendPacket74 0x490087, extendPacket74 0x1e0009, extendPacket74 0x8c44209⟩,
      ⟨extendPacket74 0xe8009f, extendPacket74 0x14000b, extendPacket74 0x18602409⟩,
      ⟨extendPacket74 0xde00fe, extendPacket74 0x150011, extendPacket74 0x786060⟩,
      ⟨extendPacket74 0xbf00d6, extendPacket74 0xf0015, extendPacket74 0x1860660⟩,
      ⟨extendPacket74 0x570087, extendPacket74 0x1b0009, extendPacket74 0x4b0000⟩,
      ⟨extendPacket74 0x510087, extendPacket74 0x1c0009, extendPacket74 0x11110000⟩], [
      ⟨0, 1, extendPacket74 0x81d2208⟩,
      ⟨0, 2, extendPacket74 0x9f0000⟩,
      ⟨0, 3, extendPacket74 0x1c1d6214⟩,
      ⟨0, 4, extendPacket74 0x3226001⟩,
      ⟨1, 2, extendPacket74 0x1a00601⟩,
      ⟨1, 3, extendPacket74 0x4830601⟩,
      ⟨1, 4, extendPacket74 0x2170601⟩,
      ⟨2, 3, extendPacket74 0x950000⟩,
      ⟨2, 4, extendPacket74 0x1c00060⟩]⟩]⟩

theorem packet74_ok : packet74.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet74 = true)

def block74 : Section.Block 4 1 := ⟨ledger0, packet74, ⟨packet74_ok⟩⟩

def extendPacket75 := widen 8 0 0

def packet75 : Section.Packet :=
  ⟨0, masks 8 0 [0xa2, 0xa4, 0x98], 5, ![
    ⟨extendPacket75 0xb1, extendPacket75 0x5401⟩,
    ⟨extendPacket75 0x18, extendPacket75 0x7f84⟩,
    ⟨extendPacket75 0x3e, extendPacket75 0x618a⟩,
    ⟨extendPacket75 0x40, extendPacket75 0x20⟩,
    ⟨extendPacket75 0xa8, extendPacket75 0x7ed0⟩], [
    ⟨8, [
      ⟨extendPacket75 0xa9, extendPacket75 0x3, extendPacket75 0x2805⟩,
      ⟨extendPacket75 0x19, extendPacket75 0x11, extendPacket75 0x2850⟩,
      ⟨extendPacket75 0x1, extendPacket75 0x13, extendPacket75 0x55⟩], [
      ⟨0, 1, extendPacket75 0x4402⟩,
      ⟨0, 2, extendPacket75 0x4494⟩,
      ⟨0, 4, extendPacket75 0x483⟩,
      ⟨1, 2, extendPacket75 0x4680⟩,
      ⟨1, 4, extendPacket75 0x2dd7⟩,
      ⟨2, 4, extendPacket75 0x384⟩]⟩,
    ⟨8, [
      ⟨extendPacket75 0x18, extendPacket75 0x2, extendPacket75 0x780⟩,
      ⟨extendPacket75 0x8f, extendPacket75 0x5, extendPacket75 0x483⟩,
      ⟨extendPacket75 0x27, extendPacket75 0x15, extendPacket75 0x303⟩], [
      ⟨0, 1, extendPacket75 0x312⟩,
      ⟨0, 4, extendPacket75 0x483⟩,
      ⟨1, 2, extendPacket75 0x791⟩,
      ⟨1, 4, extendPacket75 0x601⟩,
      ⟨2, 4, extendPacket75 0x106⟩]⟩,
    ⟨4, [
      ⟨extendPacket75 0x3e, extendPacket75 0x4, extendPacket75 0x208a⟩,
      ⟨extendPacket75 0x8e, extendPacket75 0x16, extendPacket75 0x1e⟩,
      ⟨extendPacket75 0x59, extendPacket75 0x19, extendPacket75 0x891⟩,
      ⟨extendPacket75 0xe9, extendPacket75 0xb, extendPacket75 0x2805⟩], [
      ⟨0, 1, extendPacket75 0x2495⟩,
      ⟨0, 4, extendPacket75 0x415⟩,
      ⟨1, 2, extendPacket75 0x229e⟩,
      ⟨1, 3, extendPacket75 0x2016⟩,
      ⟨1, 4, extendPacket75 0xc97⟩,
      ⟨2, 4, extendPacket75 0x21e⟩,
      ⟨3, 4, extendPacket75 0x96⟩]⟩,
    ⟨4, [
      ⟨extendPacket75 0x7e, extendPacket75 0xc, extendPacket75 0x6180⟩,
      ⟨extendPacket75 0x41, extendPacket75 0x1b, extendPacket75 0x505⟩,
      ⟨extendPacket75 0xce, extendPacket75 0x1e, extendPacket75 0x6006⟩,
      ⟨extendPacket75 0xcf, extendPacket75 0xd, extendPacket75 0x483⟩], [
      ⟨0, 1, extendPacket75 0x4187⟩,
      ⟨0, 2, extendPacket75 0x483⟩,
      ⟨0, 4, extendPacket75 0x4081⟩,
      ⟨1, 2, extendPacket75 0x106⟩,
      ⟨1, 4, extendPacket75 0x2403⟩,
      ⟨2, 4, extendPacket75 0x106⟩]⟩,
    ⟨4, [
      ⟨extendPacket75 0x26, extendPacket75 0x6, extendPacket75 0x140a⟩,
      ⟨extendPacket75 0xd7, extendPacket75 0xf, extendPacket75 0x4209⟩,
      ⟨extendPacket75 0xa8, extendPacket75 0x10, extendPacket75 0x5280⟩,
      ⟨extendPacket75 0x7f, extendPacket75 0x1f, extendPacket75 0x483⟩], [
      ⟨0, 1, extendPacket75 0x5280⟩,
      ⟨0, 2, extendPacket75 0x509e⟩,
      ⟨0, 3, extendPacket75 0x4402⟩,
      ⟨0, 4, extendPacket75 0x5481⟩,
      ⟨1, 3, extendPacket75 0x282⟩,
      ⟨1, 4, extendPacket75 0x282⟩,
      ⟨2, 3, extendPacket75 0xa⟩,
      ⟨2, 4, extendPacket75 0x282⟩]⟩,
    ⟨4, [
      ⟨extendPacket75 0x67, extendPacket75 0x1d, extendPacket75 0x303⟩,
      ⟨extendPacket75 0x58, extendPacket75 0xa, extendPacket75 0x780⟩,
      ⟨extendPacket75 0x3f, extendPacket75 0x17, extendPacket75 0x483⟩], [
      ⟨0, 1, extendPacket75 0x791⟩,
      ⟨0, 3, extendPacket75 0x415⟩,
      ⟨1, 2, extendPacket75 0x513⟩,
      ⟨1, 4, extendPacket75 0x601⟩,
      ⟨2, 3, extendPacket75 0x96⟩,
      ⟨2, 4, extendPacket75 0x384⟩]⟩]⟩

theorem packet75_ok : packet75.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet75 = true)

def block75 : Section.Block 4 1 := ⟨ledger2, packet75, ⟨packet75_ok⟩⟩

def extendPacket76 := widen 8 3 0

def packet76 : Section.Packet :=
  ⟨3, masks 8 3 [0x630063006300630063006300d200d1, 0x650065006500650065006500d40006, 0x580058005800580039003800c800c8], 5, ![
    ⟨extendPacket76 0xb900b900b900b900b900b100b900be, extendPacket76 0x2b812b812b812b812b8154012b8160ca⟩,
    ⟨extendPacket76 0x180018001800180018001800360031, extendPacket76 0x7f847f847f847f847f847f841e0a5541⟩,
    ⟨extendPacket76 0x3e003e003e003e0036003600200020, extendPacket76 0x618a618a618a618a1e0a1e0a00100010⟩,
    ⟨extendPacket76 0x680068006800680068006800980098, extendPacket76 0x7fb07fb07fb07fb07fb07fb07ec47ec4⟩,
    ⟨extendPacket76 0x800080008000800080008000c000c0, extendPacket76 0x1400140014001400140014001600160⟩], [
    ⟨8, [
      ⟨extendPacket76 0x180018001800180018001800360031, extendPacket76 0x20002000200020002000200020002, extendPacket76 0x2a802a802a802a801e002a80140a5500⟩,
      ⟨extendPacket76 0xa100a100a100a100a100a90001008f, extendPacket76 0x300030003000300030003000d0003, extendPacket76 0x5005500550055005500528051441140a⟩,
      ⟨extendPacket76 0x3e003e003e003e00360036008e007e, extendPacket76 0x400040004000400040004000e0011, extendPacket76 0x208a208a208a208a0a0a0a0a208a410a⟩,
      ⟨extendPacket76 0x87008700870087008f008700590031, extendPacket76 0x50005000500050005000500150002, extendPacket76 0x48034803480348030483480320c10000⟩,
      ⟨extendPacket76 0x56005600560056005e005e00360031, extendPacket76 0xc000c000c000c000c000c00020002, extendPacket76 0x12121212121212124092409200000000⟩,
      ⟨extendPacket76 0x4e004e004e004e0046004600360031, extendPacket76 0xe000e000e000e000e000e00020002, extendPacket76 0x1e001e001e001e001e001e00000000⟩], [
      ⟨0, 1, extendPacket76 0x7a157a157a157a15581526153480546a⟩,
      ⟨0, 2, extendPacket76 0x68836883688368830e83420300000000⟩,
      ⟨0, 3, extendPacket76 0x2820282028202820282440221a10000⟩,
      ⟨0, 4, extendPacket76 0x2005414b⟩,
      ⟨1, 2, extendPacket76 0x509f509f509f509f461f401f140a0000⟩,
      ⟨1, 3, extendPacket76 0x101410141014101440140695140a0000⟩,
      ⟨1, 4, extendPacket76 0x146⟩,
      ⟨2, 3, extendPacket76 0x2880288028802880288028800000000⟩,
      ⟨3, 4, extendPacket76 0x1c00000⟩]⟩,
    ⟨8, [
      ⟨extendPacket76 0x3900390039003900390031008f0011, extendPacket76 0x110011001100110011001100030006, extendPacket76 0xa410a410a410a4120c1414134801441⟩,
      ⟨extendPacket76 0x7000700070007000f000700210026, extendPacket76 0x150015001500150015001500090009, extendPacket76 0x303030303030303048303031441140a⟩,
      ⟨extendPacket76 0xa600a600a600a600ae00ae0079004f, extendPacket76 0x160016001600160016001600110013, extendPacket76 0x18061806180618066006600620c1004b⟩,
      ⟨extendPacket76 0x5100510051005100510059008f0011, extendPacket76 0x190019001900190019001900030006, extendPacket76 0x11111111111111114411221100000000⟩,
      ⟨extendPacket76 0x4900490049004900490041008f0011, extendPacket76 0x1b001b001b001b001b001b00030006, extendPacket76 0x550055005500550055005500000000⟩], [
      ⟨0, 1, extendPacket76 0x59d759d759d759d765d762172080152b⟩,
      ⟨0, 2, extendPacket76 0x49c349c349c349c32403420300000000⟩,
      ⟨0, 3, extendPacket76 0x1c000000121000a⟩,
      ⟨0, 4, extendPacket76 0x2005414b⟩,
      ⟨1, 2, extendPacket76 0x12961296129612964497235600001467⟩,
      ⟨1, 3, extendPacket76 0x10141014101410144497235614001400⟩,
      ⟨1, 4, extendPacket76 0x1c001c001c001c001c001c000004007⟩,
      ⟨3, 4, extendPacket76 0x1c001c001c001c001c001c001c00000⟩]⟩,
    ⟨8, [
      ⟨extendPacket76 0x26002600260026002e002e00170017, extendPacket76 0x600060006000600060006000b000b, extendPacket76 0x180618061806180601860186004b410a⟩,
      ⟨extendPacket76 0x6800680068006800680068004f005e, extendPacket76 0x80008000800080008000800130015, extendPacket76 0x4c804c804c804c8007800780004b410a⟩,
      ⟨extendPacket76 0x210021002100210021002900170017, extendPacket76 0x1300130013001300130013000b000b, extendPacket76 0x50055005500550050505028500000000⟩,
      ⟨extendPacket76 0x1f001f001f001f0017001f00170017, extendPacket76 0x1700170017001700170017000b000b, extendPacket76 0x4830483048304830303048300000000⟩], [
      ⟨0, 1, extendPacket76 0x5c945c945c945c9407540216000041aa⟩,
      ⟨0, 2, extendPacket76 0xa970a970a970a97021704170000406a⟩,
      ⟨0, 3, extendPacket76 0x882088208820882034200000121406a⟩,
      ⟨0, 4, extendPacket76 0x85414b⟩,
      ⟨1, 2, extendPacket76 0x16151615161516150095015400000146⟩,
      ⟨1, 3, extendPacket76 0x4402440244024402048307c1000a01c0⟩,
      ⟨1, 4, extendPacket76 0x541654165416541604160417000a0146⟩,
      ⟨2, 4, extendPacket76 0x970097009700970217021600000000⟩,
      ⟨3, 4, extendPacket76 0x1c00000⟩]⟩,
    ⟨4, [
      ⟨extendPacket76 0xc900c900c900c900c900c1006f006f, extendPacket76 0xb000b000b000b000b000b00170017, extendPacket76 0x280528052805280528055005004b004b⟩,
      ⟨extendPacket76 0x6f006f006f006f006700c600370037, extendPacket76 0x1d001d001d001d001d001e000f000f, extendPacket76 0x208a208a208a208a0a0a1806004b004b⟩,
      ⟨extendPacket76 0xce00ce00ce00ce00d100d9006f006f, extendPacket76 0x1e001e001e001e0009000900170017, extendPacket76 0x60066006600660064411221100000000⟩,
      ⟨extendPacket76 0xb900b900b900b900de00b6006f006f, extendPacket76 0x1000100010001001c001400170017, extendPacket76 0x2a802a802a802a8060180a0a00000000⟩,
      ⟨extendPacket76 0xd100d100d100d100c600de006f006f, extendPacket76 0x9000900090009001e001c00170017, extendPacket76 0x44114411441144110606601800000000⟩,
      ⟨extendPacket76 0xd600d600d600d600c900c1006f006f, extendPacket76 0x1c001c001c001c000b000b00170017, extendPacket76 0x6180618061806180000000000000000⟩], [
      ⟨0, 1, extendPacket76 0x8150815081508156e176095000001c0⟩,
      ⟨0, 2, extendPacket76 0x429e429e429e429e2c1e521400000000⟩,
      ⟨0, 3, extendPacket76 0x2e942e942e942e94041600940121000a⟩,
      ⟨0, 4, extendPacket76 0x282028202820282280250020085414b⟩,
      ⟨1, 2, extendPacket76 0x46174617461746174497229600000000⟩,
      ⟨1, 3, extendPacket76 0xa00000a00e1⟩,
      ⟨1, 4, extendPacket76 0x449544954495449544972296000a4007⟩,
      ⟨2, 3, extendPacket76 0x2150215021502150095009e00000000⟩,
      ⟨3, 4, extendPacket76 0x970097009700970095009401c00000⟩]⟩]⟩

theorem packet76_ok : packet76.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet76 = true)

def block76 : Section.Block 4 1 := ⟨ledger2, packet76, ⟨packet76_ok⟩⟩

def extendPacket77 := widen 8 0 0

def packet77 : Section.Packet :=
  ⟨0, masks 8 0 [0x52, 0x54, 0xf8], 5, ![
    ⟨extendPacket77 0xf1, extendPacket77 0x5421⟩,
    ⟨extendPacket77 0x36, extendPacket77 0x1e0a⟩,
    ⟨extendPacket77 0x28, extendPacket77 0x7f90⟩,
    ⟨extendPacket77 0x50, extendPacket77 0x24⟩,
    ⟨extendPacket77 0x88, extendPacket77 0x7ec0⟩], [
    ⟨8, [
      ⟨extendPacket77 0x36, extendPacket77 0x2, extendPacket77 0xa0a⟩,
      ⟨extendPacket77 0x28, extendPacket77 0x4, extendPacket77 0x4c80⟩,
      ⟨extendPacket77 0x1e, extendPacket77 0x6, extendPacket77 0x4092⟩,
      ⟨extendPacket77 0x66, extendPacket77 0xa, extendPacket77 0x606⟩,
      ⟨extendPacket77 0x4e, extendPacket77 0xe, extendPacket77 0x1e⟩], [
      ⟨0, 1, extendPacket77 0x4650⟩,
      ⟨0, 2, extendPacket77 0x624⟩,
      ⟨1, 2, extendPacket77 0x888⟩,
      ⟨1, 3, extendPacket77 0x459⟩,
      ⟨2, 3, extendPacket77 0x277⟩]⟩,
    ⟨8, [
      ⟨extendPacket77 0xa1, extendPacket77 0x9, extendPacket77 0x5005⟩,
      ⟨extendPacket77 0x89, extendPacket77 0xd, extendPacket77 0x2094⟩,
      ⟨extendPacket77 0x79, extendPacket77 0x11, extendPacket77 0x20c1⟩,
      ⟨extendPacket77 0x51, extendPacket77 0x15, extendPacket77 0x5050⟩], [
      ⟨0, 2, extendPacket77 0x54a4⟩,
      ⟨0, 3, extendPacket77 0x5451⟩,
      ⟨0, 4, extendPacket77 0x5481⟩,
      ⟨1, 2, extendPacket77 0x601⟩,
      ⟨1, 3, extendPacket77 0x601⟩,
      ⟨1, 4, extendPacket77 0x601⟩,
      ⟨2, 3, extendPacket77 0x22f7⟩,
      ⟨2, 4, extendPacket77 0x22d2⟩]⟩,
    ⟨4, [
      ⟨extendPacket77 0x88, extendPacket77 0x10, extendPacket77 0x4c80⟩,
      ⟨extendPacket77 0x4f, extendPacket77 0x13, extendPacket77 0x483⟩,
      ⟨extendPacket77 0xc7, extendPacket77 0x3, extendPacket77 0x4803⟩], [
      ⟨0, 1, extendPacket77 0x4c50⟩,
      ⟨0, 4, extendPacket77 0x4081⟩,
      ⟨1, 4, extendPacket77 0x882⟩]⟩,
    ⟨4, [
      ⟨extendPacket77 0x29, extendPacket77 0x19, extendPacket77 0x2244⟩,
      ⟨extendPacket77 0x1, extendPacket77 0x1d, extendPacket77 0x55⟩,
      ⟨extendPacket77 0xd9, extendPacket77 0x5, extendPacket77 0x2211⟩], [
      ⟨0, 2, extendPacket77 0x4a6⟩,
      ⟨0, 3, extendPacket77 0x453⟩,
      ⟨0, 4, extendPacket77 0x483⟩,
      ⟨1, 2, extendPacket77 0x601⟩,
      ⟨1, 3, extendPacket77 0x601⟩,
      ⟨1, 4, extendPacket77 0x601⟩,
      ⟨2, 3, extendPacket77 0x2075⟩,
      ⟨2, 4, extendPacket77 0x2050⟩]⟩,
    ⟨4, [
      ⟨extendPacket77 0x1f, extendPacket77 0x1b, extendPacket77 0x2409⟩,
      ⟨extendPacket77 0x97, extendPacket77 0xb, extendPacket77 0x4209⟩,
      ⟨extendPacket77 0x78, extendPacket77 0xc, extendPacket77 0x6600⟩], [
      ⟨0, 1, extendPacket77 0x4650⟩,
      ⟨0, 2, extendPacket77 0x6482⟩,
      ⟨0, 4, extendPacket77 0x483⟩,
      ⟨1, 2, extendPacket77 0x2080⟩,
      ⟨1, 4, extendPacket77 0x288⟩,
      ⟨2, 4, extendPacket77 0x2202⟩]⟩,
    ⟨4, [
      ⟨extendPacket77 0x96, extendPacket77 0x16, extendPacket77 0x1212⟩,
      ⟨extendPacket77 0xef, extendPacket77 0x7, extendPacket77 0x1111⟩,
      ⟨extendPacket77 0x67, extendPacket77 0x17, extendPacket77 0x303⟩], [
      ⟨0, 1, extendPacket77 0x252⟩,
      ⟨0, 2, extendPacket77 0xd0⟩,
      ⟨0, 4, extendPacket77 0x1083⟩,
      ⟨2, 4, extendPacket77 0x110⟩]⟩,
    ⟨4, [
      ⟨extendPacket77 0xc6, extendPacket77 0x1e, extendPacket77 0x606⟩,
      ⟨extendPacket77 0xd8, extendPacket77 0x18, extendPacket77 0x6600⟩,
      ⟨extendPacket77 0xee, extendPacket77 0x1a, extendPacket77 0x6006⟩], [
      ⟨0, 1, extendPacket77 0x4650⟩,
      ⟨0, 2, extendPacket77 0x624⟩,
      ⟨1, 2, extendPacket77 0x2202⟩,
      ⟨2, 3, extendPacket77 0x25⟩]⟩]⟩

theorem packet77_ok : packet77.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet77 = true)

def block77 : Section.Block 4 1 := ⟨ledger1, packet77, ⟨packet77_ok⟩⟩

def extendPacket78 := widen 8 0 0

def packet78 : Section.Packet :=
  ⟨0, masks 8 0 [0xd3, 0xd5, 0x18], 5, ![
    ⟨extendPacket78 0x39, extendPacket78 0x2ac1⟩,
    ⟨extendPacket78 0x3e, extendPacket78 0x618a⟩,
    ⟨extendPacket78 0x20, extendPacket78 0x10⟩,
    ⟨extendPacket78 0x98, extendPacket78 0x7ec4⟩,
    ⟨extendPacket78 0xc0, extendPacket78 0x160⟩], [
    ⟨8, [
      ⟨extendPacket78 0x39, extendPacket78 0x1, extendPacket78 0x2a80⟩,
      ⟨extendPacket78 0x3e, extendPacket78 0x2, extendPacket78 0x208a⟩,
      ⟨extendPacket78 0x19, extendPacket78 0x5, extendPacket78 0x891⟩,
      ⟨extendPacket78 0x1e, extendPacket78 0x6, extendPacket78 0x4092⟩,
      ⟨extendPacket78 0x81, extendPacket78 0xd, extendPacket78 0x4411⟩,
      ⟨extendPacket78 0x86, extendPacket78 0xe, extendPacket78 0x618⟩], [
      ⟨0, 1, extendPacket78 0x6204⟩,
      ⟨0, 2, extendPacket78 0xa00⟩,
      ⟨0, 3, extendPacket78 0x601⟩,
      ⟨1, 2, extendPacket78 0xa⟩,
      ⟨1, 3, extendPacket78 0x4408⟩]⟩,
    ⟨4, [
      ⟨extendPacket78 0x27, extendPacket78 0x7, extendPacket78 0x4242⟩,
      ⟨extendPacket78 0x41, extendPacket78 0x1d, extendPacket78 0x55⟩,
      ⟨extendPacket78 0x46, extendPacket78 0x1e, extendPacket78 0x1e⟩,
      ⟨extendPacket78 0xd9, extendPacket78 0x15, extendPacket78 0x2211⟩,
      ⟨extendPacket78 0xde, extendPacket78 0x16, extendPacket78 0x6018⟩], [
      ⟨0, 1, extendPacket78 0x6326⟩,
      ⟨0, 3, extendPacket78 0x65⟩,
      ⟨0, 4, extendPacket78 0x342⟩,
      ⟨1, 3, extendPacket78 0x6f⟩,
      ⟨1, 4, extendPacket78 0x4006⟩]⟩,
    ⟨4, [
      ⟨extendPacket78 0x61, extendPacket78 0x19, extendPacket78 0x505⟩,
      ⟨extendPacket78 0x66, extendPacket78 0x1a, extendPacket78 0x606⟩,
      ⟨extendPacket78 0x58, extendPacket78 0x18, extendPacket78 0x780⟩,
      ⟨extendPacket78 0x5f, extendPacket78 0x1b, extendPacket78 0x483⟩], [
      ⟨0, 1, extendPacket78 0x43c3⟩,
      ⟨0, 3, extendPacket78 0x4006⟩,
      ⟨1, 3, extendPacket78 0x65⟩]⟩,
    ⟨4, [
      ⟨extendPacket78 0xa1, extendPacket78 0x9, extendPacket78 0x5005⟩,
      ⟨extendPacket78 0xa6, extendPacket78 0xa, extendPacket78 0x1806⟩,
      ⟨extendPacket78 0x78, extendPacket78 0x1c, extendPacket78 0x4c80⟩,
      ⟨extendPacket78 0x7f, extendPacket78 0x1f, extendPacket78 0x483⟩], [
      ⟨0, 1, extendPacket78 0x8e7⟩,
      ⟨0, 2, extendPacket78 0x805⟩,
      ⟨0, 3, extendPacket78 0x5406⟩,
      ⟨0, 4, extendPacket78 0x805⟩,
      ⟨1, 2, extendPacket78 0x4006⟩,
      ⟨1, 3, extendPacket78 0x1465⟩,
      ⟨1, 4, extendPacket78 0x4006⟩]⟩,
    ⟨4, [
      ⟨extendPacket78 0x7, extendPacket78 0x3, extendPacket78 0x942⟩,
      ⟨extendPacket78 0xb8, extendPacket78 0xc, extendPacket78 0x8c4⟩,
      ⟨extendPacket78 0xbf, extendPacket78 0xf, extendPacket78 0x186⟩], [
      ⟨0, 1, extendPacket78 0x4884⟩,
      ⟨0, 2, extendPacket78 0x860⟩,
      ⟨0, 3, extendPacket78 0x4866⟩,
      ⟨1, 2, extendPacket78 0x122⟩,
      ⟨1, 3, extendPacket78 0x147⟩]⟩]⟩

end Levine.ChartWalshPrice.SignedPivot4_1
