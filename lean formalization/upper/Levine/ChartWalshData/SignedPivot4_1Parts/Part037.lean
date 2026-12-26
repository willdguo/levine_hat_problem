import Levine.ChartWalshData.SignedPivot4_1Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem packet113_ok : packet113.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet113 = true)

def block113 : Section.Block 4 1 := ⟨ledger2, packet113, ⟨packet113_ok⟩⟩

def extendPacket114 := widen 8 0 0

def packet114 : Section.Packet :=
  ⟨0, masks 8 0 [0x3, 0xa8], 6, ![
    ⟨extendPacket114 0x6b, extendPacket114 0x4c83⟩,
    ⟨extendPacket114 0xe4, extendPacket114 0x7908⟩,
    ⟨extendPacket114 0x10, extendPacket114 0x4⟩,
    ⟨extendPacket114 0x28, extendPacket114 0x7f90⟩,
    ⟨extendPacket114 0x40, extendPacket114 0x20⟩,
    ⟨extendPacket114 0x88, extendPacket114 0x7ec0⟩], [
    ⟨8, [
      ⟨extendPacket114 0x8f, extendPacket114 0x3, extendPacket114 0x208a⟩,
      ⟨extendPacket114 0x7b, extendPacket114 0x5, extendPacket114 0x4803⟩,
      ⟨extendPacket114 0xcc, extendPacket114 0xa, extendPacket114 0x618⟩,
      ⟨extendPacket114 0x88, extendPacket114 0x20, extendPacket114 0x2a80⟩,
      ⟨extendPacket114 0xcb, extendPacket114 0x29, extendPacket114 0x4411⟩], [
      ⟨0, 1, extendPacket114 0x2d9a⟩,
      ⟨0, 2, extendPacket114 0x4803⟩,
      ⟨0, 3, extendPacket114 0x4b99⟩,
      ⟨0, 5, extendPacket114 0x4e01⟩,
      ⟨1, 3, extendPacket114 0xad8⟩,
      ⟨1, 5, extendPacket114 0x2191⟩,
      ⟨3, 5, extendPacket114 0x399⟩]⟩,
    ⟨8, [
      ⟨extendPacket114 0x6b, extendPacket114 0x1, extendPacket114 0x483⟩,
      ⟨extendPacket114 0x53, extendPacket114 0xd, extendPacket114 0x303⟩,
      ⟨extendPacket114 0x7c, extendPacket114 0x26, extendPacket114 0x780⟩], [
      ⟨0, 1, extendPacket114 0x480⟩,
      ⟨0, 2, extendPacket114 0x483⟩,
      ⟨0, 3, extendPacket114 0xbc3⟩,
      ⟨0, 5, extendPacket114 0xc08⟩,
      ⟨1, 3, extendPacket114 0xbc0⟩,
      ⟨1, 5, extendPacket114 0x990⟩,
      ⟨3, 5, extendPacket114 0x281⟩]⟩,
    ⟨8, [
      ⟨extendPacket114 0x2b, extendPacket114 0x11, extendPacket114 0x483⟩,
      ⟨extendPacket114 0x13, extendPacket114 0x1d, extendPacket114 0x303⟩,
      ⟨extendPacket114 0x2c, extendPacket114 0x32, extendPacket114 0x780⟩], [
      ⟨0, 1, extendPacket114 0x480⟩,
      ⟨0, 2, extendPacket114 0x88b⟩,
      ⟨0, 3, extendPacket114 0xbc3⟩,
      ⟨0, 5, extendPacket114 0xc08⟩,
      ⟨1, 2, extendPacket114 0x941⟩,
      ⟨1, 3, extendPacket114 0xbc0⟩,
      ⟨1, 5, extendPacket114 0x990⟩,
      ⟨2, 3, extendPacket114 0x281⟩,
      ⟨3, 5, extendPacket114 0x281⟩]⟩,
    ⟨8, [
      ⟨extendPacket114 0x3b, extendPacket114 0x15, extendPacket114 0x4803⟩,
      ⟨extendPacket114 0x44, extendPacket114 0x2a, extendPacket114 0x4848⟩,
      ⟨extendPacket114 0x47, extendPacket114 0x33, extendPacket114 0x4b⟩], [
      ⟨0, 1, extendPacket114 0x491b⟩,
      ⟨0, 2, extendPacket114 0x4803⟩,
      ⟨0, 3, extendPacket114 0x43c0⟩,
      ⟨0, 4, extendPacket114 0x4088⟩,
      ⟨0, 5, extendPacket114 0x42db⟩,
      ⟨1, 3, extendPacket114 0x888⟩,
      ⟨1, 4, extendPacket114 0x859⟩,
      ⟨1, 5, extendPacket114 0x990⟩,
      ⟨3, 5, extendPacket114 0x1c9⟩,
      ⟨4, 5, extendPacket114 0xd1⟩]⟩,
    ⟨8, [
      ⟨extendPacket114 0x28, extendPacket114 0x8, extendPacket114 0x780⟩,
      ⟨extendPacket114 0x6c, extendPacket114 0x22, extendPacket114 0x780⟩], [
      ⟨0, 1, extendPacket114 0x480⟩,
      ⟨0, 3, extendPacket114 0xc08⟩,
      ⟨0, 5, extendPacket114 0xc08⟩,
      ⟨1, 3, extendPacket114 0xbc0⟩,
      ⟨1, 5, extendPacket114 0x990⟩,
      ⟨3, 5, extendPacket114 0x281⟩]⟩,
    ⟨8, [
      ⟨extendPacket114 0x43, extendPacket114 0x9, extendPacket114 0x303⟩,
      ⟨extendPacket114 0x7, extendPacket114 0x23, extendPacket114 0x303⟩], [
      ⟨0, 1, extendPacket114 0x3⟩,
      ⟨0, 3, extendPacket114 0x88b⟩,
      ⟨0, 5, extendPacket114 0x88b⟩,
      ⟨1, 3, extendPacket114 0xbc0⟩,
      ⟨1, 5, extendPacket114 0x990⟩,
      ⟨3, 5, extendPacket114 0x281⟩]⟩,
    ⟨8, [
      ⟨extendPacket114 0x3, extendPacket114 0x19, extendPacket114 0x303⟩,
      ⟨extendPacket114 0x17, extendPacket114 0x27, extendPacket114 0x303⟩], [
      ⟨0, 1, extendPacket114 0x3⟩,
      ⟨0, 2, extendPacket114 0x88b⟩,
      ⟨0, 3, extendPacket114 0x88b⟩,
      ⟨0, 4, extendPacket114 0x88b⟩,
      ⟨0, 5, extendPacket114 0x88b⟩,
      ⟨1, 2, extendPacket114 0x941⟩,
      ⟨1, 3, extendPacket114 0xbc0⟩,
      ⟨1, 4, extendPacket114 0x941⟩,
      ⟨1, 5, extendPacket114 0x990⟩,
      ⟨2, 3, extendPacket114 0x281⟩,
      ⟨3, 4, extendPacket114 0x281⟩,
      ⟨3, 5, extendPacket114 0x281⟩]⟩,
    ⟨8, [
      ⟨extendPacket114 0x2f, extendPacket114 0x2b, extendPacket114 0x4c8⟩,
      ⟨extendPacket114 0x3c, extendPacket114 0x36, extendPacket114 0x4c8⟩], [
      ⟨0, 1, extendPacket114 0x118⟩,
      ⟨0, 2, extendPacket114 0xc08⟩,
      ⟨0, 3, extendPacket114 0xf40⟩,
      ⟨0, 4, extendPacket114 0xc08⟩,
      ⟨0, 5, extendPacket114 0xad8⟩,
      ⟨1, 2, extendPacket114 0x859⟩,
      ⟨1, 3, extendPacket114 0x888⟩,
      ⟨1, 4, extendPacket114 0x859⟩,
      ⟨1, 5, extendPacket114 0x990⟩,
      ⟨2, 5, extendPacket114 0xd1⟩,
      ⟨3, 5, extendPacket114 0x1c9⟩,
      ⟨4, 5, extendPacket114 0xd1⟩]⟩,
    ⟨8, [
      ⟨extendPacket114 0x54, extendPacket114 0x2e, extendPacket114 0x4848⟩,
      ⟨extendPacket114 0x57, extendPacket114 0x37, extendPacket114 0x4848⟩], [
      ⟨0, 1, extendPacket114 0x118⟩,
      ⟨0, 3, extendPacket114 0x43c0⟩,
      ⟨0, 4, extendPacket114 0x4088⟩,
      ⟨0, 5, extendPacket114 0xad8⟩,
      ⟨1, 3, extendPacket114 0x888⟩,
      ⟨1, 4, extendPacket114 0x859⟩,
      ⟨1, 5, extendPacket114 0x990⟩,
      ⟨3, 5, extendPacket114 0x1c9⟩,
      ⟨4, 5, extendPacket114 0xd1⟩]⟩]⟩

theorem packet114_ok : packet114.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet114 = true)

def block114 : Section.Block 4 1 := ⟨ledger1, packet114, ⟨packet114_ok⟩⟩

def extendPacket115 := widen 8 2 0

def packet115 : Section.Packet :=
  ⟨2, masks 8 2 [0x3000600060003, 0xb800b800f800ed], 6, ![
    ⟨extendPacket115 0x6b00b900b9006b, extendPacket115 0x4c832b812b814c83⟩,
    ⟨extendPacket115 0xe40036003600e4, extendPacket115 0x79081e0a1e0a7908⟩,
    ⟨extendPacket115 0x18001800180010, extendPacket115 0x7f847f847f840004⟩,
    ⟨extendPacket115 0x28002800280028, extendPacket115 0x7f907f907f907f90⟩,
    ⟨extendPacket115 0x40004000480048, extendPacket115 0x2000207fa07fa0⟩,
    ⟨extendPacket115 0x88008800880088, extendPacket115 0x7ec07ec07ec07ec0⟩], [
    ⟨8, [
      ⟨extendPacket115 0xcc008f008f006b, extendPacket115 0xa000300030001, extendPacket115 0x618208a208a4c80⟩,
      ⟨extendPacket115 0x2b001800180028, extendPacket115 0x11000400040008, extendPacket115 0x40a1618061807800⟩,
      ⟨extendPacket115 0x58002e002e00cc, extendPacket115 0x1400060006000a, extendPacket115 0x6180018601860618⟩,
      ⟨extendPacket115 0x33001e001e00ac, extendPacket115 0x15000a000a0012, extendPacket115 0x21214092409202a8⟩,
      ⟨extendPacket115 0x3000600060084, extendPacket115 0x19000e000e001a, extendPacket115 0x33001e001e3030⟩,
      ⟨extendPacket115 0x1b008f008f006b, extendPacket115 0x1d000300030001, extendPacket115 0x33000000000000⟩,
      ⟨extendPacket115 0x5c008f008f006b, extendPacket115 0x2e000300030001, extendPacket115 0x618000000000000⟩], [
      ⟨0, 1, extendPacket115 0x28d4214a214a0480⟩,
      ⟨0, 2, extendPacket115 0x4d4a220222020000⟩,
      ⟨0, 3, extendPacket115 0x28202824408⟩,
      ⟨0, 4, extendPacket115 0x888⟩,
      ⟨0, 5, extendPacket115 0x480000000000000⟩,
      ⟨1, 2, extendPacket115 0x888420942090000⟩,
      ⟨1, 3, extendPacket115 0x28802880888⟩,
      ⟨1, 4, extendPacket115 0x3888⟩,
      ⟨1, 5, extendPacket115 0x11c000000000000⟩,
      ⟨2, 3, extendPacket115 0x405440740000⟩,
      ⟨2, 5, extendPacket115 0x281000000000000⟩,
      ⟨3, 4, extendPacket115 0x270⟩,
      ⟨3, 5, extendPacket115 0x11c000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket115 0x6b00280028008f, extendPacket115 0x1000800080003, extendPacket115 0x48034b0034803003⟩,
      ⟨extendPacket115 0x8f0076007e0043, extendPacket115 0x3001200120009, extendPacket115 0x208a0a0a208a1111⟩,
      ⟨extendPacket115 0x5b006e00660023, extendPacket115 0xd001600160011, extendPacket115 0x891018606062121⟩,
      ⟨extendPacket115 0x94005e0056000b, extendPacket115 0x1e001a001a0019, extendPacket115 0x6018409212120033⟩,
      ⟨extendPacket115 0x6b0046004e008f, extendPacket115 0x1001e001e0003, extendPacket115 0x1e001e0000⟩], [
      ⟨0, 1, extendPacket115 0x611e0bc020800003⟩,
      ⟨0, 2, extendPacket115 0x49c9034202820000⟩,
      ⟨0, 3, extendPacket115 0x48d50942220201ca⟩,
      ⟨0, 4, extendPacket115 0x40880bc0208001ca⟩,
      ⟨1, 2, extendPacket115 0x2089420904890000⟩,
      ⟨1, 3, extendPacket115 0x205c028804891140⟩,
      ⟨1, 4, extendPacket115 0x205c000014002140⟩,
      ⟨2, 3, extendPacket115 0xd500f50000⟩,
      ⟨2, 4, extendPacket115 0x408100000000⟩,
      ⟨3, 4, extendPacket115 0xd50000000000f1⟩]⟩,
    ⟨8, [
      ⟨extendPacket115 0x34003600360053, extendPacket115 0x3600020002000d, extendPacket115 0x30481e001e002112⟩,
      ⟨extendPacket115 0x5f00a100a10033, extendPacket115 0x37000500050015, extendPacket115 0x1089500550052121⟩,
      ⟨extendPacket115 0x9300910091001b, extendPacket115 0x3d00090009001d, extendPacket115 0x2211441144110033⟩,
      ⟨extendPacket115 0x1c008900890053, extendPacket115 0x3e000d000d000d, extendPacket115 0x2d00a140a140000⟩], [
      ⟨0, 1, extendPacket115 0x31c91e001e000000⟩,
      ⟨0, 2, extendPacket115 0x3480c010c010000⟩,
      ⟨0, 3, extendPacket115 0x85d0c010c0101c9⟩,
      ⟨0, 4, extendPacket115 0x1ca⟩,
      ⟨0, 5, extendPacket115 0x888000000000000⟩,
      ⟨1, 2, extendPacket115 0x281120112010000⟩,
      ⟨1, 3, extendPacket115 0x28d4060106012140⟩,
      ⟨1, 4, extendPacket115 0x2140⟩,
      ⟨1, 5, extendPacket115 0x994000000000000⟩,
      ⟨2, 3, extendPacket115 0x405440740000⟩,
      ⟨3, 4, extendPacket115 0xf1⟩,
      ⟨3, 5, extendPacket115 0x1c9000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket115 0x2800c90088007b, extendPacket115 0x8001d00200005, extendPacket115 0x550022112a800483⟩,
      ⟨extendPacket115 0x43008e00070058, extendPacket115 0x9002e00230014, extendPacket115 0x111160180a410780⟩,
      ⟨extendPacket115 0xcb007100290007, extendPacket115 0x29003100250023, extendPacket115 0x4411414120c10303⟩,
      ⟨extendPacket115 0x2800470088007b, extendPacket115 0x8003300200005, extendPacket115 0x34800000000⟩], [
      ⟨0, 1, extendPacket115 0x18d423c80af50003⟩,
      ⟨0, 2, extendPacket115 0x34840812403088b⟩,
      ⟨0, 3, extendPacket115 0xd500000348⟩,
      ⟨0, 4, extendPacket115 0x220200000c08⟩,
      ⟨0, 5, extendPacket115 0x4e01231705b6088b⟩,
      ⟨1, 2, extendPacket115 0x420900000941⟩,
      ⟨1, 3, extendPacket115 0x25d00000281⟩,
      ⟨1, 4, extendPacket115 0x25d00000941⟩,
      ⟨1, 5, extendPacket115 0x99400d500f509b0⟩,
      ⟨2, 3, extendPacket115 0x408100000281⟩,
      ⟨2, 4, extendPacket115 0x408100000000⟩,
      ⟨2, 5, extendPacket115 0x1c00000⟩,
      ⟨3, 4, extendPacket115 0xd500000281⟩,
      ⟨3, 5, extendPacket115 0x11c011500000281⟩]⟩,
    ⟨8, [
      ⟨extendPacket115 0x880069001f0088, extendPacket115 0x20003500270020, extendPacket115 0x4c80280524094c80⟩,
      ⟨extendPacket115 0x74005f0019007c, extendPacket115 0x26003700290026, extendPacket115 0x48483480221104c8⟩,
      ⟨extendPacket115 0x2c005900960044, extendPacket115 0x320039002a002a, extendPacket115 0x4c8089106184848⟩,
      ⟨extendPacket115 0x880041001f0088, extendPacket115 0x20003d00270020, extendPacket115 0x141400000000⟩], [
      ⟨0, 1, extendPacket115 0x4c80208022fd4c80⟩,
      ⟨0, 2, extendPacket115 0x40880c0124030c08⟩,
      ⟨0, 3, extendPacket115 0xc0120754088⟩,
      ⟨0, 4, extendPacket115 0xc08000000000000⟩,
      ⟨0, 5, extendPacket115 0x888000000000888⟩,
      ⟨1, 2, extendPacket115 0x888000004890879⟩,
      ⟨1, 3, extendPacket115 0x1400047c0888⟩,
      ⟨1, 4, extendPacket115 0x85d000000000000⟩,
      ⟨1, 5, extendPacket115 0x9940000000009b0⟩,
      ⟨2, 3, extendPacket115 0xd500000000⟩,
      ⟨2, 5, extendPacket115 0x1c90000000000f1⟩,
      ⟨3, 5, extendPacket115 0x1c9⟩,
      ⟨4, 5, extendPacket115 0xd5000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket115 0x440088007900cb, extendPacket115 0x2a002000310029, extendPacket115 0x18182a8020c14411⟩,
      ⟨extendPacket115 0x2f0007004f0054, extendPacket115 0x2b00230033002e, extendPacket115 0x10890a4134805050⟩,
      ⟨extendPacket115 0x8b00290061004f, extendPacket115 0x39002500350033, extendPacket115 0x89120c114411441⟩], [
      ⟨0, 1, extendPacket115 0x191d0ad520805481⟩,
      ⟨0, 2, extendPacket115 0x240304834800⟩,
      ⟨0, 3, extendPacket115 0x11c000000000fb1⟩,
      ⟨0, 4, extendPacket115 0x85d000000000dc1⟩,
      ⟨0, 5, extendPacket115 0x59605b60270⟩,
      ⟨1, 2, extendPacket115 0x14001801⟩,
      ⟨1, 3, extendPacket115 0xd50000000018f0⟩,
      ⟨1, 4, extendPacket115 0x1801⟩,
      ⟨1, 5, extendPacket115 0xd500000000⟩,
      ⟨2, 3, extendPacket115 0xf1⟩,
      ⟨2, 5, extendPacket115 0x1c001c000f1⟩,
      ⟨3, 4, extendPacket115 0xd5000000000000⟩,
      ⟨3, 5, extendPacket115 0x1c9⟩,
      ⟨4, 5, extendPacket115 0x1c9⟩]⟩,
    ⟨8, [
      ⟨extendPacket115 0x18001f0048005f, extendPacket115 0x4002700100037, extendPacket115 0x78024095500004b⟩,
      ⟨extendPacket115 0x6c001900310083, extendPacket115 0x22002900210039, extendPacket115 0x780221155000033⟩,
      ⟨extendPacket115 0x1800960048000c, extendPacket115 0x4002a0010003a, extendPacket115 0x61800000078⟩], [
      ⟨0, 1, extendPacket115 0x48022dd1400013b⟩,
      ⟨0, 2, extendPacket115 0xc0824034402088b⟩,
      ⟨0, 3, extendPacket115 0x205500000afb⟩,
      ⟨0, 4, extendPacket115 0x1c00138⟩,
      ⟨0, 5, extendPacket115 0xc08000005b60af8⟩,
      ⟨1, 2, extendPacket115 0xbc0048900000879⟩,
      ⟨1, 3, extendPacket115 0x45c00000879⟩,
      ⟨1, 4, extendPacket115 0x140000f1⟩,
      ⟨1, 5, extendPacket115 0x9940000140009b0⟩,
      ⟨2, 4, extendPacket115 0x40810000⟩,
      ⟨2, 5, extendPacket115 0x2810000408100f1⟩,
      ⟨3, 5, extendPacket115 0x1c9⟩]⟩,
    ⟨8, [
      ⟨extendPacket115 0x730058002f0048, extendPacket115 0x50014002b0010, extendPacket115 0x303550014410780⟩,
      ⟨extendPacket115 0x700310001006c, extendPacket115 0x230021002d0022, extendPacket115 0x303550014410780⟩], [
      ⟨0, 1, extendPacket115 0x3140000f50480⟩,
      ⟨0, 2, extendPacket115 0x88b45c204830000⟩,
      ⟨0, 4, extendPacket115 0x1c000000c08⟩,
      ⟨0, 5, extendPacket115 0x88b059605b60c08⟩,
      ⟨1, 2, extendPacket115 0xbc0140014000000⟩,
      ⟨1, 3, extendPacket115 0x281⟩,
      ⟨1, 4, extendPacket115 0x140000000941⟩,
      ⟨1, 5, extendPacket115 0x994140000f509b0⟩,
      ⟨2, 4, extendPacket115 0x408100000000⟩,
      ⟨2, 5, extendPacket115 0x281408101c00000⟩,
      ⟨3, 4, extendPacket115 0x281⟩,
      ⟨3, 5, extendPacket115 0x281⟩]⟩,
    ⟨8, [
      ⟨extendPacket115 0x1f002f00570017, extendPacket115 0x27002b00370027, extendPacket115 0x4b14410a41004b⟩,
      ⟨extendPacket115 0x4700010049002f, extendPacket115 0x33002d003d002b, extendPacket115 0x4b14410a41004b⟩], [
      ⟨0, 1, extendPacket115 0xd50af50000⟩,
      ⟨0, 2, extendPacket115 0x88b04830000088b⟩,
      ⟨0, 3, extendPacket115 0xe83088b⟩,
      ⟨0, 4, extendPacket115 0x88b000000000000⟩,
      ⟨0, 5, extendPacket115 0x888059605b60888⟩,
      ⟨1, 2, extendPacket115 0x888140000000879⟩,
      ⟨1, 3, extendPacket115 0x888⟩,
      ⟨1, 4, extendPacket115 0x85d000000000000⟩,
      ⟨1, 5, extendPacket115 0x99400d500f509b0⟩,
      ⟨2, 5, extendPacket115 0x1c901c0000000f1⟩,
      ⟨3, 5, extendPacket115 0x1c001c9⟩,
      ⟨4, 5, extendPacket115 0xd5000000000000⟩]⟩,
    ⟨4, [
      ⟨extendPacket115 0x8c00ce00c10024, extendPacket115 0x1a003e001d0032, extendPacket115 0x618601844113048⟩,
      ⟨extendPacket115 0x400bf0051001c, extendPacket115 0x3a000f0039003e, extendPacket115 0x60180198441104c8⟩,
      ⟨extendPacket115 0x97006800c6009f, extendPacket115 0x70018003e0007, extendPacket115 0x4209618006183480⟩,
      ⟨extendPacket115 0xbf00ce00df0024, extendPacket115 0xf003e00170032, extendPacket115 0x208a000024090000⟩,
      ⟨extendPacket115 0xcf00ce00d90024, extendPacket115 0x13003e00190032, extendPacket115 0x483000022110000⟩], [
      ⟨0, 1, extendPacket115 0x28d423c822fd3000⟩,
      ⟨0, 2, extendPacket115 0x4b4b214020800888⟩,
      ⟨0, 3, extendPacket115 0x4d4a045620750c08⟩,
      ⟨0, 4, extendPacket115 0x4803034200000480⟩,
      ⟨0, 5, extendPacket115 0x4800279404830c08⟩,
      ⟨1, 2, extendPacket115 0x2801408106013879⟩,
      ⟨1, 3, extendPacket115 0x8880000047c0888⟩,
      ⟨1, 4, extendPacket115 0x2801025d00003000⟩,
      ⟨1, 5, extendPacket115 0x291d0288028839b0⟩,
      ⟨2, 3, extendPacket115 0x281000000000000⟩,
      ⟨2, 4, extendPacket115 0x281000000000000⟩,
      ⟨2, 5, extendPacket115 0x4081408100f1⟩,
      ⟨3, 4, extendPacket115 0xd500000000⟩,
      ⟨3, 5, extendPacket115 0x11c0115000001c9⟩]⟩]⟩

theorem packet115_ok : packet115.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet115 = true)

def block115 : Section.Block 4 1 := ⟨ledger1, packet115, ⟨packet115_ok⟩⟩

def extendPacket116 := widen 8 3 0

def packet116 : Section.Packet :=
  ⟨3, masks 8 3 [0x30003000300030006000600030003, 0xd800d800d800d8009b00db009d00c8], 6, ![
    ⟨extendPacket116 0x6b006b006b006b00b900b9006b006b, extendPacket116 0x4c834c834c834c832b812b814c834c83⟩,
    ⟨extendPacket116 0xe400e400e400e40036003600e400e4, extendPacket116 0x79087908790879081e0a1e0a79087908⟩,
    ⟨extendPacket116 0x180018001800180018001800180010, extendPacket116 0x7f847f847f847f847f847f847f840004⟩,
    ⟨extendPacket116 0x200020002000200020002000200020, extendPacket116 0x100010001000100010001000100010⟩,
    ⟨extendPacket116 0x480048004800480040004800400048, extendPacket116 0x7fa07fa07fa07fa000207fa000207fa0⟩,
    ⟨extendPacket116 0x880088008800880088008800880088, extendPacket116 0x7ec07ec07ec07ec07ec07ec07ec07ec0⟩], [
    ⟨8, [
      ⟨extendPacket116 0x6b006b006b006b00360036006b006b, extendPacket116 0x10001000100010002000200010001, extendPacket116 0x4803480348034803140a140a48034803⟩,
      ⟨extendPacket116 0x18001800180018008f008f008f004b, extendPacket116 0x40004000400040003000300030009, extendPacket116 0x7800780078007803003300330030891⟩,
      ⟨extendPacket116 0x4b004b004b004b00a100a1001800c4, extendPacket116 0x9000900090009000500050004000a, extendPacket116 0x8910891089108915005500507806018⟩,
      ⟨extendPacket116 0xc400c400c400c40099009900c40048, extendPacket116 0xa000a000a000a00090009000a0010, extendPacket116 0x60186018601860182211221160180780⟩,
      ⟨extendPacket116 0x230023002300230016001600530023, extendPacket116 0x11001100110011000a000a000d0011, extendPacket116 0x21212121212121211212121211112121⟩,
      ⟨extendPacket116 0x300030003000300810081000b0003, extendPacket116 0x19001900190019000d000d00190019, extendPacket116 0x330033003300334411441108910033⟩,
      ⟨extendPacket116 0x8c008c008c008c000e000e009c008c, extendPacket116 0x1a001a001a001a000e000e001e001a, extendPacket116 0x618061806180618001e001e06180618⟩], [
      ⟨0, 1, extendPacket116 0x646464646464646422c722e764476460⟩,
      ⟨0, 2, extendPacket116 0xc080c080c080c080446046601c90000⟩,
      ⟨0, 3, extendPacket116 0x44ee44ee44ee44ee22022202440844ea⟩,
      ⟨0, 4, extendPacket116 0xdc20dc20dc20dc200000000044501ca⟩,
      ⟨1, 2, extendPacket116 0xbc00bc00bc00bc014cf14ef12080000⟩,
      ⟨1, 3, extendPacket116 0x2801280128012801164d166d39412801⟩,
      ⟨1, 4, extendPacket116 0x29c829c829c829c800000000084d2208⟩,
      ⟨2, 3, extendPacket116 0x2810281028102814044406402810000⟩,
      ⟨2, 4, extendPacket116 0x2810281028102810000000002810000⟩,
      ⟨3, 4, extendPacket116 0xe500e500e500e50000000000000260⟩]⟩,
    ⟨8, [
      ⟨extendPacket116 0xac00ac00ac00ac005600c90033008f, extendPacket116 0x12001200120012001a001d00150003, extendPacket116 0x2a802a802a802a81212221133000483⟩,
      ⟨extendPacket116 0x8800880088008800c1004600840013, extendPacket116 0x20002000200020001d001e001a001d, extendPacket116 0x660066006600660044110c1278000303⟩,
      ⟨extendPacket116 0x74007400740074004e00880088007c, extendPacket116 0x26002600260026001e002000200026, extendPacket116 0x484848484848484860062a804c800780⟩,
      ⟨extendPacket116 0x8b008b008b008b0088001f004c008f, extendPacket116 0x3900390039003900200027002a0003, extendPacket116 0x891089108910891528004c807800000⟩,
      ⟨extendPacket116 0x4000400040004001f00090033008f, extendPacket116 0x3a003a003a003a0027002d00150003, extendPacket116 0x7800780078007804c8005500000000⟩,
      ⟨extendPacket116 0x93009300930093009e00860033008f, extendPacket116 0x3d003d003d003d002a002e00150003, extendPacket116 0x22112211221122116018001e00000000⟩,
      ⟨extendPacket116 0x1c001c001c001c000900c90033008f, extendPacket116 0x3e003e003e003e002d001d00150003, extendPacket116 0x6180618061806180055000000000000⟩], [
      ⟨0, 1, extendPacket116 0x6464646464646464028808887c800003⟩,
      ⟨0, 2, extendPacket116 0x468946894689468960c42ee60bc00483⟩,
      ⟨0, 3, extendPacket116 0x48004800480048000002a804408088b⟩,
      ⟨0, 4, extendPacket116 0xc080c080c080c0822c72e0340880bc3⟩,
      ⟨0, 5, extendPacket116 0x23072e0340880c08⟩,
      ⟨1, 2, extendPacket116 0x280128012801280100cf00e53bc00000⟩,
      ⟨1, 3, extendPacket116 0x2801280128012801164d046c39410941⟩,
      ⟨1, 4, extendPacket116 0x20892089208920891400048309410bc0⟩,
      ⟨1, 5, extendPacket116 0x12c012c012c012c14c50466098409a0⟩,
      ⟨2, 3, extendPacket116 0x4081000002810000⟩,
      ⟨2, 4, extendPacket116 0x28102810281028100c5000002810000⟩,
      ⟨2, 5, extendPacket116 0x3480348034803480105000002810000⟩,
      ⟨3, 4, extendPacket116 0xe500e500e500e50000000000000281⟩,
      ⟨3, 5, extendPacket116 0xe500e500e500e500c500e500000000⟩,
      ⟨4, 5, extendPacket116 0xe500e500e500e50000000000000281⟩]⟩,
    ⟨8, [
      ⟨extendPacket116 0x3b003b003b003b002e002e0073007b, extendPacket116 0x150015001500150006000600050005, extendPacket116 0x4422442244224422410a618003034803⟩,
      ⟨extendPacket116 0x1b001b001b001b00760048004b0017, extendPacket116 0x1d001d001d001d0012001000090027, extendPacket116 0x330033003300330a0a2a800483004b⟩,
      ⟨extendPacket116 0x9400940094009400070007006c0024, extendPacket116 0x1e001e001e001e0023002300220032, extendPacket116 0x60186018601860184b004b0007804848⟩,
      ⟨extendPacket116 0xc300c300c300c3002e002e0073007b, extendPacket116 0x290029002900290006000600050005, extendPacket116 0x22112211221122110000000000000000⟩,
      ⟨extendPacket116 0x4c004c004c004c002e002e0073007b, extendPacket116 0x2a002a002a002a0006000600050005, extendPacket116 0x6180618061806180000000000000000⟩], [
      ⟨0, 1, extendPacket116 0x646464646464646400002a800480492b⟩,
      ⟨0, 2, extendPacket116 0x54905490549054945c265420bc34088⟩,
      ⟨0, 3, extendPacket116 0x44ee44ee44ee44ee0000000004830000⟩,
      ⟨0, 4, extendPacket116 0x5490549054905490a002a80000043c0⟩,
      ⟨0, 5, extendPacket116 0x6010601060106010f860fa60c0842eb⟩,
      ⟨1, 2, extendPacket116 0x2208220822082208000a00000bc00869⟩,
      ⟨1, 4, extendPacket116 0x2089208920892089000a000000000888⟩,
      ⟨1, 5, extendPacket116 0x208920892089208900000000098409a0⟩,
      ⟨2, 5, extendPacket116 0x40814081028100e1⟩,
      ⟨3, 4, extendPacket116 0xe500e500e500e50000000000000000⟩,
      ⟨4, 5, extendPacket116 0x1c9⟩]⟩,
    ⟨8, [
      ⟨extendPacket116 0x8f008f008f008f006e007e002b005b, extendPacket116 0x3000300030003001600120011000d, extendPacket116 0x483048304830483208a410a04830483⟩,
      ⟨extendPacket116 0x73007300730073002900660058004c, extendPacket116 0x5000500050005002500160014002a, extendPacket116 0x30303030303030320c1140a078004c8⟩,
      ⟨extendPacket116 0x6c006c006c006c002700110007004f, extendPacket116 0x22002200220022002b002900230033, extendPacket116 0x780078007800780004b55000303004b⟩], [
      ⟨0, 1, extendPacket116 0x3000300030003204f15c0000305ab⟩,
      ⟨0, 2, extendPacket116 0xbc30bc30bc30bc3048344020f400483⟩,
      ⟨0, 3, extendPacket116 0xc501c00000088b⟩,
      ⟨0, 4, extendPacket116 0x208001c0088b0bc3⟩,
      ⟨0, 5, extendPacket116 0xc080c080c080c08250605a6088b0e6b⟩,
      ⟨1, 2, extendPacket116 0xbc00bc00bc00bc0000a548b0bc00000⟩,
      ⟨1, 3, extendPacket116 0xa140000000869⟩,
      ⟨1, 4, extendPacket116 0xa140009410888⟩,
      ⟨1, 5, extendPacket116 0x9a409a409a409a400cf1400098409a0⟩,
      ⟨2, 3, extendPacket116 0x408100000000⟩,
      ⟨2, 4, extendPacket116 0x408102810000⟩,
      ⟨2, 5, extendPacket116 0x28102810281028101c0408102810000⟩,
      ⟨3, 5, extendPacket116 0xc50000000000e1⟩,
      ⟨4, 5, extendPacket116 0x1c9⟩]⟩,
    ⟨8, [
      ⟨extendPacket116 0x530053005300530086005e00130058, extendPacket116 0xd000d000d000d002e001a001d0014, extendPacket116 0x3030303030303031e00208a30030780⟩,
      ⟨extendPacket116 0x7000700070007007100290074006c, extendPacket116 0x230023002300230031002500260022, extendPacket116 0x303030303030303144120c130480780⟩,
      ⟨extendPacket116 0x530053005300530069002700270058, extendPacket116 0xd000d000d000d0035002b002b0014, extendPacket116 0xa41004b004b0000⟩], [
      ⟨0, 1, extendPacket116 0x30003000300031e00206f310f0480⟩,
      ⟨0, 2, extendPacket116 0x88b088b088b088b048324030bc30c08⟩,
      ⟨0, 3, extendPacket116 0x88b088b088b088b0a00206508880000⟩,
      ⟨0, 4, extendPacket116 0xa00208000030c08⟩,
      ⟨0, 5, extendPacket116 0x88b088b088b088b058625260acf0c08⟩,
      ⟨1, 2, extendPacket116 0xbc00bc00bc00bc01400000008880941⟩,
      ⟨1, 3, extendPacket116 0x94109410941094114000000384d0000⟩,
      ⟨1, 4, extendPacket116 0x1400000a30000bc0⟩,
      ⟨1, 5, extendPacket116 0x9a409a409a409a4000000ef398409a0⟩,
      ⟨2, 3, extendPacket116 0x2810281028102810000000000000000⟩,
      ⟨2, 4, extendPacket116 0x281⟩,
      ⟨2, 5, extendPacket116 0x28102810281028101c001c001c90000⟩,
      ⟨3, 5, extendPacket116 0xe500c50000⟩,
      ⟨4, 5, extendPacket116 0x281⟩]⟩,
    ⟨8, [
      ⟨extendPacket116 0x1f001f001f001f00180079001f0033, extendPacket116 0x270027002700270004003100270015, extendPacket116 0x4b004b004b004b550020c104c80303⟩,
      ⟨extendPacket116 0x270027002700270031004f002c0007, extendPacket116 0x2b002b002b002b0021003300320023, extendPacket116 0x4b004b004b004b5500348004c80303⟩,
      ⟨extendPacket116 0x1f001f001f001f00180061001f0033, extendPacket116 0x270027002700270004003500270015, extendPacket116 0x144100000000⟩], [
      ⟨0, 1, extendPacket116 0x14002080010c0003⟩,
      ⟨0, 2, extendPacket116 0x88b088b088b088b45c204830f40088b⟩,
      ⟨0, 3, extendPacket116 0x88b088b088b088b0000000000000000⟩,
      ⟨0, 4, extendPacket116 0xc08088b⟩,
      ⟨0, 5, extendPacket116 0x888088808880888058605a60acc088b⟩,
      ⟨1, 2, extendPacket116 0x8880888088808881400140008880941⟩,
      ⟨1, 3, extendPacket116 0x86d086d086d086d0000000000000000⟩,
      ⟨1, 4, extendPacket116 0x84d0bc0⟩,
      ⟨1, 5, extendPacket116 0x9a409a409a409a414000000098409a0⟩,
      ⟨2, 4, extendPacket116 0x281⟩,
      ⟨2, 5, extendPacket116 0x1c901c901c901c9408101c001c90000⟩,
      ⟨3, 5, extendPacket116 0xe500e500e500e50000000000000000⟩,
      ⟨4, 5, extendPacket116 0xc50281⟩]⟩,
    ⟨8, [
      ⟨extendPacket116 0x480048004800480058001800540027, extendPacket116 0x1000100010001000140004002e002b, extendPacket116 0x7800780078007805500550048484848⟩,
      ⟨extendPacket116 0x3c003c003c003c0011003100470034, extendPacket116 0x360036003600360029002100330036, extendPacket116 0x7800780078007805500550048484848⟩], [
      ⟨0, 1, extendPacket116 0x48004800480048014001400010c0128⟩,
      ⟨0, 2, extendPacket116 0xc080c080c080c0845c245c243c04088⟩,
      ⟨0, 3, extendPacket116 0x1c0000040884088⟩,
      ⟨0, 4, extendPacket116 0x1c00000408843c0⟩,
      ⟨0, 5, extendPacket116 0xc080c080c080c08058605a60acc0ae8⟩,
      ⟨1, 2, extendPacket116 0xbc00bc00bc00bc01400140008880869⟩,
      ⟨1, 3, extendPacket116 0x14000000084d0869⟩,
      ⟨1, 4, extendPacket116 0x14000000084d0888⟩,
      ⟨1, 5, extendPacket116 0x9a409a409a409a414001400098409a0⟩,
      ⟨2, 3, extendPacket116 0x4081000000000000⟩,
      ⟨2, 4, extendPacket116 0x4081000000000000⟩,
      ⟨2, 5, extendPacket116 0x2810281028102814081408101c900e1⟩,
      ⟨3, 5, extendPacket116 0xc500e1⟩,
      ⟨4, 5, extendPacket116 0xc501c9⟩]⟩,
    ⟨8, [
      ⟨extendPacket116 0x4f004f004f004f00470057005f005c, extendPacket116 0x33003300330033003300370037002e, extendPacket116 0x4b004b004b004b004b0a4104c804c8⟩,
      ⟨extendPacket116 0x57005700570057005f0059000c005f, extendPacket116 0x3700370037003700370039003a0037, extendPacket116 0x4b004b004b004b004b0a4104c804c8⟩], [
      ⟨0, 1, extendPacket116 0xae5010c0128⟩,
      ⟨0, 2, extendPacket116 0x88b088b088b088b04830e830f400000⟩,
      ⟨0, 3, extendPacket116 0xae50c080c08⟩,
      ⟨0, 4, extendPacket116 0xf40⟩,
      ⟨0, 5, extendPacket116 0x888088808880888058605a60acc0ae8⟩,
      ⟨1, 2, extendPacket116 0x888088808880888000a000008880000⟩,
      ⟨1, 3, extendPacket116 0x84d0869⟩,
      ⟨1, 4, extendPacket116 0x888⟩,
      ⟨1, 5, extendPacket116 0x9a409a409a409a4000000e5098409a0⟩,
      ⟨2, 5, extendPacket116 0x1c901c901c901c901c001c001c90000⟩,
      ⟨3, 5, extendPacket116 0xe500c500e1⟩,
      ⟨4, 5, extendPacket116 0x1c9⟩]⟩,
    ⟨4, [
      ⟨extendPacket116 0x2400240024002400b900410034009c, extendPacket116 0x320032003200320001003d0036001e, extendPacket116 0x78007800780078002a80550078000618⟩,
      ⟨extendPacket116 0xb700b700b700b7009700b9009700c3, extendPacket116 0xf000f000f000f0007000100070029, extendPacket116 0xa0a0a0a0a0a0a0a48032a8042092211⟩,
      ⟨extendPacket116 0xc700c700c700c700cf003800380004, extendPacket116 0x130013001300130013000c000c003a, extendPacket116 0x480348034803480304837f802a800078⟩,
      ⟨extendPacket116 0x680068006800680078004100cf009b, extendPacket116 0x18001800180018001c003d0013003d, extendPacket116 0x2a802a802a802a806600000010894411⟩,
      ⟨extendPacket116 0x3f003f003f003f00b9004100340014, extendPacket116 0x2f002f002f002f0001003d0036003e, extendPacket116 0x10891089108910890000000000000078⟩,
      ⟨extendPacket116 0x2400240024002400b90041003400d4, extendPacket116 0x320032003200320001003d0036000e, extendPacket116 0x6018⟩], [
      ⟨0, 1, extendPacket116 0x18e418e418e418e40cc4140018c46460⟩,
      ⟨0, 2, extendPacket116 0x30003000300036a016e82028100e1⟩,
      ⟨0, 3, extendPacket116 0x300030003000320802a8000000000⟩,
      ⟨0, 4, extendPacket116 0x3000300030003204501c048c54a81⟩,
      ⟨0, 5, extendPacket116 0x4a814a814a814a81000005a648004c80⟩,
      ⟨1, 2, extendPacket116 0x1a801a801a801a804402000012082068⟩,
      ⟨1, 3, extendPacket116 0x30003000300030000601000028010000⟩,
      ⟨1, 4, extendPacket116 0x180118011801180102471400204c0a09⟩,
      ⟨1, 5, extendPacket116 0x20892089208920890000140030002801⟩,
      ⟨2, 3, extendPacket116 0x4081000002810000⟩,
      ⟨2, 4, extendPacket116 0x2810281028102814081408100000260⟩,
      ⟨2, 5, extendPacket116 0x4081000000e1⟩,
      ⟨4, 5, extendPacket116 0x281⟩]⟩,
    ⟨4, [
      ⟨extendPacket116 0x5400540054005400510097008300ac, extendPacket116 0x2e002e002e002e0039000700390012, extendPacket116 0x780078007800780014414209300302a8⟩,
      ⟨extendPacket116 0x97009700970097004900df00b70088, extendPacket116 0x7000700070007003d0017000f0020, extendPacket116 0x42094209420942090a4124090a0a1e00⟩,
      ⟨extendPacket116 0x38003800380038003800680078008b, extendPacket116 0xc000c000c000c000c0018001c0039, extendPacket116 0x1e001e001e001e001e0066002a800c21⟩,
      ⟨extendPacket116 0xdf00df00df00df00510097003f009f, extendPacket116 0x1700170017001700390007002f0007, extendPacket116 0x24092409240924090000000010891089⟩], [
      ⟨0, 1, extendPacket116 0x2c642c642c642c641400266428c71929⟩,
      ⟨0, 2, extendPacket116 0x34803480348034804836482000300e1⟩,
      ⟨0, 3, extendPacket116 0x4c804c804c804c800000208000000ce9⟩,
      ⟨0, 4, extendPacket116 0x5490549054905490a00048300030729⟩,
      ⟨0, 5, extendPacket116 0x48004800480048000f86000002820281⟩,
      ⟨1, 2, extendPacket116 0x2810281028102811400468032811068⟩,
      ⟨1, 3, extendPacket116 0x28012801280128010000060100000000⟩,
      ⟨1, 4, extendPacket116 0x20892089208920891400028818010ae8⟩,
      ⟨1, 5, extendPacket116 0x300030003000300014000000208911a1⟩,
      ⟨2, 3, extendPacket116 0x2810281028102810000408100000000⟩,
      ⟨2, 4, extendPacket116 0x408102810000⟩,
      ⟨2, 5, extendPacket116 0x1c0000000000000⟩,
      ⟨3, 4, extendPacket116 0xe1⟩,
      ⟨4, 5, extendPacket116 0x3a9⟩]⟩]⟩

theorem packet116_ok : packet116.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet116 = true)

def block116 : Section.Block 4 1 := ⟨ledger1, packet116, ⟨packet116_ok⟩⟩

def extendPacket117 := widen 8 2 0

def packet117 : Section.Packet :=
  ⟨2, masks 8 2 [0x5000500050005, 0x4900180048004a], 6, ![
    ⟨extendPacket117 0xda00da00da005d, extendPacket117 0x1882188218825289⟩,
    ⟨extendPacket117 0x55005d005d00d2, extendPacket117 0x2d09528952896702⟩,
    ⟨extendPacket117 0x10001800100010, extendPacket117 0x47f8400040004⟩,
    ⟨extendPacket117 0x20002000200020, extendPacket117 0x10001000100010⟩,
    ⟨extendPacket117 0x48004000480048, extendPacket117 0x7fa000207fa07fa0⟩,
    ⟨extendPacket117 0x80008000800080, extendPacket117 0x140014001400140⟩], [
    ⟨8, [
      ⟨extendPacket117 0x55005d005d004d, extendPacket117 0x2000200020005, extendPacket117 0x909108942090285⟩,
      ⟨extendPacket117 0x8f001800ca0058, extendPacket117 0x3000400050014, extendPacket117 0x34807f8018061980⟩,
      ⟨extendPacket117 0xca0045004d0005, extendPacket117 0x5000600060015, extendPacket117 0x1806050502850528⟩,
      ⟨extendPacket117 0x45009a0048008a, extendPacket117 0x6001100100016, extendPacket117 0x50508a27f801806⟩,
      ⟨extendPacket117 0x48001d00150042, extendPacket117 0x10001200120026, extendPacket117 0x660040a121210606⟩,
      ⟨extendPacket117 0x1d008200820085, extendPacket117 0x12001500150035, extendPacket117 0x40a122220606002d⟩,
      ⟨extendPacket117 0x8200050005004d, extendPacket117 0x15001600160005, extendPacket117 0x606002d002d0000⟩,
      ⟨extendPacket117 0xd005d005d004d, extendPacket117 0x16000200020005, extendPacket117 0x2d000000000000⟩], [
      ⟨0, 1, extendPacket117 0x38201a040aa01620⟩,
      ⟨0, 2, extendPacket117 0x1801388218010000⟩,
      ⟨0, 4, extendPacket117 0x28208811c8201c3⟩,
      ⟨0, 5, extendPacket117 0x28b⟩,
      ⟨1, 2, extendPacket117 0x1684d4a00aa0000⟩,
      ⟨1, 4, extendPacket117 0x6008428e694a0c02⟩,
      ⟨1, 5, extendPacket117 0x422⟩,
      ⟨2, 4, extendPacket117 0x220200404200000⟩,
      ⟨4, 5, extendPacket117 0xa1⟩]⟩,
    ⟨8, [
      ⟨extendPacket117 0x5800870087008f, extendPacket117 0x14000300030003, extendPacket117 0x1e00480348033480⟩,
      ⟨extendPacket117 0x5a005800580048, extendPacket117 0x21001400140010, extendPacket117 0x19804c804c800780⟩,
      ⟨extendPacket117 0xf001f004f0015, extendPacket117 0x23002700330011, extendPacket117 0x483048304832121⟩,
      ⟨extendPacket117 0x4700870087001a, extendPacket117 0x33000300030032, extendPacket117 0x303000000001122⟩,
      ⟨extendPacket117 0x58008700870047, extendPacket117 0x14000300030033, extendPacket117 0x303⟩], [
      ⟨0, 1, extendPacket117 0xca0488448a00763⟩,
      ⟨0, 2, extendPacket117 0x10800c0208810000⟩,
      ⟨0, 4, extendPacket117 0x120208810c0211e2⟩,
      ⟨0, 5, extendPacket117 0x1080008700a312a3⟩,
      ⟨1, 2, extendPacket117 0xc02440140820000⟩,
      ⟨1, 4, extendPacket117 0xf434082440124a1⟩,
      ⟨1, 5, extendPacket117 0xc02008700a30000⟩,
      ⟨2, 4, extendPacket117 0x282048304830000⟩,
      ⟨2, 5, extendPacket117 0x48300000000⟩,
      ⟨4, 5, extendPacket117 0x2820000048300a1⟩]⟩,
    ⟨4, [
      ⟨extendPacket117 0x2d00420025005d, extendPacket117 0x1e0025001e0001, extendPacket117 0x10a4424209245280⟩,
      ⟨extendPacket117 0x4a0027005a0025, extendPacket117 0x25002b0021001d, extendPacket117 0x11440a0a09420c21⟩,
      ⟨extendPacket117 0x1f000200070052, extendPacket117 0x27003500230022, extendPacket117 0x483006603034242⟩,
      ⟨extendPacket117 0x20085004a000a, extendPacket117 0x35003600250036, extendPacket117 0x66002d01861860⟩,
      ⟨extendPacket117 0x6500ba00020057, extendPacket117 0xe001900350037, extendPacket117 0x50508a200660303⟩,
      ⟨extendPacket117 0x2d003d006d0068, extendPacket117 0x1e001a000e0018, extendPacket117 0x40a102850780⟩], [
      ⟨0, 1, extendPacket117 0x1de3428e00a355e3⟩,
      ⟨0, 2, extendPacket117 0x20508811202⟩,
      ⟨0, 3, extendPacket117 0x18010000088100a1⟩,
      ⟨0, 4, extendPacket117 0x18a308810b6318a0⟩,
      ⟨0, 5, extendPacket117 0x10800806088150a3⟩,
      ⟨1, 2, extendPacket117 0x4a0f02210422⟩,
      ⟨1, 3, extendPacket117 0xd63420902210341⟩,
      ⟨1, 4, extendPacket117 0x9e0400c082209e3⟩,
      ⟨1, 5, extendPacket117 0x421400502210000⟩,
      ⟨2, 4, extendPacket117 0x1c301c30000⟩,
      ⟨2, 5, extendPacket117 0x1600162⟩,
      ⟨3, 4, extendPacket117 0xa2000001600820⟩,
      ⟨4, 5, extendPacket117 0x1610144016009e3⟩]⟩,
    ⟨4, [
      ⟨extendPacket117 0x2f00250017009a, extendPacket117 0x2b001e00270012, extendPacket117 0x4c80909414108a2⟩,
      ⟨extendPacket117 0x57005a0012000f, extendPacket117 0x37002100310023, extendPacket117 0x3480942424220c1⟩,
      ⟨extendPacket117 0x680007005f002a, extendPacket117 0x1800230037003e, extendPacket117 0x7800348048301e0⟩,
      ⟨extendPacket117 0x2f005f006800d2, extendPacket117 0x2b003700180002, extendPacket117 0x48307806600⟩,
      ⟨extendPacket117 0x2f0038001700c7, extendPacket117 0x2b000c00270013, extendPacket117 0x78000004803⟩,
      ⟨extendPacket117 0x2f002500170078, extendPacket117 0x2b001e0027001c, extendPacket117 0x780⟩], [
      ⟨0, 1, extendPacket117 0xca0028b028223c2⟩,
      ⟨0, 2, extendPacket117 0x8810c0200a30282⟩,
      ⟨0, 3, extendPacket117 0x881088100000282⟩,
      ⟨0, 4, extendPacket117 0xbc0080605404a81⟩,
      ⟨0, 5, extendPacket117 0x881088100000341⟩,
      ⟨1, 2, extendPacket117 0x82a0f4a40820540⟩,
      ⟨1, 3, extendPacket117 0x82a028b02820540⟩,
      ⟨1, 4, extendPacket117 0xf4a008e44010540⟩,
      ⟨1, 5, extendPacket117 0xc0203cf03e22201⟩,
      ⟨2, 3, extendPacket117 0x48300000000⟩,
      ⟨2, 4, extendPacket117 0x2820540048300a1⟩,
      ⟨2, 5, extendPacket117 0x161048301600162⟩,
      ⟨3, 4, extendPacket117 0x2820000054000a1⟩,
      ⟨3, 5, extendPacket117 0x161000000000162⟩,
      ⟨4, 5, extendPacket117 0x341000005400162⟩]⟩]⟩

theorem packet117_ok : packet117.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet117 = true)

def block117 : Section.Block 4 1 := ⟨ledger1, packet117, ⟨packet117_ok⟩⟩

def extendPacket118 := widen 8 3 0

def packet118 : Section.Packet :=
  ⟨3, masks 8 3 [0x50005000500050005000500050005, 0xeb00eb00ea00ba00bb0079007800f9], 6, ![
    ⟨extendPacket118 0x550055005d005d005500d200d200da, extendPacket118 0x2d092d09528952892d09670267021882⟩,
    ⟨extendPacket118 0xda00da00da00da00da005d0055005d, extendPacket118 0x1882188218821882188252892d095289⟩,
    ⟨extendPacket118 0x100010001000180018001800180018, extendPacket118 0x4000400047f847f847f847f847f84⟩,
    ⟨extendPacket118 0x280028002800280028002800280028, extendPacket118 0x7f907f907f907f907f907f907f907f90⟩,
    ⟨extendPacket118 0x480048004800400040004800480048, extendPacket118 0x7fa07fa07fa0002000207fa07fa07fa0⟩,
    ⟨extendPacket118 0x880088008800880088008000800088, extendPacket118 0x7ec07ec07ec07ec07ec0014001407ec0⟩], [
    ⟨8, [
      ⟨extendPacket118 0x550055005d005d0055005d0055005d, extendPacket118 0x10001000100010001000200020002, extendPacket118 0x909090942091089090942092d005280⟩,
      ⟨extendPacket118 0x8f008f004d0018004d001800180018, extendPacket118 0x30003000500040005000400040004, extendPacket118 0x3480348002857f800285660019806600⟩,
      ⟨extendPacket118 0x45004500ca00450015004500ca0045, extendPacket118 0x50005000600050011000600050006, extendPacket118 0x5050505180605052121050518060505⟩,
      ⟨extendPacket118 0xca00ca0028001d009a0015009a0015, extendPacket118 0x60006000800110012001200110012, extendPacket118 0x180618067f8040a108a2212108a22121⟩,
      ⟨extendPacket118 0x2800280015009a000d000d0082008a, extendPacket118 0x80008001100120015001600150015, extendPacket118 0x66006600212108a2002d002d242410a4⟩,
      ⟨extendPacket118 0x1d001d000500050082005d0055005d, extendPacket118 0x110011001500150016000200020002, extendPacket118 0x40a140a1002d002d2222000000000000⟩,
      ⟨extendPacket118 0xd000d008200820055005d0055005d, extendPacket118 0x150015001600160001000200020002, extendPacket118 0x2d002d060622220000000000000000⟩,
      ⟨extendPacket118 0x820082005d005d0055005d0055005d, extendPacket118 0x160016000100010001000200020002, extendPacket118 0x6060606000000000000000000000000⟩], [
      ⟨0, 1, extendPacket118 0x387038701a700ad428d4660024001080⟩,
      ⟨0, 2, extendPacket118 0x1380138107a5dca22086340354311b4⟩,
      ⟨0, 3, extendPacket118 0x648264827a8200000000000000000000⟩,
      ⟨0, 4, extendPacket118 0x48a048a034842de011c214025c311b4⟩,
      ⟨1, 2, extendPacket118 0x1801180108812802028201ca000066f7⟩,
      ⟨1, 3, extendPacket118 0x34103410dc100000000000000000000⟩,
      ⟨1, 4, extendPacket118 0x1c301c301c30881088101ca094200f7⟩,
      ⟨2, 3, extendPacket118 0x2820282048300000000000000000000⟩,
      ⟨2, 4, extendPacket118 0xf200f200f32054025400b500b421b7⟩,
      ⟨3, 4, extendPacket118 0x4200420025c300000000000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket118 0x250025005800580058004800280048, extendPacket118 0x1d001d001400140014001000080010, extendPacket118 0x2409240955001e002d004c8055004c80⟩,
      ⟨extendPacket118 0x1a001a002d004a004a0025002d0025, extendPacket118 0x320032001d00260026001e001e001e, extendPacket118 0x8a208a2108919800186090910890909⟩,
      ⟨extendPacket118 0x85008500520017002f005200520052, extendPacket118 0x35003500220027002b002100210021, extendPacket118 0x28282828424203030483424242424242⟩,
      ⟨extendPacket118 0x5f005f001f004f0085002700070017, extendPacket118 0x370037002700330035002b00230027, extendPacket118 0x4830483048304832805034803480348⟩,
      ⟨extendPacket118 0x250025002700580058005f001f005f, extendPacket118 0x1d001d002b00140014003700270037, extendPacket118 0x34800000000048304830483⟩], [
      ⟨0, 1, extendPacket118 0xd330d33408b1a54048307cb077f408b⟩,
      ⟨0, 2, extendPacket118 0x40780dc1045507c204830c02⟩,
      ⟨0, 3, extendPacket118 0x2409240913c100000483034144010881⟩,
      ⟨0, 4, extendPacket118 0xf200f2408b12d50d1743c3000001c3⟩,
      ⟨0, 5, extendPacket118 0x2409240944fb12022d94440142000000⟩,
      ⟨1, 2, extendPacket118 0x873087300f3048300d60a0a114a0bc0⟩,
      ⟨1, 3, extendPacket118 0x540000001c301c300090009⟩,
      ⟨1, 4, extendPacket118 0x1310131000008560881034800094148⟩,
      ⟨1, 5, extendPacket118 0x8810000017f054944ff⟩,
      ⟨2, 3, extendPacket118 0x1c300000000088101c301c3⟩,
      ⟨2, 4, extendPacket118 0xf200f20000000000d60000108001c3⟩,
      ⟨2, 5, extendPacket118 0x4830000000002820540⟩,
      ⟨3, 4, extendPacket118 0x54000000000000000000000⟩,
      ⟨3, 5, extendPacket118 0x5400000000001c300000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket118 0x48004800870087008f008f00870087, extendPacket118 0x100010000300030003000300030003, extendPacket118 0x7800780480348030483348042094803⟩,
      ⟨extendPacket118 0x7000700480028001800ca004d0028, extendPacket118 0x230023001000080004000500060008, extendPacket118 0x30303034c804c800780180602854c80⟩,
      ⟨extendPacket118 0x2f002f000f000f0007009a001d000f, extendPacket118 0x2b002b002300230023001100120023, extendPacket118 0x483048304830483030308a240a10483⟩,
      ⟨extendPacket118 0x48004800870087008f008200050087, extendPacket118 0x100010000300030003001500160003, extendPacket118 0x2424002d0000⟩], [
      ⟨0, 1, extendPacket118 0x540054048f048d405402400000948f4⟩,
      ⟨0, 2, extendPacket118 0x7c2268203410601⟩,
      ⟨0, 3, extendPacket118 0x6010601000040820000000000000881⟩,
      ⟨0, 4, extendPacket118 0x5400540408200000000268241410000⟩,
      ⟨0, 5, extendPacket118 0x5b205b2048304830115000000000282⟩,
      ⟨1, 2, extendPacket118 0x6010000120201ca0000⟩,
      ⟨1, 3, extendPacket118 0x2820282060108810000000000004082⟩,
      ⟨1, 4, extendPacket118 0x88100000000028201ca0000⟩,
      ⟨1, 5, extendPacket118 0x28202820282000000000483⟩,
      ⟨2, 3, extendPacket118 0x4830000000000000483⟩,
      ⟨2, 4, extendPacket118 0x83400b40000⟩,
      ⟨2, 5, extendPacket118 0x4830282000000000483⟩,
      ⟨3, 4, extendPacket118 0x2820282048300000000000000000000⟩,
      ⟨3, 5, extendPacket118 0x2820282048300000000000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket118 0x580058001a0027002800280048000d, extendPacket118 0x1400140032002b0008000800100016, extendPacket118 0x780078001e0030307801e00198010a4⟩,
      ⟨extendPacket118 0x1700170047008d001f000f004a004a, extendPacket118 0x270027003300350027002300250025, extendPacket118 0x3030303034802850483048311441806⟩,
      ⟨extendPacket118 0x4f004f008d000a0047004a001a001a, extendPacket118 0x330033003500360033002500310031, extendPacket118 0x483048302a801860303198008a208a2⟩,
      ⟨extendPacket118 0x580058001a0027002800170002000d, extendPacket118 0x1400140032002b0008002700350016, extendPacket118 0x30300660000⟩], [
      ⟨0, 1, extendPacket118 0x5400540088800d70540163400001080⟩,
      ⟨0, 2, extendPacket118 0x47104710278025506010a0319c20876⟩,
      ⟨0, 3, extendPacket118 0x28202820c0203410540060100000000⟩,
      ⟨0, 4, extendPacket118 0x1c301c30130025501150000000018f6⟩,
      ⟨0, 5, extendPacket118 0x5b205b2047000000596060106011080⟩,
      ⟨1, 2, extendPacket118 0xf200f2000003960282114300000134⟩,
      ⟨1, 3, extendPacket118 0x3410341034101c30000108000000000⟩,
      ⟨1, 4, extendPacket118 0x1c301c3013000d700d6000000000134⟩,
      ⟨1, 5, extendPacket118 0x10800c020000⟩,
      ⟨2, 3, extendPacket118 0x1c30282088100000000⟩,
      ⟨2, 4, extendPacket118 0xf301c302820000103400f7⟩,
      ⟨2, 5, extendPacket118 0x282088112020134⟩,
      ⟨3, 4, extendPacket118 0x2820282000000000000000000000000⟩,
      ⟨3, 5, extendPacket118 0x2820282000000000000000000000000⟩,
      ⟨4, 5, extendPacket118 0x1c30134⟩]⟩,
    ⟨4, [
      ⟨extendPacket118 0x880088008800880025001a002f0088, extendPacket118 0x20002000200020001d0031002b0020, extendPacket118 0x1e001e002a804c802d0008a224424c80⟩,
      ⟨extendPacket118 0x9f009f000a00570088004700570027, extendPacket118 0x7000700360037002000330037002b, extendPacket118 0x140a140a094248032a804b0041414803⟩,
      ⟨extendPacket118 0xb700b70057009f000a000200e2009f, extendPacket118 0xf000f0037000700360035000d0007, extendPacket118 0xa0a0a0a034804830186222260060483⟩,
      ⟨extendPacket118 0x88008800f2008800c2002a00650088, extendPacket118 0x200020000a00200006003d000e0020, extendPacket118 0x211200000606018605050000⟩,
      ⟨extendPacket118 0x88008800bf0088002500e2002f0088, extendPacket118 0x200020000f0020001d000d002b0020, extendPacket118 0x19800000000600600000000⟩], [
      ⟨0, 1, extendPacket118 0x1c701c700af048d405404200623748f4⟩,
      ⟨0, 2, extendPacket118 0xc020c0202824082280243c3257707c2⟩,
      ⟨0, 3, extendPacket118 0xa0a0a0a09b800002d42634041410942⟩,
      ⟨0, 4, extendPacket118 0x34840552400628341410000⟩,
      ⟨0, 5, extendPacket118 0xc020c0200fa04832802623662370282⟩,
      ⟨1, 2, extendPacket118 0x1080108008720e8000000942023601c3⟩,
      ⟨1, 3, extendPacket118 0x282028223c200000000028201c34141⟩,
      ⟨1, 4, extendPacket118 0x94208560857028201c30000⟩,
      ⟨1, 5, extendPacket118 0x10801080028202820282028204370483⟩,
      ⟨2, 3, extendPacket118 0x2820282013000000000000000000000⟩,
      ⟨2, 4, extendPacket118 0xd600b500000000⟩,
      ⟨2, 5, extendPacket118 0x483039700b503410483⟩,
      ⟨3, 5, extendPacket118 0x2820282208300000000000001c30000⟩,
      ⟨4, 5, extendPacket118 0x1c30000⟩]⟩]⟩

end Levine.ChartWalshPrice.SignedPivot4_1
