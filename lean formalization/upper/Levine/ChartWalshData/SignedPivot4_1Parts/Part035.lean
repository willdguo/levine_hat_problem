import Levine.ChartWalshData.SignedPivot4_1Parts.Part034

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem packet103_ok : packet103.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet103 = true)

def block103 : Section.Block 4 1 := ⟨ledger1, packet103, ⟨packet103_ok⟩⟩

def extendPacket104 := widen 8 0 0

def packet104 : Section.Packet :=
  ⟨0, masks 8 0 [0xc3, 0xc5], 6, ![
    ⟨extendPacket104 0xb1, extendPacket104 0x5401⟩,
    ⟨extendPacket104 0x8, extendPacket104 0x7f80⟩,
    ⟨extendPacket104 0x10, extendPacket104 0x4⟩,
    ⟨extendPacket104 0x20, extendPacket104 0x10⟩,
    ⟨extendPacket104 0xb6, extendPacket104 0x1f4a⟩,
    ⟨extendPacket104 0xc0, extendPacket104 0x160⟩], [
    ⟨8, [
      ⟨extendPacket104 0x18, extendPacket104 0x6, extendPacket104 0x3480⟩,
      ⟨extendPacket104 0x81, extendPacket104 0xd, extendPacket104 0x5005⟩,
      ⟨extendPacket104 0x89, extendPacket104 0xf, extendPacket104 0x285⟩,
      ⟨extendPacket104 0x86, extendPacket104 0x1c, extendPacket104 0x606⟩,
      ⟨extendPacket104 0x8e, extendPacket104 0x1e, extendPacket104 0x6006⟩], [
      ⟨0, 1, extendPacket104 0x57a1⟩,
      ⟨0, 3, extendPacket104 0x1400⟩,
      ⟨0, 4, extendPacket104 0x45a0⟩,
      ⟨1, 3, extendPacket104 0x2080⟩,
      ⟨1, 4, extendPacket104 0x2202⟩]⟩,
    ⟨8, [
      ⟨extendPacket104 0x91, extendPacket104 0x9, extendPacket104 0x4411⟩,
      ⟨extendPacket104 0x99, extendPacket104 0xb, extendPacket104 0x2211⟩,
      ⟨extendPacket104 0x96, extendPacket104 0x18, extendPacket104 0x618⟩,
      ⟨extendPacket104 0x9e, extendPacket104 0x1a, extendPacket104 0x6018⟩], [
      ⟨0, 1, extendPacket104 0x6321⟩,
      ⟨0, 4, extendPacket104 0x45a0⟩,
      ⟨1, 4, extendPacket104 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket104 0x79, extendPacket104 0x23, extendPacket104 0xa41⟩,
      ⟨extendPacket104 0x51, extendPacket104 0x29, extendPacket104 0x1441⟩,
      ⟨extendPacket104 0x76, extendPacket104 0x30, extendPacket104 0x1e00⟩], [
      ⟨0, 1, extendPacket104 0xf21⟩,
      ⟨0, 3, extendPacket104 0x1083⟩,
      ⟨0, 4, extendPacket104 0x51a0⟩,
      ⟨1, 3, extendPacket104 0x521⟩,
      ⟨1, 4, extendPacket104 0x4e60⟩,
      ⟨3, 4, extendPacket104 0x1c0⟩]⟩,
    ⟨8, [
      ⟨extendPacket104 0x69, extendPacket104 0x27, extendPacket104 0xa41⟩,
      ⟨extendPacket104 0x41, extendPacket104 0x2d, extendPacket104 0x1441⟩,
      ⟨extendPacket104 0x66, extendPacket104 0x34, extendPacket104 0x1e00⟩], [
      ⟨0, 1, extendPacket104 0xf21⟩,
      ⟨0, 3, extendPacket104 0x1083⟩,
      ⟨0, 4, extendPacket104 0x51a0⟩,
      ⟨1, 3, extendPacket104 0x521⟩,
      ⟨1, 4, extendPacket104 0x4e60⟩,
      ⟨3, 4, extendPacket104 0x1c0⟩]⟩,
    ⟨8, [
      ⟨extendPacket104 0x8, extendPacket104 0x2, extendPacket104 0x4b00⟩,
      ⟨extendPacket104 0x7, extendPacket104 0x11, extendPacket104 0x4b00⟩], [
      ⟨0, 1, extendPacket104 0x4e02⟩,
      ⟨0, 4, extendPacket104 0x45a0⟩,
      ⟨1, 4, extendPacket104 0xf21⟩]⟩,
    ⟨8, [
      ⟨extendPacket104 0xf, extendPacket104 0x13, extendPacket104 0x4b⟩,
      ⟨extendPacket104 0x17, extendPacket104 0x15, extendPacket104 0x4b⟩], [
      ⟨0, 1, extendPacket104 0x521⟩,
      ⟨0, 2, extendPacket104 0x483⟩,
      ⟨0, 4, extendPacket104 0x45a0⟩,
      ⟨1, 2, extendPacket104 0x521⟩,
      ⟨1, 4, extendPacket104 0x446a⟩,
      ⟨2, 4, extendPacket104 0x1ca⟩]⟩,
    ⟨8, [
      ⟨extendPacket104 0x1f, extendPacket104 0x17, extendPacket104 0x4b⟩,
      ⟨extendPacket104 0x27, extendPacket104 0x19, extendPacket104 0x4b⟩], [
      ⟨0, 1, extendPacket104 0x521⟩,
      ⟨0, 2, extendPacket104 0x483⟩,
      ⟨0, 3, extendPacket104 0x483⟩,
      ⟨0, 4, extendPacket104 0x45a0⟩,
      ⟨1, 2, extendPacket104 0x521⟩,
      ⟨1, 3, extendPacket104 0x521⟩,
      ⟨1, 4, extendPacket104 0x446a⟩,
      ⟨2, 4, extendPacket104 0x1ca⟩,
      ⟨3, 4, extendPacket104 0x1ca⟩]⟩,
    ⟨8, [
      ⟨extendPacket104 0x2f, extendPacket104 0x1b, extendPacket104 0x1441⟩,
      ⟨extendPacket104 0x71, extendPacket104 0x21, extendPacket104 0x1441⟩], [
      ⟨0, 1, extendPacket104 0x1121⟩,
      ⟨0, 3, extendPacket104 0x1083⟩,
      ⟨0, 4, extendPacket104 0x1121⟩,
      ⟨0, 5, extendPacket104 0x1083⟩,
      ⟨1, 3, extendPacket104 0x521⟩,
      ⟨1, 4, extendPacket104 0x521⟩,
      ⟨1, 5, extendPacket104 0x543⟩,
      ⟨3, 4, extendPacket104 0x1c0⟩,
      ⟨4, 5, extendPacket104 0x1c0⟩]⟩,
    ⟨8, [
      ⟨extendPacket104 0x28, extendPacket104 0xa, extendPacket104 0x5500⟩,
      ⟨extendPacket104 0x61, extendPacket104 0x25, extendPacket104 0x5500⟩], [
      ⟨0, 1, extendPacket104 0x5002⟩,
      ⟨0, 2, extendPacket104 0x5002⟩,
      ⟨0, 3, extendPacket104 0x5002⟩,
      ⟨0, 4, extendPacket104 0x45a0⟩,
      ⟨0, 5, extendPacket104 0x5002⟩,
      ⟨1, 2, extendPacket104 0x521⟩,
      ⟨1, 3, extendPacket104 0x521⟩,
      ⟨1, 4, extendPacket104 0x4460⟩,
      ⟨1, 5, extendPacket104 0x543⟩]⟩,
    ⟨4, [
      ⟨extendPacket104 0xa1, extendPacket104 0x5, extendPacket104 0x5005⟩,
      ⟨extendPacket104 0x56, extendPacket104 0x38, extendPacket104 0x1212⟩,
      ⟨extendPacket104 0x5e, extendPacket104 0x3a, extendPacket104 0x4092⟩,
      ⟨extendPacket104 0x46, extendPacket104 0x3c, extendPacket104 0x1e⟩,
      ⟨extendPacket104 0x4e, extendPacket104 0x3e, extendPacket104 0x1e⟩,
      ⟨extendPacket104 0xa9, extendPacket104 0x7, extendPacket104 0x285⟩], [
      ⟨0, 1, extendPacket104 0x43a1⟩,
      ⟨0, 2, extendPacket104 0x5002⟩,
      ⟨0, 3, extendPacket104 0x5002⟩,
      ⟨0, 4, extendPacket104 0x51a0⟩,
      ⟨0, 5, extendPacket104 0x5002⟩,
      ⟨1, 2, extendPacket104 0x282⟩,
      ⟨1, 3, extendPacket104 0x282⟩,
      ⟨1, 4, extendPacket104 0x288⟩,
      ⟨1, 5, extendPacket104 0x282⟩]⟩,
    ⟨4, [
      ⟨extendPacket104 0x59, extendPacket104 0x2b, extendPacket104 0x20c1⟩,
      ⟨extendPacket104 0x7e, extendPacket104 0x32, extendPacket104 0x208a⟩,
      ⟨extendPacket104 0x37, extendPacket104 0x1d, extendPacket104 0x4b⟩], [
      ⟨0, 1, extendPacket104 0x25a1⟩,
      ⟨0, 2, extendPacket104 0x483⟩,
      ⟨0, 4, extendPacket104 0x52b⟩,
      ⟨0, 5, extendPacket104 0x483⟩,
      ⟨1, 2, extendPacket104 0x521⟩,
      ⟨1, 3, extendPacket104 0x2080⟩,
      ⟨1, 4, extendPacket104 0x25ab⟩,
      ⟨1, 5, extendPacket104 0x543⟩,
      ⟨2, 4, extendPacket104 0x1ca⟩,
      ⟨3, 4, extendPacket104 0xa⟩,
      ⟨4, 5, extendPacket104 0x1ca⟩]⟩]⟩

theorem packet104_ok : packet104.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet104 = true)

def block104 : Section.Block 4 1 := ⟨ledger1, packet104, ⟨packet104_ok⟩⟩

def extendPacket105 := widen 8 0 0

def packet105 : Section.Packet :=
  ⟨0, masks 8 0 [0xd3, 0xd5], 6, ![
    ⟨extendPacket105 0x31, extendPacket105 0x5541⟩,
    ⟨extendPacket105 0x8, extendPacket105 0x7f80⟩,
    ⟨extendPacket105 0x36, extendPacket105 0x1e0a⟩,
    ⟨extendPacket105 0x20, extendPacket105 0x10⟩,
    ⟨extendPacket105 0x90, extendPacket105 0x144⟩,
    ⟨extendPacket105 0xc0, extendPacket105 0x160⟩], [
    ⟨8, [
      ⟨extendPacket105 0x31, extendPacket105 0x1, extendPacket105 0x4141⟩,
      ⟨extendPacket105 0x39, extendPacket105 0x3, extendPacket105 0xa41⟩,
      ⟨extendPacket105 0x11, extendPacket105 0x9, extendPacket105 0x1111⟩,
      ⟨extendPacket105 0x19, extendPacket105 0xb, extendPacket105 0x891⟩,
      ⟨extendPacket105 0x16, extendPacket105 0xc, extendPacket105 0x1212⟩,
      ⟨extendPacket105 0x1e, extendPacket105 0xe, extendPacket105 0x4092⟩], [
      ⟨0, 1, extendPacket105 0x40e4⟩,
      ⟨0, 2, extendPacket105 0x5280⟩,
      ⟨0, 3, extendPacket105 0x4124⟩,
      ⟨1, 2, extendPacket105 0x282⟩,
      ⟨1, 3, extendPacket105 0xa00⟩]⟩,
    ⟨8, [
      ⟨extendPacket105 0x36, extendPacket105 0x4, extendPacket105 0x140a⟩,
      ⟨extendPacket105 0x3e, extendPacket105 0x6, extendPacket105 0x208a⟩,
      ⟨extendPacket105 0x81, extendPacket105 0x19, extendPacket105 0x5005⟩,
      ⟨extendPacket105 0x89, extendPacket105 0x1b, extendPacket105 0x285⟩,
      ⟨extendPacket105 0x86, extendPacket105 0x1c, extendPacket105 0x606⟩,
      ⟨extendPacket105 0x8e, extendPacket105 0x1e, extendPacket105 0x6006⟩], [
      ⟨0, 1, extendPacket105 0x4081⟩,
      ⟨0, 2, extendPacket105 0x5280⟩,
      ⟨0, 3, extendPacket105 0x1400⟩,
      ⟨0, 4, extendPacket105 0x1400⟩,
      ⟨1, 2, extendPacket105 0x288⟩,
      ⟨1, 3, extendPacket105 0x2080⟩,
      ⟨1, 4, extendPacket105 0x2080⟩]⟩,
    ⟨8, [
      ⟨extendPacket105 0xa1, extendPacket105 0x11, extendPacket105 0x5005⟩,
      ⟨extendPacket105 0xa9, extendPacket105 0x13, extendPacket105 0x2805⟩,
      ⟨extendPacket105 0xa6, extendPacket105 0x14, extendPacket105 0x1806⟩,
      ⟨extendPacket105 0xae, extendPacket105 0x16, extendPacket105 0x6006⟩], [
      ⟨0, 1, extendPacket105 0x6a01⟩,
      ⟨0, 2, extendPacket105 0x5280⟩,
      ⟨1, 2, extendPacket105 0x2802⟩]⟩,
    ⟨8, [
      ⟨extendPacket105 0x61, extendPacket105 0x31, extendPacket105 0x505⟩,
      ⟨extendPacket105 0x69, extendPacket105 0x33, extendPacket105 0x285⟩,
      ⟨extendPacket105 0x66, extendPacket105 0x34, extendPacket105 0x606⟩,
      ⟨extendPacket105 0x6e, extendPacket105 0x36, extendPacket105 0x186⟩], [
      ⟨0, 1, extendPacket105 0x1a5⟩,
      ⟨0, 2, extendPacket105 0x7a4⟩,
      ⟨1, 2, extendPacket105 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket105 0x41, extendPacket105 0x39, extendPacket105 0x505⟩,
      ⟨extendPacket105 0x49, extendPacket105 0x3b, extendPacket105 0x285⟩,
      ⟨extendPacket105 0x46, extendPacket105 0x3c, extendPacket105 0x606⟩,
      ⟨extendPacket105 0x4e, extendPacket105 0x3e, extendPacket105 0x186⟩], [
      ⟨0, 1, extendPacket105 0x1a5⟩,
      ⟨0, 2, extendPacket105 0x7a4⟩,
      ⟨1, 2, extendPacket105 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket105 0x8, extendPacket105 0x2, extendPacket105 0x780⟩,
      ⟨extendPacket105 0x7, extendPacket105 0x5, extendPacket105 0x303⟩,
      ⟨extendPacket105 0xf, extendPacket105 0x7, extendPacket105 0x483⟩], [
      ⟨0, 1, extendPacket105 0x1a5⟩,
      ⟨0, 2, extendPacket105 0x7a4⟩,
      ⟨1, 2, extendPacket105 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket105 0x28, extendPacket105 0xa, extendPacket105 0x780⟩,
      ⟨extendPacket105 0x27, extendPacket105 0xd, extendPacket105 0x303⟩,
      ⟨extendPacket105 0x2f, extendPacket105 0xf, extendPacket105 0x483⟩], [
      ⟨0, 1, extendPacket105 0x1a5⟩,
      ⟨0, 2, extendPacket105 0x7a4⟩,
      ⟨1, 2, extendPacket105 0x282⟩]⟩,
    ⟨4, [
      ⟨extendPacket105 0xd1, extendPacket105 0x29, extendPacket105 0x4411⟩,
      ⟨extendPacket105 0xd9, extendPacket105 0x2b, extendPacket105 0x2211⟩,
      ⟨extendPacket105 0xd6, extendPacket105 0x2c, extendPacket105 0x618⟩,
      ⟨extendPacket105 0xde, extendPacket105 0x2e, extendPacket105 0x6018⟩], [
      ⟨0, 1, extendPacket105 0x6001⟩,
      ⟨0, 2, extendPacket105 0x4680⟩,
      ⟨1, 2, extendPacket105 0x2208⟩]⟩,
    ⟨4, [
      ⟨extendPacket105 0xc8, extendPacket105 0x22, extendPacket105 0x4c80⟩,
      ⟨extendPacket105 0xc7, extendPacket105 0x25, extendPacket105 0x4803⟩,
      ⟨extendPacket105 0xcf, extendPacket105 0x27, extendPacket105 0x483⟩], [
      ⟨0, 1, extendPacket105 0x4a81⟩,
      ⟨0, 2, extendPacket105 0x4680⟩,
      ⟨1, 2, extendPacket105 0x882⟩]⟩,
    ⟨4, [
      ⟨extendPacket105 0xe8, extendPacket105 0x2a, extendPacket105 0x7800⟩,
      ⟨extendPacket105 0xe7, extendPacket105 0x2d, extendPacket105 0x4803⟩,
      ⟨extendPacket105 0xef, extendPacket105 0x2f, extendPacket105 0x3003⟩], [
      ⟨0, 1, extendPacket105 0x6a01⟩,
      ⟨0, 2, extendPacket105 0x5280⟩,
      ⟨1, 2, extendPacket105 0x2802⟩]⟩]⟩

theorem packet105_ok : packet105.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet105 = true)

def block105 : Section.Block 4 1 := ⟨ledger2, packet105, ⟨packet105_ok⟩⟩

def extendPacket106 := widen 8 2 0

def packet106 : Section.Packet :=
  ⟨2, masks 8 2 [0x3000300030003, 0x99009900940098], 6, ![
    ⟨extendPacket106 0xec00ec00630063, extendPacket106 0x688068833033303⟩,
    ⟨extendPacket106 0x6b006b000800ec, extendPacket106 0x4c834c837f800688⟩,
    ⟨extendPacket106 0x18001800900018, extendPacket106 0x7f847f8401447f84⟩,
    ⟨extendPacket106 0x20002000200020, extendPacket106 0x10001000100010⟩,
    ⟨extendPacket106 0x40004000400040, extendPacket106 0x20002000200020⟩,
    ⟨extendPacket106 0x88008800e40088, extendPacket106 0x7ec07ec079087ec0⟩], [
    ⟨8, [
      ⟨extendPacket106 0xcc00cc006b0043, extendPacket106 0x9000900030009, extendPacket106 0x618061804830303⟩,
      ⟨extendPacket106 0xac00ac004b00cc, extendPacket106 0x110011000b000a, extendPacket106 0x2a802a808910618⟩,
      ⟨extendPacket106 0x2b002b00230003, extendPacket106 0x12001200110019, extendPacket106 0x4422442203031111⟩,
      ⟨extendPacket106 0x8c008c0003001b, extendPacket106 0x1900190019001d, extendPacket106 0x2a802a811110483⟩,
      ⟨extendPacket106 0xb000b00cc0044, extendPacket106 0x1a001a002a002a, extendPacket106 0x33003306181818⟩,
      ⟨extendPacket106 0x4400440084008b, extendPacket106 0x29002900380039, extendPacket106 0x6018601818180891⟩,
      ⟨extendPacket106 0x830083006b0043, extendPacket106 0x3a003a00030009, extendPacket106 0x2211221100000000⟩], [
      ⟨0, 1, extendPacket106 0x4644464406021644⟩,
      ⟨0, 2, extendPacket106 0x280128010000088b⟩,
      ⟨0, 3, extendPacket106 0x6cc06cc030c0000⟩,
      ⟨0, 4, extendPacket106 0x601060102821143⟩,
      ⟨0, 5, extendPacket106 0xa090a091a801089⟩,
      ⟨1, 2, extendPacket106 0x2208220800000480⟩,
      ⟨1, 3, extendPacket106 0x4046404604800000⟩,
      ⟨1, 4, extendPacket106 0x4088408809050480⟩,
      ⟨1, 5, extendPacket106 0x420942090c080888⟩,
      ⟨2, 4, extendPacket106 0x2089208900000888⟩,
      ⟨4, 5, extendPacket106 0x18d0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket106 0x4b004b00630063, extendPacket106 0xa000a00010001, extendPacket106 0x4803480333003300⟩,
      ⟨extendPacket106 0x13001300080088, extendPacket106 0x1e001e00020020, extendPacket106 0x3300330061802a80⟩,
      ⟨extendPacket106 0x8800880087001f, extendPacket106 0x20002000210027, extendPacket106 0x2a802a8042091089⟩,
      ⟨extendPacket106 0x640064008f0027, extendPacket106 0x2100210023002b, extendPacket106 0x4848484810890909⟩,
      ⟨extendPacket106 0x17001700630063, extendPacket106 0x27002700010001, extendPacket106 0x942094200000000⟩,
      ⟨extendPacket106 0x2f002f00630063, extendPacket106 0x2b002b00010001, extendPacket106 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket106 0x408b408b798d1140⟩,
      ⟨0, 2, extendPacket106 0x13c113c100001801⟩,
      ⟨0, 3, extendPacket106 0x24c024c00000105⟩,
      ⟨0, 4, extendPacket106 0x281028100000000⟩,
      ⟨0, 5, extendPacket106 0x28102811a803384⟩,
      ⟨1, 2, extendPacket106 0x2802280200000888⟩,
      ⟨1, 3, extendPacket106 0x48ce48ce000000cc⟩,
      ⟨1, 5, extendPacket106 0x4a4f4a4f40880000⟩,
      ⟨2, 3, extendPacket106 0x2140214000000888⟩,
      ⟨2, 4, extendPacket106 0x31c931c900000000⟩,
      ⟨2, 5, extendPacket106 0x31c931c900000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket106 0x6b006b0043008f, extendPacket106 0x2000200090003, extendPacket106 0x4c804c8003031089⟩,
      ⟨extendPacket106 0x87008700280018, extendPacket106 0x30003000a0004, extendPacket106 0x4209420919801980⟩,
      ⟨extendPacket106 0x18001800170007, extendPacket106 0x4000400250023, extendPacket106 0x1e001e000a0a0909⟩,
      ⟨extendPacket106 0xf000f001f008f, extendPacket106 0x23002300270003, extendPacket106 0x1089108910890000⟩], [
      ⟨0, 1, extendPacket106 0x46444644018d1140⟩,
      ⟨0, 2, extendPacket106 0x1e001e00120b19c8⟩,
      ⟨0, 3, extendPacket106 0x120b0000⟩,
      ⟨0, 5, extendPacket106 0x88808881a830105⟩,
      ⟨1, 2, extendPacket106 0x1a801a8008880000⟩,
      ⟨1, 3, extendPacket106 0x8880000⟩,
      ⟨1, 5, extendPacket106 0x281028108880888⟩,
      ⟨2, 5, extendPacket106 0x1089108900000888⟩]⟩,
    ⟨4, [
      ⟨extendPacket106 0x24002400480047, extendPacket106 0x31003100120033, extendPacket106 0x484848481e000909⟩,
      ⟨extendPacket106 0x4f004f001400af, extendPacket106 0x330033003c000b, extendPacket106 0x1089108918181089⟩,
      ⟨extendPacket106 0x1c001c001c0038, extendPacket106 0x3d003d003e000c, extendPacket106 0x348034806181980⟩,
      ⟨extendPacket106 0xa700a700d30047, extendPacket106 0xb000b000d0033, extendPacket106 0x4209420900550000⟩,
      ⟨extendPacket106 0x38003800db0047, extendPacket106 0xc000c000f0033, extendPacket106 0x1980198000550000⟩], [
      ⟨0, 1, extendPacket106 0xac40ac418011140⟩,
      ⟨0, 2, extendPacket106 0x1b491b49120819c8⟩,
      ⟨0, 3, extendPacket106 0x12080105⟩,
      ⟨0, 4, extendPacket106 0x24c024c00000105⟩,
      ⟨0, 5, extendPacket106 0xa090a091a800105⟩,
      ⟨1, 2, extendPacket106 0x1a801a800c4c0000⟩,
      ⟨1, 3, extendPacket106 0x48cd48cd0c0800cc⟩,
      ⟨1, 4, extendPacket106 0x48cd48cd000000cc⟩,
      ⟨1, 5, extendPacket106 0x4a814a810c080888⟩,
      ⟨2, 3, extendPacket106 0x1089108900000888⟩,
      ⟨2, 4, extendPacket106 0x1140114000000888⟩,
      ⟨2, 5, extendPacket106 0x1140114000000888⟩,
      ⟨3, 5, extendPacket106 0xcd00cd00000000⟩]⟩]⟩

theorem packet106_ok : packet106.valid 4 1 ledger2.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger2.rates packet106 = true)

def block106 : Section.Block 4 1 := ⟨ledger2, packet106, ⟨packet106_ok⟩⟩

def extendPacket107 := widen 8 3 0

def packet107 : Section.Packet :=
  ⟨3, masks 8 3 [0x60006000600060006000600210011, 0x1b001b001b0019002b002900060006], 6, ![
    ⟨extendPacket107 0xb100b100b1003e00b1003e00160026, extendPacket107 0x540154015401618a5401618a1e1a1e0e⟩,
    ⟨extendPacket107 0x360036003600b1003600b100080008, extendPacket107 0x1e0a1e0a1e0a54011e0a54017f807f80⟩,
    ⟨extendPacket107 0x1800180018001800100010001000b1, extendPacket107 0x7f847f847f847f840004000400045401⟩,
    ⟨extendPacket107 0x200020002000200028002800b10020, extendPacket107 0x100010001000107f907f9054010010⟩,
    ⟨extendPacket107 0x400040004000400040004000400040, extendPacket107 0x200020002000200020002000200020⟩,
    ⟨extendPacket107 0x800080008000800080008000800080, extendPacket107 0x1400140014001400140014001400140⟩], [
    ⟨16, [
      ⟨extendPacket107 0x8700870087003e0026003e001e002e, extendPacket107 0x30003000300010006000100030003, extendPacket107 0xa0a0a0a0a0a61801806208a01980186⟩,
      ⟨extendPacket107 0x2e002e002e0026001e002e00060006, extendPacket107 0x6000600060005000a000500050009, extendPacket107 0x210c210c210c0c0c208a018618060618⟩,
      ⟨extendPacket107 0x1600160016001e000e0006000e000e, extendPacket107 0xa000a000a0009000e000d0007000b, extendPacket107 0x618061806184092001e001e001e001e⟩,
      ⟨extendPacket107 0xe000e000e00060021002100210011, extendPacket107 0xe000e000e000d00250026002c002c, extendPacket107 0x1e001e001e001e1144114411440550⟩,
      ⟨extendPacket107 0x290029002900290017001f00290019, extendPacket107 0x2500250025002600270027002e002e, extendPacket107 0x8c408c408c408c4094210c208c402d0⟩,
      ⟨extendPacket107 0x1100110011001100090009001e002e, extendPacket107 0x2900290029002a002d002e00030003, extendPacket107 0x5500550055005502094209400000000⟩,
      ⟨extendPacket107 0x90009000900090026003e001e002e, extendPacket107 0x2d002d002d002e0006000100030003, extendPacket107 0x20942094209420940000000000000000⟩], [
      ⟨0, 1, extendPacket107 0x460e460e460e65c45a0235d249c343c9⟩,
      ⟨0, 2, extendPacket107 0x21402140214069430000208a00184680⟩,
      ⟨0, 3, extendPacket107 0x200c2292249b58800006⟩,
      ⟨0, 5, extendPacket107 0x6001140021d218010601⟩,
      ⟨1, 2, extendPacket107 0x6943694369434c80000a000001c001c0⟩,
      ⟨1, 3, extendPacket107 0x2060206020644026091009201c001c0⟩,
      ⟨1, 5, extendPacket107 0xc010c010c0144020f43000001c001c0⟩,
      ⟨2, 3, extendPacket107 0x20802080208000002080000000000000⟩,
      ⟨2, 5, extendPacket107 0x21402140214009420000000000000000⟩,
      ⟨3, 5, extendPacket107 0x1440144014401462292009200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket107 0x360036003600180036002800160026, extendPacket107 0x20002000200040002000800010001, extendPacket107 0x1e001e001e0019801e0019801e001e00⟩,
      ⟨extendPacket107 0x1800180018000f0028000f00080008, extendPacket107 0x40004000400230008002300020002, extendPacket107 0x7800780078010c2078010c207800780⟩,
      ⟨extendPacket107 0x70007000700170007002700270017, extendPacket107 0x230023002300270023002b00290025, extendPacket107 0x9420942094209420942094209420942⟩,
      ⟨extendPacket107 0x1f001f001f0018002f0028002f001f, extendPacket107 0x27002700270004002b0008002b0027, extendPacket107 0x10c210c210c2000010c2000010c210c2⟩], [
      ⟨0, 1, extendPacket107 0x4c044c044c0451444c10515057c357c3⟩,
      ⟨0, 2, extendPacket107 0x15c015c015c049c30000000000005880⟩,
      ⟨0, 3, extendPacket107 0x15c049c358800000⟩,
      ⟨0, 5, extendPacket107 0x14001400140040811400408118011801⟩,
      ⟨1, 2, extendPacket107 0x43c343c343c3588000000000000001c0⟩,
      ⟨1, 3, extendPacket107 0x43c3588001c00000⟩,
      ⟨1, 5, extendPacket107 0xc010c010c0150020c01500201c001c0⟩,
      ⟨2, 5, extendPacket107 0x1c001c001c009420000000000000000⟩,
      ⟨3, 5, extendPacket107 0x1c0094200000000⟩]⟩]⟩

theorem packet107_ok : packet107.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet107 = true)

def block107 : Section.Block 4 1 := ⟨ledger0, packet107, ⟨packet107_ok⟩⟩

def extendPacket108 := widen 8 0 0

def packet108 : Section.Packet :=
  ⟨0, masks 8 0 [0x51, 0x6], 6, ![
    ⟨extendPacket108 0x76, extendPacket108 0x1e2a⟩,
    ⟨extendPacket108 0x8, extendPacket108 0x7f80⟩,
    ⟨extendPacket108 0xb1, extendPacket108 0x5401⟩,
    ⟨extendPacket108 0x20, extendPacket108 0x10⟩,
    ⟨extendPacket108 0x50, extendPacket108 0x24⟩,
    ⟨extendPacket108 0x80, extendPacket108 0x140⟩], [
    ⟨8, [
      ⟨extendPacket108 0x5e, extendPacket108 0xb, extendPacket108 0x410a⟩,
      ⟨extendPacket108 0x26, extendPacket108 0x11, extendPacket108 0xc0c⟩,
      ⟨extendPacket108 0x2e, extendPacket108 0x13, extendPacket108 0x186⟩,
      ⟨extendPacket108 0x6, extendPacket108 0x19, extendPacket108 0x1e⟩,
      ⟨extendPacket108 0xe, extendPacket108 0x1b, extendPacket108 0x1e⟩,
      ⟨extendPacket108 0x11, extendPacket108 0x2c, extendPacket108 0x4411⟩,
      ⟨extendPacket108 0x19, extendPacket108 0x2e, extendPacket108 0x891⟩], [
      ⟨0, 1, extendPacket108 0x882⟩,
      ⟨0, 2, extendPacket108 0x4c80⟩,
      ⟨0, 3, extendPacket108 0xc0b⟩,
      ⟨0, 4, extendPacket108 0xc0b⟩,
      ⟨0, 5, extendPacket108 0xc01⟩,
      ⟨1, 2, extendPacket108 0x4081⟩,
      ⟨1, 3, extendPacket108 0x1c0⟩,
      ⟨1, 4, extendPacket108 0x1c0⟩,
      ⟨1, 5, extendPacket108 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket108 0x7e, extendPacket108 0x3, extendPacket108 0x410a⟩,
      ⟨extendPacket108 0x56, extendPacket108 0x9, extendPacket108 0x140a⟩,
      ⟨extendPacket108 0x28, extendPacket108 0xa, extendPacket108 0x780⟩,
      ⟨extendPacket108 0x31, extendPacket108 0x24, extendPacket108 0x5500⟩,
      ⟨extendPacket108 0x47, extendPacket108 0x25, extendPacket108 0x303⟩,
      ⟨extendPacket108 0x4f, extendPacket108 0x27, extendPacket108 0x483⟩], [
      ⟨0, 1, extendPacket108 0x288⟩,
      ⟨0, 2, extendPacket108 0x5280⟩,
      ⟨0, 3, extendPacket108 0x120b⟩,
      ⟨0, 5, extendPacket108 0x1201⟩,
      ⟨1, 2, extendPacket108 0x4081⟩,
      ⟨1, 3, extendPacket108 0x1c0⟩,
      ⟨1, 5, extendPacket108 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket108 0x39, extendPacket108 0x26, extendPacket108 0x2a80⟩,
      ⟨extendPacket108 0xa6, extendPacket108 0x31, extendPacket108 0x1806⟩,
      ⟨extendPacket108 0xae, extendPacket108 0x33, extendPacket108 0x6006⟩,
      ⟨extendPacket108 0x61, extendPacket108 0x34, extendPacket108 0x5005⟩,
      ⟨extendPacket108 0x69, extendPacket108 0x36, extendPacket108 0x285⟩], [
      ⟨0, 1, extendPacket108 0x2802⟩,
      ⟨0, 2, extendPacket108 0x5880⟩,
      ⟨0, 4, extendPacket108 0xa00⟩,
      ⟨1, 2, extendPacket108 0x6001⟩,
      ⟨1, 4, extendPacket108 0x2080⟩]⟩,
    ⟨8, [
      ⟨extendPacket108 0x76, extendPacket108 0x1, extendPacket108 0x1e00⟩,
      ⟨extendPacket108 0x8, extendPacket108 0x2, extendPacket108 0x6600⟩,
      ⟨extendPacket108 0xc1, extendPacket108 0x1c, extendPacket108 0x5005⟩,
      ⟨extendPacket108 0xc9, extendPacket108 0x1e, extendPacket108 0x2805⟩], [
      ⟨0, 1, extendPacket108 0x4e24⟩,
      ⟨0, 2, extendPacket108 0x5880⟩,
      ⟨0, 3, extendPacket108 0x1801⟩,
      ⟨0, 4, extendPacket108 0x1801⟩,
      ⟨1, 2, extendPacket108 0x6001⟩,
      ⟨1, 3, extendPacket108 0x6001⟩,
      ⟨1, 4, extendPacket108 0x6027⟩]⟩,
    ⟨8, [
      ⟨extendPacket108 0x17, extendPacket108 0x35, extendPacket108 0x4209⟩,
      ⟨extendPacket108 0x1f, extendPacket108 0x37, extendPacket108 0x2409⟩,
      ⟨extendPacket108 0x86, extendPacket108 0x39, extendPacket108 0x606⟩,
      ⟨extendPacket108 0x8e, extendPacket108 0x3b, extendPacket108 0x6006⟩], [
      ⟨0, 1, extendPacket108 0x442e⟩,
      ⟨0, 2, extendPacket108 0x4680⟩,
      ⟨0, 3, extendPacket108 0x601⟩,
      ⟨1, 2, extendPacket108 0x6001⟩,
      ⟨1, 3, extendPacket108 0x6001⟩,
      ⟨1, 4, extendPacket108 0x26⟩]⟩,
    ⟨8, [
      ⟨extendPacket108 0x88, extendPacket108 0x22, extendPacket108 0x4c80⟩,
      ⟨extendPacket108 0x67, extendPacket108 0x2d, extendPacket108 0x4803⟩,
      ⟨extendPacket108 0x6f, extendPacket108 0x2f, extendPacket108 0x483⟩], [
      ⟨0, 1, extendPacket108 0x882⟩,
      ⟨0, 2, extendPacket108 0x4c80⟩,
      ⟨0, 3, extendPacket108 0xc01⟩,
      ⟨1, 2, extendPacket108 0x4081⟩,
      ⟨1, 3, extendPacket108 0x4081⟩]⟩,
    ⟨4, [
      ⟨extendPacket108 0x41, extendPacket108 0x3c, extendPacket108 0x4141⟩,
      ⟨extendPacket108 0x49, extendPacket108 0x3e, extendPacket108 0xa41⟩,
      ⟨extendPacket108 0xc7, extendPacket108 0x5, extendPacket108 0x4803⟩,
      ⟨extendPacket108 0xcf, extendPacket108 0x7, extendPacket108 0x483⟩,
      ⟨extendPacket108 0x58, extendPacket108 0x12, extendPacket108 0x780⟩], [
      ⟨0, 1, extendPacket108 0x882⟩,
      ⟨0, 2, extendPacket108 0x4680⟩,
      ⟨0, 3, extendPacket108 0xa00⟩,
      ⟨0, 4, extendPacket108 0xc01⟩,
      ⟨0, 5, extendPacket108 0xa00⟩,
      ⟨1, 2, extendPacket108 0x1c0⟩,
      ⟨1, 3, extendPacket108 0x4141⟩,
      ⟨1, 4, extendPacket108 0x4081⟩,
      ⟨1, 5, extendPacket108 0x4141⟩]⟩,
    ⟨4, [
      ⟨extendPacket108 0xb7, extendPacket108 0x1d, extendPacket108 0xa0a⟩,
      ⟨extendPacket108 0xbf, extendPacket108 0x1f, extendPacket108 0x208a⟩,
      ⟨extendPacket108 0xd8, extendPacket108 0x32, extendPacket108 0x6600⟩,
      ⟨extendPacket108 0x37, extendPacket108 0x3d, extendPacket108 0x4803⟩,
      ⟨extendPacket108 0x3f, extendPacket108 0x3f, extendPacket108 0x483⟩], [
      ⟨0, 1, extendPacket108 0x2208⟩,
      ⟨0, 2, extendPacket108 0x4680⟩,
      ⟨0, 3, extendPacket108 0x601⟩,
      ⟨0, 5, extendPacket108 0xa00⟩,
      ⟨1, 2, extendPacket108 0x6001⟩,
      ⟨1, 3, extendPacket108 0x6001⟩,
      ⟨1, 5, extendPacket108 0x2080⟩]⟩,
    ⟨4, [
      ⟨extendPacket108 0xb9, extendPacket108 0x6, extendPacket108 0x2a80⟩,
      ⟨extendPacket108 0xe1, extendPacket108 0x14, extendPacket108 0x5005⟩,
      ⟨extendPacket108 0xe9, extendPacket108 0x16, extendPacket108 0x2805⟩,
      ⟨extendPacket108 0xa8, extendPacket108 0x2a, extendPacket108 0x5280⟩], [
      ⟨0, 1, extendPacket108 0x5024⟩,
      ⟨0, 2, extendPacket108 0x5280⟩,
      ⟨0, 3, extendPacket108 0x1201⟩,
      ⟨0, 4, extendPacket108 0x1801⟩,
      ⟨0, 5, extendPacket108 0x1201⟩,
      ⟨1, 2, extendPacket108 0x4081⟩,
      ⟨1, 3, extendPacket108 0x4081⟩,
      ⟨1, 4, extendPacket108 0x6027⟩,
      ⟨1, 5, extendPacket108 0x4081⟩]⟩,
    ⟨4, [
      ⟨extendPacket108 0x91, extendPacket108 0xc, extendPacket108 0x4411⟩,
      ⟨extendPacket108 0x99, extendPacket108 0xe, extendPacket108 0x2211⟩,
      ⟨extendPacket108 0xd6, extendPacket108 0x29, extendPacket108 0x618⟩,
      ⟨extendPacket108 0xde, extendPacket108 0x2b, extendPacket108 0x6018⟩], [
      ⟨0, 1, extendPacket108 0x2208⟩,
      ⟨0, 2, extendPacket108 0x4680⟩,
      ⟨0, 5, extendPacket108 0x601⟩,
      ⟨1, 2, extendPacket108 0x6001⟩,
      ⟨1, 5, extendPacket108 0x6001⟩]⟩,
    ⟨4, [
      ⟨extendPacket108 0xe7, extendPacket108 0xd, extendPacket108 0x4803⟩,
      ⟨extendPacket108 0xef, extendPacket108 0xf, extendPacket108 0x3003⟩,
      ⟨extendPacket108 0x78, extendPacket108 0x1a, extendPacket108 0x7800⟩], [
      ⟨0, 1, extendPacket108 0x2802⟩,
      ⟨0, 2, extendPacket108 0x5880⟩,
      ⟨0, 4, extendPacket108 0x1801⟩,
      ⟨1, 2, extendPacket108 0x6001⟩,
      ⟨1, 4, extendPacket108 0x6001⟩]⟩]⟩

end Levine.ChartWalshPrice.SignedPivot4_1
