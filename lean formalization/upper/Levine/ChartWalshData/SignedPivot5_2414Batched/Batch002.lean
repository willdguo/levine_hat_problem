import Levine.ChartWalshData.SignedPivot5_2414Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2414 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2414 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x20000002000000000000000000000000000000000000800008a008200a808, 0x800000000004484000000000000000000000000000000000000000000000000000000000040000004000000000800008880c44c8c4c, 0x10000000000000000000000000000000000000000000000000000000010000000000000000000000000004000000400000000000000020400002000, 0x4080100000000000000000000000000000100000002000000000001000000000000010000000100000003090c06020e0, 0x10000000000000000000000240000000000000000000000000000000000000000000000000000100000000000001000000000000000000002000a08, 0x2404100000000000000000000000000000020000000000000000000000000000000000000000000000003014042c2c3c, 0x80000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000082000690, 0x10000000000080000000000440010000000010000000000000000000000000000000000000000000000000000000000000010000200ba0042000a00, 0x20000000000000000000000000000000001000000000000000000000000000000000000000000000000200000428040a, 0x208410000000010000000000000000000000000000000000000000000000004000001000000000000200328400400348, 0x2000000200000000000000000004000001000000010000002880400640906, 0x48000000000010000000000000000000002000000000000000000000000000000000400000000000200019002600fe0, 0x8000000000000000000000000000000000000000000000000000000000000000000000000000000040000000008000201100448a50a, 0x10000000000000000000000400400000000010000000000000000000010000000200000000000100000000000000000000000080200011442208338, 0x40000000000000000000000000000000000000000000000000000100000000000000000000000000002011400042996]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2414 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2414 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2414 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414

namespace Levine.ChartWalshPrice.SignedPivot5_2414

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2414 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 9 4 [0x1340134013401540134013401a201a201340134013401540084003400c300a3, 0x1ca01ca01ca0000011b00d90134003400cb001a01d801b801b800d801540134], 3, ![
    ⟨extendPacket0 0x10001000100010003008300010001000300f30001000100fd008900030032, extendPacket0 0x555555555555555533332b235555555533332a47555555554bd932c533336632⟩,
    ⟨extendPacket0 0xde00de00de0044002401fe010e01d50192012001d100d0012001fb00450144, extendPacket0 0x78ba78ba78ba794878283cda25ae70393a42446008411924446011f72c1d3d78⟩,
    ⟨extendPacket0 0x1e001e001e0080004001d300f9007201ab0033007001de003101dd0081019a, extendPacket0 0x619a619a619a181001306e2733a1670210c3336701643c8a55010fb94d4545c2⟩], [
    ⟨8, [
      ⟨extendPacket0 0x10001000100440003017d00010001000301d3000101df01dd017200030144, extendPacket0 0x1000100010002000100030001000100010003000100050003000300010002, extendPacket0 0x55005500550048483030033055005005033022225050210c0618033022223030⟩,
      ⟨extendPacket0 0xde00de00de00450024002d01f701a701a8003301a0010e00cc01dd008200de, extendPacket0 0x2000200020003000200060006000600050004000700060005000400050006, extendPacket0 0x7800780078000c0c502802a8140a1221033022225050210c0618033022223030⟩,
      ⟨extendPacket0 0xdf00df00df0081006400ae01f601a6000301d3000101df01dd017200030144, extendPacket0 0x3000300030005000600070007000700010003000100050003000300010002, extendPacket0 0x90909090909444460180198410a422400000000000000000000000000000000⟩,
      ⟨extendPacket0 0x1f001f001f00440003017d00010001000301d3000101df01dd017200030144, extendPacket0 0x5000500050002000100030001000100010003000100050003000300010002, extendPacket0 0x2409240924090000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x3a093a093a0954dc3154468a5e8b31a504c723e7503e1d0c131c03b8410504c7⟩,
      ⟨0, 2, extendPacket0 0x5429542954295c2c0830073a548c32bd017a264a581b3a2c2278028202a7247d⟩,
      ⟨1, 2, extendPacket0 0x73097309730910d4616a0212415549940217087500d5344c055821b031811406⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2414
