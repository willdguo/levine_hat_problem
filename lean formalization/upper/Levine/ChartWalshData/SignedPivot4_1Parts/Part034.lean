import Levine.ChartWalshData.SignedPivot4_1Parts.Part033

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem packet98_ok : packet98.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet98 = true)

def block98 : Section.Block 4 1 := ⟨ledger0, packet98, ⟨packet98_ok⟩⟩

def extendPacket99 := widen 8 0 0

def packet99 : Section.Packet :=
  ⟨0, masks 8 0 [0x3, 0x55], 6, ![
    ⟨extendPacket99 0x63, extendPacket99 0x3303⟩,
    ⟨extendPacket99 0x8, extendPacket99 0x7f80⟩,
    ⟨extendPacket99 0x50, extendPacket99 0x24⟩,
    ⟨extendPacket99 0x20, extendPacket99 0x10⟩,
    ⟨extendPacket99 0xe4, extendPacket99 0x7908⟩,
    ⟨extendPacket99 0x80, extendPacket99 0x140⟩], [
    ⟨8, [
      ⟨extendPacket99 0x6b, extendPacket99 0x3, extendPacket99 0x4c80⟩,
      ⟨extendPacket99 0x33, extendPacket99 0x5, extendPacket99 0x3300⟩,
      ⟨extendPacket99 0x43, extendPacket99 0x9, extendPacket99 0x1111⟩,
      ⟨extendPacket99 0x4b, extendPacket99 0xb, extendPacket99 0x891⟩,
      ⟨extendPacket99 0xc4, extendPacket99 0x18, extendPacket99 0x6018⟩,
      ⟨extendPacket99 0xcc, extendPacket99 0x1a, extendPacket99 0x618⟩], [
      ⟨0, 1, extendPacket99 0x4e01⟩,
      ⟨0, 2, extendPacket99 0x3348⟩,
      ⟨0, 3, extendPacket99 0x3348⟩,
      ⟨0, 4, extendPacket99 0x2a80⟩,
      ⟨1, 3, extendPacket99 0x4c80⟩,
      ⟨1, 4, extendPacket99 0x4408⟩]⟩,
    ⟨8, [
      ⟨extendPacket99 0xc3, extendPacket99 0x29, extendPacket99 0x2211⟩,
      ⟨extendPacket99 0xcb, extendPacket99 0x2b, extendPacket99 0x4411⟩,
      ⟨extendPacket99 0x34, extendPacket99 0x34, extendPacket99 0x7800⟩,
      ⟨extendPacket99 0x3c, extendPacket99 0x36, extendPacket99 0x780⟩,
      ⟨extendPacket99 0x44, extendPacket99 0x38, extendPacket99 0x1818⟩,
      ⟨extendPacket99 0x4c, extendPacket99 0x3a, extendPacket99 0x198⟩], [
      ⟨0, 1, extendPacket99 0x4e01⟩,
      ⟨0, 2, extendPacket99 0x3348⟩,
      ⟨0, 3, extendPacket99 0x3348⟩,
      ⟨0, 4, extendPacket99 0x2a80⟩,
      ⟨1, 2, extendPacket99 0x4c80⟩,
      ⟨1, 3, extendPacket99 0x4c80⟩,
      ⟨1, 4, extendPacket99 0x4408⟩]⟩,
    ⟨8, [
      ⟨extendPacket99 0x93, extendPacket99 0x2d, extendPacket99 0x2211⟩,
      ⟨extendPacket99 0x9b, extendPacket99 0x2f, extendPacket99 0x4411⟩,
      ⟨extendPacket99 0x27, extendPacket99 0x39, extendPacket99 0x4b00⟩,
      ⟨extendPacket99 0x2f, extendPacket99 0x3b, extendPacket99 0x3480⟩,
      ⟨extendPacket99 0x14, extendPacket99 0x3c, extendPacket99 0x1818⟩,
      ⟨extendPacket99 0x1c, extendPacket99 0x3e, extendPacket99 0x198⟩], [
      ⟨0, 1, extendPacket99 0x31c9⟩,
      ⟨0, 2, extendPacket99 0x3348⟩,
      ⟨0, 4, extendPacket99 0x2a80⟩,
      ⟨1, 2, extendPacket99 0x4c80⟩,
      ⟨1, 4, extendPacket99 0x4408⟩]⟩,
    ⟨8, [
      ⟨extendPacket99 0x58, extendPacket99 0x6, extendPacket99 0x7f80⟩,
      ⟨extendPacket99 0x13, extendPacket99 0xd, extendPacket99 0x1111⟩,
      ⟨extendPacket99 0x1b, extendPacket99 0xf, extendPacket99 0x891⟩,
      ⟨extendPacket99 0x94, extendPacket99 0x1c, extendPacket99 0x6018⟩,
      ⟨extendPacket99 0x9c, extendPacket99 0x1e, extendPacket99 0x618⟩], [
      ⟨0, 1, extendPacket99 0x31c9⟩,
      ⟨0, 3, extendPacket99 0x3348⟩,
      ⟨0, 4, extendPacket99 0x2a80⟩,
      ⟨1, 3, extendPacket99 0x4c80⟩,
      ⟨1, 4, extendPacket99 0x4408⟩]⟩,
    ⟨8, [
      ⟨extendPacket99 0x3b, extendPacket99 0x7, extendPacket99 0x4803⟩,
      ⟨extendPacket99 0x28, extendPacket99 0xa, extendPacket99 0x1980⟩,
      ⟨extendPacket99 0x64, extendPacket99 0x30, extendPacket99 0x4848⟩,
      ⟨extendPacket99 0x7, extendPacket99 0x31, extendPacket99 0x942⟩,
      ⟨extendPacket99 0xf, extendPacket99 0x33, extendPacket99 0x1089⟩], [
      ⟨0, 1, extendPacket99 0x49ca⟩,
      ⟨0, 2, extendPacket99 0x3⟩,
      ⟨0, 3, extendPacket99 0x1140⟩,
      ⟨0, 4, extendPacket99 0x19cb⟩,
      ⟨0, 5, extendPacket99 0x1143⟩,
      ⟨1, 2, extendPacket99 0x4800⟩,
      ⟨1, 3, extendPacket99 0x888⟩,
      ⟨1, 4, extendPacket99 0x4088⟩,
      ⟨1, 5, extendPacket99 0x4088⟩]⟩,
    ⟨8, [
      ⟨extendPacket99 0x63, extendPacket99 0x1, extendPacket99 0x3300⟩,
      ⟨extendPacket99 0x8, extendPacket99 0x2, extendPacket99 0x6180⟩,
      ⟨extendPacket99 0x87, extendPacket99 0x11, extendPacket99 0x4209⟩,
      ⟨extendPacket99 0x8f, extendPacket99 0x13, extendPacket99 0x1089⟩], [
      ⟨0, 1, extendPacket99 0x79c9⟩,
      ⟨0, 4, extendPacket99 0x1a80⟩,
      ⟨1, 4, extendPacket99 0x4088⟩]⟩,
    ⟨8, [
      ⟨extendPacket99 0x88, extendPacket99 0x22, extendPacket99 0x1e00⟩,
      ⟨extendPacket99 0x6c, extendPacket99 0x32, extendPacket99 0x780⟩,
      ⟨extendPacket99 0x57, extendPacket99 0x35, extendPacket99 0x909⟩,
      ⟨extendPacket99 0x5f, extendPacket99 0x37, extendPacket99 0x1089⟩], [
      ⟨0, 1, extendPacket99 0x1c9⟩,
      ⟨0, 2, extendPacket99 0x1140⟩,
      ⟨0, 4, extendPacket99 0x1a80⟩,
      ⟨1, 2, extendPacket99 0x888⟩,
      ⟨1, 4, extendPacket99 0xc08⟩]⟩,
    ⟨4, [
      ⟨extendPacket99 0xb4, extendPacket99 0x14, extendPacket99 0x2828⟩,
      ⟨extendPacket99 0xbc, extendPacket99 0x16, extendPacket99 0x2a8⟩,
      ⟨extendPacket99 0xb3, extendPacket99 0x25, extendPacket99 0x2222⟩,
      ⟨extendPacket99 0xbb, extendPacket99 0x27, extendPacket99 0x8a2⟩], [
      ⟨0, 1, extendPacket99 0x282⟩,
      ⟨0, 4, extendPacket99 0x2a80⟩,
      ⟨0, 5, extendPacket99 0x2208⟩,
      ⟨1, 4, extendPacket99 0x888⟩,
      ⟨1, 5, extendPacket99 0x888⟩]⟩,
    ⟨4, [
      ⟨extendPacket99 0x78, extendPacket99 0xe, extendPacket99 0x6600⟩,
      ⟨extendPacket99 0xd7, extendPacket99 0x15, extendPacket99 0x4209⟩,
      ⟨extendPacket99 0xdf, extendPacket99 0x17, extendPacket99 0x2409⟩], [
      ⟨0, 1, extendPacket99 0x4e01⟩,
      ⟨0, 3, extendPacket99 0x2208⟩,
      ⟨0, 4, extendPacket99 0x2a80⟩,
      ⟨1, 3, extendPacket99 0x4408⟩,
      ⟨1, 4, extendPacket99 0x4408⟩]⟩]⟩

theorem packet99_ok : packet99.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet99 = true)

def block99 : Section.Block 4 1 := ⟨ledger1, packet99, ⟨packet99_ok⟩⟩

def extendPacket100 := widen 8 1 0

def packet100 : Section.Packet :=
  ⟨1, masks 8 1 [0x60063, 0x6b0065], 6, ![
    ⟨extendPacket100 0xb100b1, extendPacket100 0x54015401⟩,
    ⟨extendPacket100 0x360008, extendPacket100 0x1e0a7f80⟩,
    ⟨extendPacket100 0x100010, extendPacket100 0x40004⟩,
    ⟨extendPacket100 0x280036, extendPacket100 0x7f901e0a⟩,
    ⟨extendPacket100 0x480060, extendPacket100 0x7fa00030⟩,
    ⟨extendPacket100 0x800080, extendPacket100 0x1400140⟩], [
    ⟨16, [
      ⟨extendPacket100 0x260008, extendPacket100 0x60002, extendPacket100 0x18061e00⟩,
      ⟨extendPacket100 0x1e0026, extendPacket100 0xa000c, extendPacket100 0x208a0606⟩,
      ⟨extendPacket100 0xe002e, extendPacket100 0xe000e, extendPacket100 0x1e0186⟩,
      ⟨extendPacket100 0x210021, extendPacket100 0x250025, extendPacket100 0x11441144⟩,
      ⟨extendPacket100 0x170029, extendPacket100 0x270027, extendPacket100 0x94208c4⟩,
      ⟨extendPacket100 0x90008, extendPacket100 0x2d0002, extendPacket100 0x20940000⟩], [
      ⟨0, 1, extendPacket100 0x5a021fc0⟩,
      ⟨0, 2, extendPacket100 0x1400⟩,
      ⟨0, 3, extendPacket100 0x22b24680⟩,
      ⟨0, 5, extendPacket100 0x14001400⟩,
      ⟨1, 2, extendPacket100 0xa0a00⟩,
      ⟨1, 3, extendPacket100 0x60b143c3⟩,
      ⟨1, 5, extendPacket100 0xf430dc1⟩,
      ⟨2, 3, extendPacket100 0x20800000⟩,
      ⟨3, 5, extendPacket100 0x22b20000⟩]⟩,
    ⟨16, [
      ⟨extendPacket100 0x360018, extendPacket100 0x20006, extendPacket100 0x1e001980⟩,
      ⟨extendPacket100 0x280007, extendPacket100 0x80029, extendPacket100 0x7800942⟩,
      ⟨extendPacket100 0x7000f, extendPacket100 0x23002b, extendPacket100 0x94210c2⟩,
      ⟨extendPacket100 0x2f0018, extendPacket100 0x2b0006, extendPacket100 0x10c20000⟩], [
      ⟨0, 1, extendPacket100 0x4c300bc0⟩,
      ⟨0, 2, extendPacket100 0x1400⟩,
      ⟨0, 3, extendPacket100 0x15c05280⟩,
      ⟨0, 5, extendPacket100 0x14001400⟩,
      ⟨1, 2, extendPacket100 0xdc1⟩,
      ⟨1, 3, extendPacket100 0x43c349c3⟩,
      ⟨1, 5, extendPacket100 0xc010dc1⟩,
      ⟨3, 5, extendPacket100 0x1c00000⟩]⟩,
    ⟨12, [
      ⟨extendPacket100 0x870036, extendPacket100 0x30008, extendPacket100 0xa0a0a0a⟩,
      ⟨extendPacket100 0x38003e, extendPacket100 0xc000a, extendPacket100 0x7800410a⟩,
      ⟨extendPacket100 0x190017, extendPacket100 0x29002d, extendPacket100 0x2d00942⟩,
      ⟨extendPacket100 0x3f001f, extendPacket100 0x2f002f, extendPacket100 0x10c210c2⟩,
      ⟨extendPacket100 0x8e0088, extendPacket100 0x2e0022, extendPacket100 0x60185280⟩], [
      ⟨0, 1, extendPacket100 0x5a080bc0⟩,
      ⟨0, 2, extendPacket100 0x1400⟩,
      ⟨0, 3, extendPacket100 0x2325280⟩,
      ⟨0, 5, extendPacket100 0x50024402⟩,
      ⟨1, 2, extendPacket100 0xa0a0dc1⟩,
      ⟨1, 3, extendPacket100 0x2bfa0288⟩,
      ⟨1, 5, extendPacket100 0x17a0f43⟩,
      ⟨2, 3, extendPacket100 0x3f20000⟩,
      ⟨2, 5, extendPacket100 0x1700000⟩,
      ⟨3, 5, extendPacket100 0x22020000⟩]⟩]⟩

theorem packet100_ok : packet100.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet100 = true)

def block100 : Section.Block 4 1 := ⟨ledger0, packet100, ⟨packet100_ok⟩⟩

def extendPacket101 := widen 8 0 0

def packet101 : Section.Packet :=
  ⟨0, masks 8 0 [0x3, 0x95], 6, ![
    ⟨extendPacket101 0xe3, extendPacket101 0x3243⟩,
    ⟨extendPacket101 0x8, extendPacket101 0x7f80⟩,
    ⟨extendPacket101 0x90, extendPacket101 0x144⟩,
    ⟨extendPacket101 0x20, extendPacket101 0x10⟩,
    ⟨extendPacket101 0x40, extendPacket101 0x20⟩,
    ⟨extendPacket101 0xe4, extendPacket101 0x7908⟩], [
    ⟨8, [
      ⟨extendPacket101 0x28, extendPacket101 0xa, extendPacket101 0x7f80⟩,
      ⟨extendPacket101 0x33, extendPacket101 0x15, extendPacket101 0x2121⟩,
      ⟨extendPacket101 0x3b, extendPacket101 0x17, extendPacket101 0x40a1⟩,
      ⟨extendPacket101 0x83, extendPacket101 0x19, extendPacket101 0x33⟩,
      ⟨extendPacket101 0x8b, extendPacket101 0x1b, extendPacket101 0x33⟩,
      ⟨extendPacket101 0x54, extendPacket101 0x2c, extendPacket101 0x1818⟩,
      ⟨extendPacket101 0x5c, extendPacket101 0x2e, extendPacket101 0x618⟩], [
      ⟨0, 1, extendPacket101 0x70ce⟩,
      ⟨0, 2, extendPacket101 0x3000⟩,
      ⟨0, 3, extendPacket101 0x2208⟩,
      ⟨0, 4, extendPacket101 0x2208⟩,
      ⟨0, 5, extendPacket101 0x1384⟩,
      ⟨1, 2, extendPacket101 0x4fc8⟩,
      ⟨1, 3, extendPacket101 0x4385⟩,
      ⟨1, 4, extendPacket101 0x4385⟩,
      ⟨1, 5, extendPacket101 0xc08⟩]⟩,
    ⟨8, [
      ⟨extendPacket101 0x5b, extendPacket101 0xf, extendPacket101 0x4c80⟩,
      ⟨extendPacket101 0x48, extendPacket101 0x12, extendPacket101 0x7f80⟩,
      ⟨extendPacket101 0x13, extendPacket101 0x1d, extendPacket101 0x1122⟩,
      ⟨extendPacket101 0x1b, extendPacket101 0x1f, extendPacket101 0x8a2⟩,
      ⟨extendPacket101 0x34, extendPacket101 0x34, extendPacket101 0x2828⟩,
      ⟨extendPacket101 0x3c, extendPacket101 0x36, extendPacket101 0x2a8⟩], [
      ⟨0, 1, extendPacket101 0x744e⟩,
      ⟨0, 2, extendPacket101 0x3000⟩,
      ⟨0, 3, extendPacket101 0x1208⟩,
      ⟨0, 5, extendPacket101 0x2384⟩,
      ⟨1, 2, extendPacket101 0x4fc8⟩,
      ⟨1, 3, extendPacket101 0x4705⟩,
      ⟨1, 4, extendPacket101 0x4c80⟩,
      ⟨1, 5, extendPacket101 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket101 0x4f, extendPacket101 0x33, extendPacket101 0x3480⟩,
      ⟨extendPacket101 0x84, extendPacket101 0x38, extendPacket101 0x3030⟩,
      ⟨extendPacket101 0x8c, extendPacket101 0x3a, extendPacket101 0x4b0⟩,
      ⟨extendPacket101 0x14, extendPacket101 0x3c, extendPacket101 0x78⟩,
      ⟨extendPacket101 0x1c, extendPacket101 0x3e, extendPacket101 0x78⟩], [
      ⟨0, 1, extendPacket101 0x25c0⟩,
      ⟨0, 3, extendPacket101 0x3000⟩,
      ⟨0, 5, extendPacket101 0x1384⟩,
      ⟨1, 3, extendPacket101 0x480⟩,
      ⟨1, 5, extendPacket101 0x1208⟩]⟩,
    ⟨8, [
      ⟨extendPacket101 0x8, extendPacket101 0x2, extendPacket101 0x4b00⟩,
      ⟨extendPacket101 0x53, extendPacket101 0xd, extendPacket101 0x303⟩,
      ⟨extendPacket101 0x74, extendPacket101 0x24, extendPacket101 0x4848⟩,
      ⟨extendPacket101 0x27, extendPacket101 0x29, extendPacket101 0x4b⟩], [
      ⟨0, 1, extendPacket101 0x1208⟩,
      ⟨0, 2, extendPacket101 0x34b⟩,
      ⟨0, 3, extendPacket101 0x2c4⟩,
      ⟨0, 5, extendPacket101 0x10cf⟩,
      ⟨1, 2, extendPacket101 0x4800⟩,
      ⟨1, 5, extendPacket101 0x5905⟩,
      ⟨2, 5, extendPacket101 0x1c9⟩,
      ⟨3, 5, extendPacket101 0x18c⟩]⟩,
    ⟨8, [
      ⟨extendPacket101 0xc3, extendPacket101 0x9, extendPacket101 0x2211⟩,
      ⟨extendPacket101 0xcb, extendPacket101 0xb, extendPacket101 0x4411⟩,
      ⟨extendPacket101 0xc4, extendPacket101 0x28, extendPacket101 0x6018⟩,
      ⟨extendPacket101 0xcc, extendPacket101 0x2a, extendPacket101 0x618⟩], [
      ⟨0, 1, extendPacket101 0x4705⟩,
      ⟨0, 5, extendPacket101 0x2384⟩,
      ⟨1, 5, extendPacket101 0x4408⟩]⟩,
    ⟨8, [
      ⟨extendPacket101 0x7b, extendPacket101 0x7, extendPacket101 0x483⟩,
      ⟨extendPacket101 0xf, extendPacket101 0x23, extendPacket101 0x4b⟩,
      ⟨extendPacket101 0x7c, extendPacket101 0x26, extendPacket101 0x4c8⟩], [
      ⟨0, 1, extendPacket101 0x15c0⟩,
      ⟨0, 2, extendPacket101 0x34b⟩,
      ⟨0, 5, extendPacket101 0x10cf⟩,
      ⟨1, 2, extendPacket101 0x348⟩,
      ⟨1, 5, extendPacket101 0x1585⟩,
      ⟨2, 5, extendPacket101 0x1c9⟩]⟩,
    ⟨8, [
      ⟨extendPacket101 0x73, extendPacket101 0x5, extendPacket101 0x303⟩,
      ⟨extendPacket101 0x7, extendPacket101 0x21, extendPacket101 0x303⟩], [
      ⟨0, 1, extendPacket101 0x1140⟩,
      ⟨0, 2, extendPacket101 0x3⟩,
      ⟨0, 5, extendPacket101 0x1387⟩,
      ⟨1, 2, extendPacket101 0x348⟩,
      ⟨1, 5, extendPacket101 0x1105⟩]⟩,
    ⟨8, [
      ⟨extendPacket101 0x2f, extendPacket101 0x2b, extendPacket101 0x4b⟩,
      ⟨extendPacket101 0x47, extendPacket101 0x31, extendPacket101 0x4b⟩], [
      ⟨0, 1, extendPacket101 0x1143⟩,
      ⟨0, 3, extendPacket101 0x2c7⟩,
      ⟨0, 4, extendPacket101 0x2c7⟩,
      ⟨0, 5, extendPacket101 0x1384⟩,
      ⟨1, 3, extendPacket101 0x30d⟩,
      ⟨1, 4, extendPacket101 0x30d⟩,
      ⟨1, 5, extendPacket101 0x1208⟩,
      ⟨3, 5, extendPacket101 0x18c⟩,
      ⟨4, 5, extendPacket101 0x18c⟩]⟩,
    ⟨4, [
      ⟨extendPacket101 0xe3, extendPacket101 0x1, extendPacket101 0x3003⟩,
      ⟨extendPacket101 0xeb, extendPacket101 0x3, extendPacket101 0x4803⟩,
      ⟨extendPacket101 0x98, extendPacket101 0x6, extendPacket101 0x2a80⟩,
      ⟨extendPacket101 0x97, extendPacket101 0x25, extendPacket101 0x4209⟩,
      ⟨extendPacket101 0x9f, extendPacket101 0x27, extendPacket101 0x1089⟩], [
      ⟨0, 1, extendPacket101 0x3b86⟩,
      ⟨0, 2, extendPacket101 0x3000⟩,
      ⟨0, 5, extendPacket101 0x1384⟩,
      ⟨1, 2, extendPacket101 0x4800⟩,
      ⟨1, 5, extendPacket101 0x4088⟩]⟩,
    ⟨4, [
      ⟨extendPacket101 0xac, extendPacket101 0x32, extendPacket101 0x2a8⟩,
      ⟨extendPacket101 0xa3, extendPacket101 0x11, extendPacket101 0x2222⟩,
      ⟨extendPacket101 0xab, extendPacket101 0x13, extendPacket101 0x8a2⟩,
      ⟨extendPacket101 0xa4, extendPacket101 0x30, extendPacket101 0x2828⟩], [
      ⟨0, 1, extendPacket101 0xb86⟩,
      ⟨0, 5, extendPacket101 0x2384⟩,
      ⟨1, 5, extendPacket101 0x888⟩]⟩,
    ⟨4, [
      ⟨extendPacket101 0xb8, extendPacket101 0xe, extendPacket101 0x2a80⟩,
      ⟨extendPacket101 0xb7, extendPacket101 0x2d, extendPacket101 0xa0a⟩,
      ⟨extendPacket101 0xbf, extendPacket101 0x2f, extendPacket101 0x208a⟩], [
      ⟨0, 1, extendPacket101 0xb86⟩,
      ⟨0, 5, extendPacket101 0x2384⟩,
      ⟨1, 5, extendPacket101 0x888⟩]⟩,
    ⟨4, [
      ⟨extendPacket101 0xd8, extendPacket101 0x16, extendPacket101 0x6600⟩,
      ⟨extendPacket101 0xd7, extendPacket101 0x35, extendPacket101 0x4209⟩,
      ⟨extendPacket101 0xdf, extendPacket101 0x37, extendPacket101 0x2409⟩], [
      ⟨0, 1, extendPacket101 0x4705⟩,
      ⟨0, 5, extendPacket101 0x2384⟩,
      ⟨1, 5, extendPacket101 0x4408⟩]⟩]⟩

theorem packet101_ok : packet101.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet101 = true)

def block101 : Section.Block 4 1 := ⟨ledger1, packet101, ⟨packet101_ok⟩⟩

def extendPacket102 := widen 8 2 0

def packet102 : Section.Packet :=
  ⟨2, masks 8 2 [0x6000600b30003, 0xab00ab00b500e5], 6, ![
    ⟨extendPacket102 0xb900b900b100e3, extendPacket102 0x2b812b8154013243⟩,
    ⟨extendPacket102 0x36003600080008, extendPacket102 0x1e0a1e0a7f807f80⟩,
    ⟨extendPacket102 0x10001000b60010, extendPacket102 0x400041f4a0004⟩,
    ⟨extendPacket102 0x280028009000e4, extendPacket102 0x7f907f9001447908⟩,
    ⟨extendPacket102 0x400040004000a0, extendPacket102 0x20002000200150⟩,
    ⟨extendPacket102 0x88008800a000c0, extendPacket102 0x7ec07ec001500160⟩], [
    ⟨8, [
      ⟨extendPacket102 0x36003600590018, extendPacket102 0x2000200330006, extendPacket102 0x1e001e002a800780⟩,
      ⟨extendPacket102 0x9100910056001f, extendPacket102 0x900090034000f, extendPacket102 0x441144110c121089⟩,
      ⟨extendPacket102 0x1e001e005e0043, extendPacket102 0xa000a00360011, extendPacket102 0x4092409240921111⟩,
      ⟨extendPacket102 0x88008800c1004c, extendPacket102 0x2000200039001a, extendPacket102 0x5280528044110618⟩,
      ⟨extendPacket102 0x7000700c90018, extendPacket102 0x230023003b0006, extendPacket102 0x4803480322110000⟩], [
      ⟨0, 1, extendPacket102 0x2530253499501c9⟩,
      ⟨0, 2, extendPacket102 0x45941089⟩,
      ⟨0, 3, extendPacket102 0xd100d144020339⟩,
      ⟨0, 4, extendPacket102 0x1131⟩,
      ⟨0, 5, extendPacket102 0xe830e8300000000⟩,
      ⟨1, 2, extendPacket102 0x8820601⟩,
      ⟨1, 3, extendPacket102 0x4520452220215b1⟩,
      ⟨1, 4, extendPacket102 0x670⟩,
      ⟨1, 5, extendPacket102 0x1083108300000000⟩,
      ⟨2, 3, extendPacket102 0x1b8⟩,
      ⟨3, 4, extendPacket102 0x1b8⟩]⟩,
    ⟨8, [
      ⟨extendPacket102 0x810081002e004b, extendPacket102 0xd000d000e0013, extendPacket102 0x4411441160060c12⟩,
      ⟨extendPacket102 0x66006600480053, extendPacket102 0x16001600120015, extendPacket102 0xa0a0a0a34801212⟩,
      ⟨extendPacket102 0x4e004e004f0044, extendPacket102 0x1e001e00170018, extendPacket102 0x4092409204831818⟩,
      ⟨extendPacket102 0x1900190061005c, extendPacket102 0x2900290019001e, extendPacket102 0x891089150050618⟩,
      ⟨extendPacket102 0x960096002e004b, extendPacket102 0x2a002a000e0013, extendPacket102 0x618061800000000⟩], [
      ⟨0, 1, extendPacket102 0xcd00cd054810f32⟩,
      ⟨0, 2, extendPacket102 0xad10ad140d7108a⟩,
      ⟨0, 3, extendPacket102 0x4e024e0210d513b0⟩,
      ⟨0, 4, extendPacket102 0x882088244020000⟩,
      ⟨0, 5, extendPacket102 0xe830e8300000000⟩,
      ⟨1, 2, extendPacket102 0x458045825950538⟩,
      ⟨1, 3, extendPacket102 0x408b408b21160c08⟩,
      ⟨1, 4, extendPacket102 0x259025924030000⟩,
      ⟨1, 5, extendPacket102 0x489048900000000⟩,
      ⟨2, 3, extendPacket102 0x19601b8⟩,
      ⟨2, 4, extendPacket102 0x560000⟩,
      ⟨3, 4, extendPacket102 0x4050405000560000⟩]⟩,
    ⟨8, [
      ⟨extendPacket102 0x8f008f0069005b, extendPacket102 0x30003001b0017, extendPacket102 0x348034802a804092⟩,
      ⟨extendPacket102 0x28002800660054, extendPacket102 0x80008001c001c, extendPacket102 0x618061801e006018⟩,
      ⟨extendPacket102 0x310031006e0023, extendPacket102 0x210021001e0021, extendPacket102 0x5500550061802222⟩,
      ⟨extendPacket102 0x8f008f0011002c, extendPacket102 0x300030021002a, extendPacket102 0x550002a8⟩], [
      ⟨0, 1, extendPacket102 0x208020806e8243b2⟩,
      ⟨0, 2, extendPacket102 0x5194208a⟩,
      ⟨0, 3, extendPacket102 0x65426542500223b0⟩,
      ⟨0, 4, extendPacket102 0x50022132⟩,
      ⟨0, 5, extendPacket102 0x592059250022132⟩,
      ⟨1, 2, extendPacket102 0x2f9501b8⟩,
      ⟨1, 3, extendPacket102 0x5434088⟩,
      ⟨1, 4, extendPacket102 0x51501b8⟩,
      ⟨1, 5, extendPacket102 0x14001400054301b8⟩,
      ⟨2, 3, extendPacket102 0x1b8⟩,
      ⟨3, 4, extendPacket102 0x1b8⟩,
      ⟨3, 5, extendPacket102 0x40814081000001b8⟩]⟩,
    ⟨8, [
      ⟨extendPacket102 0x2600260016002b, extendPacket102 0x6000600240023, extendPacket102 0x140a140a121208a2⟩,
      ⟨extendPacket102 0xe000e001e0033, extendPacket102 0xe000e00260025, extendPacket102 0x410a410a40922222⟩,
      ⟨extendPacket102 0x21002100810024, extendPacket102 0x25002500290028, extendPacket102 0x5500550050052828⟩,
      ⟨extendPacket102 0x2600260089003c, extendPacket102 0x60006002b002e, extendPacket102 0x28502a8⟩], [
      ⟨0, 1, extendPacket102 0x15c015c043950bb2⟩,
      ⟨0, 2, extendPacket102 0x5194208a⟩,
      ⟨0, 3, extendPacket102 0x45c245c2500223b0⟩,
      ⟨0, 5, extendPacket102 0x592059200000000⟩,
      ⟨1, 2, extendPacket102 0x28201b8⟩,
      ⟨1, 3, extendPacket102 0x408b408b02d40888⟩,
      ⟨1, 5, extendPacket102 0x1400140000560000⟩,
      ⟨2, 3, extendPacket102 0x1b8⟩,
      ⟨3, 5, extendPacket102 0x4081408100000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket102 0x7600760019003b, extendPacket102 0x12001200230027, extendPacket102 0xa0a0a0a22110c21⟩,
      ⟨extendPacket102 0x5e005e00860034, extendPacket102 0x1a001a002c002c, extendPacket102 0x410a410a06062828⟩,
      ⟨extendPacket102 0x170017008e0083, extendPacket102 0x270027002e0031, extendPacket102 0x4b004b0060062211⟩,
      ⟨extendPacket102 0x7600760051008c, extendPacket102 0x1200120031003a, extendPacket102 0x44110618⟩], [
      ⟨0, 1, extendPacket102 0x63151e71⟩,
      ⟨0, 2, extendPacket102 0xbc00bc045942089⟩,
      ⟨0, 3, extendPacket102 0x45c245c2440232f0⟩,
      ⟨0, 4, extendPacket102 0xbc00bc040812131⟩,
      ⟨0, 5, extendPacket102 0xf920f92000001b8⟩,
      ⟨1, 2, extendPacket102 0x22020538⟩,
      ⟨1, 3, extendPacket102 0xa000a22541d39⟩,
      ⟨1, 4, extendPacket102 0x5150538⟩,
      ⟨1, 5, extendPacket102 0x560071⟩,
      ⟨2, 3, extendPacket102 0x40814081000001b8⟩,
      ⟨2, 4, extendPacket102 0x1c00000⟩,
      ⟨3, 4, extendPacket102 0x40814081000001b8⟩,
      ⟨3, 5, extendPacket102 0x4081408100000071⟩,
      ⟨4, 5, extendPacket102 0x560000⟩]⟩,
    ⟨8, [
      ⟨extendPacket102 0x2f002f0029008b, extendPacket102 0x2b002b000b0033, extendPacket102 0x4c804c80a414411⟩,
      ⟨extendPacket102 0x9000900260093, extendPacket102 0x2d002d000c0035, extendPacket102 0x2d002d00a0a2211⟩,
      ⟨extendPacket102 0x86008600470084, extendPacket102 0x2e002e00150038, extendPacket102 0x6180618004b6018⟩,
      ⟨extendPacket102 0x2f002f0029009c, extendPacket102 0x2b002b000b003e, extendPacket102 0x618⟩], [
      ⟨0, 1, extendPacket102 0x28802880f154731⟩,
      ⟨0, 2, extendPacket102 0x51f2089⟩,
      ⟨0, 3, extendPacket102 0x4520452048323b0⟩,
      ⟨0, 4, extendPacket102 0x4830000⟩,
      ⟨1, 2, extendPacket102 0x45804580f150538⟩,
      ⟨1, 3, extendPacket102 0xd100d105434408⟩,
      ⟨1, 4, extendPacket102 0x5150000⟩,
      ⟨1, 5, extendPacket102 0xd100d100000000⟩,
      ⟨2, 3, extendPacket102 0x1ca01b8⟩,
      ⟨2, 4, extendPacket102 0x1ca0000⟩,
      ⟨2, 5, extendPacket102 0xd100d100000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket102 0x71007100080008, extendPacket102 0x31003100020002, extendPacket102 0x414141414b004b00⟩,
      ⟨extendPacket102 0x47004700070007, extendPacket102 0x33003300050009, extendPacket102 0x4b004b004b004b00⟩,
      ⟨extendPacket102 0x59005900080008, extendPacket102 0x39003900020002, extendPacket102 0xa410a4100000000⟩], [
      ⟨0, 1, extendPacket102 0xbc00bc04e025a08⟩,
      ⟨0, 2, extendPacket102 0x45940000⟩,
      ⟨0, 3, extendPacket102 0xe830e83000013b0⟩,
      ⟨0, 5, extendPacket102 0x592059200000000⟩,
      ⟨1, 2, extendPacket102 0xf150000⟩,
      ⟨1, 3, extendPacket102 0x4081408100005931⟩,
      ⟨3, 5, extendPacket102 0x1c001c000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket102 0x610061000f000f, extendPacket102 0x3500350007000b, extendPacket102 0x414141411441004b⟩,
      ⟨extendPacket102 0x57005700210017, extendPacket102 0x3700370009000d, extendPacket102 0x4b004b001441004b⟩,
      ⟨extendPacket102 0x490049000f000f, extendPacket102 0x3d003d0007000b, extendPacket102 0xa410a4100000000⟩], [
      ⟨0, 1, extendPacket102 0xbc00bc011151143⟩,
      ⟨0, 2, extendPacket102 0x111502f3⟩,
      ⟨0, 3, extendPacket102 0xe830e83108313b0⟩,
      ⟨0, 5, extendPacket102 0x592059200000000⟩,
      ⟨1, 2, extendPacket102 0x5150339⟩,
      ⟨1, 3, extendPacket102 0x4081408105431208⟩,
      ⟨2, 3, extendPacket102 0x1c001b8⟩,
      ⟨3, 5, extendPacket102 0x1c001c000000000⟩]⟩,
    ⟨4, [
      ⟨extendPacket102 0xc100c100c600b8, extendPacket102 0x1d001d003c0016, extendPacket102 0x4411441106182a80⟩,
      ⟨extendPacket102 0xc600c600ce00b7, extendPacket102 0x3e003e003e001d, extendPacket102 0x618061860180a0a⟩,
      ⟨extendPacket102 0x9f009f00b900bf, extendPacket102 0x700070003001f, extendPacket102 0x240924092a80208a⟩,
      ⟨extendPacket102 0x380038009700b8, extendPacket102 0xc000c000d0016, extendPacket102 0x6600660048030000⟩,
      ⟨extendPacket102 0xc100c1009f00b8, extendPacket102 0x1d001d000f0016, extendPacket102 0x4830000⟩], [
      ⟨0, 1, extendPacket102 0x22d922d963150bb2⟩,
      ⟨0, 2, extendPacket102 0x45940000⟩,
      ⟨0, 3, extendPacket102 0x64536453000023b0⟩,
      ⟨0, 4, extendPacket102 0xd100d144020000⟩,
      ⟨0, 5, extendPacket102 0x710071044020000⟩,
      ⟨1, 2, extendPacket102 0x6ede0000⟩,
      ⟨1, 3, extendPacket102 0x45804582a800888⟩,
      ⟨1, 4, extendPacket102 0x259025922020000⟩,
      ⟨1, 5, extendPacket102 0x489048922540000⟩,
      ⟨3, 4, extendPacket102 0x4081408100000000⟩,
      ⟨3, 5, extendPacket102 0x111011100000000⟩]⟩]⟩

theorem packet102_ok : packet102.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet102 = true)

def block102 : Section.Block 4 1 := ⟨ledger1, packet102, ⟨packet102_ok⟩⟩

def extendPacket103 := widen 8 0 0

def packet103 : Section.Packet :=
  ⟨0, masks 8 0 [0x3, 0xc5], 6, ![
    ⟨extendPacket103 0x63, extendPacket103 0x3303⟩,
    ⟨extendPacket103 0x8, extendPacket103 0x7f80⟩,
    ⟨extendPacket103 0x10, extendPacket103 0x4⟩,
    ⟨extendPacket103 0x20, extendPacket103 0x10⟩,
    ⟨extendPacket103 0x64, extendPacket103 0x7848⟩,
    ⟨extendPacket103 0xc0, extendPacket103 0x160⟩], [
    ⟨8, [
      ⟨extendPacket103 0x43, extendPacket103 0x9, extendPacket103 0x1111⟩,
      ⟨extendPacket103 0x4b, extendPacket103 0xb, extendPacket103 0x891⟩,
      ⟨extendPacket103 0x44, extendPacket103 0x18, extendPacket103 0x1818⟩,
      ⟨extendPacket103 0x4c, extendPacket103 0x1a, extendPacket103 0x198⟩], [
      ⟨0, 1, extendPacket103 0x1a1⟩,
      ⟨0, 4, extendPacket103 0x19a0⟩,
      ⟨1, 4, extendPacket103 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket103 0x53, extendPacket103 0xd, extendPacket103 0x1111⟩,
      ⟨extendPacket103 0x5b, extendPacket103 0xf, extendPacket103 0x891⟩,
      ⟨extendPacket103 0x54, extendPacket103 0x1c, extendPacket103 0x1818⟩,
      ⟨extendPacket103 0x5c, extendPacket103 0x1e, extendPacket103 0x198⟩], [
      ⟨0, 1, extendPacket103 0x1a1⟩,
      ⟨0, 4, extendPacket103 0x19a0⟩,
      ⟨1, 4, extendPacket103 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket103 0x83, extendPacket103 0x29, extendPacket103 0x2222⟩,
      ⟨extendPacket103 0x8b, extendPacket103 0x2b, extendPacket103 0x8a2⟩,
      ⟨extendPacket103 0xac, extendPacket103 0x32, extendPacket103 0x2a8⟩,
      ⟨extendPacket103 0x84, extendPacket103 0x38, extendPacket103 0x2828⟩], [
      ⟨0, 1, extendPacket103 0x282⟩,
      ⟨0, 3, extendPacket103 0x320⟩,
      ⟨0, 4, extendPacket103 0x2a80⟩,
      ⟨1, 3, extendPacket103 0x1a1⟩,
      ⟨1, 4, extendPacket103 0x888⟩,
      ⟨3, 4, extendPacket103 0x68⟩,
      ⟨3, 5, extendPacket103 0x68⟩]⟩,
    ⟨8, [
      ⟨extendPacket103 0x93, extendPacket103 0x2d, extendPacket103 0x2211⟩,
      ⟨extendPacket103 0x9b, extendPacket103 0x2f, extendPacket103 0x4411⟩,
      ⟨extendPacket103 0x94, extendPacket103 0x3c, extendPacket103 0x6018⟩,
      ⟨extendPacket103 0x9c, extendPacket103 0x3e, extendPacket103 0x618⟩], [
      ⟨0, 1, extendPacket103 0x4e01⟩,
      ⟨0, 4, extendPacket103 0x2a80⟩,
      ⟨1, 4, extendPacket103 0x4408⟩]⟩,
    ⟨8, [
      ⟨extendPacket103 0x8, extendPacket103 0x2, extendPacket103 0x1980⟩,
      ⟨extendPacket103 0x7, extendPacket103 0x11, extendPacket103 0x909⟩,
      ⟨extendPacket103 0xf, extendPacket103 0x13, extendPacket103 0x1089⟩], [
      ⟨0, 1, extendPacket103 0x1a1⟩,
      ⟨0, 4, extendPacket103 0x19a0⟩,
      ⟨1, 4, extendPacket103 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket103 0x18, extendPacket103 0x6, extendPacket103 0x1980⟩,
      ⟨extendPacket103 0x17, extendPacket103 0x15, extendPacket103 0x909⟩,
      ⟨extendPacket103 0x1f, extendPacket103 0x17, extendPacket103 0x1089⟩], [
      ⟨0, 1, extendPacket103 0x1a1⟩,
      ⟨0, 4, extendPacket103 0x19a0⟩,
      ⟨1, 4, extendPacket103 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket103 0x28, extendPacket103 0xa, extendPacket103 0x1980⟩,
      ⟨extendPacket103 0x27, extendPacket103 0x19, extendPacket103 0x909⟩,
      ⟨extendPacket103 0x2f, extendPacket103 0x1b, extendPacket103 0x1089⟩], [
      ⟨0, 1, extendPacket103 0x1a1⟩,
      ⟨0, 4, extendPacket103 0x19a0⟩,
      ⟨1, 4, extendPacket103 0x888⟩]⟩,
    ⟨4, [
      ⟨extendPacket103 0x73, extendPacket103 0x5, extendPacket103 0x3300⟩,
      ⟨extendPacket103 0x6c, extendPacket103 0x12, extendPacket103 0x348⟩,
      ⟨extendPacket103 0x74, extendPacket103 0x14, extendPacket103 0x4848⟩,
      ⟨extendPacket103 0x8c, extendPacket103 0x3a, extendPacket103 0x2a8⟩,
      ⟨extendPacket103 0xc7, extendPacket103 0x31, extendPacket103 0x4209⟩,
      ⟨extendPacket103 0xcf, extendPacket103 0x33, extendPacket103 0x1089⟩,
      ⟨extendPacket103 0xb4, extendPacket103 0x34, extendPacket103 0x2828⟩], [
      ⟨0, 1, extendPacket103 0x49a1⟩,
      ⟨0, 2, extendPacket103 0x1208⟩,
      ⟨0, 3, extendPacket103 0x320⟩,
      ⟨0, 4, extendPacket103 0x2a80⟩,
      ⟨0, 5, extendPacket103 0x3000⟩,
      ⟨1, 2, extendPacket103 0x4129⟩,
      ⟨1, 3, extendPacket103 0x1a1⟩,
      ⟨1, 4, extendPacket103 0x1128⟩,
      ⟨1, 5, extendPacket103 0x4868⟩,
      ⟨2, 5, extendPacket103 0x68⟩,
      ⟨3, 4, extendPacket103 0x68⟩,
      ⟨3, 5, extendPacket103 0x68⟩]⟩,
    ⟨4, [
      ⟨extendPacket103 0x63, extendPacket103 0x1, extendPacket103 0x3003⟩,
      ⟨extendPacket103 0x6b, extendPacket103 0x3, extendPacket103 0x4803⟩,
      ⟨extendPacket103 0xa3, extendPacket103 0x21, extendPacket103 0x1221⟩,
      ⟨extendPacket103 0xc8, extendPacket103 0x22, extendPacket103 0x2a80⟩,
      ⟨extendPacket103 0xab, extendPacket103 0x23, extendPacket103 0x40a1⟩], [
      ⟨0, 1, extendPacket103 0x3282⟩,
      ⟨0, 4, extendPacket103 0x19a0⟩,
      ⟨0, 5, extendPacket103 0x3000⟩,
      ⟨1, 4, extendPacket103 0x1140⟩,
      ⟨1, 5, extendPacket103 0x4868⟩]⟩,
    ⟨4, [
      ⟨extendPacket103 0x7b, extendPacket103 0x7, extendPacket103 0x4c80⟩,
      ⟨extendPacket103 0xb3, extendPacket103 0x25, extendPacket103 0x2222⟩,
      ⟨extendPacket103 0xd8, extendPacket103 0x26, extendPacket103 0x6600⟩,
      ⟨extendPacket103 0xbb, extendPacket103 0x27, extendPacket103 0x8a2⟩], [
      ⟨0, 1, extendPacket103 0x7e02⟩,
      ⟨0, 4, extendPacket103 0x19a0⟩,
      ⟨1, 4, extendPacket103 0x1140⟩,
      ⟨1, 5, extendPacket103 0x4ce8⟩]⟩,
    ⟨4, [
      ⟨extendPacket103 0x7c, extendPacket103 0x16, extendPacket103 0x780⟩,
      ⟨extendPacket103 0xbc, extendPacket103 0x36, extendPacket103 0x2a8⟩,
      ⟨extendPacket103 0xdf, extendPacket103 0x37, extendPacket103 0x2409⟩,
      ⟨extendPacket103 0xef, extendPacket103 0x3b, extendPacket103 0x2121⟩], [
      ⟨0, 1, extendPacket103 0xc08⟩,
      ⟨0, 2, extendPacket103 0x2089⟩,
      ⟨0, 3, extendPacket103 0x2089⟩,
      ⟨0, 4, extendPacket103 0x888⟩,
      ⟨0, 5, extendPacket103 0x320⟩,
      ⟨1, 2, extendPacket103 0x929⟩,
      ⟨1, 3, extendPacket103 0x929⟩,
      ⟨1, 5, extendPacket103 0x480⟩,
      ⟨2, 4, extendPacket103 0x8e0⟩,
      ⟨2, 5, extendPacket103 0x68⟩,
      ⟨3, 4, extendPacket103 0x8e0⟩,
      ⟨3, 5, extendPacket103 0x68⟩]⟩,
    ⟨4, [
      ⟨extendPacket103 0x38, extendPacket103 0xe, extendPacket103 0x1980⟩,
      ⟨extendPacket103 0x37, extendPacket103 0x1d, extendPacket103 0x909⟩,
      ⟨extendPacket103 0x3f, extendPacket103 0x1f, extendPacket103 0x1089⟩], [
      ⟨0, 1, extendPacket103 0x1a1⟩,
      ⟨0, 4, extendPacket103 0x19a0⟩,
      ⟨1, 4, extendPacket103 0x888⟩]⟩,
    ⟨4, [
      ⟨extendPacket103 0x64, extendPacket103 0x10, extendPacket103 0x4848⟩,
      ⟨extendPacket103 0xe8, extendPacket103 0x2a, extendPacket103 0x6060⟩,
      ⟨extendPacket103 0xa4, extendPacket103 0x30, extendPacket103 0x2828⟩], [
      ⟨0, 1, extendPacket103 0x3000⟩,
      ⟨0, 3, extendPacket103 0x2128⟩,
      ⟨0, 4, extendPacket103 0x3000⟩,
      ⟨1, 3, extendPacket103 0x4129⟩,
      ⟨1, 4, extendPacket103 0x5001⟩,
      ⟨1, 5, extendPacket103 0x4868⟩,
      ⟨3, 5, extendPacket103 0x68⟩,
      ⟨4, 5, extendPacket103 0x68⟩]⟩]⟩

end Levine.ChartWalshPrice.SignedPivot4_1
