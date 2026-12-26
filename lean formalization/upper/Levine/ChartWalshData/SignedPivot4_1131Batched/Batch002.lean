import Levine.ChartWalshData.SignedPivot4_1131Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot4_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1131 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1131 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1131

namespace Levine.ChartWalshPrice.SignedPivot4_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x200000020000082aaaaaaaaaa, 0x4000000004000000000000000000000c4ccccc84c4c, 0x4000000004000000002000000200000464600006464, 0x100000000000000000000000000000d0f0f0f0f0f0, 0x200000000000000000010000000000000000000001000000000005a5a5a58, 0x2000000000000000000000000000000000000000000000000141c3c243c3c, 0x10000000000096861486, 0x4000000000000000000000010000200d700ff00fd00, 0x400000000000000000000000000000255aa55aa41a8, 0x400000000000001000020013cc33cc33c8, 0x4000000000000000000002914699669962, 0x200000000000000000000000000000000000000000020020007f00ff00df0, 0x20000000000028552a55aa14a, 0x100000000000000000000000200200c21cc33cc338, 0x2000000000000000000100000000000000002000000000002009669966990]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1131

namespace Levine.ChartWalshPrice.SignedPivot4_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1131 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1131 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1131

namespace Levine.ChartWalshPrice.SignedPivot4_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1131

namespace Levine.ChartWalshPrice.SignedPivot4_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1131 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1131

namespace Levine.ChartWalshPrice.SignedPivot4_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1131 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 8 4 [0x97009700970097009700970097004200420042004200110095003300710091, 0x900090009000900090009000900b8007800d50095006e0009000900720042], 3, ![
    ⟨extendPacket0 0x600060006000600060006000600010001000500050006009f000400040004, extendPacket0 0x1e1e1e1e1e1e1e1e1e1e1e1e1e1e555555552d2d2d2d1e1e2cdf787878787878⟩,
    ⟨extendPacket0 0x6b006b006b006b006b006b006b006f006700de0042001100e90099009b0042, extendPacket0 0x49c349c349c349c349c349c349c331bb4e3b7caa6346555137b532c154a76346⟩,
    ⟨extendPacket0 0xef00ef00ef00ef00ef00ef00ef00050005006600810022002d00e900e80081, extendPacket0 0x29ab29ab29ab29ab29ab29ab29ab2d2d2d2d1b6e4d45663652fd37b562e04d45⟩], [
    ⟨8, [
      ⟨extendPacket0 0x6d006d006d006d006d006d006d0005000500050005002400e9000400040081, extendPacket0 0x3000300030003000300030003000400040001000100050002000100010004, extendPacket0 0x550055005500550055005500550009090c212409282828281221484818180505⟩,
      ⟨extendPacket0 0xe900e900e900e900e900e900e90004000400b800470035002d00ed00ec0085, extendPacket0 0x5000500050005000500050005000500050006000300070004000500050005, extendPacket0 0x3300330033003300330033003300484818606600484828281221484818180505⟩,
      ⟨extendPacket0 0x82008200820082008200820082006b006300bd0084002400e9000400040081, extendPacket0 0x7000700070007000700070007000700070007000500050002000100010004, extendPacket0 0x6600660066006600660066006600414114414209606000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x3b233b233b233b233b233b233b23494c3cec7e5d185d48ba500c101523a04805⟩,
      ⟨0, 2, extendPacket0 0x1d031d031d031d031d031d031d031801408b3a09007450501504580b08bd6503⟩,
      ⟨1, 2, extendPacket0 0x6d066d066d066d066d066d066d06104540450c05605d30ba162d105a39207800⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1131
