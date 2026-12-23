import Levine.ChartWalshData.SignedPivot4_5908Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5908 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5908 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xb1, 0x42], 6, ![
    ⟨extendPacket0 0x34, extendPacket0 0x7908⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x170⟩,
    ⟨extendPacket0 0x72, extendPacket0 0x6102⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x4064⟩], [
    ⟨8, [
      ⟨extendPacket0 0x11, extendPacket0 0x4, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x9, extendPacket0 0x1860⟩,
      ⟨extendPacket0 0xc, extendPacket0 0xb, extendPacket0 0x1e0⟩,
      ⟨extendPacket0 0x21, extendPacket0 0xc, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x29, extendPacket0 0xe, extendPacket0 0x891⟩], [
      ⟨0, 1, extendPacket0 0xd92⟩,
      ⟨0, 2, extendPacket0 0x1c80⟩,
      ⟨0, 3, extendPacket0 0x5006⟩,
      ⟨1, 2, extendPacket0 0x19b⟩,
      ⟨1, 3, extendPacket0 0x57a⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x19, extendPacket0 0x6, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x15, extendPacket0 0xd, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0xf, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0x7a, extendPacket0 0x12, extendPacket0 0x1e00⟩], [
      ⟨0, 1, extendPacket0 0x208a⟩,
      ⟨0, 2, extendPacket0 0x1c80⟩,
      ⟨0, 3, extendPacket0 0x3003⟩,
      ⟨0, 4, extendPacket0 0x1801⟩,
      ⟨1, 2, extendPacket0 0x601⟩,
      ⟨1, 3, extendPacket0 0x481⟩,
      ⟨1, 4, extendPacket0 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x25, extendPacket0 0x5, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0x7, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x208a⟩,
      ⟨0, 2, extendPacket0 0x3482⟩,
      ⟨1, 2, extendPacket0 0x481⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x63, extendPacket0 0x14, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x34, extendPacket0 0x1, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x57, extendPacket0 0x15, extendPacket0 0x4803⟩], [
      ⟨0, 2, extendPacket0 0x5915⟩,
      ⟨0, 4, extendPacket0 0x7117⟩,
      ⟨1, 4, extendPacket0 0xc09⟩,
      ⟨2, 4, extendPacket0 0x2590⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5908 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5908 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5908 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5908
