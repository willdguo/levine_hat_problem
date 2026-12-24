import Levine.ChartWalshData.SignedPivot5_770Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 9 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket6 0x71, extendPacket6 0x5401⟩,
    ⟨extendPacket6 0x112, extendPacket6 0x4002⟩,
    ⟨extendPacket6 0x1a4, extendPacket6 0x5408⟩,
    ⟨extendPacket6 0x88, extendPacket6 0x7580⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x4⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x10⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x140⟩,
    ⟨extendPacket6 0x80, extendPacket6 0xa00⟩,
    ⟨extendPacket6 0x1c0, extendPacket6 0x2d20⟩], [
    ⟨16, [
      ⟨extendPacket6 0x88, extendPacket6 0x8, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0x51, extendPacket6 0x21, extendPacket6 0x4411⟩,
      ⟨extendPacket6 0x10c, extendPacket6 0x2c, extendPacket6 0x198⟩,
      ⟨extendPacket6 0x86, extendPacket6 0x36, extendPacket6 0x1e⟩,
      ⟨extendPacket6 0x1db, extendPacket6 0x3b, extendPacket6 0x4092⟩,
      ⟨extendPacket6 0x31, extendPacket6 0x41, extendPacket6 0x4141⟩,
      ⟨extendPacket6 0x1da, extendPacket6 0x4a, extendPacket6 0x10c2⟩,
      ⟨extendPacket6 0x21, extendPacket6 0x51, extendPacket6 0x505⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x88, extendPacket6 0x780⟩,
      ⟨extendPacket6 0x26, extendPacket6 0x96, extendPacket6 0x606⟩,
      ⟨extendPacket6 0x81, extendPacket6 0xf1, extendPacket6 0x505⟩], [
      ⟨0, 1, extendPacket6 0x5002⟩,
      ⟨0, 3, extendPacket6 0x1e0⟩,
      ⟨0, 6, extendPacket6 0x1169⟩,
      ⟨0, 7, extendPacket6 0x408b⟩,
      ⟨0, 8, extendPacket6 0x15c0⟩,
      ⟨1, 2, extendPacket6 0x4a9⟩,
      ⟨1, 4, extendPacket6 0x408b⟩,
      ⟨1, 6, extendPacket6 0x416b⟩,
      ⟨1, 7, extendPacket6 0x4aab⟩,
      ⟨1, 8, extendPacket6 0xbc0⟩,
      ⟨2, 3, extendPacket6 0x4a9⟩,
      ⟨2, 4, extendPacket6 0x4a9⟩,
      ⟨2, 7, extendPacket6 0xa20⟩,
      ⟨2, 8, extendPacket6 0xbc0⟩,
      ⟨3, 4, extendPacket6 0x1e0⟩,
      ⟨3, 6, extendPacket6 0x1e0⟩,
      ⟨3, 7, extendPacket6 0xe89⟩,
      ⟨3, 8, extendPacket6 0x1e00⟩,
      ⟨4, 7, extendPacket6 0xa20⟩,
      ⟨4, 8, extendPacket6 0xbc0⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xa6, extendPacket6 0x16, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x2e, extendPacket6 0x2112⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x3e, extendPacket6 0x198⟩,
      ⟨extendPacket6 0xf, extendPacket6 0x4f, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x11, extendPacket6 0x61, extendPacket6 0x1111⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x71, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x1d4, extendPacket6 0x74, extendPacket6 0x1144⟩,
      ⟨extendPacket6 0x1fe, extendPacket6 0x10e, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0x1d0, extendPacket6 0x110, extendPacket6 0x924⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x115, extendPacket6 0x505⟩], [
      ⟨0, 1, extendPacket6 0x408b⟩,
      ⟨0, 2, extendPacket6 0x1420⟩,
      ⟨0, 3, extendPacket6 0x740b⟩,
      ⟨0, 4, extendPacket6 0x4422⟩,
      ⟨0, 5, extendPacket6 0x4422⟩,
      ⟨0, 6, extendPacket6 0x554b⟩,
      ⟨0, 8, extendPacket6 0x554b⟩,
      ⟨1, 3, extendPacket6 0x4422⟩,
      ⟨1, 4, extendPacket6 0x408b⟩,
      ⟨1, 5, extendPacket6 0x408b⟩,
      ⟨1, 6, extendPacket6 0x408b⟩,
      ⟨1, 8, extendPacket6 0x4aab⟩,
      ⟨2, 3, extendPacket6 0x549⟩,
      ⟨2, 5, extendPacket6 0x4a9⟩,
      ⟨2, 6, extendPacket6 0x1e0⟩,
      ⟨2, 8, extendPacket6 0xa20⟩,
      ⟨3, 4, extendPacket6 0x4a9⟩,
      ⟨3, 5, extendPacket6 0x20a0⟩,
      ⟨3, 6, extendPacket6 0x2409⟩,
      ⟨3, 8, extendPacket6 0x1aa9⟩,
      ⟨4, 8, extendPacket6 0xa20⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x96, extendPacket6 0x26, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0x1fa, extendPacket6 0x6a, extendPacket6 0x3480⟩,
      ⟨extendPacket6 0x2f, extendPacket6 0x6f, extendPacket6 0x483⟩,
      ⟨extendPacket6 0x1dd, extendPacket6 0x8d, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x1d3, extendPacket6 0xb3, extendPacket6 0x606⟩,
      ⟨extendPacket6 0x114, extendPacket6 0xb4, extendPacket6 0x120c⟩,
      ⟨extendPacket6 0x4a, extendPacket6 0x11a, extendPacket6 0x10a4⟩,
      ⟨extendPacket6 0x8d, extendPacket6 0x11d, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x83, extendPacket6 0x123, extendPacket6 0x1122⟩], [
      ⟨0, 1, extendPacket6 0x408b⟩,
      ⟨0, 2, extendPacket6 0x1420⟩,
      ⟨0, 3, extendPacket6 0x7142⟩,
      ⟨0, 4, extendPacket6 0x1089⟩,
      ⟨0, 5, extendPacket6 0x4a9⟩,
      ⟨0, 6, extendPacket6 0x54ab⟩,
      ⟨0, 7, extendPacket6 0x1e00⟩,
      ⟨0, 8, extendPacket6 0xf69⟩,
      ⟨1, 2, extendPacket6 0x4a9⟩,
      ⟨1, 3, extendPacket6 0x6482⟩,
      ⟨1, 4, extendPacket6 0x408b⟩,
      ⟨1, 6, extendPacket6 0x408b⟩,
      ⟨1, 7, extendPacket6 0x4aab⟩,
      ⟨1, 8, extendPacket6 0x4b4b⟩,
      ⟨2, 3, extendPacket6 0x2140⟩,
      ⟨2, 4, extendPacket6 0x4a9⟩,
      ⟨2, 7, extendPacket6 0xe89⟩,
      ⟨2, 8, extendPacket6 0x1e00⟩,
      ⟨3, 4, extendPacket6 0x1e0⟩,
      ⟨3, 5, extendPacket6 0x2409⟩,
      ⟨3, 6, extendPacket6 0x2409⟩,
      ⟨3, 7, extendPacket6 0x25e9⟩,
      ⟨3, 8, extendPacket6 0x1e0⟩,
      ⟨4, 8, extendPacket6 0x1e0⟩,
      ⟨5, 8, extendPacket6 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x3e, extendPacket6 0xe, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0x4f, extendPacket6 0xf, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0x13c, extendPacket6 0x1c, extendPacket6 0x210c⟩,
      ⟨extendPacket6 0x41, extendPacket6 0x31, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x36, extendPacket6 0x86, extendPacket6 0xa0a⟩,
      ⟨extendPacket6 0x47, extendPacket6 0x87, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x1f3, extendPacket6 0x93, extendPacket6 0x606⟩,
      ⟨extendPacket6 0x8e, extendPacket6 0xbe, extendPacket6 0x186⟩], [
      ⟨0, 1, extendPacket6 0x54ab⟩,
      ⟨0, 2, extendPacket6 0x1089⟩,
      ⟨0, 3, extendPacket6 0x5002⟩,
      ⟨0, 4, extendPacket6 0x54ab⟩,
      ⟨0, 5, extendPacket6 0x1089⟩,
      ⟨0, 7, extendPacket6 0x4aab⟩,
      ⟨1, 2, extendPacket6 0x408b⟩,
      ⟨1, 3, extendPacket6 0x6562⟩,
      ⟨1, 5, extendPacket6 0x408b⟩,
      ⟨2, 3, extendPacket6 0x549⟩,
      ⟨2, 4, extendPacket6 0x4a9⟩,
      ⟨2, 7, extendPacket6 0xe89⟩,
      ⟨2, 8, extendPacket6 0xbc0⟩,
      ⟨3, 4, extendPacket6 0x25e9⟩,
      ⟨3, 5, extendPacket6 0x1e0⟩,
      ⟨3, 7, extendPacket6 0x1e0⟩,
      ⟨4, 7, extendPacket6 0xa20⟩,
      ⟨4, 8, extendPacket6 0xbc0⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1f4, extendPacket6 0x54, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0xa9, extendPacket6 0x59, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0x1f, extendPacket6 0x5f, extendPacket6 0x483⟩,
      ⟨extendPacket6 0x113, extendPacket6 0x73, extendPacket6 0x1441⟩,
      ⟨extendPacket6 0x4e, extendPacket6 0x7e, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0x117, extendPacket6 0x117, extendPacket6 0x528⟩,
      ⟨extendPacket6 0x3b, extendPacket6 0x11b, extendPacket6 0x40a1⟩], [
      ⟨0, 1, extendPacket6 0x54ab⟩,
      ⟨0, 2, extendPacket6 0x54ab⟩,
      ⟨0, 3, extendPacket6 0x61cb⟩,
      ⟨0, 5, extendPacket6 0x54ab⟩,
      ⟨0, 6, extendPacket6 0x408b⟩,
      ⟨0, 8, extendPacket6 0x408b⟩,
      ⟨1, 3, extendPacket6 0x20a0⟩,
      ⟨1, 5, extendPacket6 0x408b⟩,
      ⟨1, 6, extendPacket6 0x1e0⟩,
      ⟨2, 3, extendPacket6 0x2409⟩,
      ⟨2, 5, extendPacket6 0x4a9⟩,
      ⟨2, 6, extendPacket6 0x4a9⟩,
      ⟨2, 8, extendPacket6 0x4a9⟩,
      ⟨3, 5, extendPacket6 0x25e9⟩,
      ⟨3, 6, extendPacket6 0x1e0⟩,
      ⟨3, 8, extendPacket6 0x1e0⟩,
      ⟨5, 6, extendPacket6 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1fb, extendPacket6 0x1b, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x87, extendPacket6 0x47, extendPacket6 0x4141⟩,
      ⟨extendPacket6 0xb9, extendPacket6 0x49, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0x1c0, extendPacket6 0x100, extendPacket6 0x2d00⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x105, extendPacket6 0x2121⟩,
      ⟨extendPacket6 0x139, extendPacket6 0x109, extendPacket6 0xc21⟩], [
      ⟨0, 1, extendPacket6 0x4a9⟩,
      ⟨0, 2, extendPacket6 0x4422⟩,
      ⟨0, 3, extendPacket6 0x6562⟩,
      ⟨0, 4, extendPacket6 0x4422⟩,
      ⟨0, 6, extendPacket6 0x4422⟩,
      ⟨0, 8, extendPacket6 0x1e00⟩,
      ⟨1, 3, extendPacket6 0x25e9⟩,
      ⟨1, 6, extendPacket6 0x1e0⟩,
      ⟨2, 3, extendPacket6 0x2140⟩,
      ⟨2, 6, extendPacket6 0x1e0⟩,
      ⟨2, 8, extendPacket6 0x1420⟩,
      ⟨3, 4, extendPacket6 0x25e9⟩,
      ⟨3, 6, extendPacket6 0x25e9⟩,
      ⟨3, 8, extendPacket6 0xa20⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xb6, extendPacket6 0x6, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0x2e, extendPacket6 0x1e, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0x11d, extendPacket6 0x4d, extendPacket6 0x3480⟩,
      ⟨extendPacket6 0x5a, extendPacket6 0x10a, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0x2b, extendPacket6 0x10b, extendPacket6 0x8a2⟩], [
      ⟨0, 1, extendPacket6 0x5002⟩,
      ⟨0, 3, extendPacket6 0x7142⟩,
      ⟨0, 4, extendPacket6 0x4422⟩,
      ⟨0, 6, extendPacket6 0x1420⟩,
      ⟨0, 8, extendPacket6 0x1fe0⟩,
      ⟨1, 3, extendPacket6 0x6482⟩,
      ⟨1, 4, extendPacket6 0x408b⟩,
      ⟨2, 3, extendPacket6 0x549⟩,
      ⟨2, 4, extendPacket6 0x4a9⟩,
      ⟨2, 8, extendPacket6 0x15c0⟩,
      ⟨3, 4, extendPacket6 0x20a0⟩,
      ⟨3, 6, extendPacket6 0x20a0⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x99, extendPacket6 0x69, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0x3f, extendPacket6 0x7f, extendPacket6 0x3048⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x98, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x44, extendPacket6 0x124, extendPacket6 0x5028⟩,
      ⟨extendPacket6 0x35, extendPacket6 0x125, extendPacket6 0x2121⟩], [
      ⟨0, 1, extendPacket6 0x1420⟩,
      ⟨0, 2, extendPacket6 0x408b⟩,
      ⟨0, 3, extendPacket6 0x75eb⟩,
      ⟨0, 4, extendPacket6 0x5002⟩,
      ⟨0, 5, extendPacket6 0x4422⟩,
      ⟨0, 6, extendPacket6 0x1089⟩,
      ⟨0, 7, extendPacket6 0x4422⟩,
      ⟨0, 8, extendPacket6 0x54ab⟩,
      ⟨1, 2, extendPacket6 0x4a9⟩,
      ⟨1, 3, extendPacket6 0x2140⟩,
      ⟨1, 6, extendPacket6 0x1e0⟩,
      ⟨2, 3, extendPacket6 0x549⟩,
      ⟨2, 4, extendPacket6 0x4a9⟩,
      ⟨2, 6, extendPacket6 0x549⟩,
      ⟨2, 8, extendPacket6 0x549⟩,
      ⟨3, 4, extendPacket6 0x4a9⟩,
      ⟨3, 5, extendPacket6 0x25e9⟩,
      ⟨3, 6, extendPacket6 0x4a9⟩,
      ⟨3, 7, extendPacket6 0x25e9⟩,
      ⟨3, 8, extendPacket6 0x2140⟩,
      ⟨4, 6, extendPacket6 0x1e0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_770

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 5 770 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 770 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_770

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 5 770 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_770
