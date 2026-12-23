import Levine.ChartWalshData.SignedPivot4_5659Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5659

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 5659 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5659 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5659


namespace Levine.ChartWalshPrice.SignedPivot4_5659

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5659


namespace Levine.ChartWalshPrice.SignedPivot4_5659

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5659 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5659


namespace Levine.ChartWalshPrice.SignedPivot4_5659

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5659 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xe3, 0xa5], 6, ![
    ⟨extendPacket0 0x21, extendPacket0 0x5651⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x6880⟩,
    ⟨extendPacket0 0x10, extendPacket0 0x14⟩,
    ⟨extendPacket0 0xe2, extendPacket0 0x7822⟩,
    ⟨extendPacket0 0x64, extendPacket0 0x7238⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket0 0x21, extendPacket0 0x1, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x86, extendPacket0 0x18, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x1b, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x81, extendPacket0 0x21, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x22, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x23, extendPacket0 0x891⟩], [
      ⟨0, 1, extendPacket0 0x1cd4⟩,
      ⟨0, 3, extendPacket0 0x51eb⟩,
      ⟨0, 4, extendPacket0 0x43e9⟩,
      ⟨0, 5, extendPacket0 0x57d4⟩,
      ⟨1, 3, extendPacket0 0x5902⟩,
      ⟨1, 4, extendPacket0 0x4809⟩,
      ⟨1, 5, extendPacket0 0x309⟩,
      ⟨3, 5, extendPacket0 0x1a80⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5659
