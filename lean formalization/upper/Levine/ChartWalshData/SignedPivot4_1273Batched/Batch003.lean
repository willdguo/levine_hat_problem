import Levine.ChartWalshData.SignedPivot4_1273Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1273 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1273 ledger0.rates packet0 = true)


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
def block0 : Section.Block 4 1273 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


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
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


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
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x22002200220022003100b200330024, 0x9d009d009d009d00bc008d008d00b9], 3, ![
    ⟨extendPacket1 0x50005000500050002000500070002, extendPacket1 0x2d2d2d2d2d2d2d2d66662d2d4b4b6666⟩,
    ⟨extendPacket1 0x9000900090009000c00cf00c40009, extendPacket1 0x2ad52ad52ad52ad507f81beb57582ad5⟩,
    ⟨extendPacket1 0x11001100110011001500d800e60011, extendPacket1 0x55515551555155512d2950a4316e5551⟩], [
    ⟨16, [
      ⟨extendPacket1 0xc000c000c000c0017001700220013, extendPacket1 0x30003000300030005000600060005, extendPacket1 0x7800780078007804242424224243300⟩,
      ⟨extendPacket1 0x110011001100110019001200250018, extendPacket1 0x40004000400040006000700070006, extendPacket1 0x550055005500550002d0424224243300⟩,
      ⟨extendPacket1 0x18001800180018001b001700220013, extendPacket1 0x60006000600060007000600060005, extendPacket1 0x52805280528052804092000000000000⟩], [
      ⟨0, 1, extendPacket1 0x169316931693169366db12e624aa2749⟩,
      ⟨0, 2, extendPacket1 0x715071507150715168852aa643c11c5⟩,
      ⟨1, 2, extendPacket1 0x53a553a553a553a52602043c408b156c⟩]⟩]⟩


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
theorem packet1_ok : packet1.valid 4 1273 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1273 ledger0.rates packet1 = true)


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
def block1 : Section.Block 4 1273 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273
