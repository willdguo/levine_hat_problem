import Levine.ChartWalshData.SignedPivot4_4718Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 4718 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4718 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4718 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4718 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x86, 0xb8], 6, ![
    ⟨extendPacket0 0x31, extendPacket0 0x5401⟩,
    ⟨extendPacket0 0xe2, extendPacket0 0x3522⟩,
    ⟨extendPacket0 0x58, extendPacket0 0x6994⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x68c0⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x1600⟩,
    ⟨extendPacket0 0xfc, extendPacket0 0x54a8⟩], [
    ⟨16, [
      ⟨extendPacket0 0x29, extendPacket0 0x15, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x28, extendPacket0 0x18, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x19, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x22, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x23, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x76, extendPacket0 0x2a, extendPacket0 0x942⟩], [
      ⟨0, 1, extendPacket0 0x4067⟩,
      ⟨0, 2, extendPacket0 0x888⟩,
      ⟨0, 3, extendPacket0 0x404d⟩,
      ⟨0, 4, extendPacket0 0x60b⟩,
      ⟨0, 5, extendPacket0 0x4067⟩,
      ⟨1, 2, extendPacket0 0xea9⟩,
      ⟨1, 3, extendPacket0 0x216a⟩,
      ⟨1, 4, extendPacket0 0x2140⟩,
      ⟨1, 5, extendPacket0 0x2681⟩,
      ⟨2, 3, extendPacket0 0x2802⟩,
      ⟨2, 4, extendPacket0 0x4fc8⟩,
      ⟨2, 5, extendPacket0 0x8a2⟩,
      ⟨3, 4, extendPacket0 0x6c7⟩,
      ⟨3, 5, extendPacket0 0xe6⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1, extendPacket0 0xd, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x14, extendPacket0 0x5500⟩], [
      ⟨0, 2, extendPacket0 0x1ca⟩,
      ⟨0, 3, extendPacket0 0x528a⟩,
      ⟨0, 4, extendPacket0 0x1400⟩,
      ⟨1, 3, extendPacket0 0x70d⟩,
      ⟨2, 4, extendPacket0 0x414b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1f, extendPacket0 0x2f, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x3b, extendPacket0 0x4b⟩], [
      ⟨0, 2, extendPacket0 0x60b⟩,
      ⟨0, 4, extendPacket0 0x404d⟩,
      ⟨1, 2, extendPacket0 0x26ab⟩,
      ⟨1, 3, extendPacket0 0x218c⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x2140⟩,
      ⟨2, 4, extendPacket0 0x4081⟩,
      ⟨2, 5, extendPacket0 0x2a⟩,
      ⟨3, 4, extendPacket0 0xcc⟩,
      ⟨4, 5, extendPacket0 0x2a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718
