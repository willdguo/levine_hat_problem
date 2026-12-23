import Levine.ChartWalshData.SignedPivot4_2016Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2016

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2016


namespace Levine.ChartWalshPrice.SignedPivot4_2016

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2016 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2016


namespace Levine.ChartWalshPrice.SignedPivot4_2016

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2016 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x1e], 7, ![
    ⟨extendPacket0 0x99, extendPacket0 0x4081⟩,
    ⟨extendPacket0 0x6a, extendPacket0 0x1882⟩,
    ⟨extendPacket0 0xb4, extendPacket0 0x1208⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x24⟩,
    ⟨extendPacket0 0xf8, extendPacket0 0x14b0⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x6a40⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb9, extendPacket0 0x9, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0xa, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x92, extendPacket0 0x12, extendPacket0 0xc12⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x13, extendPacket0 0x4b0⟩,
      ⟨extendPacket0 0x41, extendPacket0 0x19, extendPacket0 0x5005⟩], [
      ⟨0, 3, extendPacket0 0x34⟩,
      ⟨0, 4, extendPacket0 0x557f⟩,
      ⟨1, 3, extendPacket0 0x976⟩,
      ⟨1, 4, extendPacket0 0x19cb⟩,
      ⟨3, 4, extendPacket0 0xa7⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2d, extendPacket0 0x5, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0xd, extendPacket0 0xd, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x4c, extendPacket0 0x14, extendPacket0 0x4b0⟩,
      ⟨extendPacket0 0x26, extendPacket0 0x16, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x1e, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x51c8⟩,
      ⟨0, 3, extendPacket0 0xa7⟩,
      ⟨1, 2, extendPacket0 0x13c1⟩,
      ⟨1, 3, extendPacket0 0xa7⟩,
      ⟨1, 4, extendPacket0 0xdf5⟩,
      ⟨1, 5, extendPacket0 0x4209⟩,
      ⟨2, 4, extendPacket0 0x13c1⟩,
      ⟨3, 4, extendPacket0 0x34⟩,
      ⟨4, 5, extendPacket0 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x94, extendPacket0 0xc, extendPacket0 0x120c⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x21, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x34, extendPacket0 0x24, extendPacket0 0x3048⟩,
      ⟨extendPacket0 0x39, extendPacket0 0x29, extendPacket0 0x285⟩], [
      ⟨0, 2, extendPacket0 0x1352⟩,
      ⟨0, 3, extendPacket0 0xa7⟩,
      ⟨0, 4, extendPacket0 0x102e⟩,
      ⟨0, 5, extendPacket0 0x2140⟩,
      ⟨1, 2, extendPacket0 0x9d1⟩,
      ⟨1, 5, extendPacket0 0x1089⟩,
      ⟨2, 3, extendPacket0 0x102e⟩,
      ⟨2, 4, extendPacket0 0xa7⟩,
      ⟨2, 5, extendPacket0 0x2b4a⟩,
      ⟨3, 5, extendPacket0 0x34⟩,
      ⟨4, 5, extendPacket0 0xa7⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2016


namespace Levine.ChartWalshPrice.SignedPivot4_2016

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2016 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2016 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2016
