import Levine.ChartWalshData.SignedPivot3_1281Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1281 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 7 0 [0x31, 0x42], 5, ![
    ⟨extendPacket0 0x34, extendPacket0 0x7908⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x170⟩,
    ⟨extendPacket0 0x42, extendPacket0 0x4066⟩], [
    ⟨8, [
      ⟨extendPacket0 0x11, extendPacket0 0x4, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x9, extendPacket0 0x1860⟩,
      ⟨extendPacket0 0xc, extendPacket0 0xb, extendPacket0 0x1e0⟩,
      ⟨extendPacket0 0x21, extendPacket0 0xc, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x29, extendPacket0 0xe, extendPacket0 0x891⟩], [
      ⟨0, 1, extendPacket0 0xd90⟩,
      ⟨0, 2, extendPacket0 0x1c80⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x199⟩,
      ⟨1, 3, extendPacket0 0x578⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x34, extendPacket0 0x1, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x15, extendPacket0 0xd, extendPacket0 0x2121⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0xf, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0x76, extendPacket0 0x11, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0x12, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0x4593⟩,
      ⟨0, 2, extendPacket0 0x6482⟩,
      ⟨0, 3, extendPacket0 0x6003⟩,
      ⟨0, 4, extendPacket0 0x1807⟩,
      ⟨1, 2, extendPacket0 0x199⟩,
      ⟨1, 3, extendPacket0 0x1ab⟩,
      ⟨1, 4, extendPacket0 0x19f⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x42, extendPacket0 0x10, extendPacket0 0x66⟩,
      ⟨extendPacket0 0x7e, extendPacket0 0x13, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x67, extendPacket0 0x15, extendPacket0 0x2424⟩,
      ⟨extendPacket0 0x5b, extendPacket0 0x16, extendPacket0 0x2244⟩], [
      ⟨0, 1, extendPacket0 0x2710⟩,
      ⟨0, 2, extendPacket0 0xd90⟩,
      ⟨0, 4, extendPacket0 0x32⟩,
      ⟨1, 2, extendPacket0 0xf10⟩,
      ⟨1, 3, extendPacket0 0x60⟩,
      ⟨1, 4, extendPacket0 0x32⟩,
      ⟨2, 3, extendPacket0 0x60⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x25, extendPacket0 0x5, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0x7, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x2088⟩,
      ⟨0, 2, extendPacket0 0x3480⟩,
      ⟨1, 2, extendPacket0 0x481⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 1281 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1281 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 1281 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281
