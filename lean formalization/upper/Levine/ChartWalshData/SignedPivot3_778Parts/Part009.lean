import Levine.ChartWalshData.SignedPivot3_778Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x36], 6, ![
    ⟨extendPacket5 0x71, extendPacket5 0xa41⟩,
    ⟨extendPacket5 0x22, extendPacket5 0x6702⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x5e64⟩,
    ⟨extendPacket5 0x30, extendPacket5 0x170⟩,
    ⟨extendPacket5 0x54, extendPacket5 0x2608⟩], [
    ⟨16, [
      ⟨extendPacket5 0x12, extendPacket5 0x12, extendPacket5 0x4422⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x19, extendPacket5 0x505⟩,
      ⟨extendPacket5 0x9, extendPacket5 0x1d, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x76, extendPacket5 0x22, extendPacket5 0x410a⟩,
      ⟨extendPacket5 0x14, extendPacket5 0x28, extendPacket5 0x2828⟩], [
      ⟨0, 1, extendPacket5 0x274c⟩,
      ⟨0, 2, extendPacket5 0xa5f⟩,
      ⟨0, 3, extendPacket5 0x660⟩,
      ⟨0, 4, extendPacket5 0x8e4⟩,
      ⟨0, 5, extendPacket5 0xe84⟩,
      ⟨1, 2, extendPacket5 0x2205⟩,
      ⟨1, 3, extendPacket5 0x549⟩,
      ⟨1, 4, extendPacket5 0x61aa⟩,
      ⟨1, 5, extendPacket5 0x619e⟩,
      ⟨2, 3, extendPacket5 0x55⟩,
      ⟨3, 4, extendPacket5 0x61⟩,
      ⟨3, 5, extendPacket5 0x2bb⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x71, extendPacket5 0x1, extendPacket5 0xa41⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x4, extendPacket5 0x3300⟩,
      ⟨extendPacket5 0x62, extendPacket5 0xa, extendPacket5 0x942⟩,
      ⟨extendPacket5 0x13, extendPacket5 0xb, extendPacket5 0x3003⟩], [
      ⟨0, 1, extendPacket5 0x268b⟩,
      ⟨0, 2, extendPacket5 0x125e⟩,
      ⟨0, 3, extendPacket5 0xed1⟩,
      ⟨1, 2, extendPacket5 0x3919⟩,
      ⟨1, 3, extendPacket5 0x2250⟩,
      ⟨2, 3, extendPacket5 0x1143⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x6a, extendPacket5 0xe, extendPacket5 0x4422⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0xf, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0x1a, extendPacket5 0x16, extendPacket5 0x8a2⟩], [
      ⟨0, 1, extendPacket5 0x425c⟩,
      ⟨0, 2, extendPacket5 0x2da⟩,
      ⟨0, 3, extendPacket5 0xc6a⟩,
      ⟨0, 4, extendPacket5 0x8e4⟩,
      ⟨1, 2, extendPacket5 0x31d⟩,
      ⟨1, 3, extendPacket5 0x1f3⟩,
      ⟨1, 4, extendPacket5 0x1a6⟩,
      ⟨2, 3, extendPacket5 0x1f3⟩,
      ⟨2, 4, extendPacket5 0x1a6⟩,
      ⟨3, 4, extendPacket5 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x63, extendPacket5 0x13, extendPacket5 0x33⟩,
      ⟨extendPacket5 0x6b, extendPacket5 0x17, extendPacket5 0x33⟩], [
      ⟨0, 1, extendPacket5 0xb98⟩,
      ⟨0, 2, extendPacket5 0x31d⟩,
      ⟨1, 2, extendPacket5 0xa0a⟩,
      ⟨2, 4, extendPacket5 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x65, extendPacket5 0x29, extendPacket5 0x2d⟩,
      ⟨extendPacket5 0x6d, extendPacket5 0x2d, extendPacket5 0x2d⟩], [
      ⟨0, 1, extendPacket5 0x51c⟩,
      ⟨0, 2, extendPacket5 0x31d⟩,
      ⟨0, 5, extendPacket5 0xe84⟩,
      ⟨2, 3, extendPacket5 0x34⟩,
      ⟨2, 5, extendPacket5 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x64, extendPacket5 0x30, extendPacket5 0x78⟩,
      ⟨extendPacket5 0x6c, extendPacket5 0x34, extendPacket5 0x78⟩], [
      ⟨0, 1, extendPacket5 0x51c⟩,
      ⟨0, 2, extendPacket5 0x348⟩,
      ⟨0, 5, extendPacket5 0xe84⟩,
      ⟨2, 4, extendPacket5 0x34⟩,
      ⟨2, 5, extendPacket5 0xa0a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 778 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 778 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 778 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778
