import Levine.ChartWalshData.SignedPivot4_2188Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2188

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2188


namespace Levine.ChartWalshPrice.SignedPivot4_2188

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2188 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2188


namespace Levine.ChartWalshPrice.SignedPivot4_2188

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2188 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x61, 0x3c], 6, ![
    ⟨extendPacket0 0x6a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0x7c, extendPacket0 0x688⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x4604⟩,
    ⟨extendPacket0 0xb1, extendPacket0 0x1301⟩,
    ⟨extendPacket0 0x98, extendPacket0 0x3990⟩,
    ⟨extendPacket0 0xe8, extendPacket0 0x38e0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x31, extendPacket0 0xc, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0xf2, extendPacket0 0x11, extendPacket0 0x2112⟩,
      ⟨extendPacket0 0x18, extendPacket0 0x14, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x17, extendPacket0 0x186⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x18, extendPacket0 0x891⟩], [
      ⟨0, 1, extendPacket0 0x1033⟩,
      ⟨0, 2, extendPacket0 0x1ab6⟩,
      ⟨0, 3, extendPacket0 0x1a0c⟩,
      ⟨0, 4, extendPacket0 0x30b9⟩,
      ⟨1, 2, extendPacket0 0x2b7⟩,
      ⟨1, 3, extendPacket0 0x1632⟩,
      ⟨1, 4, extendPacket0 0x3a6⟩,
      ⟨2, 3, extendPacket0 0x5727⟩,
      ⟨2, 4, extendPacket0 0x608e⟩,
      ⟨3, 4, extendPacket0 0x2b7⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x3, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0xfc, extendPacket0 0x6, extendPacket0 0x408c⟩,
      ⟨extendPacket0 0x4d, extendPacket0 0xe, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x27, extendPacket0 0xf, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x20d⟩,
      ⟨0, 2, extendPacket0 0x5ab2⟩,
      ⟨0, 3, extendPacket0 0xa3f⟩,
      ⟨1, 2, extendPacket0 0xba⟩,
      ⟨1, 3, extendPacket0 0x4b6⟩,
      ⟨2, 3, extendPacket0 0x5636⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2188


namespace Levine.ChartWalshPrice.SignedPivot4_2188

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2188 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2188 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2188
