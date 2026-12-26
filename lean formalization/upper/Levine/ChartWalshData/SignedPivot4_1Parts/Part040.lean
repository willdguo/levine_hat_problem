import Levine.ChartWalshData.SignedPivot4_1Parts.Part039

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem packet128_ok : packet128.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet128 = true)

def block128 : Section.Block 4 1 := ⟨ledger1, packet128, ⟨packet128_ok⟩⟩

def extendPacket129 := widen 8 1 0

def packet129 : Section.Packet :=
  ⟨1, masks 8 1 [0x30003, 0xcd006c], 6, ![
    ⟨extendPacket129 0x630063, extendPacket129 0x33033303⟩,
    ⟨extendPacket129 0xec00ec, extendPacket129 0x6880688⟩,
    ⟨extendPacket129 0x100010, extendPacket129 0x40004⟩,
    ⟨extendPacket129 0x200028, extendPacket129 0x107f90⟩,
    ⟨extendPacket129 0x480048, extendPacket129 0x7fa07fa0⟩,
    ⟨extendPacket129 0x880080, extendPacket129 0x7ec00140⟩], [
    ⟨8, [
      ⟨extendPacket129 0x630063, extendPacket129 0x10001, extendPacket129 0x33003003⟩,
      ⟨extendPacket129 0x8f0028, extendPacket129 0x30008, extendPacket129 0x4837800⟩,
      ⟨extendPacket129 0x43004b, extendPacket129 0x90009, extendPacket129 0x11110891⟩,
      ⟨extendPacket129 0xcc002b, extendPacket129 0xa0011, extendPacket129 0x61840a1⟩,
      ⟨extendPacket129 0x480003, extendPacket129 0x100019, extendPacket129 0x78000033⟩,
      ⟨extendPacket129 0x2b0063, extendPacket129 0x110001, extendPacket129 0x40a10000⟩,
      ⟨extendPacket129 0xb0063, extendPacket129 0x190001, extendPacket129 0x330000⟩,
      ⟨extendPacket129 0x840063, extendPacket129 0x1a0001, extendPacket129 0x18180000⟩], [
      ⟨0, 1, extendPacket129 0x16630000⟩,
      ⟨0, 3, extendPacket129 0x1227a82⟩,
      ⟨0, 4, extendPacket129 0x60020282⟩,
      ⟨1, 3, extendPacket129 0x6010281⟩,
      ⟨1, 4, extendPacket129 0x8880281⟩,
      ⟨3, 4, extendPacket129 0x8604030⟩]⟩,
    ⟨8, [
      ⟨extendPacket129 0x1b008f, extendPacket129 0x1d0003, extendPacket129 0x48031089⟩,
      ⟨extendPacket129 0x880048, extendPacket129 0x200010, extendPacket129 0x52800780⟩,
      ⟨extendPacket129 0x17008c, extendPacket129 0x27001a, extendPacket129 0xa0a0618⟩,
      ⟨extendPacket129 0x6f0013, extendPacket129 0x3b001d, extendPacket129 0x10891111⟩], [
      ⟨0, 1, extendPacket129 0x12e31379⟩,
      ⟨0, 2, extendPacket129 0x2691379⟩,
      ⟨0, 3, extendPacket129 0x10621379⟩,
      ⟨0, 4, extendPacket129 0x50021089⟩,
      ⟨0, 5, extendPacket129 0x30000⟩,
      ⟨1, 2, extendPacket129 0xe80281⟩,
      ⟨1, 3, extendPacket129 0xe80438⟩,
      ⟨1, 4, extendPacket129 0x88801c9⟩,
      ⟨2, 3, extendPacket129 0xb8⟩,
      ⟨2, 4, extendPacket129 0x40880000⟩,
      ⟨3, 4, extendPacket129 0x48000000⟩,
      ⟨4, 5, extendPacket129 0x48000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket129 0x68000f, extendPacket129 0x180023, extendPacket129 0x19803003⟩,
      ⟨extendPacket129 0x70044, extendPacket129 0x23002a, extendPacket129 0x9091818⟩,
      ⟨extendPacket129 0x4f0024, extendPacket129 0x330032, extendPacket129 0x10892828⟩,
      ⟨extendPacket129 0x680083, extendPacket129 0x180039, extendPacket129 0x33⟩], [
      ⟨0, 1, extendPacket129 0x11400003⟩,
      ⟨0, 3, extendPacket129 0x114012b3⟩,
      ⟨0, 4, extendPacket129 0x94122b3⟩,
      ⟨0, 5, extendPacket129 0x11a80000⟩,
      ⟨1, 3, extendPacket129 0x239⟩,
      ⟨1, 4, extendPacket129 0x8880239⟩,
      ⟨3, 4, extendPacket129 0x8880830⟩,
      ⟨4, 5, extendPacket129 0x8880000⟩]⟩,
    ⟨4, [
      ⟨extendPacket129 0x640047, extendPacket129 0x220033, extendPacket129 0x3048004b⟩,
      ⟨extendPacket129 0x27000c, extendPacket129 0x2b003a, extendPacket129 0x4b0078⟩,
      ⟨extendPacket129 0x2c006f, extendPacket129 0x32003b, extendPacket129 0x2a83003⟩,
      ⟨extendPacket129 0x8300c4, extendPacket129 0x39000a, extendPacket129 0x22221818⟩,
      ⟨extendPacket129 0xaf00a4, extendPacket129 0xb0012, extendPacket129 0x10892828⟩], [
      ⟨0, 1, extendPacket129 0x23c20348⟩,
      ⟨0, 3, extendPacket129 0x30002143⟩,
      ⟨0, 4, extendPacket129 0x20621208⟩,
      ⟨0, 5, extendPacket129 0x10613348⟩,
      ⟨1, 3, extendPacket129 0x2810000⟩,
      ⟨1, 4, extendPacket129 0x9a90348⟩,
      ⟨1, 5, extendPacket129 0x8880281⟩,
      ⟨3, 4, extendPacket129 0xe80830⟩,
      ⟨3, 5, extendPacket129 0xe80171⟩,
      ⟨4, 5, extendPacket129 0xb8⟩]⟩,
    ⟨4, [
      ⟨extendPacket129 0x44006c, extendPacket129 0x2a0022, extendPacket129 0x304804c8⟩,
      ⟨extendPacket129 0xc001f, extendPacket129 0x3a0027, extendPacket129 0x1e01441⟩,
      ⟨extendPacket129 0xa40027, extendPacket129 0x12002b, extendPacket129 0x28280909⟩,
      ⟨extendPacket129 0x580038, extendPacket129 0x14000c, extendPacket129 0x19801980⟩], [
      ⟨0, 1, extendPacket129 0x12e01578⟩,
      ⟨0, 2, extendPacket129 0x11400239⟩,
      ⟨0, 3, extendPacket129 0x33481801⟩,
      ⟨0, 4, extendPacket129 0x30000000⟩,
      ⟨0, 5, extendPacket129 0x33a01140⟩,
      ⟨1, 2, extendPacket129 0x601⟩,
      ⟨1, 3, extendPacket129 0x2690888⟩,
      ⟨1, 4, extendPacket129 0x1c90000⟩,
      ⟨1, 5, extendPacket129 0xa090000⟩,
      ⟨2, 3, extendPacket129 0x888⟩,
      ⟨2, 4, extendPacket129 0x8880000⟩,
      ⟨2, 5, extendPacket129 0x171⟩,
      ⟨3, 4, extendPacket129 0xe80000⟩,
      ⟨3, 5, extendPacket129 0x888⟩,
      ⟨4, 5, extendPacket129 0xe80000⟩]⟩]⟩

theorem packet129_ok : packet129.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet129 = true)

def block129 : Section.Block 4 1 := ⟨ledger2, packet129, ⟨packet129_ok⟩⟩

def extendPacket130 := widen 8 0 0

def packet130 : Section.Packet :=
  ⟨0, masks 8 0 [0x3, 0xfd], 6, ![
    ⟨extendPacket130 0x6b, extendPacket130 0x4c83⟩,
    ⟨extendPacket130 0xe4, extendPacket130 0x7908⟩,
    ⟨extendPacket130 0x18, extendPacket130 0x7f84⟩,
    ⟨extendPacket130 0x28, extendPacket130 0x7f90⟩,
    ⟨extendPacket130 0x48, extendPacket130 0x7fa0⟩,
    ⟨extendPacket130 0x88, extendPacket130 0x7ec0⟩], [
    ⟨8, [
      ⟨extendPacket130 0x6b, extendPacket130 0x1, extendPacket130 0x4c80⟩,
      ⟨extendPacket130 0x18, extendPacket130 0x4, extendPacket130 0x7800⟩,
      ⟨extendPacket130 0xcc, extendPacket130 0xa, extendPacket130 0x618⟩,
      ⟨extendPacket130 0xac, extendPacket130 0x12, extendPacket130 0x2a8⟩,
      ⟨extendPacket130 0x84, extendPacket130 0x1a, extendPacket130 0x3030⟩], [
      ⟨0, 1, extendPacket130 0x480⟩,
      ⟨0, 2, extendPacket130 0x4800⟩,
      ⟨0, 3, extendPacket130 0xc08⟩,
      ⟨0, 4, extendPacket130 0x888⟩,
      ⟨1, 2, extendPacket130 0x3000⟩,
      ⟨1, 3, extendPacket130 0x3888⟩,
      ⟨1, 4, extendPacket130 0x3888⟩,
      ⟨2, 3, extendPacket130 0x281⟩,
      ⟨2, 4, extendPacket130 0x281⟩,
      ⟨3, 4, extendPacket130 0xf5⟩]⟩,
    ⟨8, [
      ⟨extendPacket130 0x73, extendPacket130 0x5, extendPacket130 0x3003⟩,
      ⟨extendPacket130 0x28, extendPacket130 0x8, extendPacket130 0x7800⟩,
      ⟨extendPacket130 0x5b, extendPacket130 0xd, extendPacket130 0x891⟩,
      ⟨extendPacket130 0x3b, extendPacket130 0x15, extendPacket130 0x40a1⟩,
      ⟨extendPacket130 0x13, extendPacket130 0x1d, extendPacket130 0x33⟩], [
      ⟨0, 1, extendPacket130 0x3000⟩,
      ⟨0, 2, extendPacket130 0x4800⟩,
      ⟨0, 3, extendPacket130 0x4142⟩,
      ⟨0, 4, extendPacket130 0x4142⟩,
      ⟨1, 2, extendPacket130 0x3000⟩,
      ⟨1, 3, extendPacket130 0x3000⟩,
      ⟨3, 4, extendPacket130 0xf5⟩]⟩,
    ⟨8, [
      ⟨extendPacket130 0x8f, extendPacket130 0x3, extendPacket130 0x3003⟩,
      ⟨extendPacket130 0x43, extendPacket130 0x9, extendPacket130 0x1111⟩,
      ⟨extendPacket130 0x23, extendPacket130 0x11, extendPacket130 0x2121⟩,
      ⟨extendPacket130 0xb, extendPacket130 0x19, extendPacket130 0x33⟩], [
      ⟨0, 1, extendPacket130 0x3⟩,
      ⟨0, 3, extendPacket130 0x1ca⟩,
      ⟨0, 4, extendPacket130 0x1ca⟩,
      ⟨1, 3, extendPacket130 0x1140⟩,
      ⟨1, 4, extendPacket130 0x2140⟩,
      ⟨3, 4, extendPacket130 0xf5⟩]⟩,
    ⟨8, [
      ⟨extendPacket130 0x88, extendPacket130 0x20, extendPacket130 0x4c80⟩,
      ⟨extendPacket130 0x1f, extendPacket130 0x27, extendPacket130 0x1089⟩,
      ⟨extendPacket130 0xcb, extendPacket130 0x29, extendPacket130 0x4411⟩,
      ⟨extendPacket130 0x44, extendPacket130 0x2a, extendPacket130 0x1818⟩], [
      ⟨0, 1, extendPacket130 0x193d⟩,
      ⟨0, 2, extendPacket130 0x1c9⟩,
      ⟨0, 3, extendPacket130 0x4c75⟩,
      ⟨1, 2, extendPacket130 0x1089⟩,
      ⟨1, 3, extendPacket130 0x107c⟩]⟩,
    ⟨8, [
      ⟨extendPacket130 0x83, extendPacket130 0x39, extendPacket130 0x2211⟩,
      ⟨extendPacket130 0xc, extendPacket130 0x3a, extendPacket130 0x618⟩,
      ⟨extendPacket130 0x9b, extendPacket130 0x3d, extendPacket130 0x4411⟩,
      ⟨extendPacket130 0x14, extendPacket130 0x3e, extendPacket130 0x6018⟩], [
      ⟨0, 1, extendPacket130 0x6474⟩,
      ⟨0, 2, extendPacket130 0x601⟩,
      ⟨1, 2, extendPacket130 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket130 0x48, extendPacket130 0x10, extendPacket130 0x780⟩,
      ⟨extendPacket130 0x6c, extendPacket130 0x22, extendPacket130 0x780⟩], [
      ⟨0, 1, extendPacket130 0x480⟩,
      ⟨0, 4, extendPacket130 0xc08⟩,
      ⟨0, 5, extendPacket130 0xc08⟩,
      ⟨1, 2, extendPacket130 0x281⟩,
      ⟨1, 4, extendPacket130 0x941⟩,
      ⟨1, 5, extendPacket130 0x9b4⟩,
      ⟨2, 4, extendPacket130 0x281⟩,
      ⟨2, 5, extendPacket130 0x281⟩]⟩,
    ⟨8, [
      ⟨extendPacket130 0x7, extendPacket130 0x23, extendPacket130 0x4848⟩,
      ⟨extendPacket130 0x74, extendPacket130 0x26, extendPacket130 0x4848⟩], [
      ⟨0, 1, extendPacket130 0x13c⟩,
      ⟨0, 2, extendPacket130 0x43c0⟩,
      ⟨0, 5, extendPacket130 0xafc⟩,
      ⟨1, 2, extendPacket130 0x888⟩,
      ⟨1, 5, extendPacket130 0x9b4⟩,
      ⟨2, 5, extendPacket130 0x1c9⟩]⟩,
    ⟨8, [
      ⟨extendPacket130 0x2f, extendPacket130 0x2b, extendPacket130 0x4c8⟩,
      ⟨extendPacket130 0x5c, extendPacket130 0x2e, extendPacket130 0x4c8⟩], [
      ⟨0, 1, extendPacket130 0x13c⟩,
      ⟨0, 2, extendPacket130 0xf40⟩,
      ⟨0, 5, extendPacket130 0xafc⟩,
      ⟨1, 2, extendPacket130 0x888⟩,
      ⟨1, 5, extendPacket130 0x9b4⟩,
      ⟨2, 5, extendPacket130 0x1c9⟩]⟩,
    ⟨8, [
      ⟨extendPacket130 0x4f, extendPacket130 0x33, extendPacket130 0x4c8⟩,
      ⟨extendPacket130 0x3c, extendPacket130 0x36, extendPacket130 0x4c8⟩], [
      ⟨0, 1, extendPacket130 0x13c⟩,
      ⟨0, 2, extendPacket130 0xf40⟩,
      ⟨0, 5, extendPacket130 0xafc⟩,
      ⟨1, 2, extendPacket130 0x888⟩,
      ⟨1, 5, extendPacket130 0x9b4⟩,
      ⟨2, 5, extendPacket130 0x1c9⟩]⟩,
    ⟨8, [
      ⟨extendPacket130 0x24, extendPacket130 0x32, extendPacket130 0x4848⟩,
      ⟨extendPacket130 0x57, extendPacket130 0x37, extendPacket130 0x4848⟩], [
      ⟨0, 1, extendPacket130 0x13c⟩,
      ⟨0, 2, extendPacket130 0x43c0⟩,
      ⟨0, 5, extendPacket130 0xafc⟩,
      ⟨1, 2, extendPacket130 0x888⟩,
      ⟨1, 5, extendPacket130 0x9b4⟩,
      ⟨2, 5, extendPacket130 0x1c9⟩]⟩]⟩

theorem packet130_ok : packet130.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet130 = true)

def block130 : Section.Block 4 1 := ⟨ledger1, packet130, ⟨packet130_ok⟩⟩

def extendPacket131 := widen 8 0 0

def packet131 : Section.Packet :=
  ⟨0, masks 8 0 [0x3], 7, ![
    ⟨extendPacket131 0x63, extendPacket131 0x3303⟩,
    ⟨extendPacket131 0xe4, extendPacket131 0x7908⟩,
    ⟨extendPacket131 0x8, extendPacket131 0x7f80⟩,
    ⟨extendPacket131 0x10, extendPacket131 0x4⟩,
    ⟨extendPacket131 0x20, extendPacket131 0x10⟩,
    ⟨extendPacket131 0x40, extendPacket131 0x20⟩,
    ⟨extendPacket131 0x80, extendPacket131 0x140⟩], [
    ⟨8, [
      ⟨extendPacket131 0x43, extendPacket131 0x11, extendPacket131 0x3003⟩,
      ⟨extendPacket131 0x23, extendPacket131 0x21, extendPacket131 0x2121⟩,
      ⟨extendPacket131 0x2b, extendPacket131 0x25, extendPacket131 0x40a1⟩,
      ⟨extendPacket131 0x13, extendPacket131 0x39, extendPacket131 0x33⟩,
      ⟨extendPacket131 0x1b, extendPacket131 0x3d, extendPacket131 0x33⟩,
      ⟨extendPacket131 0x44, extendPacket131 0x52, extendPacket131 0x5050⟩,
      ⟨extendPacket131 0x27, extendPacket131 0x53, extendPacket131 0x4b⟩,
      ⟨extendPacket131 0x4c, extendPacket131 0x56, extendPacket131 0x198⟩], [
      ⟨0, 1, extendPacket131 0x51cb⟩,
      ⟨0, 2, extendPacket131 0x1ca⟩,
      ⟨0, 4, extendPacket131 0x2140⟩,
      ⟨0, 5, extendPacket131 0x2140⟩,
      ⟨0, 6, extendPacket131 0x34b⟩,
      ⟨1, 2, extendPacket131 0x4088⟩,
      ⟨1, 4, extendPacket131 0x4141⟩,
      ⟨1, 5, extendPacket131 0x4141⟩,
      ⟨1, 6, extendPacket131 0x5001⟩,
      ⟨2, 4, extendPacket131 0x1c9⟩,
      ⟨2, 5, extendPacket131 0x1c9⟩,
      ⟨2, 6, extendPacket131 0x281⟩]⟩,
    ⟨8, [
      ⟨extendPacket131 0x18, extendPacket131 0xc, extendPacket131 0x780⟩,
      ⟨extendPacket131 0x4b, extendPacket131 0x15, extendPacket131 0x891⟩,
      ⟨extendPacket131 0xcc, extendPacket131 0x16, extendPacket131 0x618⟩,
      ⟨extendPacket131 0x3, extendPacket131 0x31, extendPacket131 0x1111⟩,
      ⟨extendPacket131 0x84, extendPacket131 0x32, extendPacket131 0x1818⟩], [
      ⟨0, 1, extendPacket131 0x1a80⟩,
      ⟨0, 2, extendPacket131 0x1c9⟩,
      ⟨0, 3, extendPacket131 0x348⟩,
      ⟨0, 4, extendPacket131 0x348⟩,
      ⟨0, 5, extendPacket131 0x1c9⟩,
      ⟨1, 2, extendPacket131 0xc08⟩,
      ⟨1, 5, extendPacket131 0x888⟩,
      ⟨2, 3, extendPacket131 0x480⟩,
      ⟨2, 4, extendPacket131 0x480⟩]⟩,
    ⟨8, [
      ⟨extendPacket131 0x6b, extendPacket131 0x5, extendPacket131 0x4803⟩,
      ⟨extendPacket131 0x28, extendPacket131 0x14, extendPacket131 0x1980⟩,
      ⟨extendPacket131 0x64, extendPacket131 0x42, extendPacket131 0x4848⟩,
      ⟨extendPacket131 0x7, extendPacket131 0x43, extendPacket131 0x942⟩,
      ⟨extendPacket131 0xf, extendPacket131 0x47, extendPacket131 0x1089⟩], [
      ⟨0, 1, extendPacket131 0x51cb⟩,
      ⟨0, 2, extendPacket131 0x1ca⟩,
      ⟨0, 4, extendPacket131 0x1140⟩,
      ⟨0, 6, extendPacket131 0x34b⟩,
      ⟨1, 2, extendPacket131 0x4088⟩,
      ⟨1, 4, extendPacket131 0x941⟩,
      ⟨1, 6, extendPacket131 0x5001⟩,
      ⟨2, 4, extendPacket131 0x1c9⟩,
      ⟨2, 6, extendPacket131 0x281⟩]⟩,
    ⟨8, [
      ⟨extendPacket131 0x63, extendPacket131 0x1, extendPacket131 0x303⟩,
      ⟨extendPacket131 0x87, extendPacket131 0x3, extendPacket131 0xa0a⟩,
      ⟨extendPacket131 0x8, extendPacket131 0x4, extendPacket131 0x1980⟩,
      ⟨extendPacket131 0x8f, extendPacket131 0x7, extendPacket131 0x1089⟩], [
      ⟨0, 1, extendPacket131 0x1a83⟩,
      ⟨0, 2, extendPacket131 0x1c9⟩,
      ⟨1, 2, extendPacket131 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket131 0x48, extendPacket131 0x24, extendPacket131 0x1e00⟩,
      ⟨extendPacket131 0x6c, extendPacket131 0x46, extendPacket131 0x780⟩,
      ⟨extendPacket131 0x17, extendPacket131 0x4b, extendPacket131 0x909⟩,
      ⟨extendPacket131 0x1f, extendPacket131 0x4f, extendPacket131 0x1089⟩], [
      ⟨0, 1, extendPacket131 0x1a80⟩,
      ⟨0, 2, extendPacket131 0x1c9⟩,
      ⟨0, 3, extendPacket131 0x1140⟩,
      ⟨0, 5, extendPacket131 0x1208⟩,
      ⟨1, 2, extendPacket131 0xc08⟩,
      ⟨1, 3, extendPacket131 0x941⟩,
      ⟨1, 5, extendPacket131 0x941⟩,
      ⟨1, 6, extendPacket131 0x1801⟩,
      ⟨2, 3, extendPacket131 0x1c9⟩,
      ⟨2, 5, extendPacket131 0x549⟩,
      ⟨2, 6, extendPacket131 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket131 0xac, extendPacket131 0x26, extendPacket131 0x2a8⟩,
      ⟨extendPacket131 0xb, extendPacket131 0x35, extendPacket131 0x8a2⟩,
      ⟨extendPacket131 0x24, extendPacket131 0x62, extendPacket131 0x2828⟩,
      ⟨extendPacket131 0x83, extendPacket131 0x71, extendPacket131 0x2222⟩], [
      ⟨0, 1, extendPacket131 0x2a80⟩,
      ⟨0, 2, extendPacket131 0x282⟩,
      ⟨0, 4, extendPacket131 0x2208⟩,
      ⟨0, 6, extendPacket131 0x282⟩,
      ⟨1, 2, extendPacket131 0x888⟩,
      ⟨1, 4, extendPacket131 0x941⟩,
      ⟨1, 6, extendPacket131 0x888⟩,
      ⟨2, 4, extendPacket131 0x1c9⟩]⟩,
    ⟨8, [
      ⟨extendPacket131 0x88, extendPacket131 0x44, extendPacket131 0x1e00⟩,
      ⟨extendPacket131 0x2c, extendPacket131 0x66, extendPacket131 0x780⟩,
      ⟨extendPacket131 0x4f, extendPacket131 0x67, extendPacket131 0x1089⟩,
      ⟨extendPacket131 0x67, extendPacket131 0x73, extendPacket131 0x909⟩], [
      ⟨0, 1, extendPacket131 0x1a80⟩,
      ⟨0, 2, extendPacket131 0x1c9⟩,
      ⟨0, 4, extendPacket131 0x1c9⟩,
      ⟨0, 5, extendPacket131 0x1208⟩,
      ⟨1, 2, extendPacket131 0xc08⟩,
      ⟨1, 4, extendPacket131 0x888⟩,
      ⟨1, 5, extendPacket131 0x941⟩,
      ⟨2, 5, extendPacket131 0x549⟩]⟩,
    ⟨8, [
      ⟨extendPacket131 0x68, extendPacket131 0x34, extendPacket131 0x1980⟩,
      ⟨extendPacket131 0x2f, extendPacket131 0x57, extendPacket131 0x10c2⟩,
      ⟨extendPacket131 0x47, extendPacket131 0x63, extendPacket131 0x942⟩], [
      ⟨0, 1, extendPacket131 0x1a80⟩,
      ⟨0, 2, extendPacket131 0x1ca⟩,
      ⟨0, 4, extendPacket131 0x1ca⟩,
      ⟨0, 5, extendPacket131 0x108a⟩,
      ⟨1, 2, extendPacket131 0xbc0⟩,
      ⟨1, 4, extendPacket131 0x941⟩,
      ⟨1, 6, extendPacket131 0x1801⟩,
      ⟨2, 5, extendPacket131 0x1c9⟩,
      ⟨2, 6, extendPacket131 0x1c9⟩,
      ⟨4, 6, extendPacket131 0x1c9⟩,
      ⟨5, 6, extendPacket131 0x1c9⟩]⟩]⟩

theorem packet131_ok : packet131.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet131 = true)

def block131 : Section.Block 4 1 := ⟨ledger2, packet131, ⟨packet131_ok⟩⟩

def extendPacket132 := widen 8 0 0

def packet132 : Section.Packet :=
  ⟨0, masks 8 0 [0x5], 7, ![
    ⟨extendPacket132 0xd2, extendPacket132 0x6702⟩,
    ⟨extendPacket132 0x55, extendPacket132 0x2d09⟩,
    ⟨extendPacket132 0x8, extendPacket132 0x7f80⟩,
    ⟨extendPacket132 0x10, extendPacket132 0x4⟩,
    ⟨extendPacket132 0x20, extendPacket132 0x10⟩,
    ⟨extendPacket132 0x40, extendPacket132 0x20⟩,
    ⟨extendPacket132 0x80, extendPacket132 0x140⟩], [
    ⟨8, [
      ⟨extendPacket132 0x5d, extendPacket132 0x6, extendPacket132 0x1089⟩,
      ⟨extendPacket132 0x45, extendPacket132 0xa, extendPacket132 0x909⟩,
      ⟨extendPacket132 0xca, extendPacket132 0xd, extendPacket132 0x1806⟩,
      ⟨extendPacket132 0x4d, extendPacket132 0xe, extendPacket132 0x285⟩,
      ⟨extendPacket132 0x82, extendPacket132 0x29, extendPacket132 0x606⟩,
      ⟨extendPacket132 0x5, extendPacket132 0x2a, extendPacket132 0x505⟩], [
      ⟨0, 1, extendPacket132 0xe80⟩,
      ⟨0, 2, extendPacket132 0x1202⟩,
      ⟨0, 5, extendPacket132 0x282⟩,
      ⟨1, 2, extendPacket132 0x1808⟩,
      ⟨1, 3, extendPacket132 0x9⟩,
      ⟨1, 5, extendPacket132 0x1c3⟩,
      ⟨2, 3, extendPacket132 0x1080⟩]⟩,
    ⟨8, [
      ⟨extendPacket132 0x28, extendPacket132 0x14, extendPacket132 0x1980⟩,
      ⟨extendPacket132 0x25, extendPacket132 0x3a, extendPacket132 0x505⟩,
      ⟨extendPacket132 0x2d, extendPacket132 0x3e, extendPacket132 0x285⟩,
      ⟨extendPacket132 0x5a, extendPacket132 0x45, extendPacket132 0x1980⟩,
      ⟨extendPacket132 0x42, extendPacket132 0x49, extendPacket132 0x606⟩,
      ⟨extendPacket132 0x4a, extendPacket132 0x4d, extendPacket132 0x186⟩], [
      ⟨0, 1, extendPacket132 0xe80⟩,
      ⟨0, 2, extendPacket132 0x1202⟩,
      ⟨0, 4, extendPacket132 0x601⟩,
      ⟨0, 5, extendPacket132 0x601⟩,
      ⟨1, 2, extendPacket132 0x1c3⟩,
      ⟨1, 4, extendPacket132 0x942⟩,
      ⟨1, 6, extendPacket132 0xc02⟩,
      ⟨2, 4, extendPacket132 0x1143⟩,
      ⟨2, 5, extendPacket132 0x1c3⟩,
      ⟨2, 6, extendPacket132 0x1202⟩]⟩,
    ⟨8, [
      ⟨extendPacket132 0x9a, extendPacket132 0x25, extendPacket132 0x8a2⟩,
      ⟨extendPacket132 0x8a, extendPacket132 0x2d, extendPacket132 0x10a4⟩,
      ⟨extendPacket132 0xd, extendPacket132 0x2e, extendPacket132 0x5005⟩,
      ⟨extendPacket132 0x12, extendPacket132 0x61, extendPacket132 0x6060⟩,
      ⟨extendPacket132 0x2, extendPacket132 0x69, extendPacket132 0x66⟩,
      ⟨extendPacket132 0x85, extendPacket132 0x6a, extendPacket132 0x2805⟩], [
      ⟨0, 1, extendPacket132 0x6880⟩,
      ⟨0, 2, extendPacket132 0x5002⟩,
      ⟨0, 3, extendPacket132 0x61c2⟩,
      ⟨0, 6, extendPacket132 0x4082⟩,
      ⟨1, 2, extendPacket132 0x1801⟩,
      ⟨1, 3, extendPacket132 0x942⟩,
      ⟨1, 6, extendPacket132 0x881⟩,
      ⟨2, 3, extendPacket132 0x1c3⟩,
      ⟨3, 6, extendPacket132 0x1c3⟩]⟩,
    ⟨8, [
      ⟨extendPacket132 0x18, extendPacket132 0xc, extendPacket132 0x4c80⟩,
      ⟨extendPacket132 0x15, extendPacket132 0x22, extendPacket132 0x909⟩,
      ⟨extendPacket132 0x52, extendPacket132 0x41, extendPacket132 0x4242⟩,
      ⟨extendPacket132 0x7, extendPacket132 0x43, extendPacket132 0x348⟩,
      ⟨extendPacket132 0xf, extendPacket132 0x47, extendPacket132 0x483⟩], [
      ⟨0, 1, extendPacket132 0x7cb⟩,
      ⟨0, 2, extendPacket132 0x4082⟩,
      ⟨0, 3, extendPacket132 0x4401⟩,
      ⟨0, 6, extendPacket132 0x4200⟩,
      ⟨1, 2, extendPacket132 0x881⟩,
      ⟨1, 3, extendPacket132 0x942⟩,
      ⟨1, 5, extendPacket132 0x94b⟩,
      ⟨1, 6, extendPacket132 0x549⟩,
      ⟨2, 3, extendPacket132 0x1c3⟩,
      ⟨2, 6, extendPacket132 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket132 0x55, extendPacket132 0x2, extendPacket132 0x909⟩,
      ⟨extendPacket132 0x87, extendPacket132 0x3, extendPacket132 0xa0a⟩,
      ⟨extendPacket132 0x8, extendPacket132 0x4, extendPacket132 0x780⟩,
      ⟨extendPacket132 0x8f, extendPacket132 0x7, extendPacket132 0x483⟩], [
      ⟨0, 1, extendPacket132 0xe89⟩,
      ⟨0, 2, extendPacket132 0x282⟩,
      ⟨1, 2, extendPacket132 0x1c3⟩]⟩,
    ⟨8, [
      ⟨extendPacket132 0x1d, extendPacket132 0x26, extendPacket132 0x5280⟩,
      ⟨extendPacket132 0x58, extendPacket132 0x2c, extendPacket132 0x1e00⟩,
      ⟨extendPacket132 0x27, extendPacket132 0x53, extendPacket132 0x4803⟩,
      ⟨extendPacket132 0x2f, extendPacket132 0x57, extendPacket132 0x483⟩], [
      ⟨0, 1, extendPacket132 0xe80⟩,
      ⟨0, 2, extendPacket132 0x4082⟩,
      ⟨0, 3, extendPacket132 0x601⟩,
      ⟨0, 4, extendPacket132 0x4401⟩,
      ⟨0, 5, extendPacket132 0x4401⟩,
      ⟨0, 6, extendPacket132 0x4200⟩,
      ⟨1, 2, extendPacket132 0x1801⟩,
      ⟨1, 3, extendPacket132 0x942⟩,
      ⟨1, 4, extendPacket132 0x942⟩,
      ⟨1, 5, extendPacket132 0x942⟩,
      ⟨1, 6, extendPacket132 0xc02⟩,
      ⟨2, 3, extendPacket132 0x1143⟩,
      ⟨2, 4, extendPacket132 0x1c3⟩,
      ⟨2, 5, extendPacket132 0x1c3⟩,
      ⟨2, 6, extendPacket132 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket132 0x48, extendPacket132 0x24, extendPacket132 0x4c80⟩,
      ⟨extendPacket132 0x17, extendPacket132 0x4b, extendPacket132 0x4803⟩,
      ⟨extendPacket132 0x1f, extendPacket132 0x4f, extendPacket132 0x483⟩], [
      ⟨0, 1, extendPacket132 0x4c80⟩,
      ⟨0, 2, extendPacket132 0x4082⟩,
      ⟨0, 3, extendPacket132 0x4401⟩,
      ⟨0, 5, extendPacket132 0x4401⟩,
      ⟨0, 6, extendPacket132 0x4200⟩,
      ⟨1, 2, extendPacket132 0x881⟩,
      ⟨1, 3, extendPacket132 0x942⟩,
      ⟨1, 5, extendPacket132 0x942⟩,
      ⟨1, 6, extendPacket132 0xc02⟩,
      ⟨2, 3, extendPacket132 0x1c3⟩,
      ⟨2, 5, extendPacket132 0x1c3⟩,
      ⟨2, 6, extendPacket132 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket132 0x88, extendPacket132 0x44, extendPacket132 0x4c80⟩,
      ⟨extendPacket132 0x47, extendPacket132 0x63, extendPacket132 0x4803⟩,
      ⟨extendPacket132 0x4f, extendPacket132 0x67, extendPacket132 0x483⟩], [
      ⟨0, 1, extendPacket132 0x4c80⟩,
      ⟨0, 2, extendPacket132 0x4082⟩,
      ⟨0, 5, extendPacket132 0x4401⟩,
      ⟨1, 2, extendPacket132 0x881⟩,
      ⟨1, 5, extendPacket132 0x942⟩,
      ⟨2, 5, extendPacket132 0x1c3⟩]⟩]⟩

theorem packet132_ok : packet132.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet132 = true)

end Levine.ChartWalshPrice.SignedPivot4_1
