import Levine.ChartWalshData.SignedPivot5_3853Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 9 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 9 1 [0x1930126], 8, ![
    ⟨extendPacket5 0x1910131, extendPacket5 0x4411c01⟩,
    ⟨extendPacket5 0x940062, extendPacket5 0x60686022⟩,
    ⟨extendPacket5 0x1c80048, extendPacket5 0x28807980⟩,
    ⟨extendPacket5 0xc20080, extendPacket5 0x78621804⟩,
    ⟨extendPacket5 0x200034, extendPacket5 0x447828⟩,
    ⟨extendPacket5 0x400040, extendPacket5 0x6000600⟩,
    ⟨extendPacket5 0x900090, extendPacket5 0x18101810⟩,
    ⟨extendPacket5 0x1800120, extendPacket5 0x51004940⟩], [
    ⟨16, [
      ⟨extendPacket5 0xf0048, extendPacket5 0xf0004, extendPacket5 0x30037800⟩,
      ⟨extendPacket5 0x1e800aa, extendPacket5 0x14000e, extendPacket5 0x8c40186⟩,
      ⟨extendPacket5 0x2f003a, extendPacket5 0x1f004e, extendPacket5 0x30030186⟩,
      ⟨extendPacket5 0x1900a4, extendPacket5 0x250050, extendPacket5 0xa416018⟩,
      ⟨extendPacket5 0x390024, extendPacket5 0x350058, extendPacket5 0x2851818⟩], [
      ⟨0, 2, extendPacket5 0x8921840⟩,
      ⟨0, 3, extendPacket5 0x1840⟩,
      ⟨0, 4, extendPacket5 0x64e1840⟩,
      ⟨0, 6, extendPacket5 0x1840⟩,
      ⟨1, 2, extendPacket5 0x6040⟩,
      ⟨1, 3, extendPacket5 0x20a0⟩,
      ⟨1, 4, extendPacket5 0x6040⟩,
      ⟨1, 6, extendPacket5 0x40ca⟩,
      ⟨2, 3, extendPacket5 0x214a⟩,
      ⟨2, 4, extendPacket5 0x28180000⟩,
      ⟨2, 5, extendPacket5 0x8920000⟩,
      ⟨2, 6, extendPacket5 0x208a⟩,
      ⟨3, 4, extendPacket5 0x1112002a⟩,
      ⟨3, 6, extendPacket5 0x8dd⟩,
      ⟨3, 7, extendPacket5 0x1980⟩,
      ⟨4, 5, extendPacket5 0x64e0000⟩,
      ⟨6, 7, extendPacket5 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3600d0, extendPacket5 0x3a0060, extendPacket5 0x120c1e00⟩,
      ⟨extendPacket5 0x240006, extendPacket5 0x52007a, extendPacket5 0x30300606⟩,
      ⟨extendPacket5 0x2b004e, extendPacket5 0x5d007e, extendPacket5 0x330186⟩,
      ⟨extendPacket5 0x1201a0, extendPacket5 0x680088, extendPacket5 0x22221144⟩,
      ⟨extendPacket5 0x3d01e8, extendPacket5 0x77008c, extendPacket5 0x2d08c4⟩], [
      ⟨0, 1, extendPacket5 0x268b0000⟩,
      ⟨0, 2, extendPacket5 0x28180000⟩,
      ⟨0, 3, extendPacket5 0x4f1840⟩,
      ⟨0, 4, extendPacket5 0x64e0000⟩,
      ⟨0, 5, extendPacket5 0x4f1840⟩,
      ⟨0, 6, extendPacket5 0xedc1840⟩,
      ⟨1, 2, extendPacket5 0x4f40ca⟩,
      ⟨1, 3, extendPacket5 0x28180000⟩,
      ⟨1, 4, extendPacket5 0x20a00000⟩,
      ⟨1, 5, extendPacket5 0x26c40601⟩,
      ⟨1, 6, extendPacket5 0x8b80000⟩,
      ⟨1, 7, extendPacket5 0x6180⟩,
      ⟨2, 3, extendPacket5 0x11120000⟩,
      ⟨2, 4, extendPacket5 0x4f01c0⟩,
      ⟨2, 5, extendPacket5 0x1c0⟩,
      ⟨2, 6, extendPacket5 0x111201c0⟩,
      ⟨2, 7, extendPacket5 0x79c0⟩,
      ⟨3, 4, extendPacket5 0x4f0000⟩,
      ⟨3, 5, extendPacket5 0x11120601⟩,
      ⟨3, 6, extendPacket5 0x11380000⟩,
      ⟨4, 5, extendPacket5 0x6010601⟩,
      ⟨4, 6, extendPacket5 0x4f0000⟩,
      ⟨5, 6, extendPacket5 0x6010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x940022, extendPacket5 0x20022, extendPacket5 0x60602222⟩,
      ⟨extendPacket5 0x1d0008, extendPacket5 0x670024, extendPacket5 0x50282a80⟩,
      ⟨extendPacket5 0x320016, extendPacket5 0x780032, extendPacket5 0x60060a0a⟩,
      ⟨extendPacket5 0x47003c, extendPacket5 0x8b0034, extendPacket5 0x4b02a8⟩,
      ⟨extendPacket5 0x310022, extendPacket5 0x910022, extendPacket5 0x50050000⟩], [
      ⟨0, 1, extendPacket5 0x650000⟩,
      ⟨0, 3, extendPacket5 0x4f0000⟩,
      ⟨0, 4, extendPacket5 0x4f0000⟩,
      ⟨1, 2, extendPacket5 0x6938287d⟩,
      ⟨1, 3, extendPacket5 0x19cf0000⟩,
      ⟨1, 4, extendPacket5 0x20a0002a⟩,
      ⟨1, 5, extendPacket5 0x20ef0000⟩,
      ⟨1, 6, extendPacket5 0x4f0000⟩,
      ⟨1, 7, extendPacket5 0x2a0000⟩,
      ⟨2, 3, extendPacket5 0x28180000⟩,
      ⟨2, 4, extendPacket5 0x8dd⟩,
      ⟨2, 6, extendPacket5 0x390a0000⟩,
      ⟨3, 4, extendPacket5 0x11770000⟩,
      ⟨3, 5, extendPacket5 0x11120000⟩,
      ⟨3, 6, extendPacket5 0x19aa0000⟩,
      ⟨3, 7, extendPacket5 0x50320000⟩,
      ⟨4, 5, extendPacket5 0x4f0000⟩,
      ⟨4, 6, extendPacket5 0x4f0000⟩,
      ⟨4, 7, extendPacket5 0x4f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd000c0, extendPacket5 0x600028, extendPacket5 0x1e001e00⟩,
      ⟨extendPacket5 0x480018, extendPacket5 0x84006c, extendPacket5 0x19800780⟩,
      ⟨extendPacket5 0x1e0011, extendPacket5 0x8e0081, extendPacket5 0x208a5500⟩,
      ⟨extendPacket5 0x7003b, extendPacket5 0xab0087, extendPacket5 0x3034c80⟩,
      ⟨extendPacket5 0x1500c0, extendPacket5 0xc30028, extendPacket5 0x24090000⟩], [
      ⟨0, 1, extendPacket5 0x208a0edc⟩,
      ⟨0, 2, extendPacket5 0xedc⟩,
      ⟨0, 3, extendPacket5 0x17131840⟩,
      ⟨0, 5, extendPacket5 0x6011840⟩,
      ⟨0, 6, extendPacket5 0x6010000⟩,
      ⟨0, 7, extendPacket5 0x11121980⟩,
      ⟨1, 2, extendPacket5 0x208a01c0⟩,
      ⟨1, 3, extendPacket5 0x31980000⟩,
      ⟨1, 5, extendPacket5 0x26a10000⟩,
      ⟨1, 6, extendPacket5 0x208a0000⟩,
      ⟨1, 7, extendPacket5 0x31b26180⟩,
      ⟨2, 3, extendPacket5 0x89201c0⟩,
      ⟨2, 5, extendPacket5 0x281807c1⟩,
      ⟨2, 6, extendPacket5 0x1c0⟩,
      ⟨2, 7, extendPacket5 0x390a6180⟩,
      ⟨3, 5, extendPacket5 0x62b0000⟩,
      ⟨3, 6, extendPacket5 0x19800000⟩,
      ⟨3, 7, extendPacket5 0x11380000⟩,
      ⟨5, 6, extendPacket5 0x6010601⟩,
      ⟨5, 7, extendPacket5 0x17130000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x44002a, extendPacket5 0x620006, extendPacket5 0x7808a2⟩,
      ⟨extendPacket5 0x4b0034, extendPacket5 0x6d0010, extendPacket5 0x332828⟩,
      ⟨extendPacket5 0x11001e, extendPacket5 0x810016, extendPacket5 0x4141208a⟩,
      ⟨extendPacket5 0x1d6002a, extendPacket5 0x8a0006, extendPacket5 0x410a0000⟩], [
      ⟨0, 1, extendPacket5 0x61800000⟩,
      ⟨0, 2, extendPacket5 0x28570000⟩,
      ⟨0, 3, extendPacket5 0x11770000⟩,
      ⟨0, 5, extendPacket5 0x4f0000⟩,
      ⟨0, 6, extendPacket5 0x8dd0000⟩,
      ⟨0, 7, extendPacket5 0x115d0000⟩,
      ⟨1, 2, extendPacket5 0x2857287d⟩,
      ⟨1, 3, extendPacket5 0x20ef0000⟩,
      ⟨1, 4, extendPacket5 0x2a⟩,
      ⟨1, 5, extendPacket5 0x2a0000⟩,
      ⟨1, 6, extendPacket5 0x28180000⟩,
      ⟨1, 7, extendPacket5 0x410a0000⟩,
      ⟨2, 3, extendPacket5 0x28320000⟩,
      ⟨2, 4, extendPacket5 0x8dd⟩,
      ⟨2, 6, extendPacket5 0x28180000⟩,
      ⟨3, 5, extendPacket5 0x2a0000⟩,
      ⟨3, 6, extendPacket5 0x8920000⟩,
      ⟨3, 7, extendPacket5 0x410a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x19e0096, extendPacket5 0xe003a, extendPacket5 0x208a0606⟩,
      ⟨extendPacket5 0x1880046, extendPacket5 0x24005a, extendPacket5 0x2a80001e⟩,
      ⟨extendPacket5 0x160086, extendPacket5 0x2a0072, extendPacket5 0xa0a0618⟩], [
      ⟨0, 1, extendPacket5 0x6640000⟩,
      ⟨0, 2, extendPacket5 0x64e0000⟩,
      ⟨0, 3, extendPacket5 0x6640000⟩,
      ⟨1, 2, extendPacket5 0x8dd0000⟩,
      ⟨1, 3, extendPacket5 0x20c520a0⟩,
      ⟨1, 5, extendPacket5 0x62b002a⟩,
      ⟨1, 6, extendPacket5 0x208a⟩,
      ⟨2, 3, extendPacket5 0x892214a⟩,
      ⟨2, 5, extendPacket5 0x268b0000⟩,
      ⟨2, 6, extendPacket5 0x214a⟩,
      ⟨3, 4, extendPacket5 0x2a⟩,
      ⟨3, 5, extendPacket5 0x62b0edc⟩,
      ⟨3, 6, extendPacket5 0x8dd⟩,
      ⟨3, 7, extendPacket5 0x1980⟩,
      ⟨4, 5, extendPacket5 0x2a⟩,
      ⟨5, 6, extendPacket5 0xedc⟩,
      ⟨6, 7, extendPacket5 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x4f000e, extendPacket5 0x2f005e, extendPacket5 0x4b208a⟩,
      ⟨extendPacket5 0x40032, extendPacket5 0x42006a, extendPacket5 0x782222⟩,
      ⟨extendPacket5 0xb002c, extendPacket5 0x4d007c, extendPacket5 0x3302a8⟩], [
      ⟨0, 1, extendPacket5 0x20ef2e7c⟩,
      ⟨0, 2, extendPacket5 0x28182e56⟩,
      ⟨0, 4, extendPacket5 0xef6⟩,
      ⟨0, 5, extendPacket5 0x4f0000⟩,
      ⟨0, 6, extendPacket5 0x8dd0000⟩,
      ⟨1, 2, extendPacket5 0x287d08f7⟩,
      ⟨1, 3, extendPacket5 0x20ef0000⟩,
      ⟨1, 4, extendPacket5 0x2a⟩,
      ⟨1, 5, extendPacket5 0x2a062b⟩,
      ⟨1, 6, extendPacket5 0x28180000⟩,
      ⟨2, 3, extendPacket5 0x28180000⟩,
      ⟨2, 4, extendPacket5 0x2857⟩,
      ⟨2, 5, extendPacket5 0x268b⟩,
      ⟨2, 6, extendPacket5 0x28180000⟩,
      ⟨3, 5, extendPacket5 0x2a0000⟩,
      ⟨3, 6, extendPacket5 0x8920000⟩,
      ⟨4, 5, extendPacket5 0x62b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 5 3853 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3853 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 5 3853 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853
