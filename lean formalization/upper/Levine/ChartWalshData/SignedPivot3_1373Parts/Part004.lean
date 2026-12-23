import Levine.ChartWalshData.SignedPivot3_1373Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1373 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 7 0 [0x62, 0x14], 5, ![
    ⟨extendPacket0 0x61, extendPacket0 0x1051⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x60, extendPacket0 0x4504⟩,
    ⟨extendPacket0 0x22, extendPacket0 0x6752⟩,
    ⟨extendPacket0 0x74, extendPacket0 0x3d28⟩], [
    ⟨8, [
      ⟨extendPacket0 0x9, extendPacket0 0x7, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x7c, extendPacket0 0x12, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x43, extendPacket0 0x9, extendPacket0 0x3300⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0xa, extendPacket0 0x10c2⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0xf, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x74, extendPacket0 0x10, extendPacket0 0x528⟩], [
      ⟨0, 1, extendPacket0 0x60c⟩,
      ⟨0, 2, extendPacket0 0x50⟩,
      ⟨0, 3, extendPacket0 0x43⟩,
      ⟨0, 4, extendPacket0 0x1114⟩,
      ⟨1, 2, extendPacket0 0x2d02⟩,
      ⟨1, 3, extendPacket0 0x2708⟩,
      ⟨1, 4, extendPacket0 0x54a9⟩,
      ⟨2, 3, extendPacket0 0x13⟩,
      ⟨2, 4, extendPacket0 0x4980⟩,
      ⟨3, 4, extendPacket0 0x291⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x42, extendPacket0 0xc, extendPacket0 0x2244⟩,
      ⟨extendPacket0 0x4a, extendPacket0 0xe, extendPacket0 0x1144⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x11, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x13, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x75, extendPacket0 0x15, extendPacket0 0x6018⟩,
      ⟨extendPacket0 0x56, extendPacket0 0x18, extendPacket0 0x1818⟩], [
      ⟨0, 1, extendPacket0 0x2b4d⟩,
      ⟨0, 2, extendPacket0 0x109a⟩,
      ⟨0, 3, extendPacket0 0x1114⟩,
      ⟨0, 4, extendPacket0 0x18e⟩,
      ⟨1, 2, extendPacket0 0x4204⟩,
      ⟨1, 3, extendPacket0 0x3a09⟩,
      ⟨1, 4, extendPacket0 0x710b⟩,
      ⟨2, 4, extendPacket0 0x4108⟩,
      ⟨3, 4, extendPacket0 0x30c⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x8, extendPacket0 0x2, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x5, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x8, extendPacket0 0x4242⟩,
      ⟨extendPacket0 0x23, extendPacket0 0xd, extendPacket0 0x3003⟩], [
      ⟨0, 1, extendPacket0 0x3510⟩,
      ⟨0, 2, extendPacket0 0x50⟩,
      ⟨0, 3, extendPacket0 0x43⟩,
      ⟨0, 4, extendPacket0 0x1114⟩,
      ⟨1, 2, extendPacket0 0x2d02⟩,
      ⟨1, 3, extendPacket0 0x7214⟩,
      ⟨1, 4, extendPacket0 0x5303⟩,
      ⟨2, 3, extendPacket0 0x13⟩,
      ⟨2, 4, extendPacket0 0x4980⟩,
      ⟨3, 4, extendPacket0 0x291⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x7d, extendPacket0 0x17, extendPacket0 0x198⟩,
      ⟨extendPacket0 0x5e, extendPacket0 0x1a, extendPacket0 0x198⟩], [
      ⟨0, 1, extendPacket0 0x18e⟩,
      ⟨0, 2, extendPacket0 0x109a⟩,
      ⟨0, 3, extendPacket0 0x1114⟩,
      ⟨0, 4, extendPacket0 0x18e⟩,
      ⟨1, 2, extendPacket0 0x1089⟩,
      ⟨1, 3, extendPacket0 0x1089⟩,
      ⟨1, 4, extendPacket0 0x4204⟩,
      ⟨2, 4, extendPacket0 0x4108⟩,
      ⟨3, 4, extendPacket0 0x30c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 1373 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1373 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 1373 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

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

end Levine.ChartWalshPrice.SignedPivot3_1373
