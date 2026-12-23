import Levine.ChartWalshData.SignedPivot5_1665Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1665 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xb7, 0xeb], 7, ![
    ⟨extendPacket0 0x1f1, extendPacket0 0x4001⟩,
    ⟨extendPacket0 0xf2, extendPacket0 0x6102⟩,
    ⟨extendPacket0 0x1d0, extendPacket0 0x1504⟩,
    ⟨extendPacket0 0x164, extendPacket0 0x6b08⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7e90⟩,
    ⟨extendPacket0 0x148, extendPacket0 0x6ca0⟩,
    ⟨extendPacket0 0x1a0, extendPacket0 0x1440⟩], [
    ⟨16, [
      ⟨extendPacket0 0x67, extendPacket0 0xb, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x46, extendPacket0 0xe, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x48, extendPacket0 0x10, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x69, extendPacket0 0x15, extendPacket0 0x891⟩,
      ⟨extendPacket0 0x1ff, extendPacket0 0x1f, extendPacket0 0x186⟩,
      ⟨extendPacket0 0x1f2, extendPacket0 0x32, extendPacket0 0x2112⟩], [
      ⟨0, 1, extendPacket0 0x4135⟩,
      ⟨0, 2, extendPacket0 0x4135⟩,
      ⟨0, 3, extendPacket0 0x4135⟩,
      ⟨0, 4, extendPacket0 0x403b⟩,
      ⟨1, 2, extendPacket0 0x5161⟩,
      ⟨1, 3, extendPacket0 0x316⟩,
      ⟨1, 4, extendPacket0 0x218⟩,
      ⟨1, 5, extendPacket0 0x208a⟩,
      ⟨2, 3, extendPacket0 0x1420⟩,
      ⟨2, 4, extendPacket0 0x1054⟩,
      ⟨3, 4, extendPacket0 0x4c4⟩,
      ⟨3, 5, extendPacket0 0x316⟩,
      ⟨4, 5, extendPacket0 0x218⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x21, extendPacket0 0x5, extendPacket0 0x505⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x1e, extendPacket0 0x186⟩,
      ⟨extendPacket0 0x4b, extendPacket0 0x23, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x403b⟩,
      ⟨0, 2, extendPacket0 0x4135⟩,
      ⟨0, 5, extendPacket0 0x408b⟩,
      ⟨1, 2, extendPacket0 0x444f⟩,
      ⟨1, 3, extendPacket0 0x316⟩,
      ⟨1, 4, extendPacket0 0x3a6⟩,
      ⟨1, 5, extendPacket0 0x408b⟩,
      ⟨2, 3, extendPacket0 0x474⟩,
      ⟨2, 4, extendPacket0 0x4c4⟩,
      ⟨3, 4, extendPacket0 0x4c4⟩,
      ⟨4, 5, extendPacket0 0x4c4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1665

namespace Levine.ChartWalshPrice.SignedPivot5_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1665 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1665 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1665

namespace Levine.ChartWalshPrice.SignedPivot5_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1665 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1665
