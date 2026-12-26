import Levine.ChartWalshData.SignedPivot4_1186Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1186 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1186 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x20000000008282020, 0x88080000, 0x0, 0xe0000000, 0x48080000, 0x100000000028282020, 0x120000000000000000, 0xe0008100, 0x20000000040080020, 0x21082000, 0x1208100, 0x1200000, 0x100a100, 0x100000000080088120, 0x120000000000000000]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1186 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1186 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1186 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1186 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x820082008200720071008200f30071, 0x7d007d007c000c000c007500f50084], 3, ![
    ⟨extendPacket0 0x50005000100010002000500070002, extendPacket0 0x2d2d2d2d5555555566662d2d4b4b6666⟩,
    ⟨extendPacket0 0x410041000c000c000c0041006f0008, extendPacket0 0x5355535507f807f807f85355329b7f80⟩,
    ⟨extendPacket0 0x8200820014001200110082000f0011, extendPacket0 0x7f467f46787c666255517f4634cb5551⟩], [
    ⟨16, [
      ⟨extendPacket0 0x50005000d001300130005000f0013, extendPacket0 0x10001000300050005000100040005, extendPacket0 0x21212121122121122222212134800033⟩,
      ⟨extendPacket0 0x4100410015001e001d00410008001b, extendPacket0 0x20002000500060006000200050007, extendPacket0 0x414141410c21019802a8414134800033⟩,
      ⟨extendPacket0 0x4400440018001f001f0044000f0013, extendPacket0 0x30003000600070007000300040005, extendPacket0 0x606060601e00208a208a606000000000⟩], [
      ⟨0, 1, extendPacket0 0x68a368a3060141fa67ab68a324664172⟩,
      ⟨0, 2, extendPacket0 0x1d101d11f8308780f0801d116a26188⟩,
      ⟨1, 2, extendPacket0 0x90909090f2060534602090903466053⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186
