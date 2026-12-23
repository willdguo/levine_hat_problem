import Levine.ChartWalshData.SignedPivot3_523Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x36], 6, ![
    ⟨extendPacket6 0x65, extendPacket6 0x2a09⟩,
    ⟨extendPacket6 0x62, extendPacket6 0x6142⟩,
    ⟨extendPacket6 0x8, extendPacket6 0x7f80⟩,
    ⟨extendPacket6 0x54, extendPacket6 0x7e0c⟩,
    ⟨extendPacket6 0x30, extendPacket6 0x150⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x660⟩], [
    ⟨16, [
      ⟨extendPacket6 0x7, extendPacket6 0x3, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x4, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0xf, extendPacket6 0x7, extendPacket6 0x3003⟩], [
      ⟨0, 1, extendPacket6 0x6884⟩,
      ⟨0, 2, extendPacket6 0x1801⟩,
      ⟨1, 2, extendPacket6 0x5002⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x9, extendPacket6 0x1d, extendPacket6 0x2850⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x1e, extendPacket6 0x6018⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x28, extendPacket6 0x4848⟩], [
      ⟨0, 1, extendPacket6 0x2118⟩,
      ⟨0, 2, extendPacket6 0x91a⟩,
      ⟨0, 4, extendPacket6 0x8fa⟩,
      ⟨0, 5, extendPacket6 0x888⟩,
      ⟨1, 2, extendPacket6 0x4251⟩,
      ⟨1, 4, extendPacket6 0x40f4⟩,
      ⟨1, 5, extendPacket6 0x4251⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1, extendPacket6 0x19, extendPacket6 0x1414⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x1a, extendPacket6 0x1414⟩], [
      ⟨0, 1, extendPacket6 0x348⟩,
      ⟨0, 2, extendPacket6 0x1116⟩,
      ⟨0, 3, extendPacket6 0x4a4⟩,
      ⟨0, 4, extendPacket6 0x2250⟩,
      ⟨1, 2, extendPacket6 0x1765⟩,
      ⟨1, 3, extendPacket6 0xd⟩,
      ⟨1, 4, extendPacket6 0x2115⟩,
      ⟨2, 4, extendPacket6 0x345⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x13, extendPacket6 0x2b, extendPacket6 0x1122⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x36, extendPacket6 0x1122⟩], [
      ⟨0, 1, extendPacket6 0x23c2⟩,
      ⟨0, 2, extendPacket6 0x300e⟩,
      ⟨0, 4, extendPacket6 0x2222⟩,
      ⟨0, 5, extendPacket6 0x72⟩,
      ⟨1, 2, extendPacket6 0x2167⟩,
      ⟨1, 3, extendPacket6 0x72⟩,
      ⟨1, 4, extendPacket6 0x2167⟩,
      ⟨1, 5, extendPacket6 0x345⟩,
      ⟨2, 3, extendPacket6 0x111b⟩,
      ⟨2, 4, extendPacket6 0x1221⟩,
      ⟨2, 5, extendPacket6 0x72⟩,
      ⟨3, 5, extendPacket6 0x72⟩,
      ⟨4, 5, extendPacket6 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x2a, extendPacket6 0x26, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0x2c, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0x2f, extendPacket6 0x483⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x35, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x54, extendPacket6 0x8, extendPacket6 0x1e00⟩], [
      ⟨0, 1, extendPacket6 0xa5f⟩,
      ⟨0, 2, extendPacket6 0x3a2e⟩,
      ⟨0, 3, extendPacket6 0x2cab⟩,
      ⟨0, 4, extendPacket6 0xd⟩,
      ⟨0, 5, extendPacket6 0xa52⟩,
      ⟨1, 2, extendPacket6 0x2451⟩,
      ⟨1, 3, extendPacket6 0x216a⟩,
      ⟨1, 5, extendPacket6 0x2a5⟩,
      ⟨2, 3, extendPacket6 0x111b⟩,
      ⟨2, 4, extendPacket6 0x1084⟩,
      ⟨2, 5, extendPacket6 0x1452⟩,
      ⟨3, 5, extendPacket6 0x72⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x31, extendPacket6 0x9, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x40, extendPacket6 0x20, extendPacket6 0x660⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x32, extendPacket6 0x4422⟩,
      ⟨extendPacket6 0x36, extendPacket6 0xa, extendPacket6 0x606⟩,
      ⟨extendPacket6 0x53, extendPacket6 0xb, extendPacket6 0x1441⟩], [
      ⟨0, 1, extendPacket6 0x62a9⟩,
      ⟨0, 3, extendPacket6 0x2686⟩,
      ⟨0, 5, extendPacket6 0x2250⟩,
      ⟨1, 2, extendPacket6 0x1765⟩,
      ⟨1, 3, extendPacket6 0x607e⟩,
      ⟨1, 4, extendPacket6 0x4166⟩,
      ⟨1, 5, extendPacket6 0x6336⟩,
      ⟨2, 4, extendPacket6 0x544⟩,
      ⟨4, 5, extendPacket6 0x1e0⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x39, extendPacket6 0xd, extendPacket6 0x2805⟩,
      ⟨extendPacket6 0x3e, extendPacket6 0xe, extendPacket6 0x6006⟩,
      ⟨extendPacket6 0x37, extendPacket6 0x13, extendPacket6 0x4803⟩], [
      ⟨0, 1, extendPacket6 0x6bb3⟩,
      ⟨0, 2, extendPacket6 0x917⟩,
      ⟨0, 3, extendPacket6 0x885⟩,
      ⟨0, 4, extendPacket6 0x885⟩,
      ⟨1, 2, extendPacket6 0x4223⟩,
      ⟨1, 3, extendPacket6 0x4086⟩,
      ⟨1, 4, extendPacket6 0x4086⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 523 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 523 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 523 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523
