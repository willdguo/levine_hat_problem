import Levine.ChartWalshData.SignedPivot5_2177Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2177 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2177 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0xa000000000008020002, 0xc0000000000000000000000000000000000000000000000000000000000000, 0x10000000000000000000000000000000000000000000000000000000020000080000000000000000000000000000000000000000002000000000400000002, 0x200020c0000000000000000000000000000000000000000000000000000000000000, 0x10000000000000000000000000000000000000000000000000000000000002080000000000000000000000000000000000000000008000000000008020000, 0x400040000, 0x40002, 0x4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010009000000, 0x0, 0x200020c0000000000000000000000000000000000000000000000000000000000000, 0x4010000000000000000000000000000000000000000000000000000000000002080000000000000000000000000000000000000000008000000010401020002, 0x40000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000003000000010009000000, 0x10000000000000000000000000000000000000000000000000000000020000080000000000000000000000000000000000000000001000000000000000002, 0x3000000000400040000, 0x4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009000000010001060002]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2177 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2177 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2177 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177

namespace Levine.ChartWalshPrice.SignedPivot5_2177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2177 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x1b401b401b4013f007c01b601b401ef, 0x5b0000], 3, ![
    ⟨extendPacket0 0x10001000100030001000100030082, extendPacket0 0x55555555555533335555555533337246⟩,
    ⟨extendPacket0 0xf700f700f7000901020012010d01fa, extendPacket0 0x5e1f5e1f5e1f2ad50666666232ad6cb2⟩,
    ⟨extendPacket0 0xbc00bc00bc00110048002200fe01d2, extendPacket0 0x138c138c138c55517ea0663674ca1362⟩], [
    ⟨16, [
      ⟨extendPacket0 0x100010001001100010001010d01fa, extendPacket0 0x10001000100040001000100020002, extendPacket0 0x500550055005441150054444120c4c80⟩,
      ⟨extendPacket0 0xf700f700f700180048001200fd0028, extendPacket0 0x20002000200060004000200050006, extendPacket0 0x1e1e1e1e1e1e4c807800606006184c80⟩,
      ⟨extendPacket0 0xf600f600f6001b0049002201f001fa, extendPacket0 0x30003000300070005000400070002, extendPacket0 0xa0a0a0a0a0a08912805242414140000⟩,
      ⟨extendPacket0 0x4b004b004b001100010001010d01fa, extendPacket0 0x60006000600040001000100020002, extendPacket0 0x44114411441100000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x79ab79ab79ab1cd016880052469c1122⟩,
      ⟨0, 2, extendPacket0 0x4e144e144e14204d7e01444e12a54033⟩,
      ⟨1, 2, extendPacket0 0x216521652165740b151d7171042d1c82⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2177
