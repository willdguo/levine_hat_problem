import Levine.ChartWalshData.SignedPivot4_1Parts.Part037

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem packet118_ok : packet118.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet118 = true)

def block118 : Section.Block 4 1 := ⟨ledger1, packet118, ⟨packet118_ok⟩⟩

def extendPacket119 := widen 8 1 0

def packet119 : Section.Packet :=
  ⟨1, masks 8 1 [0x50005, 0xa900a8], 6, ![
    ⟨extendPacket119 0xda00da, extendPacket119 0x18821882⟩,
    ⟨extendPacket119 0x5d0055, extendPacket119 0x52892d09⟩,
    ⟨extendPacket119 0x100010, extendPacket119 0x40004⟩,
    ⟨extendPacket119 0x280028, extendPacket119 0x7f907f90⟩,
    ⟨extendPacket119 0x400040, extendPacket119 0x200020⟩,
    ⟨extendPacket119 0x880088, extendPacket119 0x7ec07ec0⟩], [
    ⟨8, [
      ⟨extendPacket119 0xca0045, extendPacket119 0x50006, extendPacket119 0x18060c0c⟩,
      ⟨extendPacket119 0x9a008a, extendPacket119 0x110015, extendPacket119 0x8a21806⟩,
      ⟨extendPacket119 0x1d002d, extendPacket119 0x12001e, extendPacket119 0x50281089⟩,
      ⟨extendPacket119 0x8a0042, extendPacket119 0x150025, extendPacket119 0x8a20606⟩,
      ⟨extendPacket119 0xd008d, extendPacket119 0x160036, extendPacket119 0x2d0285⟩,
      ⟨extendPacket119 0x420045, extendPacket119 0x250006, extendPacket119 0x60060000⟩,
      ⟨extendPacket119 0x850045, extendPacket119 0x360006, extendPacket119 0x28050000⟩], [
      ⟨0, 1, extendPacket119 0x58501c50⟩,
      ⟨0, 2, extendPacket119 0x18d20000⟩,
      ⟨0, 3, extendPacket119 0x22011080⟩,
      ⟨0, 4, extendPacket119 0x180100d2⟩,
      ⟨0, 5, extendPacket119 0xa030282⟩,
      ⟨1, 2, extendPacket119 0x40580000⟩,
      ⟨1, 3, extendPacket119 0x2400028b⟩,
      ⟨1, 4, extendPacket119 0x4082085a⟩,
      ⟨1, 5, extendPacket119 0x44010483⟩,
      ⟨3, 4, extendPacket119 0x20830282⟩]⟩,
    ⟨8, [
      ⟨extendPacket119 0x4d0055, extendPacket119 0x60002, extendPacket119 0x42092d00⟩,
      ⟨extendPacket119 0x250088, extendPacket119 0x1e0020, extendPacket119 0x2d002a80⟩,
      ⟨extendPacket119 0x880017, extendPacket119 0x200027, extendPacket119 0x2a800303⟩,
      ⟨extendPacket119 0x52002f, extendPacket119 0x21002b, extendPacket119 0x42420483⟩,
      ⟨extendPacket119 0x1f0055, extendPacket119 0x270002, extendPacket119 0x4830000⟩,
      ⟨extendPacket119 0x270055, extendPacket119 0x2b0002, extendPacket119 0x3480000⟩], [
      ⟨0, 1, extendPacket119 0x408b0540⟩,
      ⟨0, 2, extendPacket119 0x85200d2⟩,
      ⟨0, 3, extendPacket119 0xdc10282⟩,
      ⟨0, 4, extendPacket119 0x8810000⟩,
      ⟨0, 5, extendPacket119 0x8810000⟩,
      ⟨1, 2, extendPacket119 0x42da0111⟩,
      ⟨1, 3, extendPacket119 0x2e0a0601⟩,
      ⟨1, 5, extendPacket119 0x46592d90⟩,
      ⟨2, 3, extendPacket119 0x21400282⟩,
      ⟨3, 4, extendPacket119 0x25c30000⟩,
      ⟨3, 5, extendPacket119 0x25c30000⟩]⟩,
    ⟨8, [
      ⟨extendPacket119 0x5d008f, extendPacket119 0x20003, extendPacket119 0x52800483⟩,
      ⟨extendPacket119 0x870028, extendPacket119 0x30008, extendPacket119 0x48030780⟩,
      ⟨extendPacket119 0x280007, extendPacket119 0x80023, extendPacket119 0x1e000303⟩,
      ⟨extendPacket119 0xf008f, extendPacket119 0x230003, extendPacket119 0x4830000⟩], [
      ⟨0, 1, extendPacket119 0x58500540⟩,
      ⟨0, 3, extendPacket119 0x1e000000⟩,
      ⟨0, 5, extendPacket119 0x2820282⟩,
      ⟨1, 3, extendPacket119 0x28207c2⟩,
      ⟨1, 5, extendPacket119 0x4830111⟩,
      ⟨3, 5, extendPacket119 0x4830282⟩]⟩,
    ⟨4, [
      ⟨extendPacket119 0x120047, extendPacket119 0x310033, extendPacket119 0x42420303⟩,
      ⟨extendPacket119 0x4f009f, extendPacket119 0x330007, extendPacket119 0x4830483⟩,
      ⟨extendPacket119 0x2a0038, extendPacket119 0x3d000c, extendPacket119 0x9420780⟩,
      ⟨extendPacket119 0x970047, extendPacket119 0x70033, extendPacket119 0x48030000⟩,
      ⟨extendPacket119 0x380047, extendPacket119 0xc0033, extendPacket119 0x7800000⟩], [
      ⟨0, 1, extendPacket119 0xad00540⟩,
      ⟨0, 2, extendPacket119 0xd2⟩,
      ⟨0, 3, extendPacket119 0xf430000⟩,
      ⟨0, 4, extendPacket119 0x85200d2⟩,
      ⟨0, 5, extendPacket119 0xa030282⟩,
      ⟨1, 2, extendPacket119 0x42d30111⟩,
      ⟨1, 3, extendPacket119 0x28207c2⟩,
      ⟨1, 4, extendPacket119 0x42d30111⟩,
      ⟨1, 5, extendPacket119 0x46830111⟩,
      ⟨2, 3, extendPacket119 0x4830282⟩,
      ⟨2, 5, extendPacket119 0xd30000⟩,
      ⟨3, 4, extendPacket119 0x5400282⟩,
      ⟨3, 5, extendPacket119 0x5400282⟩]⟩]⟩

theorem packet119_ok : packet119.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet119 = true)

def block119 : Section.Block 4 1 := ⟨ledger1, packet119, ⟨packet119_ok⟩⟩

def extendPacket120 := widen 8 0 0

def packet120 : Section.Packet :=
  ⟨0, masks 8 0 [0x6, 0x4a], 6, ![
    ⟨extendPacket120 0xb1, extendPacket120 0x5401⟩,
    ⟨extendPacket120 0x3e, extendPacket120 0x618a⟩,
    ⟨extendPacket120 0x10, extendPacket120 0x4⟩,
    ⟨extendPacket120 0x20, extendPacket120 0x10⟩,
    ⟨extendPacket120 0x48, extendPacket120 0x7fa0⟩,
    ⟨extendPacket120 0x80, extendPacket120 0x140⟩], [
    ⟨12, [
      ⟨extendPacket120 0x48, extendPacket120 0x10, extendPacket120 0x1980⟩,
      ⟨extendPacket120 0xf, extendPacket120 0x23, extendPacket120 0x10c2⟩,
      ⟨extendPacket120 0x47, extendPacket120 0x33, extendPacket120 0x942⟩], [
      ⟨0, 1, extendPacket120 0x5160⟩,
      ⟨0, 4, extendPacket120 0x5880⟩,
      ⟨0, 5, extendPacket120 0x5002⟩,
      ⟨1, 4, extendPacket120 0x49c3⟩,
      ⟨1, 5, extendPacket120 0x4081⟩,
      ⟨4, 5, extendPacket120 0x942⟩]⟩]⟩

theorem packet120_ok : packet120.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet120 = true)

def block120 : Section.Block 4 1 := ⟨ledger0, packet120, ⟨packet120_ok⟩⟩

def extendPacket121 := widen 8 2 0

def packet121 : Section.Packet :=
  ⟨2, masks 8 2 [0x6000600060006, 0x7800f900fb007a], 6, ![
    ⟨extendPacket121 0xb1003600b100b1, extendPacket121 0x54011e0a54015401⟩,
    ⟨extendPacket121 0x3600b1003e003e, extendPacket121 0x1e0a5401618a618a⟩,
    ⟨extendPacket121 0x18001800180018, extendPacket121 0x7f847f847f847f84⟩,
    ⟨extendPacket121 0x28002800280028, extendPacket121 0x7f907f907f907f90⟩,
    ⟨extendPacket121 0x48004800480048, extendPacket121 0x7fa07fa07fa07fa0⟩,
    ⟨extendPacket121 0x80008800880080, extendPacket121 0x1407ec07ec00140⟩], [
    ⟨16, [
      ⟨extendPacket121 0x360036003e003e, extendPacket121 0x2000100020002, extendPacket121 0x1e000a0a208a208a⟩,
      ⟨extendPacket121 0x18001800280028, extendPacket121 0x4000400080008, extendPacket121 0x4b004b0034802a80⟩,
      ⟨extendPacket121 0x2e002e000e000e, extendPacket121 0x60005000e000e, extendPacket121 0x1860186001e001e⟩,
      ⟨extendPacket121 0x1e001e00210029, extendPacket121 0xa000900250025, extendPacket121 0x40924092114408c4⟩,
      ⟨extendPacket121 0x81000600110019, extendPacket121 0xd000d00290029, extendPacket121 0x1414001e055002d0⟩], [
      ⟨0, 1, extendPacket121 0x1400000000000000⟩,
      ⟨0, 2, extendPacket121 0x50b64fc850f40ab6⟩,
      ⟨0, 3, extendPacket121 0x50b6048950f400b6⟩,
      ⟨0, 5, extendPacket121 0x14000000⟩,
      ⟨1, 2, extendPacket121 0x4f764402433f03fe⟩,
      ⟨1, 3, extendPacket121 0x437440263bf237e⟩,
      ⟨2, 3, extendPacket121 0xb400f400f60834⟩,
      ⟨2, 5, extendPacket121 0xf60b76⟩,
      ⟨3, 5, extendPacket121 0xf60176⟩]⟩,
    ⟨16, [
      ⟨extendPacket121 0x87002800260026, extendPacket121 0x3000800060006, extendPacket121 0xa0a198006060606⟩,
      ⟨extendPacket121 0x6000f00160016, extendPacket121 0xe0023000a000a, extendPacket121 0x1e10c212121212⟩,
      ⟨extendPacket121 0x29001700810081, extendPacket121 0x250027000d000d, extendPacket121 0x8c4094214141414⟩,
      ⟨extendPacket121 0x19002800260026, extendPacket121 0x29000800060006, extendPacket121 0x2d0000000000000⟩], [
      ⟨0, 1, extendPacket121 0xa587414001400⟩,
      ⟨0, 2, extendPacket121 0xb449c350f450b4⟩,
      ⟨0, 3, extendPacket121 0xb4180144f444b4⟩,
      ⟨0, 5, extendPacket121 0x180100000000⟩,
      ⟨1, 2, extendPacket121 0xabe01c040774037⟩,
      ⟨1, 3, extendPacket121 0xbe000040774037⟩,
      ⟨1, 5, extendPacket121 0xa00000000000000⟩,
      ⟨2, 3, extendPacket121 0x3f601c002740234⟩,
      ⟨2, 5, extendPacket121 0x17401c000000000⟩,
      ⟨3, 5, extendPacket121 0x174000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket121 0x28008100180018, extendPacket121 0x8000e00040004, extendPacket121 0x1980141419801980⟩,
      ⟨extendPacket121 0x700210007000f, extendPacket121 0x23002600230023, extendPacket121 0x9421144094210c2⟩,
      ⟨extendPacket121 0x1f0011001f0017, extendPacket121 0x27002a00270027, extendPacket121 0x10c2055010c20942⟩], [
      ⟨0, 1, extendPacket121 0x5834000051345174⟩,
      ⟨0, 2, extendPacket121 0x15c0060108825880⟩,
      ⟨0, 3, extendPacket121 0x1400120100000000⟩,
      ⟨0, 5, extendPacket121 0x1400140050025002⟩,
      ⟨1, 2, extendPacket121 0x45c20000094249c3⟩,
      ⟨1, 3, extendPacket121 0xc01000000000000⟩,
      ⟨1, 5, extendPacket121 0xc01000040814081⟩,
      ⟨2, 3, extendPacket121 0x1c003b600000000⟩,
      ⟨2, 5, extendPacket121 0x1c000f409420942⟩,
      ⟨3, 5, extendPacket121 0xf400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket121 0x48004800480048, extendPacket121 0x10001000100010, extendPacket121 0x1980198019801980⟩,
      ⟨extendPacket121 0x2f0027002f0027, extendPacket121 0x2b002b002b002b, extendPacket121 0x10c2094210c20942⟩,
      ⟨extendPacket121 0x37003f0037003f, extendPacket121 0x2f002f002f002f, extendPacket121 0x94210c2094210c2⟩], [
      ⟨0, 1, extendPacket121 0x5834587451345174⟩,
      ⟨0, 2, extendPacket121 0x1c051c208825880⟩,
      ⟨0, 3, extendPacket121 0x1400180150025002⟩,
      ⟨0, 4, extendPacket121 0x1400180150025002⟩,
      ⟨0, 5, extendPacket121 0x1400180150025002⟩,
      ⟨1, 2, extendPacket121 0x49c301c0094249c3⟩,
      ⟨1, 3, extendPacket121 0xc01000041414141⟩,
      ⟨1, 4, extendPacket121 0xc01000041414141⟩,
      ⟨1, 5, extendPacket121 0xc01000040814081⟩,
      ⟨2, 3, extendPacket121 0x1c001c008820882⟩,
      ⟨2, 4, extendPacket121 0x1c001c008820882⟩,
      ⟨2, 5, extendPacket121 0x1c001c009420942⟩]⟩]⟩

theorem packet121_ok : packet121.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet121 = true)

def block121 : Section.Block 4 1 := ⟨ledger0, packet121, ⟨packet121_ok⟩⟩

def extendPacket122 := widen 8 0 0

def packet122 : Section.Packet :=
  ⟨0, masks 8 0 [0x6, 0xea], 6, ![
    ⟨extendPacket122 0xb1, extendPacket122 0x5401⟩,
    ⟨extendPacket122 0x36, extendPacket122 0x1e0a⟩,
    ⟨extendPacket122 0x10, extendPacket122 0x4⟩,
    ⟨extendPacket122 0x28, extendPacket122 0x7f90⟩,
    ⟨extendPacket122 0x48, extendPacket122 0x7fa0⟩,
    ⟨extendPacket122 0x88, extendPacket122 0x7ec0⟩], [
    ⟨16, [
      ⟨extendPacket122 0x26, extendPacket122 0x6, extendPacket122 0x1806⟩,
      ⟨extendPacket122 0x1e, extendPacket122 0xa, extendPacket122 0x410a⟩,
      ⟨extendPacket122 0xe, extendPacket122 0xe, extendPacket122 0x1e⟩,
      ⟨extendPacket122 0x29, extendPacket122 0x25, extendPacket122 0x8c4⟩,
      ⟨extendPacket122 0x1f, extendPacket122 0x27, extendPacket122 0x10c2⟩,
      ⟨extendPacket122 0x1, extendPacket122 0x2d, extendPacket122 0x4114⟩], [
      ⟨0, 1, extendPacket122 0x872⟩,
      ⟨0, 2, extendPacket122 0x4402⟩,
      ⟨0, 3, extendPacket122 0x130⟩,
      ⟨0, 5, extendPacket122 0x5002⟩,
      ⟨1, 2, extendPacket122 0x60b⟩,
      ⟨1, 3, extendPacket122 0x41b1⟩,
      ⟨1, 5, extendPacket122 0x872⟩,
      ⟨2, 3, extendPacket122 0x342⟩,
      ⟨3, 5, extendPacket122 0x130⟩]⟩,
    ⟨16, [
      ⟨extendPacket122 0x36, extendPacket122 0x2, extendPacket122 0x1e00⟩,
      ⟨extendPacket122 0x28, extendPacket122 0x8, extendPacket122 0x780⟩,
      ⟨extendPacket122 0xf, extendPacket122 0x23, extendPacket122 0x10c2⟩,
      ⟨extendPacket122 0x27, extendPacket122 0x2b, extendPacket122 0x942⟩], [
      ⟨0, 1, extendPacket122 0x4c70⟩,
      ⟨0, 3, extendPacket122 0x1c0⟩,
      ⟨0, 5, extendPacket122 0x1400⟩,
      ⟨1, 3, extendPacket122 0x4fc2⟩,
      ⟨1, 5, extendPacket122 0xc01⟩,
      ⟨3, 5, extendPacket122 0x1c0⟩]⟩,
    ⟨12, [
      ⟨extendPacket122 0x87, extendPacket122 0x3, extendPacket122 0xa0a⟩,
      ⟨extendPacket122 0x11, extendPacket122 0x29, extendPacket122 0x550⟩,
      ⟨extendPacket122 0x37, extendPacket122 0x2f, extendPacket122 0x942⟩,
      ⟨extendPacket122 0x86, extendPacket122 0x2e, extendPacket122 0x618⟩], [
      ⟨0, 1, extendPacket122 0x4408⟩,
      ⟨0, 3, extendPacket122 0x272⟩,
      ⟨1, 2, extendPacket122 0xc0b⟩,
      ⟨1, 3, extendPacket122 0x4bbb⟩,
      ⟨1, 5, extendPacket122 0xafa⟩,
      ⟨2, 3, extendPacket122 0x3b2⟩,
      ⟨2, 5, extendPacket122 0xf0⟩]⟩,
    ⟨8, [
      ⟨extendPacket122 0x38, extendPacket122 0xc, extendPacket122 0x5500⟩,
      ⟨extendPacket122 0x46, extendPacket122 0x1e, extendPacket122 0x606⟩,
      ⟨extendPacket122 0xa1, extendPacket122 0x5, extendPacket122 0x5005⟩,
      ⟨extendPacket122 0x89, extendPacket122 0xd, extendPacket122 0x285⟩,
      ⟨extendPacket122 0x6e, extendPacket122 0x16, extendPacket122 0x186⟩], [
      ⟨0, 1, extendPacket122 0x4670⟩,
      ⟨0, 3, extendPacket122 0x5481⟩,
      ⟨1, 3, extendPacket122 0x45c2⟩,
      ⟨1, 4, extendPacket122 0x601⟩,
      ⟨3, 4, extendPacket122 0x1c0⟩]⟩]⟩

theorem packet122_ok : packet122.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet122 = true)

def block122 : Section.Block 4 1 := ⟨ledger0, packet122, ⟨packet122_ok⟩⟩

def extendPacket123 := widen 8 1 0

def packet123 : Section.Packet :=
  ⟨1, masks 8 1 [0x50005, 0x8b0088], 6, ![
    ⟨extendPacket123 0x5d00da, extendPacket123 0x52891882⟩,
    ⟨extendPacket123 0xd20055, extendPacket123 0x67022d09⟩,
    ⟨extendPacket123 0x100010, extendPacket123 0x40004⟩,
    ⟨extendPacket123 0x200020, extendPacket123 0x100010⟩,
    ⟨extendPacket123 0x400040, extendPacket123 0x200020⟩,
    ⟨extendPacket123 0x880088, extendPacket123 0x7ec07ec0⟩], [
    ⟨8, [
      ⟨extendPacket123 0x8f0055, extendPacket123 0x30002, extendPacket123 0x30032d00⟩,
      ⟨extendPacket123 0x88008f, extendPacket123 0x200003, extendPacket123 0x2a800483⟩,
      ⟨extendPacket123 0x5a0088, extendPacket123 0x220020, extendPacket123 0x19802a80⟩,
      ⟨extendPacket123 0x70007, extendPacket123 0x230023, extendPacket123 0x3030303⟩], [
      ⟨0, 1, extendPacket123 0x27800540⟩,
      ⟨0, 5, extendPacket123 0x14030282⟩,
      ⟨1, 5, extendPacket123 0x28022b81⟩]⟩]⟩

end Levine.ChartWalshPrice.SignedPivot4_1
