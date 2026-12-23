import Levine.ChartWalshData.SignedPivot4_3326Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3326

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3326


namespace Levine.ChartWalshPrice.SignedPivot4_3326

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3326 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3326


namespace Levine.ChartWalshPrice.SignedPivot4_3326

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3326 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf3, 0x1c], 6, ![
    ⟨extendPacket0 0xb9, extendPacket0 0x4881⟩,
    ⟨extendPacket0 0xf4, extendPacket0 0x1c28⟩,
    ⟨extendPacket0 0xe2, extendPacket0 0x222⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x6424⟩,
    ⟨extendPacket0 0x58, extendPacket0 0x7990⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x6240⟩], [
    ⟨16, [
      ⟨extendPacket0 0x22, extendPacket0 0xc, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0xe1, extendPacket0 0x11, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x19, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x6c, extendPacket0 0x1a, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x21, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x27, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0xbf⟩,
      ⟨0, 2, extendPacket0 0x407b⟩,
      ⟨0, 3, extendPacket0 0x20c5⟩,
      ⟨0, 4, extendPacket0 0x41d4⟩,
      ⟨0, 5, extendPacket0 0x888⟩,
      ⟨1, 2, extendPacket0 0x64e⟩,
      ⟨1, 3, extendPacket0 0x1018⟩,
      ⟨1, 4, extendPacket0 0x13e⟩,
      ⟨1, 5, extendPacket0 0xa5b⟩,
      ⟨2, 3, extendPacket0 0x64e⟩,
      ⟨2, 5, extendPacket0 0x207a⟩,
      ⟨3, 4, extendPacket0 0x13e⟩,
      ⟨3, 5, extendPacket0 0x2238⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x13, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x3, extendPacket0 0x15, extendPacket0 0x3003⟩], [
      ⟨0, 1, extendPacket0 0x14ab⟩,
      ⟨0, 2, extendPacket0 0x837⟩,
      ⟨1, 2, extendPacket0 0xa5b⟩,
      ⟨1, 4, extendPacket0 0x14ab⟩,
      ⟨1, 5, extendPacket0 0x2216⟩,
      ⟨2, 3, extendPacket0 0x2458⟩,
      ⟨2, 4, extendPacket0 0x2e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3326


namespace Levine.ChartWalshPrice.SignedPivot4_3326

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3326 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3326 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3326
