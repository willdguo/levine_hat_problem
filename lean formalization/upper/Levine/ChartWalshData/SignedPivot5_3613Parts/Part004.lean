import Levine.ChartWalshData.SignedPivot5_3613Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3613

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3613


namespace Levine.ChartWalshPrice.SignedPivot5_3613

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3613 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3613


namespace Levine.ChartWalshPrice.SignedPivot5_3613

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3613 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0xb100c6, 0x116006a], 7, ![
    ⟨extendPacket0 0x1a201f1, extendPacket0 0x7a264a01⟩,
    ⟨extendPacket0 0x48006a, extendPacket0 0x7c801aa2⟩,
    ⟨extendPacket0 0x1f101c8, extendPacket0 0x4a016084⟩,
    ⟨extendPacket0 0x3401d8, extendPacket0 0x78286090⟩,
    ⟨extendPacket0 0x400174, extendPacket0 0x3006e28⟩,
    ⟨extendPacket0 0xe000e0, extendPacket0 0xa400a40⟩,
    ⟨extendPacket0 0x1900100, extendPacket0 0x1c101500⟩], [
    ⟨16, [
      ⟨extendPacket0 0x480039, extendPacket0 0x20005, extendPacket0 0x78000285⟩,
      ⟨extendPacket0 0x1b0029, extendPacket0 0x70009, extendPacket0 0x40a10891⟩,
      ⟨extendPacket0 0x3400f0, extendPacket0 0x8002c, extendPacket0 0x28280a14⟩,
      ⟨extendPacket0 0x2f0039, extendPacket0 0xf0005, extendPacket0 0x10890000⟩], [
      ⟨0, 1, extendPacket0 0x2b380000⟩,
      ⟨0, 2, extendPacket0 0x485008dd⟩,
      ⟨0, 3, extendPacket0 0x337902dd⟩,
      ⟨0, 5, extendPacket0 0xa00⟩,
      ⟨1, 2, extendPacket0 0x1b020000⟩,
      ⟨1, 3, extendPacket0 0x8db0000⟩,
      ⟨2, 3, extendPacket0 0x3690096⟩,
      ⟨2, 5, extendPacket0 0x96⟩,
      ⟨3, 5, extendPacket0 0x96⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x80095, extendPacket0 0x12001d, extendPacket0 0x2a80002d⟩,
      ⟨extendPacket0 0x13009a, extendPacket0 0x15002e, extendPacket0 0x21210066⟩,
      ⟨extendPacket0 0x3c000f, extendPacket0 0x1a0033, extendPacket0 0x2a8004b⟩,
      ⟨extendPacket0 0x270095, extendPacket0 0x1d001d, extendPacket0 0x9090000⟩], [
      ⟨0, 1, extendPacket0 0x2b3802f7⟩,
      ⟨0, 2, extendPacket0 0x301002dd⟩,
      ⟨0, 3, extendPacket0 0x369024b⟩,
      ⟨0, 5, extendPacket0 0x24b⟩,
      ⟨1, 2, extendPacket0 0x1b022036⟩,
      ⟨1, 3, extendPacket0 0x8db002a⟩,
      ⟨1, 4, extendPacket0 0x22eb⟩,
      ⟨1, 5, extendPacket0 0xbc⟩,
      ⟨2, 3, extendPacket0 0x3690000⟩,
      ⟨2, 4, extendPacket0 0xbc⟩,
      ⟨2, 5, extendPacket0 0x2dd⟩,
      ⟨3, 4, extendPacket0 0x343002a⟩,
      ⟨3, 5, extendPacket0 0x24b⟩,
      ⟨4, 5, extendPacket0 0x24b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3613


namespace Levine.ChartWalshPrice.SignedPivot5_3613

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3613 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3613 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3613
