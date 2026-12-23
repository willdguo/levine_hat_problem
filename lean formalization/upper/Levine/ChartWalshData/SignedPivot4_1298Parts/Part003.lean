import Levine.ChartWalshData.SignedPivot4_1298Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1298 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x11, 0x22], 6, ![
    ⟨extendPacket0 0x44, extendPacket0 0x7e48⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0xd1, extendPacket0 0x4a41⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6006⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1f10⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x1920⟩], [
    ⟨16, [
      ⟨extendPacket0 0x95, extendPacket0 0x5, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x26, extendPacket0 0x9, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0xb, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x27, extendPacket0 0x1089⟩], [
      ⟨0, 1, extendPacket0 0x1141⟩,
      ⟨0, 2, extendPacket0 0x3032⟩,
      ⟨0, 3, extendPacket0 0x1420⟩,
      ⟨0, 5, extendPacket0 0x13d8⟩,
      ⟨1, 2, extendPacket0 0x4d1⟩,
      ⟨1, 3, extendPacket0 0x208a⟩,
      ⟨1, 5, extendPacket0 0x299⟩,
      ⟨2, 5, extendPacket0 0x49⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x11, extendPacket0 0x14, extendPacket0 0x5500⟩], [
      ⟨0, 1, extendPacket0 0x5552⟩,
      ⟨0, 2, extendPacket0 0x5632⟩,
      ⟨0, 4, extendPacket0 0x5782⟩,
      ⟨1, 2, extendPacket0 0x360⟩,
      ⟨1, 4, extendPacket0 0x329⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1298 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1298 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1298 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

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

end Levine.ChartWalshPrice.SignedPivot4_1298
