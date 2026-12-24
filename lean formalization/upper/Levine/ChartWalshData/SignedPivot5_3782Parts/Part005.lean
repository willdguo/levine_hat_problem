import Levine.ChartWalshData.SignedPivot5_3782Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3782 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3782


namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3782 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x111, 0x78], 7, ![
    ⟨extendPacket0 0x62, extendPacket0 0x6322⟩,
    ⟨extendPacket0 0x1b4, extendPacket0 0x2028⟩,
    ⟨extendPacket0 0xb1, extendPacket0 0x4401⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1104⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7a80⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x1440⟩,
    ⟨extendPacket0 0x150, extendPacket0 0x4c10⟩], [
    ⟨16, [
      ⟨extendPacket0 0x31, extendPacket0 0xc, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x48, extendPacket0 0x10, extendPacket0 0x5280⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x1d, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x33, extendPacket0 0x25, extendPacket0 0x303⟩], [
      ⟨0, 2, extendPacket0 0x45c4⟩,
      ⟨0, 3, extendPacket0 0x11c2⟩,
      ⟨0, 4, extendPacket0 0x53d3⟩,
      ⟨0, 5, extendPacket0 0x4317⟩,
      ⟨2, 3, extendPacket0 0x5151⟩,
      ⟨2, 4, extendPacket0 0x6d3⟩,
      ⟨2, 5, extendPacket0 0x4093⟩,
      ⟨3, 4, extendPacket0 0x11c2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd1, extendPacket0 0x2c, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x34, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x37, extendPacket0 0x47, extendPacket0 0x4b00⟩], [
      ⟨0, 1, extendPacket0 0x4195⟩,
      ⟨0, 2, extendPacket0 0x4640⟩,
      ⟨0, 3, extendPacket0 0x5151⟩,
      ⟨0, 4, extendPacket0 0x5a45⟩,
      ⟨0, 5, extendPacket0 0x4195⟩,
      ⟨0, 6, extendPacket0 0x45c4⟩,
      ⟨1, 4, extendPacket0 0xa12⟩,
      ⟨2, 3, extendPacket0 0x451⟩,
      ⟨2, 4, extendPacket0 0x4211⟩,
      ⟨3, 5, extendPacket0 0x451⟩,
      ⟨4, 5, extendPacket0 0xe43⟩,
      ⟨4, 6, extendPacket0 0xe43⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2a, extendPacket0 0x11, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x28, extendPacket0 0x38, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x6, extendPacket0 0x4b, extendPacket0 0x1e00⟩], [
      ⟨0, 1, extendPacket0 0x4195⟩,
      ⟨0, 2, extendPacket0 0x45c4⟩,
      ⟨0, 3, extendPacket0 0x1340⟩,
      ⟨0, 4, extendPacket0 0x384⟩,
      ⟨0, 5, extendPacket0 0x5500⟩,
      ⟨0, 6, extendPacket0 0x45c4⟩,
      ⟨1, 2, extendPacket0 0x44c2⟩,
      ⟨1, 3, extendPacket0 0x11c2⟩,
      ⟨1, 4, extendPacket0 0xa12⟩,
      ⟨2, 3, extendPacket0 0x11c2⟩,
      ⟨2, 5, extendPacket0 0x5406⟩,
      ⟨2, 6, extendPacket0 0x44c2⟩,
      ⟨3, 4, extendPacket0 0x1bd0⟩,
      ⟨3, 6, extendPacket0 0x11c2⟩,
      ⟨4, 5, extendPacket0 0x282⟩,
      ⟨4, 6, extendPacket0 0xe43⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2, extendPacket0 0x29, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0x39, extendPacket0 0x66⟩], [
      ⟨0, 2, extendPacket0 0x4640⟩,
      ⟨0, 4, extendPacket0 0x517b⟩,
      ⟨0, 5, extendPacket0 0x1495⟩,
      ⟨2, 4, extendPacket0 0x4640⟩,
      ⟨3, 4, extendPacket0 0x106⟩,
      ⟨4, 5, extendPacket0 0x451⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3782


namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3782 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3782 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3782


namespace Levine.ChartWalshPrice.SignedPivot5_3782

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3782 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3782
