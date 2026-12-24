import Levine.ChartWalshData.SignedPivot4_3250Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3250 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3250 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3250 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3250


namespace Levine.ChartWalshPrice.SignedPivot4_3250

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3250 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x11], 7, ![
    ⟨extendPacket0 0xe2, extendPacket0 0x7802⟩,
    ⟨extendPacket0 0x24, extendPacket0 0x7818⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7980⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5541⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x60⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x600⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1804⟩], [
    ⟨16, [
      ⟨extendPacket0 0x24, extendPacket0 0x2, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x62, extendPacket0 0x41, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x46, extendPacket0 0x43, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x4f, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x5d, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x7818⟩,
      ⟨0, 4, extendPacket0 0x88e⟩,
      ⟨0, 6, extendPacket0 0x7800⟩,
      ⟨1, 2, extendPacket0 0x181⟩,
      ⟨1, 3, extendPacket0 0x1f81⟩,
      ⟨1, 6, extendPacket0 0x281c⟩,
      ⟨2, 4, extendPacket0 0x88e⟩,
      ⟨2, 6, extendPacket0 0x210b⟩,
      ⟨3, 4, extendPacket0 0x601⟩,
      ⟨3, 6, extendPacket0 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6c, extendPacket0 0x6, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x45, extendPacket0 0x186⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0x57, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x17, extendPacket0 0x6b, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x79, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x1819⟩,
      ⟨0, 2, extendPacket0 0x181⟩,
      ⟨0, 6, extendPacket0 0x1801⟩,
      ⟨1, 2, extendPacket0 0x181⟩,
      ⟨1, 3, extendPacket0 0x1f81⟩,
      ⟨1, 4, extendPacket0 0x18⟩,
      ⟨1, 5, extendPacket0 0x601⟩,
      ⟨1, 6, extendPacket0 0x281c⟩,
      ⟨2, 4, extendPacket0 0x90f⟩,
      ⟨2, 6, extendPacket0 0x208a⟩,
      ⟨3, 4, extendPacket0 0x601⟩,
      ⟨3, 6, extendPacket0 0x1980⟩,
      ⟨4, 5, extendPacket0 0x601⟩,
      ⟨4, 6, extendPacket0 0x88e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x44, extendPacket0 0x32, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x28, extendPacket0 0x34, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x47, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x71, extendPacket0 0x2222⟩], [
      ⟨0, 1, extendPacket0 0x108f⟩,
      ⟨0, 2, extendPacket0 0x108f⟩,
      ⟨0, 3, extendPacket0 0x660⟩,
      ⟨0, 4, extendPacket0 0x20eb⟩,
      ⟨0, 5, extendPacket0 0x268b⟩,
      ⟨1, 2, extendPacket0 0x88e⟩,
      ⟨1, 3, extendPacket0 0x1860⟩,
      ⟨1, 4, extendPacket0 0x8ef⟩,
      ⟨1, 5, extendPacket0 0x88e⟩,
      ⟨1, 6, extendPacket0 0x208a⟩,
      ⟨2, 3, extendPacket0 0x1e00⟩,
      ⟨2, 4, extendPacket0 0x88e⟩,
      ⟨2, 5, extendPacket0 0xe8f⟩,
      ⟨2, 6, extendPacket0 0x208a⟩,
      ⟨3, 6, extendPacket0 0x660⟩,
      ⟨4, 6, extendPacket0 0x61⟩,
      ⟨5, 6, extendPacket0 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4, extendPacket0 0x12, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x24, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0xc, extendPacket0 0x36, extendPacket0 0x2a8⟩], [
      ⟨0, 1, extendPacket0 0x3005⟩,
      ⟨0, 2, extendPacket0 0x3005⟩,
      ⟨0, 4, extendPacket0 0x2804⟩,
      ⟨0, 5, extendPacket0 0x2804⟩,
      ⟨1, 2, extendPacket0 0x88e⟩,
      ⟨1, 3, extendPacket0 0x1e00⟩,
      ⟨1, 5, extendPacket0 0xe8f⟩,
      ⟨2, 3, extendPacket0 0x1860⟩,
      ⟨2, 4, extendPacket0 0x1e0⟩,
      ⟨2, 5, extendPacket0 0x90f⟩,
      ⟨3, 4, extendPacket0 0x780⟩,
      ⟨3, 5, extendPacket0 0x1e0⟩,
      ⟨4, 5, extendPacket0 0x660⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x48, extendPacket0 0x4, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x1a, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x3e, extendPacket0 0x1089⟩], [
      ⟨0, 4, extendPacket0 0x1801⟩,
      ⟨0, 5, extendPacket0 0x1801⟩,
      ⟨1, 2, extendPacket0 0x88e⟩,
      ⟨1, 3, extendPacket0 0x1980⟩,
      ⟨1, 5, extendPacket0 0x88e⟩,
      ⟨2, 3, extendPacket0 0x181⟩,
      ⟨2, 4, extendPacket0 0x181⟩,
      ⟨2, 5, extendPacket0 0x181⟩,
      ⟨3, 5, extendPacket0 0x181⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x11, extendPacket0 0x8, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0x16, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x86, extendPacket0 0x23, extendPacket0 0x618⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x2c, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x42, extendPacket0 0x51, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x63, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x35, extendPacket0 0xa, extendPacket0 0x909⟩,
      ⟨extendPacket0 0xd7, extendPacket0 0xb, extendPacket0 0x1111⟩], [
      ⟨0, 1, extendPacket0 0x1097⟩,
      ⟨0, 2, extendPacket0 0x1801⟩,
      ⟨0, 3, extendPacket0 0x181⟩,
      ⟨0, 4, extendPacket0 0x8ef⟩,
      ⟨0, 5, extendPacket0 0xe8f⟩,
      ⟨0, 6, extendPacket0 0x1801⟩,
      ⟨1, 2, extendPacket0 0x18⟩,
      ⟨1, 3, extendPacket0 0x18⟩,
      ⟨1, 4, extendPacket0 0x79⟩,
      ⟨1, 5, extendPacket0 0x601⟩,
      ⟨1, 6, extendPacket0 0x281c⟩,
      ⟨2, 3, extendPacket0 0x1e61⟩,
      ⟨2, 4, extendPacket0 0x61⟩,
      ⟨2, 5, extendPacket0 0xf0e⟩,
      ⟨2, 6, extendPacket0 0x210b⟩,
      ⟨3, 5, extendPacket0 0x7e1⟩,
      ⟨3, 6, extendPacket0 0x1980⟩,
      ⟨4, 6, extendPacket0 0x8ef⟩,
      ⟨5, 6, extendPacket0 0x88e⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x8a, extendPacket0 0x15, extendPacket0 0x1e0⟩,
      ⟨extendPacket0 0x2c, extendPacket0 0x26, extendPacket0 0x198⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x55, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x4e, extendPacket0 0x67, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0xbb, extendPacket0 0xd, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x9f, extendPacket0 0xf, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x1819⟩,
      ⟨0, 2, extendPacket0 0x181⟩,
      ⟨0, 4, extendPacket0 0x88e⟩,
      ⟨0, 5, extendPacket0 0x88e⟩,
      ⟨0, 6, extendPacket0 0x1801⟩,
      ⟨1, 3, extendPacket0 0x1f81⟩,
      ⟨1, 6, extendPacket0 0x281c⟩,
      ⟨2, 4, extendPacket0 0x181⟩,
      ⟨2, 5, extendPacket0 0x181⟩,
      ⟨2, 6, extendPacket0 0x210b⟩,
      ⟨3, 6, extendPacket0 0x1980⟩,
      ⟨4, 6, extendPacket0 0x8ef⟩,
      ⟨5, 6, extendPacket0 0x88e⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xa4, extendPacket0 0x42, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x61, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x26, extendPacket0 0x73, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0x75, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x8e, extendPacket0 0x7, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0xae, extendPacket0 0x17, extendPacket0 0x2828⟩], [
      ⟨0, 1, extendPacket0 0x6019⟩,
      ⟨0, 4, extendPacket0 0x2804⟩,
      ⟨0, 5, extendPacket0 0x688f⟩,
      ⟨0, 6, extendPacket0 0x208a⟩,
      ⟨1, 2, extendPacket0 0x181⟩,
      ⟨1, 3, extendPacket0 0x1e0⟩,
      ⟨1, 4, extendPacket0 0x8f7⟩,
      ⟨1, 5, extendPacket0 0x18⟩,
      ⟨1, 6, extendPacket0 0x2804⟩,
      ⟨2, 4, extendPacket0 0x88e⟩,
      ⟨2, 5, extendPacket0 0x181⟩,
      ⟨2, 6, extendPacket0 0x181⟩,
      ⟨3, 5, extendPacket0 0x1e0⟩,
      ⟨3, 6, extendPacket0 0x1e0⟩,
      ⟨4, 5, extendPacket0 0x61⟩,
      ⟨4, 6, extendPacket0 0x8ef⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3250
