import Levine.ChartWalshData.SignedPivot4_1Parts.Part038

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem packet123_ok : packet123.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet123 = true)

def block123 : Section.Block 4 1 := ⟨ledger1, packet123, ⟨packet123_ok⟩⟩

def extendPacket124 := widen 8 1 0

def packet124 : Section.Packet :=
  ⟨1, masks 8 1 [0x60006, 0x49004b], 6, ![
    ⟨extendPacket124 0x3600b9, extendPacket124 0x1e0a2b81⟩,
    ⟨extendPacket124 0xb9003e, extendPacket124 0x2b81618a⟩,
    ⟨extendPacket124 0x100010, extendPacket124 0x40004⟩,
    ⟨extendPacket124 0x200020, extendPacket124 0x100010⟩,
    ⟨extendPacket124 0x480048, extendPacket124 0x7fa07fa0⟩,
    ⟨extendPacket124 0x800080, extendPacket124 0x1400140⟩], [
    ⟨12, [
      ⟨extendPacket124 0x36002e, extendPacket124 0x10006, extendPacket124 0x1e000186⟩,
      ⟨extendPacket124 0x480046, extendPacket124 0x10001e, extendPacket124 0x7801806⟩,
      ⟨extendPacket124 0xf0029, extendPacket124 0x230025, extendPacket124 0x10c208c4⟩,
      ⟨extendPacket124 0x470041, extendPacket124 0x33003d, extendPacket124 0x9421144⟩], [
      ⟨0, 1, extendPacket124 0x19604960⟩,
      ⟨0, 3, extendPacket124 0x882⟩,
      ⟨0, 4, extendPacket124 0xe835880⟩,
      ⟨0, 5, extendPacket124 0x18010882⟩,
      ⟨1, 3, extendPacket124 0xa3⟩,
      ⟨1, 4, extendPacket124 0x1c01083⟩,
      ⟨3, 5, extendPacket124 0x163⟩,
      ⟨4, 5, extendPacket124 0x1c01143⟩]⟩,
    ⟨12, [
      ⟨extendPacket124 0x260048, extendPacket124 0x50010, extendPacket124 0x18061980⟩,
      ⟨extendPacket124 0x4e0007, extendPacket124 0x1d0023, extendPacket124 0x1860942⟩,
      ⟨extendPacket124 0x29004f, extendPacket124 0x260033, extendPacket124 0x8c410c2⟩,
      ⟨extendPacket124 0x410048, extendPacket124 0x3e0010, extendPacket124 0x11440000⟩], [
      ⟨0, 1, extendPacket124 0x19604960⟩,
      ⟨0, 3, extendPacket124 0x10220000⟩,
      ⟨0, 4, extendPacket124 0x10835880⟩,
      ⟨0, 5, extendPacket124 0x18010882⟩,
      ⟨1, 3, extendPacket124 0x1c00000⟩,
      ⟨1, 4, extendPacket124 0x1c01083⟩,
      ⟨3, 5, extendPacket124 0x1610000⟩,
      ⟨4, 5, extendPacket124 0x1c01143⟩]⟩]⟩

theorem packet124_ok : packet124.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet124 = true)

def block124 : Section.Block 4 1 := ⟨ledger0, packet124, ⟨packet124_ok⟩⟩

def extendPacket125 := widen 8 1 0

def packet125 : Section.Packet :=
  ⟨1, masks 8 1 [0x60006, 0xc900cb], 6, ![
    ⟨extendPacket125 0x3600b1, extendPacket125 0x1e0a5401⟩,
    ⟨extendPacket125 0xb1003e, extendPacket125 0x5401618a⟩,
    ⟨extendPacket125 0x100010, extendPacket125 0x40004⟩,
    ⟨extendPacket125 0x200020, extendPacket125 0x100010⟩,
    ⟨extendPacket125 0x480048, extendPacket125 0x7fa07fa0⟩,
    ⟨extendPacket125 0x880088, extendPacket125 0x7ec07ec0⟩], [
    ⟨12, [
      ⟨extendPacket125 0x36002e, extendPacket125 0x10006, extendPacket125 0x1e000186⟩,
      ⟨extendPacket125 0x480046, extendPacket125 0x10001e, extendPacket125 0x7801806⟩,
      ⟨extendPacket125 0xf0029, extendPacket125 0x230025, extendPacket125 0x10c208c4⟩,
      ⟨extendPacket125 0x470041, extendPacket125 0x33003d, extendPacket125 0x9421144⟩], [
      ⟨0, 1, extendPacket125 0x58605120⟩,
      ⟨0, 4, extendPacket125 0x4fc20882⟩,
      ⟨0, 5, extendPacket125 0x18015002⟩,
      ⟨1, 3, extendPacket125 0x122⟩,
      ⟨1, 4, extendPacket125 0x1c00942⟩,
      ⟨1, 5, extendPacket125 0x4081⟩,
      ⟨3, 4, extendPacket125 0x882⟩,
      ⟨3, 5, extendPacket125 0xe2⟩,
      ⟨4, 5, extendPacket125 0x1c00942⟩]⟩,
    ⟨12, [
      ⟨extendPacket125 0x260048, extendPacket125 0x50010, extendPacket125 0x18061980⟩,
      ⟨extendPacket125 0x4e0007, extendPacket125 0x1d0023, extendPacket125 0x1860942⟩,
      ⟨extendPacket125 0x29004f, extendPacket125 0x260033, extendPacket125 0x8c410c2⟩,
      ⟨extendPacket125 0x410048, extendPacket125 0x3e0010, extendPacket125 0x11440000⟩], [
      ⟨0, 1, extendPacket125 0x58605120⟩,
      ⟨0, 3, extendPacket125 0x10630000⟩,
      ⟨0, 4, extendPacket125 0x51c20882⟩,
      ⟨0, 5, extendPacket125 0x18015002⟩,
      ⟨1, 4, extendPacket125 0x1c00942⟩,
      ⟨1, 5, extendPacket125 0x4081⟩,
      ⟨3, 5, extendPacket125 0xe00000⟩,
      ⟨4, 5, extendPacket125 0x1c00942⟩]⟩,
    ⟨8, [
      ⟨extendPacket125 0x39003e, extendPacket125 0x220002, extendPacket125 0xa41410a⟩,
      ⟨extendPacket125 0x1f0039, extendPacket125 0x270021, extendPacket125 0x10c20a41⟩,
      ⟨extendPacket125 0x880017, extendPacket125 0x200027, extendPacket125 0x52800942⟩,
      ⟨extendPacket125 0x87008f, extendPacket125 0x30003, extendPacket125 0x48031089⟩,
      ⟨extendPacket125 0x390088, extendPacket125 0x220020, extendPacket125 0x5280⟩], [
      ⟨0, 1, extendPacket125 0x120111ab⟩,
      ⟨0, 2, extendPacket125 0x10630000⟩,
      ⟨0, 4, extendPacket125 0x40810282⟩,
      ⟨0, 5, extendPacket125 0x8621083⟩,
      ⟨1, 2, extendPacket125 0x122⟩,
      ⟨1, 4, extendPacket125 0xa00⟩,
      ⟨1, 5, extendPacket125 0x408143c3⟩,
      ⟨2, 4, extendPacket125 0x882⟩,
      ⟨2, 5, extendPacket125 0xe000e2⟩]⟩]⟩

theorem packet125_ok : packet125.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet125 = true)

def block125 : Section.Block 4 1 := ⟨ledger0, packet125, ⟨packet125_ok⟩⟩

def extendPacket126 := widen 8 0 0

def packet126 : Section.Packet :=
  ⟨0, masks 8 0 [0x6, 0xeb], 6, ![
    ⟨extendPacket126 0xb9, extendPacket126 0x2b81⟩,
    ⟨extendPacket126 0x36, extendPacket126 0x1e0a⟩,
    ⟨extendPacket126 0x10, extendPacket126 0x4⟩,
    ⟨extendPacket126 0x28, extendPacket126 0x7f90⟩,
    ⟨extendPacket126 0x48, extendPacket126 0x7fa0⟩,
    ⟨extendPacket126 0x88, extendPacket126 0x7ec0⟩], [
    ⟨8, [
      ⟨extendPacket126 0x26, extendPacket126 0x6, extendPacket126 0xa0a⟩,
      ⟨extendPacket126 0x91, extendPacket126 0x9, extendPacket126 0x4411⟩,
      ⟨extendPacket126 0x1e, extendPacket126 0xa, extendPacket126 0x198⟩,
      ⟨extendPacket126 0x48, extendPacket126 0x10, extendPacket126 0x780⟩,
      ⟨extendPacket126 0x7, extendPacket126 0x23, extendPacket126 0x4803⟩], [
      ⟨0, 1, extendPacket126 0x3b3⟩,
      ⟨0, 2, extendPacket126 0xa00⟩,
      ⟨0, 3, extendPacket126 0x131⟩,
      ⟨0, 4, extendPacket126 0x1c0⟩,
      ⟨0, 5, extendPacket126 0xe83⟩,
      ⟨1, 2, extendPacket126 0xa⟩,
      ⟨1, 3, extendPacket126 0x44f9⟩,
      ⟨1, 4, extendPacket126 0x601⟩,
      ⟨1, 5, extendPacket126 0x282⟩,
      ⟨3, 5, extendPacket126 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket126 0x81, extendPacket126 0xd, extendPacket126 0x4411⟩,
      ⟨extendPacket126 0x6e, extendPacket126 0x16, extendPacket126 0x208a⟩,
      ⟨extendPacket126 0x88, extendPacket126 0x20, extendPacket126 0x6600⟩,
      ⟨extendPacket126 0x96, extendPacket126 0x2a, extendPacket126 0x618⟩,
      ⟨extendPacket126 0x2f, extendPacket126 0x2b, extendPacket126 0x483⟩], [
      ⟨0, 1, extendPacket126 0x22f3⟩,
      ⟨0, 2, extendPacket126 0x22f3⟩,
      ⟨0, 3, extendPacket126 0x4070⟩,
      ⟨0, 4, extendPacket126 0x2080⟩,
      ⟨0, 5, extendPacket126 0x2333⟩,
      ⟨1, 2, extendPacket126 0x60b⟩,
      ⟨1, 3, extendPacket126 0x6fa⟩,
      ⟨1, 4, extendPacket126 0xa⟩,
      ⟨1, 5, extendPacket126 0x60b⟩,
      ⟨2, 3, extendPacket126 0x4070⟩,
      ⟨3, 5, extendPacket126 0x41b0⟩]⟩,
    ⟨8, [
      ⟨extendPacket126 0x8f, extendPacket126 0x3, extendPacket126 0x3003⟩,
      ⟨extendPacket126 0x56, extendPacket126 0x1a, extendPacket126 0x1212⟩,
      ⟨extendPacket126 0xc9, extendPacket126 0x1d, extendPacket126 0x2211⟩], [
      ⟨0, 1, extendPacket126 0x36f3⟩,
      ⟨0, 2, extendPacket126 0x22f3⟩,
      ⟨0, 3, extendPacket126 0x2071⟩,
      ⟨0, 4, extendPacket126 0x2403⟩,
      ⟨1, 3, extendPacket126 0x1072⟩,
      ⟨1, 4, extendPacket126 0x1083⟩,
      ⟨2, 3, extendPacket126 0xf1⟩]⟩,
    ⟨8, [
      ⟨extendPacket126 0x36, extendPacket126 0x2, extendPacket126 0x1e00⟩,
      ⟨extendPacket126 0x28, extendPacket126 0x8, extendPacket126 0x4b00⟩,
      ⟨extendPacket126 0x31, extendPacket126 0x21, extendPacket126 0x5500⟩], [
      ⟨0, 1, extendPacket126 0x1e00⟩,
      ⟨0, 3, extendPacket126 0x4fc2⟩,
      ⟨0, 5, extendPacket126 0x5b2⟩,
      ⟨1, 5, extendPacket126 0x1400⟩,
      ⟨3, 5, extendPacket126 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket126 0xe, extendPacket126 0xe, extendPacket126 0x6180⟩,
      ⟨extendPacket126 0x58, extendPacket126 0x14, extendPacket126 0x3480⟩,
      ⟨extendPacket126 0x21, extendPacket126 0x25, extendPacket126 0x5500⟩], [
      ⟨0, 1, extendPacket126 0x3540⟩,
      ⟨0, 3, extendPacket126 0x6542⟩,
      ⟨0, 4, extendPacket126 0x2080⟩,
      ⟨0, 5, extendPacket126 0x5b2⟩,
      ⟨1, 3, extendPacket126 0x4081⟩,
      ⟨1, 4, extendPacket126 0x1400⟩,
      ⟨1, 5, extendPacket126 0x1400⟩,
      ⟨3, 5, extendPacket126 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket126 0x7e, extendPacket126 0x12, extendPacket126 0x410a⟩,
      ⟨extendPacket126 0x46, extendPacket126 0x1e, extendPacket126 0xa0a⟩,
      ⟨extendPacket126 0x17, extendPacket126 0x27, extendPacket126 0x4b00⟩], [
      ⟨0, 2, extendPacket126 0x1c0⟩,
      ⟨0, 3, extendPacket126 0x4e02⟩,
      ⟨0, 4, extendPacket126 0xbc0⟩,
      ⟨0, 5, extendPacket126 0xfb2⟩,
      ⟨1, 2, extendPacket126 0xa⟩,
      ⟨1, 3, extendPacket126 0xa⟩,
      ⟨2, 3, extendPacket126 0x4081⟩,
      ⟨3, 4, extendPacket126 0x4081⟩,
      ⟨3, 5, extendPacket126 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket126 0x19, extendPacket126 0x29, extendPacket126 0x891⟩,
      ⟨extendPacket126 0x86, extendPacket126 0x2e, extendPacket126 0xc12⟩,
      ⟨extendPacket126 0x4f, extendPacket126 0x33, extendPacket126 0x483⟩], [
      ⟨0, 1, extendPacket126 0x873⟩,
      ⟨0, 2, extendPacket126 0x882⟩,
      ⟨0, 3, extendPacket126 0xf1⟩,
      ⟨0, 4, extendPacket126 0x483⟩,
      ⟨1, 2, extendPacket126 0x472⟩,
      ⟨1, 3, extendPacket126 0x472⟩,
      ⟨1, 4, extendPacket126 0x483⟩,
      ⟨2, 3, extendPacket126 0xf1⟩]⟩,
    ⟨8, [
      ⟨extendPacket126 0x9, extendPacket126 0x2d, extendPacket126 0x20c1⟩,
      ⟨extendPacket126 0x5f, extendPacket126 0x37, extendPacket126 0x3480⟩,
      ⟨extendPacket126 0x51, extendPacket126 0x39, extendPacket126 0x1441⟩], [
      ⟨0, 1, extendPacket126 0x2080⟩,
      ⟨0, 2, extendPacket126 0xf1⟩,
      ⟨0, 3, extendPacket126 0x2080⟩,
      ⟨0, 4, extendPacket126 0x2403⟩,
      ⟨0, 5, extendPacket126 0x5b2⟩,
      ⟨1, 2, extendPacket126 0x1400⟩,
      ⟨1, 3, extendPacket126 0x1400⟩,
      ⟨2, 5, extendPacket126 0xf1⟩,
      ⟨4, 5, extendPacket126 0x1c0⟩]⟩,
    ⟨4, [
      ⟨extendPacket126 0x69, extendPacket126 0x35, extendPacket126 0x2a80⟩,
      ⟨extendPacket126 0x38, extendPacket126 0xc, extendPacket126 0x7800⟩,
      ⟨extendPacket126 0xd7, extendPacket126 0x17, extendPacket126 0x4209⟩,
      ⟨extendPacket126 0xef, extendPacket126 0x1b, extendPacket126 0x3003⟩,
      ⟨extendPacket126 0xbe, extendPacket126 0x22, extendPacket126 0x208a⟩], [
      ⟨0, 1, extendPacket126 0x12fa⟩,
      ⟨0, 2, extendPacket126 0xf1⟩,
      ⟨0, 3, extendPacket126 0x4a81⟩,
      ⟨0, 4, extendPacket126 0xa00⟩,
      ⟨0, 5, extendPacket126 0xa00⟩,
      ⟨1, 2, extendPacket126 0x1078⟩,
      ⟨1, 3, extendPacket126 0x4203⟩,
      ⟨1, 4, extendPacket126 0x120b⟩,
      ⟨1, 5, extendPacket126 0xa⟩,
      ⟨3, 4, extendPacket126 0x4081⟩]⟩,
    ⟨4, [
      ⟨extendPacket126 0xce, extendPacket126 0x3e, extendPacket126 0x6018⟩,
      ⟨extendPacket126 0xb7, extendPacket126 0xf, extendPacket126 0xa0a⟩,
      ⟨extendPacket126 0xc7, extendPacket126 0x13, extendPacket126 0x4803⟩,
      ⟨extendPacket126 0xd9, extendPacket126 0x19, extendPacket126 0x2211⟩], [
      ⟨0, 1, extendPacket126 0x22f9⟩,
      ⟨0, 2, extendPacket126 0x2802⟩,
      ⟨0, 3, extendPacket126 0x4ef3⟩,
      ⟨0, 4, extendPacket126 0xa00⟩,
      ⟨0, 5, extendPacket126 0x27b0⟩,
      ⟨1, 2, extendPacket126 0x273⟩,
      ⟨1, 3, extendPacket126 0x273⟩,
      ⟨1, 4, extendPacket126 0xa⟩,
      ⟨1, 5, extendPacket126 0x288⟩,
      ⟨2, 3, extendPacket126 0x4070⟩,
      ⟨3, 5, extendPacket126 0x41b0⟩]⟩,
    ⟨4, [
      ⟨extendPacket126 0x79, extendPacket126 0x31, extendPacket126 0x20c1⟩,
      ⟨extendPacket126 0x41, extendPacket126 0x3d, extendPacket126 0x1441⟩,
      ⟨extendPacket126 0x9f, extendPacket126 0x7, extendPacket126 0x3480⟩], [
      ⟨0, 1, extendPacket126 0x2080⟩,
      ⟨0, 2, extendPacket126 0x2071⟩,
      ⟨0, 3, extendPacket126 0x483⟩,
      ⟨0, 4, extendPacket126 0x2080⟩,
      ⟨0, 5, extendPacket126 0x2532⟩,
      ⟨1, 3, extendPacket126 0x1400⟩,
      ⟨1, 4, extendPacket126 0x1400⟩,
      ⟨1, 5, extendPacket126 0x1400⟩,
      ⟨2, 5, extendPacket126 0xf1⟩,
      ⟨3, 5, extendPacket126 0x1c0⟩]⟩]⟩

theorem packet126_ok : packet126.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet126 = true)

def block126 : Section.Block 4 1 := ⟨ledger1, packet126, ⟨packet126_ok⟩⟩

def extendPacket127 := widen 8 0 0

def packet127 : Section.Packet :=
  ⟨0, masks 8 0 [0x6, 0xc8], 6, ![
    ⟨extendPacket127 0xb9, extendPacket127 0x2b81⟩,
    ⟨extendPacket127 0x36, extendPacket127 0x1e0a⟩,
    ⟨extendPacket127 0x10, extendPacket127 0x4⟩,
    ⟨extendPacket127 0x20, extendPacket127 0x10⟩,
    ⟨extendPacket127 0x48, extendPacket127 0x7fa0⟩,
    ⟨extendPacket127 0x88, extendPacket127 0x7ec0⟩], [
    ⟨8, [
      ⟨extendPacket127 0x36, extendPacket127 0x2, extendPacket127 0x1e00⟩,
      ⟨extendPacket127 0x16, extendPacket127 0xa, extendPacket127 0x1212⟩,
      ⟨extendPacket127 0x89, extendPacket127 0xd, extendPacket127 0x891⟩,
      ⟨extendPacket127 0x5e, extendPacket127 0x1a, extendPacket127 0x4092⟩,
      ⟨extendPacket127 0xc1, extendPacket127 0x1d, extendPacket127 0x4411⟩], [
      ⟨0, 1, extendPacket127 0xce0⟩,
      ⟨0, 2, extendPacket127 0xa00⟩,
      ⟨0, 3, extendPacket127 0xa00⟩,
      ⟨0, 4, extendPacket127 0x4081⟩,
      ⟨1, 2, extendPacket127 0x601⟩,
      ⟨1, 3, extendPacket127 0x1400⟩,
      ⟨1, 4, extendPacket127 0x4402⟩,
      ⟨2, 4, extendPacket127 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket127 0x8f, extendPacket127 0x3, extendPacket127 0x3480⟩,
      ⟨extendPacket127 0x48, extendPacket127 0x10, extendPacket127 0x6180⟩,
      ⟨extendPacket127 0x31, extendPacket127 0x21, extendPacket127 0x5500⟩], [
      ⟨0, 1, extendPacket127 0x2080⟩,
      ⟨0, 4, extendPacket127 0x6542⟩,
      ⟨0, 5, extendPacket127 0x5a2⟩,
      ⟨1, 5, extendPacket127 0x1400⟩,
      ⟨4, 5, extendPacket127 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket127 0x26, extendPacket127 0x6, extendPacket127 0xa0a⟩,
      ⟨extendPacket127 0x7e, extendPacket127 0x12, extendPacket127 0x410a⟩,
      ⟨extendPacket127 0x7, extendPacket127 0x23, extendPacket127 0x4b00⟩], [
      ⟨0, 2, extendPacket127 0xa00⟩,
      ⟨0, 4, extendPacket127 0x45c2⟩,
      ⟨0, 5, extendPacket127 0xfa2⟩,
      ⟨1, 2, extendPacket127 0xa⟩,
      ⟨1, 4, extendPacket127 0xa⟩,
      ⟨4, 5, extendPacket127 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket127 0x6, extendPacket127 0xe, extendPacket127 0x1e00⟩,
      ⟨extendPacket127 0x58, extendPacket127 0x14, extendPacket127 0x4b00⟩,
      ⟨extendPacket127 0x21, extendPacket127 0x25, extendPacket127 0x5500⟩], [
      ⟨0, 1, extendPacket127 0x1e00⟩,
      ⟨0, 3, extendPacket127 0xa00⟩,
      ⟨0, 4, extendPacket127 0x4fc2⟩,
      ⟨0, 5, extendPacket127 0x5a2⟩,
      ⟨1, 3, extendPacket127 0x1400⟩,
      ⟨1, 5, extendPacket127 0x1400⟩,
      ⟨4, 5, extendPacket127 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket127 0x6e, extendPacket127 0x16, extendPacket127 0x6180⟩,
      ⟨extendPacket127 0x88, extendPacket127 0x20, extendPacket127 0x2a80⟩,
      ⟨extendPacket127 0x17, extendPacket127 0x27, extendPacket127 0x4b00⟩], [
      ⟨0, 1, extendPacket127 0x2a80⟩,
      ⟨0, 2, extendPacket127 0x2a80⟩,
      ⟨0, 4, extendPacket127 0x6542⟩,
      ⟨0, 5, extendPacket127 0x2522⟩,
      ⟨4, 5, extendPacket127 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket127 0x4e, extendPacket127 0x1e, extendPacket127 0x410a⟩,
      ⟨extendPacket127 0x11, extendPacket127 0x29, extendPacket127 0x4141⟩,
      ⟨extendPacket127 0x27, extendPacket127 0x2b, extendPacket127 0x4b⟩], [
      ⟨0, 1, extendPacket127 0x12b⟩,
      ⟨0, 2, extendPacket127 0x1c0⟩,
      ⟨0, 4, extendPacket127 0x45c2⟩,
      ⟨0, 5, extendPacket127 0x5a2⟩,
      ⟨1, 2, extendPacket127 0xa⟩,
      ⟨1, 4, extendPacket127 0x408b⟩,
      ⟨1, 5, extendPacket127 0xeb⟩,
      ⟨2, 4, extendPacket127 0x4081⟩,
      ⟨4, 5, extendPacket127 0x4081⟩]⟩,
    ⟨8, [
      ⟨extendPacket127 0x1, extendPacket127 0x2d, extendPacket127 0x1441⟩,
      ⟨extendPacket127 0x79, extendPacket127 0x31, extendPacket127 0x20c1⟩,
      ⟨extendPacket127 0x4f, extendPacket127 0x33, extendPacket127 0x3480⟩], [
      ⟨0, 1, extendPacket127 0x2080⟩,
      ⟨0, 2, extendPacket127 0xe1⟩,
      ⟨0, 3, extendPacket127 0xe1⟩,
      ⟨0, 4, extendPacket127 0x483⟩,
      ⟨0, 5, extendPacket127 0x5a2⟩,
      ⟨1, 2, extendPacket127 0x1400⟩,
      ⟨1, 3, extendPacket127 0x1400⟩,
      ⟨1, 4, extendPacket127 0x1400⟩,
      ⟨2, 5, extendPacket127 0xe1⟩,
      ⟨3, 5, extendPacket127 0xe1⟩,
      ⟨4, 5, extendPacket127 0x1c0⟩]⟩,
    ⟨4, [
      ⟨extendPacket127 0x69, extendPacket127 0x35, extendPacket127 0x2a80⟩,
      ⟨extendPacket127 0x5f, extendPacket127 0x37, extendPacket127 0x483⟩,
      ⟨extendPacket127 0xc7, extendPacket127 0x13, extendPacket127 0x4803⟩,
      ⟨extendPacket127 0x68, extendPacket127 0x18, extendPacket127 0x6600⟩], [
      ⟨0, 1, extendPacket127 0xce0⟩,
      ⟨0, 2, extendPacket127 0x2a61⟩,
      ⟨0, 3, extendPacket127 0x2080⟩,
      ⟨0, 4, extendPacket127 0x4402⟩,
      ⟨0, 5, extendPacket127 0x2e03⟩,
      ⟨1, 2, extendPacket127 0x462⟩,
      ⟨1, 3, extendPacket127 0x601⟩,
      ⟨1, 4, extendPacket127 0x4081⟩,
      ⟨1, 5, extendPacket127 0x483⟩,
      ⟨3, 4, extendPacket127 0x4081⟩]⟩,
    ⟨4, [
      ⟨extendPacket127 0x99, extendPacket127 0x9, extendPacket127 0x2211⟩,
      ⟨extendPacket127 0x8e, extendPacket127 0x2e, extendPacket127 0x6018⟩,
      ⟨extendPacket127 0xc6, extendPacket127 0x3e, extendPacket127 0x618⟩,
      ⟨extendPacket127 0xd1, extendPacket127 0x19, extendPacket127 0x4411⟩], [
      ⟨0, 1, extendPacket127 0x2660⟩,
      ⟨0, 2, extendPacket127 0x2080⟩,
      ⟨0, 4, extendPacket127 0x4081⟩,
      ⟨0, 5, extendPacket127 0x2080⟩,
      ⟨1, 2, extendPacket127 0x601⟩,
      ⟨1, 4, extendPacket127 0x4209⟩,
      ⟨1, 5, extendPacket127 0x601⟩,
      ⟨2, 4, extendPacket127 0x4081⟩,
      ⟨4, 5, extendPacket127 0x4081⟩]⟩,
    ⟨4, [
      ⟨extendPacket127 0x9f, extendPacket127 0x7, extendPacket127 0x2409⟩,
      ⟨extendPacket127 0xd7, extendPacket127 0x17, extendPacket127 0x4209⟩,
      ⟨extendPacket127 0x78, extendPacket127 0x1c, extendPacket127 0x6600⟩], [
      ⟨0, 1, extendPacket127 0x2660⟩,
      ⟨0, 3, extendPacket127 0x2080⟩,
      ⟨0, 4, extendPacket127 0x6001⟩,
      ⟨1, 3, extendPacket127 0x601⟩,
      ⟨1, 4, extendPacket127 0x4408⟩,
      ⟨3, 4, extendPacket127 0x4081⟩]⟩,
    ⟨4, [
      ⟨extendPacket127 0x59, extendPacket127 0x39, extendPacket127 0x20c1⟩,
      ⟨extendPacket127 0xbf, extendPacket127 0xf, extendPacket127 0x208a⟩,
      ⟨extendPacket127 0x37, extendPacket127 0x2f, extendPacket127 0x4b⟩], [
      ⟨0, 1, extendPacket127 0x2061⟩,
      ⟨0, 2, extendPacket127 0x2061⟩,
      ⟨0, 4, extendPacket127 0x2403⟩,
      ⟨0, 5, extendPacket127 0x2522⟩,
      ⟨1, 5, extendPacket127 0xeb⟩,
      ⟨2, 5, extendPacket127 0xe1⟩,
      ⟨4, 5, extendPacket127 0x1c0⟩]⟩]⟩

theorem packet127_ok : packet127.valid 4 1 ledger1.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger1.rates packet127 = true)

def block127 : Section.Block 4 1 := ⟨ledger1, packet127, ⟨packet127_ok⟩⟩

def extendPacket128 := widen 8 2 0

def packet128 : Section.Packet :=
  ⟨2, masks 8 2 [0x5000500050005, 0xcb00cb005b005a], 6, ![
    ⟨extendPacket128 0x550055005d0055, extendPacket128 0x2d092d0952892d09⟩,
    ⟨extendPacket128 0xda00da00da00da, extendPacket128 0x1882188218821882⟩,
    ⟨extendPacket128 0x10001000180018, extendPacket128 0x400047f847f84⟩,
    ⟨extendPacket128 0x20002000200020, extendPacket128 0x10001000100010⟩,
    ⟨extendPacket128 0x48004800480048, extendPacket128 0x7fa07fa07fa07fa0⟩,
    ⟨extendPacket128 0x88008800800080, extendPacket128 0x7ec07ec001400140⟩], [
    ⟨8, [
      ⟨extendPacket128 0x550055005d0055, extendPacket128 0x1000100010001, extendPacket128 0x909090942092409⟩,
      ⟨extendPacket128 0x8f008f00180018, extendPacket128 0x3000300040004, extendPacket128 0x3480348066006600⟩,
      ⟨extendPacket128 0x4500450045004d, extendPacket128 0x5000500050005, extendPacket128 0x505050505050285⟩,
      ⟨extendPacket128 0xca00ca0015001d, extendPacket128 0x6000600110011, extendPacket128 0x18061806212140a1⟩,
      ⟨extendPacket128 0x480048000d0005, extendPacket128 0x10001000150015, extendPacket128 0x66006600002d002d⟩,
      ⟨extendPacket128 0x1d001d005d0055, extendPacket128 0x11001100010001, extendPacket128 0x40a140a100000000⟩,
      ⟨extendPacket128 0xd000d005d0055, extendPacket128 0x15001500010001, extendPacket128 0x2d002d00000000⟩,
      ⟨extendPacket128 0x820082005d0055, extendPacket128 0x16001600010001, extendPacket128 0x606060600000000⟩], [
      ⟨0, 1, extendPacket128 0x3860386000000000⟩,
      ⟨0, 2, extendPacket128 0x128012867ca6e88⟩,
      ⟨0, 4, extendPacket128 0x6008600801ca0888⟩,
      ⟨1, 2, extendPacket128 0x1801180100000881⟩,
      ⟨1, 4, extendPacket128 0x282028200000881⟩,
      ⟨2, 4, extendPacket128 0x260026021e74024⟩]⟩,
    ⟨8, [
      ⟨extendPacket128 0x580058005a008f, extendPacket128 0x14001400220003, extendPacket128 0x780078009420483⟩,
      ⟨extendPacket128 0x7000700070048, extendPacket128 0x23002300230010, extendPacket128 0x30303034b4b1980⟩,
      ⟨extendPacket128 0x4f004f0042008a, extendPacket128 0x33003300260016, extendPacket128 0x483048360061806⟩,
      ⟨extendPacket128 0x58005800120025, extendPacket128 0x1400140032001d, extendPacket128 0x22220505⟩,
      ⟨extendPacket128 0x580058008d008f, extendPacket128 0x14001400350003, extendPacket128 0x2d0000⟩], [
      ⟨0, 1, extendPacket128 0x5400540082f0d67⟩,
      ⟨0, 2, extendPacket128 0x540054041ef0d67⟩,
      ⟨0, 3, extendPacket128 0xd67⟩,
      ⟨0, 4, extendPacket128 0x341034103ef0483⟩,
      ⟨0, 5, extendPacket128 0x5a205a201640000⟩,
      ⟨1, 2, extendPacket128 0xa71026⟩,
      ⟨1, 3, extendPacket128 0x881⟩,
      ⟨1, 4, extendPacket128 0x282028200a701c3⟩,
      ⟨2, 3, extendPacket128 0xa6⟩,
      ⟨2, 4, extendPacket128 0x282028220240000⟩,
      ⟨4, 5, extendPacket128 0x282028200000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket128 0x8800880087000f, extendPacket128 0x20002000030023, extendPacket128 0x4c804c8048032409⟩,
      ⟨extendPacket128 0x17001700480042, extendPacket128 0x27002700100026, extendPacket128 0x4803480352800606⟩,
      ⟨extendPacket128 0x5f005f008a0012, extendPacket128 0x37003700160032, extendPacket128 0x483048318062222⟩,
      ⟨extendPacket128 0x880088002d0085, extendPacket128 0x200020001d0035, extendPacket128 0x285002d⟩], [
      ⟨0, 1, extendPacket128 0xce00ce052270009⟩,
      ⟨0, 2, extendPacket128 0xc020c021be70cad⟩,
      ⟨0, 3, extendPacket128 0x2250000⟩,
      ⟨0, 4, extendPacket128 0x44014401414128ad⟩,
      ⟨1, 2, extendPacket128 0xb670827⟩,
      ⟨1, 4, extendPacket128 0x4082408209420827⟩,
      ⟨2, 3, extendPacket128 0xa70000⟩,
      ⟨2, 4, extendPacket128 0x4082408200000224⟩]⟩,
    ⟨4, [
      ⟨extendPacket128 0x2d002d004f005a, extendPacket128 0x1d001d00330022, extendPacket128 0x2a802a8348010c2⟩,
      ⟨extendPacket128 0x520052000a000a, extendPacket128 0x22002200360036, extendPacket128 0x6600660010a40066⟩,
      ⟨extendPacket128 0x27002700c2005f, extendPacket128 0x2b002b00060037, extendPacket128 0x4803480306063480⟩,
      ⟨extendPacket128 0x850085009200c2, extendPacket128 0x35003500120006, extendPacket128 0x2828282822220606⟩,
      ⟨extendPacket128 0x9f009f004f0092, extendPacket128 0x7000700330012, extendPacket128 0x483048300002222⟩], [
      ⟨0, 1, extendPacket128 0x28e028e000001080⟩,
      ⟨0, 2, extendPacket128 0x2c632c6336022140⟩,
      ⟨0, 3, extendPacket128 0x9000900000000⟩,
      ⟨0, 4, extendPacket128 0x6a026a0202820540⟩,
      ⟨0, 5, extendPacket128 0x5ab05ab00002400⟩,
      ⟨1, 2, extendPacket128 0xe200e201c31080⟩,
      ⟨1, 3, extendPacket128 0x863086300000000⟩,
      ⟨1, 4, extendPacket128 0x1c31080⟩,
      ⟨1, 5, extendPacket128 0x282028200000000⟩,
      ⟨2, 4, extendPacket128 0x282028204240224⟩,
      ⟨2, 5, extendPacket128 0x24a70165⟩,
      ⟨3, 4, extendPacket128 0x42e242e200000000⟩,
      ⟨4, 5, extendPacket128 0x3a303a300a70165⟩]⟩,
    ⟨4, [
      ⟨extendPacket128 0x420042001f0017, extendPacket128 0x26002600270027, extendPacket128 0x2442244204c80348⟩,
      ⟨extendPacket128 0x1a001a0027002f, extendPacket128 0x320032002b002b, extendPacket128 0x1e001e0034804c8⟩,
      ⟨extendPacket128 0x92009200380038, extendPacket128 0x120012000c000c, extendPacket128 0x2222222207800780⟩,
      ⟨extendPacket128 0x680068001f0017, extendPacket128 0x18001800270027, extendPacket128 0x780078000000000⟩], [
      ⟨0, 1, extendPacket128 0xce00ce00aa40ca4⟩,
      ⟨0, 2, extendPacket128 0x240024000f4a0f4a⟩,
      ⟨0, 3, extendPacket128 0x540054000ae082e⟩,
      ⟨0, 4, extendPacket128 0x2400240000000000⟩,
      ⟨0, 5, extendPacket128 0x2da02da002820c02⟩,
      ⟨1, 2, extendPacket128 0xe200e205400bc0⟩,
      ⟨1, 3, extendPacket128 0x881⟩,
      ⟨1, 4, extendPacket128 0x1c301c300000000⟩,
      ⟨1, 5, extendPacket128 0xa030a0300000881⟩,
      ⟨2, 3, extendPacket128 0x5400282⟩,
      ⟨2, 5, extendPacket128 0xe200e205400341⟩,
      ⟨3, 4, extendPacket128 0x282028200000000⟩,
      ⟨3, 5, extendPacket128 0x1640165⟩,
      ⟨4, 5, extendPacket128 0xe200e200000000⟩]⟩]⟩

end Levine.ChartWalshPrice.SignedPivot4_1
