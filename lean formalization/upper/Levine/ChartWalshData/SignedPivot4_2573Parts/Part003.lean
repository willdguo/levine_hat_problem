import Levine.ChartWalshData.SignedPivot4_2573Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2573

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2573


namespace Levine.ChartWalshPrice.SignedPivot4_2573

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2573 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2573


namespace Levine.ChartWalshPrice.SignedPivot4_2573

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2573 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x340052], 7, ![
    ⟨extendPacket0 0x710071, extendPacket0 0x50015001⟩,
    ⟨extendPacket0 0xc200d4, extendPacket0 0x70626e68⟩,
    ⟨extendPacket0 0x880088, extendPacket0 0x6c806c80⟩,
    ⟨extendPacket0 0xc000c2, extendPacket0 0x16047062⟩,
    ⟨extendPacket0 0x300020, extendPacket0 0x500044⟩,
    ⟨extendPacket0 0xd400d0, extendPacket0 0x6e681610⟩,
    ⟨extendPacket0 0x800080, extendPacket0 0x13001300⟩], [
    ⟨16, [
      ⟨extendPacket0 0x410088, extendPacket0 0x110004, extendPacket0 0x50504c80⟩,
      ⟨extendPacket0 0x83002d, extendPacket0 0x130007, extendPacket0 0x331089⟩,
      ⟨extendPacket0 0x160016, extendPacket0 0x22000a, extendPacket0 0xa0a0a0a⟩,
      ⟨extendPacket0 0x5c0051, extendPacket0 0x240011, extendPacket0 0x2a85005⟩,
      ⟨extendPacket0 0x2d0036, extendPacket0 0x25001a, extendPacket0 0x10890606⟩,
      ⟨extendPacket0 0x140088, extendPacket0 0x280004, extendPacket0 0x48480000⟩], [
      ⟨0, 1, extendPacket0 0x1177445d⟩,
      ⟨0, 2, extendPacket0 0x158b158b⟩,
      ⟨0, 3, extendPacket0 0x55000000⟩,
      ⟨0, 4, extendPacket0 0x408b115d⟩,
      ⟨0, 5, extendPacket0 0x408b0000⟩,
      ⟨1, 2, extendPacket0 0x1d294c9b⟩,
      ⟨1, 3, extendPacket0 0x35711d4d⟩,
      ⟨1, 4, extendPacket0 0x11774745⟩,
      ⟨1, 5, extendPacket0 0x127b0000⟩,
      ⟨2, 3, extendPacket0 0x3a090000⟩,
      ⟨3, 4, extendPacket0 0x4e⟩,
      ⟨3, 5, extendPacket0 0x2a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x88005c, extendPacket0 0x40006, extendPacket0 0x4c8002a8⟩,
      ⟨extendPacket0 0x3b003b, extendPacket0 0x7000d, extendPacket0 0x48308a2⟩,
      ⟨extendPacket0 0x2000d, extendPacket0 0xa0017, extendPacket0 0x60065028⟩,
      ⟨extendPacket0 0x390004, extendPacket0 0xd0022, extendPacket0 0x28057800⟩,
      ⟨extendPacket0 0x880012, extendPacket0 0x40028, extendPacket0 0x2222⟩], [
      ⟨0, 1, extendPacket0 0x408b0bba⟩,
      ⟨0, 2, extendPacket0 0x798e5198⟩,
      ⟨0, 3, extendPacket0 0x4407002a⟩,
      ⟨0, 4, extendPacket0 0x5198⟩,
      ⟨0, 5, extendPacket0 0x5280⟩,
      ⟨1, 2, extendPacket0 0x208a0b90⟩,
      ⟨1, 3, extendPacket0 0x24063e91⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨1, 5, extendPacket0 0x1a83⟩,
      ⟨2, 3, extendPacket0 0x390504b2⟩,
      ⟨3, 5, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2f007c, extendPacket0 0x2f0016, extendPacket0 0x300302a8⟩,
      ⟨extendPacket0 0x26001b, extendPacket0 0x32001d, extendPacket0 0xa0a08a2⟩,
      ⟨extendPacket0 0x1d0029, extendPacket0 0x350025, extendPacket0 0x42092a80⟩,
      ⟨extendPacket0 0x24003f, extendPacket0 0x38002f, extendPacket0 0x7800208a⟩], [
      ⟨0, 1, extendPacket0 0x31a707aa⟩,
      ⟨0, 2, extendPacket0 0x55000498⟩,
      ⟨0, 3, extendPacket0 0x470b0000⟩,
      ⟨0, 4, extendPacket0 0x11070000⟩,
      ⟨0, 5, extendPacket0 0x2a0000⟩,
      ⟨1, 2, extendPacket0 0x392f0000⟩,
      ⟨1, 3, extendPacket0 0x208a393b⟩,
      ⟨1, 4, extendPacket0 0x208a0bba⟩,
      ⟨1, 5, extendPacket0 0x30c1aa9⟩,
      ⟨2, 3, extendPacket0 0x3a090000⟩,
      ⟨2, 5, extendPacket0 0x2a0000⟩,
      ⟨3, 4, extendPacket0 0x2a⟩,
      ⟨3, 5, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb0024, extendPacket0 0x170032, extendPacket0 0x48036018⟩,
      ⟨extendPacket0 0x320009, extendPacket0 0x1a0035, extendPacket0 0x60062211⟩,
      ⟨extendPacket0 0x90032, extendPacket0 0x1d0038, extendPacket0 0x28056600⟩,
      ⟨extendPacket0 0xb0025, extendPacket0 0x170043, extendPacket0 0x2409⟩], [
      ⟨0, 1, extendPacket0 0x408b408b⟩,
      ⟨0, 2, extendPacket0 0x24064413⟩,
      ⟨0, 3, extendPacket0 0x44070000⟩,
      ⟨0, 4, extendPacket0 0x408b⟩,
      ⟨0, 5, extendPacket0 0x4393⟩,
      ⟨0, 6, extendPacket0 0x408b⟩,
      ⟨1, 2, extendPacket0 0x7d026001⟩,
      ⟨1, 3, extendPacket0 0x24066781⟩,
      ⟨1, 4, extendPacket0 0x6499⟩,
      ⟨1, 5, extendPacket0 0x6499⟩,
      ⟨1, 6, extendPacket0 0x6499⟩,
      ⟨2, 3, extendPacket0 0x39050000⟩,
      ⟨2, 5, extendPacket0 0x318⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2573


namespace Levine.ChartWalshPrice.SignedPivot4_2573

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2573 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2573 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2573
