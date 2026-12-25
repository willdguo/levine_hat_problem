import Levine.ChartWalshData.SignedPivot5_4019Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_4019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 4019 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4019


namespace Levine.ChartWalshPrice.SignedPivot5_4019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 4019 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x111, 0x76], 7, ![
    ⟨extendPacket0 0xc2, extendPacket0 0x4142⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x5980⟩,
    ⟨extendPacket0 0x31, extendPacket0 0x5521⟩,
    ⟨extendPacket0 0x174, extendPacket0 0x2128⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x144⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x2600⟩,
    ⟨extendPacket0 0x150, extendPacket0 0x5930⟩], [
    ⟨16, [
      ⟨extendPacket0 0x88, extendPacket0 0x2, extendPacket0 0x1980⟩,
      ⟨extendPacket0 0x187, extendPacket0 0xd, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x17, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x22, extendPacket0 0x6180⟩], [
      ⟨0, 1, extendPacket0 0x1847⟩,
      ⟨0, 2, extendPacket0 0x40ec⟩,
      ⟨0, 3, extendPacket0 0x62a2⟩,
      ⟨0, 4, extendPacket0 0x4093⟩,
      ⟨0, 5, extendPacket0 0x410c⟩,
      ⟨1, 2, extendPacket0 0x1801⟩,
      ⟨1, 3, extendPacket0 0x6304⟩,
      ⟨1, 4, extendPacket0 0x949⟩,
      ⟨1, 5, extendPacket0 0x19f⟩,
      ⟨2, 3, extendPacket0 0x3507⟩,
      ⟨2, 4, extendPacket0 0x1d9⟩,
      ⟨2, 5, extendPacket0 0x1a6⟩,
      ⟨3, 5, extendPacket0 0x2430⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2a, extendPacket0 0x13, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x31, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x48, extendPacket0 0x7800⟩], [
      ⟨0, 1, extendPacket0 0x90f⟩,
      ⟨0, 2, extendPacket0 0x1148⟩,
      ⟨0, 3, extendPacket0 0x6304⟩,
      ⟨0, 5, extendPacket0 0x414a⟩,
      ⟨0, 6, extendPacket0 0x410c⟩,
      ⟨1, 4, extendPacket0 0x590d⟩,
      ⟨1, 6, extendPacket0 0x1801⟩,
      ⟨2, 3, extendPacket0 0x1736⟩,
      ⟨2, 4, extendPacket0 0x1e0⟩,
      ⟨2, 5, extendPacket0 0x1a6⟩,
      ⟨2, 6, extendPacket0 0x1a6⟩,
      ⟨3, 4, extendPacket0 0x2231⟩,
      ⟨3, 5, extendPacket0 0x2430⟩,
      ⟨3, 6, extendPacket0 0x2aa1⟩,
      ⟨4, 5, extendPacket0 0x46⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4019


namespace Levine.ChartWalshPrice.SignedPivot5_4019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 4019 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 4019 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4019


namespace Levine.ChartWalshPrice.SignedPivot5_4019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 4019 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4019
