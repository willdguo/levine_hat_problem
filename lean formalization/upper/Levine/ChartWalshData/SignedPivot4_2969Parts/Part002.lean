import Levine.ChartWalshData.SignedPivot4_2969Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2969

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2969


namespace Levine.ChartWalshPrice.SignedPivot4_2969

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2969 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2969


namespace Levine.ChartWalshPrice.SignedPivot4_2969

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2969 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xf200f2, 0x6c009c], 6, ![
    ⟨extendPacket0 0x910091, extendPacket0 0x11411141⟩,
    ⟨extendPacket0 0xa400a4, extendPacket0 0x3c183c18⟩,
    ⟨extendPacket0 0x7200b2, extendPacket0 0x65122212⟩,
    ⟨extendPacket0 0x900090, extendPacket0 0x44144414⟩,
    ⟨extendPacket0 0x600060, extendPacket0 0x3600360⟩,
    ⟨extendPacket0 0xc800c8, extendPacket0 0x38803880⟩], [
    ⟨16, [
      ⟨extendPacket0 0x10016, extendPacket0 0x90006, extendPacket0 0x44111e00⟩,
      ⟨extendPacket0 0x120022, extendPacket0 0x14000c, extendPacket0 0x44220606⟩,
      ⟨extendPacket0 0x830086, extendPacket0 0x15000e, extendPacket0 0x331806⟩], [
      ⟨0, 1, extendPacket0 0x4100000⟩,
      ⟨0, 2, extendPacket0 0x51d30000⟩,
      ⟨0, 3, extendPacket0 0x10890000⟩,
      ⟨0, 4, extendPacket0 0x1230000⟩,
      ⟨1, 2, extendPacket0 0x54810222⟩,
      ⟨1, 3, extendPacket0 0x54813c87⟩,
      ⟨1, 4, extendPacket0 0x4100000⟩,
      ⟨2, 3, extendPacket0 0x401822a8⟩,
      ⟨2, 4, extendPacket0 0x41440000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x460023, extendPacket0 0xe0005, extendPacket0 0xc0c1111⟩,
      ⟨extendPacket0 0x270001, extendPacket0 0x170009, extendPacket0 0xa0a1111⟩,
      ⟨extendPacket0 0x260023, extendPacket0 0x1e0005, extendPacket0 0x6060000⟩], [
      ⟨0, 1, extendPacket0 0x8880000⟩,
      ⟨0, 2, extendPacket0 0x1420121⟩,
      ⟨0, 3, extendPacket0 0x1420121⟩,
      ⟨0, 4, extendPacket0 0x138a0000⟩,
      ⟨1, 2, extendPacket0 0x1485⟩,
      ⟨1, 3, extendPacket0 0x8883003⟩,
      ⟨1, 4, extendPacket0 0x1c0f0000⟩,
      ⟨2, 3, extendPacket0 0x1232498⟩,
      ⟨2, 4, extendPacket0 0x15c0000⟩,
      ⟨3, 4, extendPacket0 0x25f0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2969


namespace Levine.ChartWalshPrice.SignedPivot4_2969

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2969 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2969 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2969
