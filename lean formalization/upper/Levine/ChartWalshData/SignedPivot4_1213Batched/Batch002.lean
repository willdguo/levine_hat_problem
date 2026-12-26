import Levine.ChartWalshData.SignedPivot4_1213Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot4_1213

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1213 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1213 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1213

namespace Levine.ChartWalshPrice.SignedPivot4_1213

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x2000aaa0a822, 0x4088888804, 0x204000000006, 0xf0f0f0e0, 0x5a585a48, 0x3c3c3c0c, 0x96949684, 0xbb00fd00, 0x1005500, 0x30cc3044, 0x88649864, 0x500ef00ec0, 0x2050a458a44a, 0x10c338c32c, 0x201069906986]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1213

namespace Levine.ChartWalshPrice.SignedPivot4_1213

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1213 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1213 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1213

namespace Levine.ChartWalshPrice.SignedPivot4_1213

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1213

namespace Levine.ChartWalshPrice.SignedPivot4_1213

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1213 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1213

namespace Levine.ChartWalshPrice.SignedPivot4_1213

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1213 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 8 4 [0xd500d500d500d500d500d500d500d500d60073000600f200b2003700d50073, 0x5a005a005a005a005a005a005a005a0058003c00f9008c003c00f900590034], 3, ![
    ⟨extendPacket0 0x5000500050005000500050005000500010003000600010056000600020003, extendPacket0 0x2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d555533331e1e5555180a1e1e66663333⟩,
    ⟨extendPacket0 0x43004300430043004300430043004300cf00eb00de0042001b00dc0041006f, extendPacket0 0x3523352335233523352335233523352321eb59c374ba60764cb712dc5345328b⟩,
    ⟨extendPacket0 0x81008100810081008100810081008100d4003c0066008600bf00640084000b, extendPacket0 0x466546654665466546654665466546656d5c07ac185e0d2e27af7e386b484cb3⟩], [
    ⟨8, [
      ⟨extendPacket0 0x5000500050005000500050005000500ce000300b80087004d00b800840008, extendPacket0 0x1000100010001000100010001000100030001000600050003000600040005, extendPacket0 0x280528052805280528052805280528054092300360604848002d606048487800⟩,
      ⟨extendPacket0 0xc200c200c200c200c200c200c200c2001b003f00be00c400bf00be00c70064, extendPacket0 0x6000600060006000600060006000600060005000700060004000700070006, extendPacket0 0x600660066006600660066006600660064830300360604848002d606048487800⟩,
      ⟨extendPacket0 0xc700c700c700c700c700c700c700c7001a000300b80087004d00b800840008, extendPacket0 0x7000700070007000700070007000700070001000600050003000600040005, extendPacket0 0x4803480348034803480348034803480308a20000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6cd36cd36cd36cd36cd36cd36cd36cd3027003886135434e270a055061087095⟩,
      ⟨0, 2, extendPacket0 0x6d856d856d856d856d856d856d856d854a73798104f1281e043f613509dd6889⟩,
      ⟨1, 2, extendPacket0 0x50c050c050c050c050c050c050c050c12d323020715099d10670517285e6915⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1213
