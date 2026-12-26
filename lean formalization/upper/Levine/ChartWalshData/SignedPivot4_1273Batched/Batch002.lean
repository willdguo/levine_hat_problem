import Levine.ChartWalshData.SignedPivot4_1273Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1273 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1273 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x2000000000000000000000aaaaaa2aaaaa, 0x40000000000000000000000000004000000040000c8c4cccc88cc, 0x1000000000000000000002000000004000000040000626600002266, 0x2000000000000010000000a050e0f0a0f0, 0x1000000000000a520252, 0x1000000000000000000002000000001000000000000283c283c2834, 0x40000000000000000000000000001000000000000000086968296, 0x1000000000000000000010000000000000010000200eb00ef00bb00, 0x4000000000000000000000000000000001000000241aa41aa11aa, 0x1000000000100000000020003c423cc33cc, 0x1000000000002896689669966, 0x400000000000000000000000000000000000002000b500bd00bf0, 0x1000000000000000000010000000000000000000002a152a55aa152, 0x4000000040200833cc33c8234, 0x10000000004000000040002291669962996]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1273 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1273 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1273 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1273 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x420014, 0x9d0099], 3, ![
    ⟨extendPacket0 0x50002, extendPacket0 0x2d2d6666⟩,
    ⟨extendPacket0 0xcf00ca, extendPacket0 0x1beb36c6⟩,
    ⟨extendPacket0 0xdb00dd, extendPacket0 0x63977d89⟩], [
    ⟨8, [
      ⟨extendPacket0 0x50002, extendPacket0 0x10001, extendPacket0 0x2d000066⟩,
      ⟨extendPacket0 0xca00df, extendPacket0 0x30005, extendPacket0 0x24420066⟩,
      ⟨extendPacket0 0xde0002, extendPacket0 0x50001, extendPacket0 0xc120000⟩,
      ⟨extendPacket0 0x110002, extendPacket0 0x70001, extendPacket0 0x5500000⟩], [
      ⟨0, 1, extendPacket0 0x61806088⟩,
      ⟨0, 2, extendPacket0 0x198022f6⟩,
      ⟨1, 2, extendPacket0 0x526220⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273
