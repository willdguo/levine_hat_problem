import Levine.ChartWalshData.SignedPivot5_1139Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1139 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1139


namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1139 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0xf300d5], 8, ![
    ⟨extendPacket0 0x1d10172, extendPacket0 0x70114202⟩,
    ⟨extendPacket0 0x6401f1, extendPacket0 0x78187021⟩,
    ⟨extendPacket0 0x1080108, extendPacket0 0x5b805b80⟩,
    ⟨extendPacket0 0x17200b0, extendPacket0 0x42020124⟩,
    ⟨extendPacket0 0x900020, extendPacket0 0x1140030⟩,
    ⟨extendPacket0 0xa00044, extendPacket0 0x1207828⟩,
    ⟨extendPacket0 0xc000c0, extendPacket0 0x1400140⟩,
    ⟨extendPacket0 0x1000100, extendPacket0 0x24002400⟩], [
    ⟨16, [
      ⟨extendPacket0 0xda00ca, extendPacket0 0x2c000d, extendPacket0 0x8a208a2⟩,
      ⟨extendPacket0 0x4a0049, extendPacket0 0x3c000e, extendPacket0 0x9240285⟩,
      ⟨extendPacket0 0x2e00c7, extendPacket0 0x3e0023, extendPacket0 0x60060a0a⟩,
      ⟨extendPacket0 0xa40105, extendPacket0 0x42002a, extendPacket0 0x4848002d⟩,
      ⟨extendPacket0 0x17500ca, extendPacket0 0x43000d, extendPacket0 0x9090000⟩,
      ⟨extendPacket0 0x1900ca, extendPacket0 0x45000d, extendPacket0 0x20c10000⟩], [
      ⟨0, 1, extendPacket0 0x240940b6⟩,
      ⟨0, 2, extendPacket0 0x4a810282⟩,
      ⟨0, 3, extendPacket0 0x6600408b⟩,
      ⟨0, 4, extendPacket0 0x64820000⟩,
      ⟨0, 5, extendPacket0 0x6482408b⟩,
      ⟨0, 6, extendPacket0 0x65660000⟩,
      ⟨1, 2, extendPacket0 0x36601f9⟩,
      ⟨1, 3, extendPacket0 0x2824172⟩,
      ⟨1, 4, extendPacket0 0x1e40000⟩,
      ⟨1, 5, extendPacket0 0x8954803⟩,
      ⟨1, 6, extendPacket0 0x1e40000⟩,
      ⟨2, 3, extendPacket0 0x1e40a37⟩,
      ⟨2, 4, extendPacket0 0xa0a0000⟩,
      ⟨2, 5, extendPacket0 0x8880a37⟩,
      ⟨2, 6, extendPacket0 0x1e40000⟩,
      ⟨3, 4, extendPacket0 0x2820000⟩,
      ⟨3, 5, extendPacket0 0x3d⟩,
      ⟨4, 5, extendPacket0 0x1f90000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x640064, extendPacket0 0x20030, extendPacket0 0x60187800⟩,
      ⟨extendPacket0 0x1080043, extendPacket0 0x40043, extendPacket0 0x52803003⟩,
      ⟨extendPacket0 0xa30039, extendPacket0 0x90046, extendPacket0 0x12120a41⟩,
      ⟨extendPacket0 0x1e0102, extendPacket0 0xe0049, extendPacket0 0x208a4242⟩], [
      ⟨0, 1, extendPacket0 0x409664bf⟩,
      ⟨0, 2, extendPacket0 0x74165344⟩,
      ⟨0, 3, extendPacket0 0x3602408b⟩,
      ⟨0, 4, extendPacket0 0x4209⟩,
      ⟨0, 5, extendPacket0 0x4234⟩,
      ⟨0, 6, extendPacket0 0x1c4⟩,
      ⟨1, 2, extendPacket0 0x29f4b45⟩,
      ⟨1, 3, extendPacket0 0x29f0000⟩,
      ⟨1, 4, extendPacket0 0x3480⟩,
      ⟨1, 5, extendPacket0 0x3480⟩,
      ⟨1, 6, extendPacket0 0x75f2⟩,
      ⟨2, 3, extendPacket0 0x282037b⟩,
      ⟨2, 4, extendPacket0 0xa0a⟩,
      ⟨2, 5, extendPacket0 0xa37⟩,
      ⟨2, 6, extendPacket0 0x94c⟩,
      ⟨3, 6, extendPacket0 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc70083, extendPacket0 0xb0003, extendPacket0 0xa0a2222⟩,
      ⟨extendPacket0 0x7a00a3, extendPacket0 0xc0013, extendPacket0 0x19802211⟩,
      ⟨extendPacket0 0x330013, extendPacket0 0x19001b, extendPacket0 0x3030033⟩,
      ⟨extendPacket0 0x1d0083, extendPacket0 0x270003, extendPacket0 0x10890000⟩], [
      ⟨0, 1, extendPacket0 0x8950000⟩,
      ⟨0, 2, extendPacket0 0x10890000⟩,
      ⟨0, 3, extendPacket0 0x1089408b⟩,
      ⟨0, 4, extendPacket0 0x1f9408b⟩,
      ⟨0, 5, extendPacket0 0x10890000⟩,
      ⟨1, 2, extendPacket0 0x19f80000⟩,
      ⟨1, 3, extendPacket0 0xa0a408b⟩,
      ⟨1, 4, extendPacket0 0x9716482⟩,
      ⟨1, 5, extendPacket0 0x8880000⟩,
      ⟨2, 3, extendPacket0 0x8880000⟩,
      ⟨2, 4, extendPacket0 0x9710346⟩,
      ⟨2, 5, extendPacket0 0x8880000⟩,
      ⟨3, 4, extendPacket0 0x28201f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc40108, extendPacket0 0x220004, extendPacket0 0x18184b00⟩,
      ⟨extendPacket0 0x1150033, extendPacket0 0x23000b, extendPacket0 0x9093300⟩,
      ⟨extendPacket0 0x30044, extendPacket0 0x290020, extendPacket0 0x11117800⟩], [
      ⟨0, 1, extendPacket0 0x1d2434⟩,
      ⟨0, 2, extendPacket0 0x181c5344⟩,
      ⟨0, 3, extendPacket0 0x10890000⟩,
      ⟨0, 5, extendPacket0 0x4234⟩,
      ⟨1, 2, extendPacket0 0x11700346⟩,
      ⟨1, 3, extendPacket0 0x8953480⟩,
      ⟨1, 5, extendPacket0 0x3480⟩,
      ⟨2, 3, extendPacket0 0x96c037b⟩,
      ⟨2, 5, extendPacket0 0xa37⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8e003e, extendPacket0 0x1e0025, extendPacket0 0x408c208a⟩,
      ⟨extendPacket0 0x67008e, extendPacket0 0x2b002d, extendPacket0 0x42096006⟩,
      ⟨extendPacket0 0x8d002d, extendPacket0 0x37003e, extendPacket0 0x285408c⟩], [
      ⟨0, 1, extendPacket0 0x88810b4⟩,
      ⟨0, 2, extendPacket0 0xbf31089⟩,
      ⟨0, 3, extendPacket0 0x420902bf⟩,
      ⟨0, 4, extendPacket0 0x416f4209⟩,
      ⟨0, 5, extendPacket0 0x40964209⟩,
      ⟨1, 2, extendPacket0 0x1d0888⟩,
      ⟨1, 3, extendPacket0 0x8952434⟩,
      ⟨1, 4, extendPacket0 0x8880000⟩,
      ⟨1, 5, extendPacket0 0x888483e⟩,
      ⟨2, 3, extendPacket0 0x4a810282⟩,
      ⟨2, 4, extendPacket0 0xa0a0bce⟩,
      ⟨2, 5, extendPacket0 0x8880346⟩,
      ⟨3, 4, extendPacket0 0x1d01c4⟩,
      ⟨3, 5, extendPacket0 0x1f9⟩,
      ⟨4, 5, extendPacket0 0x1d0888⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x49007a, extendPacket0 0x150005, extendPacket0 0x2851980⟩,
      ⟨extendPacket0 0x2d00ba, extendPacket0 0x170045, extendPacket0 0x28510c2⟩,
      ⟨extendPacket0 0x49000a, extendPacket0 0x15004d, extendPacket0 0x942⟩], [
      ⟨0, 1, extendPacket0 0x18010000⟩,
      ⟨0, 2, extendPacket0 0x181c0000⟩,
      ⟨0, 3, extendPacket0 0x282⟩,
      ⟨1, 2, extendPacket0 0x13f20000⟩,
      ⟨1, 4, extendPacket0 0x1e40000⟩,
      ⟨1, 6, extendPacket0 0x10b4⟩,
      ⟨2, 3, extendPacket0 0xa0a⟩,
      ⟨2, 6, extendPacket0 0x888⟩,
      ⟨3, 6, extendPacket0 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x630069, extendPacket0 0x49001e, extendPacket0 0x3030285⟩,
      ⟨extendPacket0 0x7000d, extendPacket0 0x4b002e, extendPacket0 0x3030285⟩], [
      ⟨0, 1, extendPacket0 0x18014234⟩,
      ⟨0, 2, extendPacket0 0x181c0000⟩,
      ⟨0, 4, extendPacket0 0x4209⟩,
      ⟨0, 5, extendPacket0 0x4234⟩,
      ⟨1, 2, extendPacket0 0x11700a0a⟩,
      ⟨1, 3, extendPacket0 0x2820000⟩,
      ⟨1, 4, extendPacket0 0x408b⟩,
      ⟨1, 5, extendPacket0 0x4803⟩,
      ⟨2, 4, extendPacket0 0x1c4⟩,
      ⟨2, 5, extendPacket0 0x1c4⟩,
      ⟨3, 4, extendPacket0 0x1c4⟩,
      ⟨3, 5, extendPacket0 0x1c4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1139


namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1139 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1139 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1139


namespace Levine.ChartWalshPrice.SignedPivot5_1139

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1139 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1139
