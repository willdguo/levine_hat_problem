import Levine.ChartWalshData.SignedPivot4_3854Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 3854 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3854 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3854 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854


namespace Levine.ChartWalshPrice.SignedPivot4_3854

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3854 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xb10044, 0x6c0078], 6, ![
    ⟨extendPacket0 0xe20019, extendPacket0 0x73222ac1⟩,
    ⟨extendPacket0 0x34002a, extendPacket0 0x78081982⟩,
    ⟨extendPacket0 0x1100a8, extendPacket0 0x55416cc4⟩,
    ⟨extendPacket0 0x7000b0, extendPacket0 0x6701350⟩,
    ⟨extendPacket0 0x48007c, extendPacket0 0x79800188⟩,
    ⟨extendPacket0 0xe00080, extendPacket0 0x15441320⟩], [
    ⟨16, [
      ⟨extendPacket0 0x440019, extendPacket0 0xa0001, extendPacket0 0x782a80⟩,
      ⟨extendPacket0 0xc0018, extendPacket0 0x1a000c, extendPacket0 0x782a80⟩], [
      ⟨0, 2, extendPacket0 0x110828d8⟩,
      ⟨0, 3, extendPacket0 0x2a66⟩,
      ⟨0, 4, extendPacket0 0x11080000⟩,
      ⟨1, 2, extendPacket0 0x19800000⟩,
      ⟨1, 4, extendPacket0 0x11080000⟩,
      ⟨2, 3, extendPacket0 0x2eb⟩,
      ⟨2, 4, extendPacket0 0x95a0000⟩,
      ⟨3, 4, extendPacket0 0x320000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3854
