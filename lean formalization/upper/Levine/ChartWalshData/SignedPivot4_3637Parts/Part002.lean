import Levine.ChartWalshData.SignedPivot4_3637Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_3637

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3637


namespace Levine.ChartWalshPrice.SignedPivot4_3637

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3637 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3637


namespace Levine.ChartWalshPrice.SignedPivot4_3637

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3637 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xe3, 0xfc], 6, ![
    ⟨extendPacket0 0x49, extendPacket0 0x29d1⟩,
    ⟨extendPacket0 0x6c, extendPacket0 0x498⟩,
    ⟨extendPacket0 0xd8, extendPacket0 0x3994⟩,
    ⟨extendPacket0 0x2a, extendPacket0 0x1982⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x4560⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x4600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x49, extendPacket0 0x1, extendPacket0 0x891⟩,
      ⟨extendPacket0 0x46, extendPacket0 0xa, extendPacket0 0xc12⟩,
      ⟨extendPacket0 0xf, extendPacket0 0xb, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0xf15⟩,
      ⟨0, 3, extendPacket0 0x807⟩,
      ⟨1, 3, extendPacket0 0x1b5⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe9, extendPacket0 0x11, extendPacket0 0x4830⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x16, extendPacket0 0x4848⟩,
      ⟨extendPacket0 0xe6, extendPacket0 0x1a, extendPacket0 0x78⟩], [
      ⟨0, 1, extendPacket0 0x920⟩,
      ⟨0, 2, extendPacket0 0x81a⟩,
      ⟨0, 4, extendPacket0 0x4220⟩,
      ⟨1, 2, extendPacket0 0x13a⟩,
      ⟨1, 3, extendPacket0 0x1d⟩,
      ⟨1, 4, extendPacket0 0x4220⟩,
      ⟨2, 4, extendPacket0 0x4241⟩,
      ⟨3, 4, extendPacket0 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3637


namespace Levine.ChartWalshPrice.SignedPivot4_3637

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3637 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3637 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3637
