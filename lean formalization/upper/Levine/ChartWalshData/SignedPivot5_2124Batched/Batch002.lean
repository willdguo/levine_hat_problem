import Levine.ChartWalshData.SignedPivot5_2124Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2124

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2124 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2124 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2124

namespace Levine.ChartWalshPrice.SignedPivot5_2124

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x80000000000000000000000080000822a8, 0x800000000000000004000000c0000800c8, 0x40000004000002200, 0x10100090, 0x4000000000000000000000000000000000001800000000000000000000000010100058, 0x4000000000000000000000000000000000001800000000000000000000000014140038, 0x14140090, 0x3400d700, 0x80000000000000000000000080142855a8, 0x800000000000000004000000c0300812c8, 0x40000004010209020, 0x3006b0, 0x400000000000000000000000000000000000180000000000000000000000002010a458, 0x400000000000000000000000000000000000180000000000000000000000000034c338, 0x20146190]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2124

namespace Levine.ChartWalshPrice.SignedPivot5_2124

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2124 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2124 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2124

namespace Levine.ChartWalshPrice.SignedPivot5_2124

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2124

namespace Levine.ChartWalshPrice.SignedPivot5_2124

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2124 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2124

namespace Levine.ChartWalshPrice.SignedPivot5_2124

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2124 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 9 4 [0xd4003d01fc003c01db017a01770173017801e700c701e70173, 0x17a01b4], 3, ![
    ⟨extendPacket0 0x1000100010001000200010001000300010003000300650003000300050003, extendPacket0 0x555555555555555566665555555533335555333333332c5d333333332d2d3333⟩,
    ⟨extendPacket0 0x2000200020008000500020002000400040008000801f00087008700130025, extendPacket0 0x6666666666667f802d2d66666666787878787f807f806b54474b474b33372d7d⟩,
    ⟨extendPacket0 0x40004000400140009000c000c0009000a00110011011601f001f000220041, extendPacket0 0x787878787878787c2ad507f807f82ad519e655515551783a6b546b5466365475⟩], [
    ⟨16, [
      ⟨extendPacket0 0x4000400040014000700030003000400050008000801160003000300130026, extendPacket0 0x4000400040004000300030003000200030002000200040001000100020003, extendPacket0 0x78787878787878784b003300330078002d006180618030303030030303030606⟩,
      ⟨extendPacket0 0x50005000500150009000c000c0009000a0012001200830084008700270042, extendPacket0 0x5000500050005000400040004000400040005000500070003000200050005, extendPacket0 0x2121212121212d002a8007800780280519806060606030303030030303030606⟩,
      ⟨extendPacket0 0x600060006001c000e000f000f000d000f001a001a01160003000300130026, extendPacket0 0x6000600060006000700070007000600070007000700040001000100020003, extendPacket0 0x12121212121207f86180348034805005348001e001e000000000000000000000⟩,
      ⟨extendPacket0 0x700070007001d000700030003000400050008000801160003000300130026, extendPacket0 0x7000700070007000300030003000200030002000200040001000100020003, extendPacket0 0x4b4b4b4b4b4b5280000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x37b037b037b67dc32810da00da02c8113a031a831a870885a306903654352d2⟩,
      ⟨0, 2, extendPacket0 0x6e886e886e881e004fa913a013a03c080da0708870885234420942093281225a⟩,
      ⟨1, 2, extendPacket0 0x5c095c095c09142f0da03281328149062c8151c451cc103d32813281274a3614⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2124
