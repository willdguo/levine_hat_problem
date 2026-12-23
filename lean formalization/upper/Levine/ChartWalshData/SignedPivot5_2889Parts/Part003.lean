import Levine.ChartWalshData.SignedPivot5_2889Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2889

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2889


namespace Levine.ChartWalshPrice.SignedPivot5_2889

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2889 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2889


namespace Levine.ChartWalshPrice.SignedPivot5_2889

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2889 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x560066, 0x280018], 7, ![
    ⟨extendPacket0 0x1d10119, extendPacket0 0x28015081⟩,
    ⟨extendPacket0 0x6a00a2, extendPacket0 0x18826002⟩,
    ⟨extendPacket0 0x1a80160, extendPacket0 0x3a47b24⟩,
    ⟨extendPacket0 0xbc00bc, extendPacket0 0x1880188⟩,
    ⟨extendPacket0 0xf800f8, extendPacket0 0x78b078b0⟩,
    ⟨extendPacket0 0x1000100, extendPacket0 0x7a407a40⟩,
    ⟨extendPacket0 0x1800180, extendPacket0 0x7c007c00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1bb001e, extendPacket0 0x3000a, extendPacket0 0x3003208a⟩,
      ⟨extendPacket0 0x143013a, extendPacket0 0x130016, extendPacket0 0x48034092⟩,
      ⟨extendPacket0 0x440044, extendPacket0 0x180018, extendPacket0 0x78006018⟩], [
      ⟨0, 1, extendPacket0 0x3c5014cc⟩,
      ⟨0, 3, extendPacket0 0x28020000⟩,
      ⟨0, 4, extendPacket0 0x60010000⟩,
      ⟨1, 2, extendPacket0 0xdc15002⟩,
      ⟨1, 3, extendPacket0 0x15c044ce⟩,
      ⟨1, 4, extendPacket0 0x50022456⟩,
      ⟨2, 4, extendPacket0 0xdc10099⟩,
      ⟨3, 4, extendPacket0 0x45c20099⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2889


namespace Levine.ChartWalshPrice.SignedPivot5_2889

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2889 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2889 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2889
