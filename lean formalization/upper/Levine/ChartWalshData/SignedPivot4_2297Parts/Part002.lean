import Levine.ChartWalshData.SignedPivot4_2297Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2297


namespace Levine.ChartWalshPrice.SignedPivot4_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2297 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2297


namespace Levine.ChartWalshPrice.SignedPivot4_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2297 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x51], 7, ![
    ⟨extendPacket0 0x22, extendPacket0 0x6622⟩,
    ⟨extendPacket0 0xf4, extendPacket0 0x3f08⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0xb1, extendPacket0 0x1301⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x4604⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x130⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x4640⟩], [
    ⟨16, [
      ⟨extendPacket0 0x37, extendPacket0 0x2b, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x3f, extendPacket0 0x2f, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xf2, extendPacket0 0x31, extendPacket0 0x2112⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x32, extendPacket0 0x1818⟩], [
      ⟨0, 1, extendPacket0 0x3bef⟩,
      ⟨0, 2, extendPacket0 0x2113⟩,
      ⟨0, 3, extendPacket0 0x2712⟩,
      ⟨0, 4, extendPacket0 0x208a⟩,
      ⟨0, 5, extendPacket0 0x199⟩,
      ⟨1, 2, extendPacket0 0x1110⟩,
      ⟨1, 3, extendPacket0 0x1ace⟩,
      ⟨1, 4, extendPacket0 0x1998⟩,
      ⟨1, 5, extendPacket0 0x32⟩,
      ⟨2, 3, extendPacket0 0x557⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x22, extendPacket0 0x1, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x5, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x39, extendPacket0 0x1c, extendPacket0 0x2a80⟩], [
      ⟨0, 1, extendPacket0 0x4a81⟩,
      ⟨0, 2, extendPacket0 0x23ee⟩,
      ⟨0, 3, extendPacket0 0x23dc⟩,
      ⟨1, 3, extendPacket0 0xc46⟩,
      ⟨1, 4, extendPacket0 0x6b92⟩,
      ⟨2, 3, extendPacket0 0x4ce⟩,
      ⟨2, 4, extendPacket0 0x199⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x45, extendPacket0 0xa, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x1d, extendPacket0 0xc21⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x2a, extendPacket0 0x2828⟩], [
      ⟨0, 1, extendPacket0 0x4fe4⟩,
      ⟨0, 2, extendPacket0 0x565⟩,
      ⟨0, 3, extendPacket0 0x199⟩,
      ⟨0, 4, extendPacket0 0x26b9⟩,
      ⟨0, 5, extendPacket0 0x2121⟩,
      ⟨1, 2, extendPacket0 0x911⟩,
      ⟨1, 3, extendPacket0 0x557⟩,
      ⟨1, 4, extendPacket0 0x6b92⟩,
      ⟨1, 5, extendPacket0 0x888⟩,
      ⟨2, 3, extendPacket0 0x557⟩,
      ⟨3, 4, extendPacket0 0x199⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x19, extendPacket0 0x3300⟩], [
      ⟨0, 1, extendPacket0 0x5280⟩,
      ⟨0, 2, extendPacket0 0x2245⟩,
      ⟨0, 3, extendPacket0 0x23dc⟩,
      ⟨1, 2, extendPacket0 0x1110⟩,
      ⟨1, 3, extendPacket0 0x1110⟩,
      ⟨1, 4, extendPacket0 0x7393⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2297


namespace Levine.ChartWalshPrice.SignedPivot4_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2297 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2297 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2297
