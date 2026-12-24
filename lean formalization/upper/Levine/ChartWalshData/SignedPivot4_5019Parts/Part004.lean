import Levine.ChartWalshData.SignedPivot4_5019Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 5019 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5019 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5019 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5019 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x11], 7, ![
    ⟨extendPacket0 0x42, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x84, extendPacket0 0x218⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0xf1, extendPacket0 0x2801⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x7c04⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x720⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x7d40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x4c, extendPacket0 0x16, extendPacket0 0x198⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x17, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0xe4, extendPacket0 0x22, extendPacket0 0x528⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x25, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x2a, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x39, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x48, extendPacket0 0x5500⟩], [
      ⟨0, 1, extendPacket0 0x6019⟩,
      ⟨0, 2, extendPacket0 0x5dc3⟩,
      ⟨0, 3, extendPacket0 0x20c7⟩,
      ⟨0, 4, extendPacket0 0x4422⟩,
      ⟨0, 5, extendPacket0 0x1e0⟩,
      ⟨0, 6, extendPacket0 0x6001⟩,
      ⟨1, 2, extendPacket0 0x4e4⟩,
      ⟨1, 3, extendPacket0 0xa6d⟩,
      ⟨1, 5, extendPacket0 0x1e0⟩,
      ⟨2, 3, extendPacket0 0x426e⟩,
      ⟨2, 4, extendPacket0 0x19e1⟩,
      ⟨2, 5, extendPacket0 0x34e7⟩,
      ⟨2, 6, extendPacket0 0x3507⟩,
      ⟨3, 4, extendPacket0 0xc21⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0xb3, extendPacket0 0x9, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x82, extendPacket0 0x11, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x13, extendPacket0 0xc0c⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x2e, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x2a8⟩,
      ⟨0, 2, extendPacket0 0x726d⟩,
      ⟨0, 3, extendPacket0 0x4803⟩,
      ⟨0, 4, extendPacket0 0x2423⟩,
      ⟨1, 2, extendPacket0 0x138c⟩,
      ⟨1, 3, extendPacket0 0xa6d⟩,
      ⟨1, 4, extendPacket0 0x64c⟩,
      ⟨1, 5, extendPacket0 0x348⟩,
      ⟨2, 3, extendPacket0 0x1aa9⟩,
      ⟨2, 4, extendPacket0 0x334b⟩,
      ⟨2, 5, extendPacket0 0x1688⟩,
      ⟨3, 5, extendPacket0 0x8c5⟩,
      ⟨4, 5, extendPacket0 0xdc1⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x99, extendPacket0 0x2c, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x3d, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x4c, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x5f, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x62, extendPacket0 0x1860⟩], [
      ⟨0, 1, extendPacket0 0x20c7⟩,
      ⟨0, 2, extendPacket0 0x1124⟩,
      ⟨0, 3, extendPacket0 0x68c4⟩,
      ⟨0, 4, extendPacket0 0x6001⟩,
      ⟨0, 5, extendPacket0 0x20c7⟩,
      ⟨0, 6, extendPacket0 0x2127⟩,
      ⟨1, 3, extendPacket0 0x8c5⟩,
      ⟨1, 5, extendPacket0 0x1e0⟩,
      ⟨1, 6, extendPacket0 0x1e0⟩,
      ⟨2, 3, extendPacket0 0x7800⟩,
      ⟨2, 4, extendPacket0 0x1801⟩,
      ⟨2, 5, extendPacket0 0x31e3⟩,
      ⟨2, 6, extendPacket0 0x29e2⟩,
      ⟨3, 5, extendPacket0 0x1e0⟩,
      ⟨3, 6, extendPacket0 0x1e0⟩,
      ⟨5, 6, extendPacket0 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x31, extendPacket0 0x18, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x17, extendPacket0 0x5b, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x88, extendPacket0 0x64, extendPacket0 0x1e0⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x75, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0x5, extendPacket0 0x1980⟩], [
      ⟨0, 1, extendPacket0 0x40c6⟩,
      ⟨0, 2, extendPacket0 0x3dc2⟩,
      ⟨0, 3, extendPacket0 0x4803⟩,
      ⟨0, 4, extendPacket0 0x4e4⟩,
      ⟨0, 5, extendPacket0 0x2127⟩,
      ⟨0, 6, extendPacket0 0x61e1⟩,
      ⟨1, 3, extendPacket0 0x8c5⟩,
      ⟨2, 3, extendPacket0 0x5506⟩,
      ⟨2, 4, extendPacket0 0x1d05⟩,
      ⟨2, 5, extendPacket0 0x20c7⟩,
      ⟨2, 6, extendPacket0 0x268b⟩,
      ⟨3, 4, extendPacket0 0x4e4⟩,
      ⟨3, 6, extendPacket0 0x925⟩,
      ⟨4, 5, extendPacket0 0x925⟩,
      ⟨4, 6, extendPacket0 0x4e4⟩,
      ⟨5, 6, extendPacket0 0xb8d⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xf9, extendPacket0 0xc, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x7d, extendPacket0 0xe, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x3f, extendPacket0 0xf, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0xc0, extendPacket0 0x10, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x44, extendPacket0 0x12, extendPacket0 0x1818⟩], [
      ⟨0, 1, extendPacket0 0x2a8⟩,
      ⟨0, 2, extendPacket0 0x664d⟩,
      ⟨0, 3, extendPacket0 0x6001⟩,
      ⟨0, 4, extendPacket0 0x6001⟩,
      ⟨1, 2, extendPacket0 0x2d1e⟩,
      ⟨1, 3, extendPacket0 0x18⟩,
      ⟨1, 4, extendPacket0 0x18⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x73, extendPacket0 0x19, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xff, extendPacket0 0x1f, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0xa6, extendPacket0 0x23, extendPacket0 0x2112⟩,
      ⟨extendPacket0 0xae, extendPacket0 0x27, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0xd3, extendPacket0 0x29, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x6001⟩,
      ⟨0, 2, extendPacket0 0x4803⟩,
      ⟨0, 3, extendPacket0 0x2802⟩,
      ⟨0, 4, extendPacket0 0x6001⟩,
      ⟨0, 5, extendPacket0 0x6001⟩,
      ⟨1, 2, extendPacket0 0x1b51⟩,
      ⟨1, 3, extendPacket0 0x2a8⟩,
      ⟨1, 4, extendPacket0 0x2a8⟩,
      ⟨1, 5, extendPacket0 0x348⟩,
      ⟨2, 3, extendPacket0 0x1768⟩,
      ⟨2, 4, extendPacket0 0x1b49⟩,
      ⟨2, 5, extendPacket0 0x1b49⟩,
      ⟨3, 4, extendPacket0 0xc21⟩,
      ⟨3, 5, extendPacket0 0x8c5⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x8c, extendPacket0 0x6, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xce, extendPacket0 0x7, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0x75, extendPacket0 0xa, extendPacket0 0x2211⟩,
      ⟨extendPacket0 0x37, extendPacket0 0xb, extendPacket0 0x4209⟩], [
      ⟨0, 1, extendPacket0 0x2b0⟩,
      ⟨0, 2, extendPacket0 0x7800⟩,
      ⟨0, 3, extendPacket0 0x6001⟩,
      ⟨1, 2, extendPacket0 0x18⟩,
      ⟨1, 3, extendPacket0 0x18⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xf7, extendPacket0 0x1b, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x21, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0x68, extendPacket0 0x24, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xec, extendPacket0 0x26, extendPacket0 0x2828⟩], [
      ⟨0, 1, extendPacket0 0x226f⟩,
      ⟨0, 2, extendPacket0 0x7769⟩,
      ⟨0, 3, extendPacket0 0x40c6⟩,
      ⟨0, 4, extendPacket0 0x2423⟩,
      ⟨0, 5, extendPacket0 0x2127⟩,
      ⟨1, 2, extendPacket0 0x1e4d⟩,
      ⟨1, 3, extendPacket0 0x2a8⟩,
      ⟨1, 4, extendPacket0 0x2a8⟩,
      ⟨1, 5, extendPacket0 0x2a8⟩,
      ⟨2, 3, extendPacket0 0x564e⟩,
      ⟨2, 4, extendPacket0 0x334b⟩,
      ⟨2, 5, extendPacket0 0x3a6e⟩,
      ⟨4, 5, extendPacket0 0xdc1⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xc, extendPacket0 0x66, extendPacket0 0x78⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x71, extendPacket0 0x6060⟩,
      ⟨extendPacket0 0xc6, extendPacket0 0x3, extendPacket0 0x6018⟩], [
      ⟨0, 1, extendPacket0 0x6019⟩,
      ⟨0, 4, extendPacket0 0x6001⟩,
      ⟨0, 5, extendPacket0 0x61e1⟩,
      ⟨0, 6, extendPacket0 0x61e1⟩,
      ⟨1, 2, extendPacket0 0x18⟩,
      ⟨1, 5, extendPacket0 0x1f8⟩,
      ⟨1, 6, extendPacket0 0x1f8⟩,
      ⟨2, 5, extendPacket0 0x925⟩,
      ⟨2, 6, extendPacket0 0x348⟩,
      ⟨4, 5, extendPacket0 0x1e0⟩,
      ⟨4, 6, extendPacket0 0x1e0⟩,
      ⟨5, 6, extendPacket0 0xb8d⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x8a, extendPacket0 0x15, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x39, extendPacket0 0x1c, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0x7b, extendPacket0 0x1d, extendPacket0 0x4803⟩], [
      ⟨0, 2, extendPacket0 0xc21⟩,
      ⟨0, 3, extendPacket0 0x20c7⟩,
      ⟨0, 4, extendPacket0 0x4e4⟩,
      ⟨2, 3, extendPacket0 0x4422⟩,
      ⟨3, 4, extendPacket0 0x4e4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5019
