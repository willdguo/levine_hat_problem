import Levine.ChartWalshData.SignedPivot3_1116Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1116 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 7 0 [0x41, 0x32], 5, ![
    ⟨extendPacket0 0x34, extendPacket0 0x7908⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x22, extendPacket0 0x6722⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x170⟩,
    ⟨extendPacket0 0x41, extendPacket0 0x5105⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x5, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x7, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0x888⟩,
      ⟨0, 2, extendPacket0 0x2a80⟩,
      ⟨1, 2, extendPacket0 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4, extendPacket0 0x9, extendPacket0 0x78⟩,
      ⟨extendPacket0 0xc, extendPacket0 0xb, extendPacket0 0x78⟩], [
      ⟨0, 1, extendPacket0 0x319⟩,
      ⟨0, 2, extendPacket0 0xb91⟩,
      ⟨1, 2, extendPacket0 0x921⟩,
      ⟨1, 3, extendPacket0 0x50⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 1116 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1116 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 1116 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1116


namespace Levine.ChartWalshPrice.SignedPivot3_1116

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

end Levine.ChartWalshPrice.SignedPivot3_1116
