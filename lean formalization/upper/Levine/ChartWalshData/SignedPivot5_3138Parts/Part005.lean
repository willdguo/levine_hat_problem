import Levine.ChartWalshData.SignedPivot5_3138Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3138

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3138 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3138


namespace Levine.ChartWalshPrice.SignedPivot5_3138

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3138 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x186, 0x159], 7, ![
    ⟨extendPacket0 0x162, extendPacket0 0x1302⟩,
    ⟨extendPacket0 0x1f1, extendPacket0 0x2201⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0x7704⟩,
    ⟨extendPacket0 0x1d8, extendPacket0 0x890⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7ea0⟩,
    ⟨extendPacket0 0x17c, extendPacket0 0x7288⟩,
    ⟨extendPacket0 0x1e0, extendPacket0 0x7740⟩], [
    ⟨16, [
      ⟨extendPacket0 0x93, extendPacket0 0x3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xa2, extendPacket0 0x5, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x31, extendPacket0 0x6, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x29, extendPacket0 0xa, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x18, extendPacket0 0xc, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x21, extendPacket0 0x6180⟩], [
      ⟨0, 1, extendPacket0 0x3003⟩,
      ⟨0, 2, extendPacket0 0x1347⟩,
      ⟨0, 3, extendPacket0 0x1128⟩,
      ⟨0, 5, extendPacket0 0x391⟩,
      ⟨1, 2, extendPacket0 0x254f⟩,
      ⟨1, 3, extendPacket0 0x2a8a⟩,
      ⟨1, 5, extendPacket0 0x2202⟩,
      ⟨2, 3, extendPacket0 0xdaa⟩,
      ⟨2, 5, extendPacket0 0x44b0⟩,
      ⟨3, 5, extendPacket0 0xae7⟩,
      ⟨4, 5, extendPacket0 0xc54⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x48, extendPacket0 0x10, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0xc3, extendPacket0 0x1f, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x37, extendPacket0 0x2b, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x1128⟩,
      ⟨0, 2, extendPacket0 0x740b⟩,
      ⟨0, 3, extendPacket0 0x19a0⟩,
      ⟨0, 4, extendPacket0 0x59a⟩,
      ⟨0, 5, extendPacket0 0x146⟩,
      ⟨1, 2, extendPacket0 0x6523⟩,
      ⟨1, 3, extendPacket0 0x2a8a⟩,
      ⟨1, 4, extendPacket0 0x60b⟩,
      ⟨1, 5, extendPacket0 0x2d7⟩,
      ⟨2, 3, extendPacket0 0x412a⟩,
      ⟨2, 4, extendPacket0 0x4192⟩,
      ⟨2, 5, extendPacket0 0x4192⟩,
      ⟨3, 4, extendPacket0 0x888⟩,
      ⟨3, 5, extendPacket0 0xae7⟩,
      ⟨4, 5, extendPacket0 0x2d7⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3138


namespace Levine.ChartWalshPrice.SignedPivot5_3138

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3138 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3138 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3138


namespace Levine.ChartWalshPrice.SignedPivot5_3138

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3138 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3138
