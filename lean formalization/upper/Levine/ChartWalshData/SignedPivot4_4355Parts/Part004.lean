import Levine.ChartWalshData.SignedPivot4_4355Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 4355 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4355 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4355 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4355 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf2, 0xc4], 6, ![
    ⟨extendPacket0 0x31, extendPacket0 0x5401⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0xe2, extendPacket0 0x1902⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x7e24⟩,
    ⟨extendPacket0 0x54, extendPacket0 0x7c28⟩,
    ⟨extendPacket0 0xf0, extendPacket0 0x7f70⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x22, extendPacket0 0xc, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0xe, extendPacket0 0x1806⟩], [
      ⟨0, 1, extendPacket0 0x1402⟩,
      ⟨0, 3, extendPacket0 0x1402⟩,
      ⟨1, 2, extendPacket0 0x1402⟩,
      ⟨1, 3, extendPacket0 0x306⟩,
      ⟨2, 3, extendPacket0 0xb98⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b, extendPacket0 0xf, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0x12, extendPacket0 0x24, extendPacket0 0x4422⟩], [
      ⟨0, 1, extendPacket0 0x4706⟩,
      ⟨0, 2, extendPacket0 0x192⟩,
      ⟨0, 3, extendPacket0 0x46a8⟩,
      ⟨0, 5, extendPacket0 0x4400⟩,
      ⟨1, 2, extendPacket0 0x306⟩,
      ⟨1, 3, extendPacket0 0x33a⟩,
      ⟨1, 5, extendPacket0 0x306⟩,
      ⟨2, 3, extendPacket0 0x33a⟩,
      ⟨2, 5, extendPacket0 0x1ae⟩,
      ⟨3, 5, extendPacket0 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x13, extendPacket0 0xd, extendPacket0 0x1122⟩,
      ⟨extendPacket0 0x1a, extendPacket0 0x26, extendPacket0 0x1122⟩], [
      ⟨0, 1, extendPacket0 0x306⟩,
      ⟨0, 2, extendPacket0 0x1402⟩,
      ⟨0, 3, extendPacket0 0x16aa⟩,
      ⟨0, 5, extendPacket0 0x1402⟩,
      ⟨1, 2, extendPacket0 0x1d0e⟩,
      ⟨1, 3, extendPacket0 0xf39⟩,
      ⟨1, 5, extendPacket0 0x609⟩,
      ⟨2, 3, extendPacket0 0x8a2⟩,
      ⟨2, 5, extendPacket0 0x1ae⟩,
      ⟨3, 5, extendPacket0 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x23, extendPacket0 0x25, extendPacket0 0x33⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0x27, extendPacket0 0x33⟩], [
      ⟨0, 1, extendPacket0 0x110d⟩,
      ⟨0, 2, extendPacket0 0x1590⟩,
      ⟨1, 2, extendPacket0 0x1402⟩,
      ⟨1, 5, extendPacket0 0x3c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355
