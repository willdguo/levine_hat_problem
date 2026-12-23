import Levine.ChartWalshData.SignedPivot4_1383Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1383


namespace Levine.ChartWalshPrice.SignedPivot4_1383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1383 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1383


namespace Levine.ChartWalshPrice.SignedPivot4_1383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1383 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xb2, 0x8c], 6, ![
    ⟨extendPacket0 0x71, extendPacket0 0x5201⟩,
    ⟨extendPacket0 0xe4, extendPacket0 0x1c18⟩,
    ⟨extendPacket0 0xba, extendPacket0 0x7a82⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x54⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x700⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x1ce0⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe4, extendPacket0 0x2, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0xba, extendPacket0 0x4, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x7, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0xf, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0xbb, extendPacket0 0x1d, extendPacket0 0x2d0⟩], [
      ⟨0, 1, extendPacket0 0x1c⟩,
      ⟨0, 2, extendPacket0 0x3388⟩,
      ⟨0, 3, extendPacket0 0x303⟩,
      ⟨1, 2, extendPacket0 0x2d1c⟩,
      ⟨1, 3, extendPacket0 0x78⟩,
      ⟨2, 3, extendPacket0 0xa2⟩,
      ⟨2, 4, extendPacket0 0x689⟩,
      ⟨3, 4, extendPacket0 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x31, extendPacket0 0x11, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0x1e, extendPacket0 0x186⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x24, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x2b, extendPacket0 0x10a4⟩], [
      ⟨0, 1, extendPacket0 0x836⟩,
      ⟨0, 2, extendPacket0 0x58a0⟩,
      ⟨0, 3, extendPacket0 0x1334⟩,
      ⟨0, 4, extendPacket0 0x5500⟩,
      ⟨0, 5, extendPacket0 0x5028⟩,
      ⟨1, 2, extendPacket0 0x1037⟩,
      ⟨1, 4, extendPacket0 0x534⟩,
      ⟨1, 5, extendPacket0 0x534⟩,
      ⟨2, 3, extendPacket0 0xbe⟩,
      ⟨2, 4, extendPacket0 0x58a⟩,
      ⟨2, 5, extendPacket0 0xa2⟩,
      ⟨3, 4, extendPacket0 0x31f⟩,
      ⟨3, 5, extendPacket0 0xbe⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xfb, extendPacket0 0xd, extendPacket0 0x55⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x19, extendPacket0 0x55⟩], [
      ⟨0, 1, extendPacket0 0x1b02⟩,
      ⟨0, 2, extendPacket0 0x1801⟩,
      ⟨0, 4, extendPacket0 0x102b⟩,
      ⟨1, 2, extendPacket0 0x1334⟩,
      ⟨1, 4, extendPacket0 0x1037⟩,
      ⟨2, 3, extendPacket0 0x64⟩,
      ⟨3, 4, extendPacket0 0x64⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1383


namespace Levine.ChartWalshPrice.SignedPivot4_1383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1383 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1383 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1383
