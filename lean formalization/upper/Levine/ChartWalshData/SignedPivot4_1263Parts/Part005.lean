import Levine.ChartWalshData.SignedPivot4_1263Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1263 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1263 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1263 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1263 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x11, 0xe6, 0xba], 5, ![
    ⟨extendPacket0 0x4a, extendPacket0 0x1fc6⟩,
    ⟨extendPacket0 0xd1, extendPacket0 0x4a41⟩,
    ⟨extendPacket0 0x8c, extendPacket0 0x1ec8⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x6090⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x1960⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd1, extendPacket0 0x2, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x17, extendPacket0 0x7, extendPacket0 0x4848⟩,
      ⟨extendPacket0 0x19, extendPacket0 0xa, extendPacket0 0x2211⟩,
      ⟨extendPacket0 0xe, extendPacket0 0xd, extendPacket0 0x6018⟩], [
      ⟨0, 2, extendPacket0 0x840⟩,
      ⟨0, 3, extendPacket0 0x2270⟩,
      ⟨1, 2, extendPacket0 0x9a⟩,
      ⟨1, 3, extendPacket0 0x609b⟩,
      ⟨2, 3, extendPacket0 0x207b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263
