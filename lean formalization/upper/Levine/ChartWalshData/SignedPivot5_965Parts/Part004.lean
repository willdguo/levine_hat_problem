import Levine.ChartWalshData.SignedPivot5_965Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_965

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 965 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 965 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_965


namespace Levine.ChartWalshPrice.SignedPivot5_965

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_965


namespace Levine.ChartWalshPrice.SignedPivot5_965

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 965 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_965


namespace Levine.ChartWalshPrice.SignedPivot5_965

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 965 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x1b3], 8, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x7001⟩,
    ⟨extendPacket0 0xe4, extendPacket0 0x5d28⟩,
    ⟨extendPacket0 0x188, extendPacket0 0x580⟩,
    ⟨extendPacket0 0x1d2, extendPacket0 0x1d22⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x2404⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x140⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x2410⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x7a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x15, extendPacket0 0x3, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x1c7, extendPacket0 0xb, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xab, extendPacket0 0xd, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x61, extendPacket0 0x11, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x85, extendPacket0 0x13, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x3034⟩,
      ⟨0, 2, extendPacket0 0x4209⟩,
      ⟨0, 3, extendPacket0 0x3034⟩,
      ⟨0, 4, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0xa20⟩,
      ⟨1, 3, extendPacket0 0x4803⟩,
      ⟨1, 4, extendPacket0 0x223f⟩,
      ⟨2, 3, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa4, extendPacket0 0x22, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x176, extendPacket0 0x2a, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x2c, extendPacket0 0x1122⟩], [
      ⟨0, 1, extendPacket0 0x3034⟩,
      ⟨0, 2, extendPacket0 0x301e⟩,
      ⟨0, 3, extendPacket0 0x5028⟩,
      ⟨1, 2, extendPacket0 0x554⟩,
      ⟨1, 3, extendPacket0 0x2a⟩,
      ⟨1, 4, extendPacket0 0x2741⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x2741⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4f, extendPacket0 0xf, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x3b, extendPacket0 0x1d, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x1221⟩,
      ⟨0, 2, extendPacket0 0x301e⟩,
      ⟨0, 3, extendPacket0 0x5028⟩,
      ⟨0, 4, extendPacket0 0x120b⟩,
      ⟨1, 2, extendPacket0 0x1695⟩,
      ⟨1, 3, extendPacket0 0x5002⟩,
      ⟨1, 4, extendPacket0 0x1221⟩,
      ⟨2, 4, extendPacket0 0x268b⟩,
      ⟨3, 4, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2e, extendPacket0 0x1e, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x2f, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0x57e⟩,
      ⟨0, 2, extendPacket0 0x1ca⟩,
      ⟨0, 3, extendPacket0 0x2a⟩,
      ⟨0, 4, extendPacket0 0x3480⟩,
      ⟨0, 5, extendPacket0 0x301e⟩,
      ⟨1, 4, extendPacket0 0x13eb⟩,
      ⟨1, 5, extendPacket0 0x16bf⟩,
      ⟨2, 4, extendPacket0 0x1ca⟩,
      ⟨2, 5, extendPacket0 0x49e⟩,
      ⟨3, 4, extendPacket0 0x2a⟩,
      ⟨3, 5, extendPacket0 0x2a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_965
