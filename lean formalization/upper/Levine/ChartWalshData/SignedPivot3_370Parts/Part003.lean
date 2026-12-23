import Levine.ChartWalshData.SignedPivot3_370Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 370 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 7 0 [0x32, 0x64], 5, ![
    ⟨extendPacket0 0x71, extendPacket0 0x5005⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6322⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x7808⟩,
    ⟨extendPacket0 0x70, extendPacket0 0x550⟩], [
    ⟨16, [
      ⟨extendPacket0 0x71, extendPacket0 0x1, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x7, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x70, extendPacket0 0x10, extendPacket0 0x550⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x11, extendPacket0 0x1144⟩,
      ⟨extendPacket0 0x9, extendPacket0 0x13, extendPacket0 0x891⟩], [
      ⟨0, 1, extendPacket0 0x441b⟩,
      ⟨0, 2, extendPacket0 0x5190⟩,
      ⟨0, 4, extendPacket0 0x55⟩,
      ⟨1, 2, extendPacket0 0x1c91⟩,
      ⟨1, 4, extendPacket0 0x1c91⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x5, extendPacket0 0x3300⟩], [
      ⟨0, 1, extendPacket0 0x720a⟩,
      ⟨0, 2, extendPacket0 0x5190⟩,
      ⟨1, 2, extendPacket0 0x6311⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 370 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 370 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 370 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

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

end Levine.ChartWalshPrice.SignedPivot3_370
