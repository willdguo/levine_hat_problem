import Levine.ChartWalshData.SignedPivot4_2698Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2698

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2698


namespace Levine.ChartWalshPrice.SignedPivot4_2698

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2698 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2698


namespace Levine.ChartWalshPrice.SignedPivot4_2698

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2698 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0xb1, extendPacket0 0x7e01⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x74, extendPacket0 0x7e08⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2b04⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x2b10⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x620⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x2b40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2f, extendPacket0 0x1f, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x21, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x37, extendPacket0 0x27, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x29, extendPacket0 0x891⟩], [
      ⟨0, 1, extendPacket0 0x6c20⟩,
      ⟨0, 2, extendPacket0 0x4e02⟩,
      ⟨0, 3, extendPacket0 0x2e56⟩,
      ⟨0, 4, extendPacket0 0x268b⟩,
      ⟨0, 5, extendPacket0 0x268b⟩,
      ⟨1, 3, extendPacket0 0x20df⟩,
      ⟨1, 4, extendPacket0 0x210b⟩,
      ⟨1, 5, extendPacket0 0x210b⟩,
      ⟨2, 3, extendPacket0 0x1d4⟩,
      ⟨2, 4, extendPacket0 0x780⟩,
      ⟨3, 4, extendPacket0 0x4a9⟩,
      ⟨3, 5, extendPacket0 0x2fd⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3f, extendPacket0 0x2f, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x36, extendPacket0 0x1414⟩,
      ⟨extendPacket0 0xb7, extendPacket0 0x37, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0xcb, extendPacket0 0x3b, extendPacket0 0x4092⟩], [
      ⟨0, 2, extendPacket0 0x6054⟩,
      ⟨0, 3, extendPacket0 0x5656⟩,
      ⟨0, 4, extendPacket0 0x3056⟩,
      ⟨0, 5, extendPacket0 0x654⟩,
      ⟨1, 2, extendPacket0 0x2222⟩,
      ⟨1, 3, extendPacket0 0x2222⟩,
      ⟨2, 3, extendPacket0 0x1d4⟩,
      ⟨2, 5, extendPacket0 0x1d4⟩,
      ⟨3, 4, extendPacket0 0x4a9⟩,
      ⟨3, 5, extendPacket0 0x654⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb1, extendPacket0 0x1, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x8, extendPacket0 0x2d00⟩,
      ⟨extendPacket0 0x31, extendPacket0 0x11, extendPacket0 0x5500⟩], [
      ⟨0, 3, extendPacket0 0x2e56⟩,
      ⟨0, 4, extendPacket0 0x5782⟩,
      ⟨3, 4, extendPacket0 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x39, extendPacket0 0x19, extendPacket0 0x2a80⟩], [
      ⟨0, 1, extendPacket0 0xa20⟩,
      ⟨0, 2, extendPacket0 0x2802⟩,
      ⟨0, 3, extendPacket0 0x29d6⟩,
      ⟨0, 4, extendPacket0 0x2f82⟩,
      ⟨1, 3, extendPacket0 0x20df⟩,
      ⟨2, 3, extendPacket0 0x2fd⟩,
      ⟨3, 4, extendPacket0 0x4a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x72, extendPacket0 0x32, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0xc3, extendPacket0 0x33, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x38, extendPacket0 0x6600⟩], [
      ⟨0, 1, extendPacket0 0x4422⟩,
      ⟨0, 3, extendPacket0 0x6600⟩,
      ⟨0, 4, extendPacket0 0x6054⟩,
      ⟨1, 3, extendPacket0 0x329⟩,
      ⟨1, 4, extendPacket0 0x6180⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xcd, extendPacket0 0xd, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x17, extendPacket0 0x4b00⟩], [
      ⟨0, 1, extendPacket0 0x6a74⟩,
      ⟨0, 3, extendPacket0 0x4856⟩,
      ⟨0, 4, extendPacket0 0x2802⟩,
      ⟨1, 4, extendPacket0 0x6180⟩,
      ⟨3, 4, extendPacket0 0x329⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2698


namespace Levine.ChartWalshPrice.SignedPivot4_2698

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2698 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2698 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2698
