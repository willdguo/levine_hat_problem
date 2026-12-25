import Levine.ChartWalshData.SignedPivot4_3838Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3838 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3838 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3838 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838


namespace Levine.ChartWalshPrice.SignedPivot4_3838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3838 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xb700b5, 0xba00ba], 6, ![
    ⟨extendPacket0 0x190019, extendPacket0 0x2ac12ac1⟩,
    ⟨extendPacket0 0x22004a, extendPacket0 0x66021cc2⟩,
    ⟨extendPacket0 0xe000e0, extendPacket0 0x5d445d44⟩,
    ⟨extendPacket0 0x900090, extendPacket0 0x58105810⟩,
    ⟨extendPacket0 0x5c005c, extendPacket0 0x2c802c8⟩,
    ⟨extendPacket0 0xa000a0, extendPacket0 0x58605860⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2200aa, extendPacket0 0x20006, extendPacket0 0x66000186⟩,
      ⟨extendPacket0 0x700013, extendPacket0 0xc0027, extendPacket0 0x5500303⟩,
      ⟨extendPacket0 0x12001c, extendPacket0 0x2a0034, extendPacket0 0x606002a8⟩,
      ⟨extendPacket0 0xb0005, extendPacket0 0x2b0035, extendPacket0 0x4b0002d⟩,
      ⟨extendPacket0 0x1c00aa, extendPacket0 0x340006, extendPacket0 0x7800000⟩], [
      ⟨0, 1, extendPacket0 0xe412db⟩,
      ⟨0, 2, extendPacket0 0xe380104⟩,
      ⟨0, 3, extendPacket0 0x32d80000⟩,
      ⟨0, 4, extendPacket0 0xe402ed⟩,
      ⟨0, 5, extendPacket0 0x3a641036⟩,
      ⟨1, 2, extendPacket0 0xe4⟩,
      ⟨1, 3, extendPacket0 0x423d0000⟩,
      ⟨1, 4, extendPacket0 0x6600000⟩,
      ⟨1, 5, extendPacket0 0x445d008b⟩,
      ⟨2, 3, extendPacket0 0x9310000⟩,
      ⟨2, 4, extendPacket0 0x1e000e4⟩,
      ⟨2, 5, extendPacket0 0x5020104⟩,
      ⟨3, 5, extendPacket0 0x8580000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x190019, extendPacket0 0x10001, extendPacket0 0x20c10a41⟩,
      ⟨extendPacket0 0xe0016, extendPacket0 0x1e0012, extendPacket0 0x208a0a0a⟩,
      ⟨extendPacket0 0x17000f, extendPacket0 0x1f0013, extendPacket0 0x4b004b⟩], [
      ⟨0, 1, extendPacket0 0x26870837⟩,
      ⟨0, 2, extendPacket0 0x24e10000⟩,
      ⟨0, 3, extendPacket0 0x20e70000⟩,
      ⟨0, 4, extendPacket0 0x2ef0209⟩,
      ⟨1, 4, extendPacket0 0x22650a51⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xe000ea, extendPacket0 0x40022, extendPacket0 0x55004422⟩,
      ⟨extendPacket0 0xf9000a, extendPacket0 0x50026, extendPacket0 0x61800066⟩,
      ⟨extendPacket0 0x8900e0, extendPacket0 0x90004, extendPacket0 0x20c14444⟩,
      ⟨extendPacket0 0xab00ea, extendPacket0 0xb0022, extendPacket0 0x14410000⟩], [
      ⟨0, 1, extendPacket0 0x445d1430⟩,
      ⟨0, 2, extendPacket0 0x2bb004e2⟩,
      ⟨0, 3, extendPacket0 0x3a800000⟩,
      ⟨0, 5, extendPacket0 0x10d2⟩,
      ⟨1, 2, extendPacket0 0x163944d6⟩,
      ⟨1, 3, extendPacket0 0x60d0000⟩,
      ⟨1, 5, extendPacket0 0x48d⟩,
      ⟨2, 3, extendPacket0 0x18010000⟩,
      ⟨2, 5, extendPacket0 0x4034⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x50053, extendPacket0 0x350003, extendPacket0 0x5053003⟩,
      ⟨extendPacket0 0x3b00f9, extendPacket0 0x30005, extendPacket0 0x4833300⟩,
      ⟨extendPacket0 0xdb00b3, extendPacket0 0x70007, extendPacket0 0x1860303⟩], [
      ⟨0, 1, extendPacket0 0x6d2208⟩,
      ⟨0, 2, extendPacket0 0x892001⟩,
      ⟨0, 4, extendPacket0 0x20030000⟩,
      ⟨0, 5, extendPacket0 0x20b0000⟩,
      ⟨1, 2, extendPacket0 0x56f1132⟩,
      ⟨1, 4, extendPacket0 0x24050000⟩,
      ⟨1, 5, extendPacket0 0x60d0000⟩,
      ⟨2, 4, extendPacket0 0x1040000⟩,
      ⟨2, 5, extendPacket0 0x1040000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xc200da, extendPacket0 0x6000a, extendPacket0 0x18064092⟩,
      ⟨extendPacket0 0xb200c3, extendPacket0 0xa000b, extendPacket0 0x12124803⟩,
      ⟨extendPacket0 0x690069, extendPacket0 0xd000d, extendPacket0 0xa140891⟩], [
      ⟨0, 1, extendPacket0 0x66014bb⟩,
      ⟨0, 2, extendPacket0 0x40644b9⟩,
      ⟨0, 3, extendPacket0 0xa3e1036⟩,
      ⟨1, 2, extendPacket0 0x2660000⟩,
      ⟨1, 3, extendPacket0 0xa3e0858⟩,
      ⟨2, 3, extendPacket0 0x10340858⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3838
