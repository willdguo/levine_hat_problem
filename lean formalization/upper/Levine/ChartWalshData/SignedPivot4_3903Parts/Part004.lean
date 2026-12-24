import Levine.ChartWalshData.SignedPivot4_3903Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3903 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3903 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3903 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3903 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x340035, 0x2b002a], 6, ![
    ⟨extendPacket0 0xb100d1, extendPacket0 0x4c214a41⟩,
    ⟨extendPacket0 0x8a008a, extendPacket0 0xe200e2⟩,
    ⟨extendPacket0 0x400040, extendPacket0 0x6040604⟩,
    ⟨extendPacket0 0xf800f8, extendPacket0 0x60f060f0⟩,
    ⟨extendPacket0 0x540054, extendPacket0 0x7e687e68⟩,
    ⟨extendPacket0 0xc000c0, extendPacket0 0x1f001f00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa0011, extendPacket0 0x260021, extendPacket0 0x10c24141⟩,
      ⟨extendPacket0 0x3000a, extendPacket0 0x2b0026, extendPacket0 0x30030066⟩,
      ⟨extendPacket0 0x1e001e, extendPacket0 0x320032, extendPacket0 0x208a410a⟩,
      ⟨extendPacket0 0x170005, extendPacket0 0x3f0035, extendPacket0 0x4b002d⟩], [
      ⟨0, 1, extendPacket0 0x56c4078⟩,
      ⟨0, 2, extendPacket0 0x3b030d⟩,
      ⟨0, 3, extendPacket0 0x20420000⟩,
      ⟨0, 4, extendPacket0 0x11694019⟩,
      ⟨0, 5, extendPacket0 0x356⟩,
      ⟨1, 2, extendPacket0 0x6a80356⟩,
      ⟨1, 3, extendPacket0 0x610000⟩,
      ⟨1, 4, extendPacket0 0x3c4003a⟩,
      ⟨1, 5, extendPacket0 0x36c⟩,
      ⟨2, 4, extendPacket0 0x1108030d⟩,
      ⟨3, 4, extendPacket0 0x312b0000⟩,
      ⟨4, 5, extendPacket0 0x337⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x9001b, extendPacket0 0xd0007, extendPacket0 0x20c108a2⟩,
      ⟨extendPacket0 0x14000f, extendPacket0 0x140013, extendPacket0 0x3048208a⟩,
      ⟨extendPacket0 0x1d0014, extendPacket0 0x190014, extendPacket0 0x10892828⟩], [
      ⟨0, 1, extendPacket0 0x56c4a7c⟩,
      ⟨0, 2, extendPacket0 0x3b0000⟩,
      ⟨0, 3, extendPacket0 0x20422022⟩,
      ⟨0, 4, extendPacket0 0x11690968⟩,
      ⟨1, 2, extendPacket0 0x6a80092⟩,
      ⟨1, 3, extendPacket0 0x616001⟩,
      ⟨1, 4, extendPacket0 0x3c403fe⟩,
      ⟨2, 3, extendPacket0 0x2022⟩,
      ⟨2, 4, extendPacket0 0x1108003a⟩,
      ⟨3, 4, extendPacket0 0x312b0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xf800f8, extendPacket0 0x80008, extendPacket0 0x60606060⟩,
      ⟨extendPacket0 0x4900a3, extendPacket0 0x9000b, extendPacket0 0x28500a41⟩,
      ⟨extendPacket0 0xc300b8, extendPacket0 0xb000c, extendPacket0 0xc126600⟩,
      ⟨extendPacket0 0xb80054, extendPacket0 0xc0010, extendPacket0 0x42242828⟩,
      ⟨extendPacket0 0x320085, extendPacket0 0xe0011, extendPacket0 0x6062409⟩], [
      ⟨0, 1, extendPacket0 0x494a0a65⟩,
      ⟨0, 2, extendPacket0 0x46184042⟩,
      ⟨0, 3, extendPacket0 0x20422a47⟩,
      ⟨0, 4, extendPacket0 0x3560f69⟩,
      ⟨1, 2, extendPacket0 0x3370061⟩,
      ⟨1, 3, extendPacket0 0x40190061⟩,
      ⟨1, 4, extendPacket0 0x61⟩,
      ⟨2, 3, extendPacket0 0x2623⟩,
      ⟨2, 4, extendPacket0 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x7b00d1, extendPacket0 0x70001, extendPacket0 0xa410a41⟩,
      ⟨extendPacket0 0x54005b, extendPacket0 0x100003, extendPacket0 0x30484803⟩,
      ⟨extendPacket0 0xde0091, extendPacket0 0x120005, extendPacket0 0x2a804444⟩,
      ⟨extendPacket0 0x9e00ca, extendPacket0 0x160006, extendPacket0 0x208a0606⟩,
      ⟨extendPacket0 0x2f00d1, extendPacket0 0x170001, extendPacket0 0x30030000⟩], [
      ⟨0, 1, extendPacket0 0x40224a27⟩,
      ⟨0, 2, extendPacket0 0xf084314⟩,
      ⟨0, 3, extendPacket0 0x20420000⟩,
      ⟨0, 4, extendPacket0 0x1d370536⟩,
      ⟨1, 2, extendPacket0 0xc80557⟩,
      ⟨1, 3, extendPacket0 0x60010000⟩,
      ⟨1, 4, extendPacket0 0x11690000⟩,
      ⟨2, 4, extendPacket0 0x17090000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xb10029, extendPacket0 0x10009, extendPacket0 0xc212a80⟩,
      ⟨extendPacket0 0x3b00de, extendPacket0 0x30012, extendPacket0 0x48032a80⟩,
      ⟨extendPacket0 0xf10029, extendPacket0 0x50009, extendPacket0 0x42240000⟩,
      ⟨extendPacket0 0xca0029, extendPacket0 0x60009, extendPacket0 0x6060000⟩], [
      ⟨0, 1, extendPacket0 0x4c4749b8⟩,
      ⟨0, 2, extendPacket0 0x45140000⟩,
      ⟨0, 3, extendPacket0 0x2a26⟩,
      ⟨0, 4, extendPacket0 0x3560a04⟩,
      ⟨1, 2, extendPacket0 0x3370000⟩,
      ⟨1, 3, extendPacket0 0x60a9⟩,
      ⟨1, 4, extendPacket0 0x3a5⟩,
      ⟨3, 4, extendPacket0 0x2022⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903
