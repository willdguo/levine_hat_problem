import Levine.ChartWalshData.SignedPivot5_351Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 351 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 351 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_351


namespace Levine.ChartWalshPrice.SignedPivot5_351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_351


namespace Levine.ChartWalshPrice.SignedPivot5_351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 351 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_351


namespace Levine.ChartWalshPrice.SignedPivot5_351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 351 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x73], 8, ![
    ⟨extendPacket0 0x171, extendPacket0 0x3001⟩,
    ⟨extendPacket0 0x64, extendPacket0 0x7808⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x7c80⟩,
    ⟨extendPacket0 0x192, extendPacket0 0x42⟩,
    ⟨extendPacket0 0x1d0, extendPacket0 0x6644⟩,
    ⟨extendPacket0 0x1e0, extendPacket0 0x6650⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x300⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x6620⟩], [
    ⟨16, [
      ⟨extendPacket0 0x88, extendPacket0 0x4, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0xf, extendPacket0 0xf, extendPacket0 0x10c2⟩,
      ⟨extendPacket0 0x1d0, extendPacket0 0x10, extendPacket0 0x2244⟩,
      ⟨extendPacket0 0x42, extendPacket0 0x18, extendPacket0 0x606⟩], [
      ⟨0, 1, extendPacket0 0x3034⟩,
      ⟨0, 2, extendPacket0 0x4b4⟩,
      ⟨0, 3, extendPacket0 0x56⟩,
      ⟨0, 4, extendPacket0 0x3480⟩,
      ⟨1, 2, extendPacket0 0x4b4⟩,
      ⟨1, 3, extendPacket0 0x1857⟩,
      ⟨1, 4, extendPacket0 0x3480⟩,
      ⟨2, 3, extendPacket0 0x8de⟩,
      ⟨2, 4, extendPacket0 0x2409⟩,
      ⟨3, 4, extendPacket0 0x7d6⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x64, extendPacket0 0x2, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xe3, extendPacket0 0x9, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x87, extendPacket0 0xb, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x5035⟩,
      ⟨0, 2, extendPacket0 0xc3c⟩,
      ⟨0, 3, extendPacket0 0x3034⟩,
      ⟨0, 4, extendPacket0 0x3480⟩,
      ⟨1, 3, extendPacket0 0x4862⟩,
      ⟨1, 4, extendPacket0 0x3062⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19d, extendPacket0 0x7, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x1b4, extendPacket0 0x12, extendPacket0 0x120c⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0x17, extendPacket0 0x285⟩], [
      ⟨0, 1, extendPacket0 0x38bc⟩,
      ⟨0, 2, extendPacket0 0xc3c⟩,
      ⟨0, 4, extendPacket0 0x273d⟩,
      ⟨1, 2, extendPacket0 0x143d⟩,
      ⟨1, 4, extendPacket0 0x3c08⟩,
      ⟨2, 4, extendPacket0 0xbbc⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1f9, extendPacket0 0x5, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x91, extendPacket0 0x21, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x25, extendPacket0 0x891⟩], [
      ⟨0, 1, extendPacket0 0x3034⟩,
      ⟨0, 2, extendPacket0 0x143d⟩,
      ⟨0, 4, extendPacket0 0x3480⟩,
      ⟨1, 2, extendPacket0 0x5035⟩,
      ⟨1, 4, extendPacket0 0x3062⟩,
      ⟨1, 5, extendPacket0 0x4862⟩,
      ⟨2, 5, extendPacket0 0x4b4⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x26, extendPacket0 0x1a, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x1bb, extendPacket0 0x1d, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x9e, extendPacket0 0x2e, extendPacket0 0x208a⟩], [
      ⟨0, 2, extendPacket0 0x888⟩,
      ⟨0, 4, extendPacket0 0x362⟩,
      ⟨0, 5, extendPacket0 0x3062⟩,
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 4, extendPacket0 0x2389⟩,
      ⟨1, 5, extendPacket0 0x1089⟩,
      ⟨2, 3, extendPacket0 0x56⟩,
      ⟨2, 4, extendPacket0 0x780⟩,
      ⟨2, 5, extendPacket0 0x4e2⟩,
      ⟨3, 4, extendPacket0 0x362⟩,
      ⟨3, 5, extendPacket0 0x362⟩,
      ⟨4, 5, extendPacket0 0x4e2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3f, extendPacket0 0x3f, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x1f1, extendPacket0 0x41, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x4b, extendPacket0 0x303⟩], [
      ⟨0, 1, extendPacket0 0x3034⟩,
      ⟨0, 2, extendPacket0 0x143d⟩,
      ⟨0, 3, extendPacket0 0x3034⟩,
      ⟨0, 4, extendPacket0 0x146b⟩,
      ⟨0, 5, extendPacket0 0x20eb⟩,
      ⟨0, 6, extendPacket0 0x20bd⟩,
      ⟨1, 5, extendPacket0 0x1801⟩,
      ⟨1, 6, extendPacket0 0x1b35⟩,
      ⟨2, 3, extendPacket0 0x56⟩,
      ⟨2, 4, extendPacket0 0x2409⟩,
      ⟨2, 5, extendPacket0 0xc6a⟩,
      ⟨2, 6, extendPacket0 0xc3c⟩,
      ⟨3, 4, extendPacket0 0x362⟩,
      ⟨3, 5, extendPacket0 0x362⟩,
      ⟨3, 6, extendPacket0 0x362⟩,
      ⟨4, 5, extendPacket0 0x4e2⟩,
      ⟨4, 6, extendPacket0 0x4e2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x29, extendPacket0 0x15, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x1df, extendPacket0 0x1f, extendPacket0 0x285⟩], [
      ⟨0, 1, extendPacket0 0x2835⟩,
      ⟨0, 2, extendPacket0 0xc3c⟩,
      ⟨0, 3, extendPacket0 0x1089⟩,
      ⟨0, 4, extendPacket0 0x3480⟩,
      ⟨1, 2, extendPacket0 0x4b4⟩,
      ⟨1, 3, extendPacket0 0x1801⟩,
      ⟨1, 4, extendPacket0 0x37b4⟩,
      ⟨2, 3, extendPacket0 0x888⟩,
      ⟨3, 4, extendPacket0 0x334⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_351
