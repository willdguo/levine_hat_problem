import Levine.ChartWalshData.SignedPivot4_1301Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1301 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1301 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x20000000000000000000000000aaaa0000000000000000000088aaa2aaa2aa, 0x4000888c00000000000000000000c0ccccccc0cc, 0x262600000000000000000000006600004266, 0xa0e000000000000000000000c07060f0f0f0, 0x4000025a0000000000000000000000004a52525a, 0x203c00000001000000000000083c0c3c303c, 0x20000000000000000000000000848600000001000000000000000086969296, 0x4000270000000000000000000200cb00ef005300, 0x201aa45aa51aa, 0x2000000000000000000000000003cc0000000100000000020003cc23cc3380, 0x16600000001000000000002896689641126, 0x200000000000000000000000000ff0000000000000000002000bf00ff003f0, 0x214a00000000000000000002815aa55a215a, 0x200c23cc33c4334, 0x4000099600000000000000000002099669966196]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1301 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1301 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1301 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301

namespace Levine.ChartWalshPrice.SignedPivot4_1301

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1301 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x3200320032003200b2008100810032, 0xbd00bd00bd00bd008d00be00320088], 3, ![
    ⟨extendPacket0 0x50005000500050005000600040001, extendPacket0 0x2d2d2d2d2d2d2d2d2d2d1e1e78785555⟩,
    ⟨extendPacket0 0x90009000900090009000a00080004, extendPacket0 0x2ad52ad52ad52ad52ad519e67f807878⟩,
    ⟨extendPacket0 0x130013001300130012001200120012, extendPacket0 0x33373337333733376662666266626662⟩], [
    ⟨16, [
      ⟨extendPacket0 0x5000500050005000c000c000c0013, extendPacket0 0x10001000100010003000300030005, extendPacket0 0x24242424242424240660066006600303⟩,
      ⟨extendPacket0 0x90009000900090017001200160017, extendPacket0 0x20002000200020005000400050007, extendPacket0 0x285028502850285034860601e000303⟩,
      ⟨extendPacket0 0x13001300130013001b0018001a0013, extendPacket0 0x40004000400040006000600060005, extendPacket0 0x222222222222222204b0660018600000⟩,
      ⟨extendPacket0 0x1f001f001f001f001e000c000c0013, extendPacket0 0x70007000700070007000300030005, extendPacket0 0x4830483048304830198000000000000⟩], [
      ⟨0, 1, extendPacket0 0x17b417b417b417b431fa22233a226781⟩,
      ⟨0, 2, extendPacket0 0x66f366f366f366f334e406c62ae57008⟩,
      ⟨1, 2, extendPacket0 0x3a203a203a203a2226c626f2e345603⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc000c000c000c0005001400040004, extendPacket0 0x30003000300030001000500010002, extendPacket0 0x6600660066006600c21601860606060⟩,
      ⟨extendPacket0 0x160016001600160009001e00120012, extendPacket0 0x50005000500050002000700040004, extendPacket0 0x1e001e001e001e000a41601860606060⟩,
      ⟨extendPacket0 0x1a001a001a001a0012001400040004, extendPacket0 0x60006000600060004000500010002, extendPacket0 0x18601860186018600660000000000000⟩], [
      ⟨0, 1, extendPacket0 0xd650d650d650d652a23225b22236680⟩,
      ⟨0, 2, extendPacket0 0x54e554e554e554e5363400c74ae57008⟩,
      ⟨1, 2, extendPacket0 0x1365136513651365226c621728353464⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1301
