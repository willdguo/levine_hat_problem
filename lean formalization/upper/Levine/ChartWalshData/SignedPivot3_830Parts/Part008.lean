import Levine.ChartWalshData.SignedPivot3_830Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 830 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 830 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 830 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x22], 6, ![
    ⟨extendPacket3 0x51, extendPacket3 0x5001⟩,
    ⟨extendPacket3 0x44, extendPacket3 0x7d38⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x14⟩,
    ⟨extendPacket3 0x72, extendPacket3 0x6012⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x540⟩], [
    ⟨16, [
      ⟨extendPacket3 0x15, extendPacket3 0x3, extendPacket3 0x528⟩,
      ⟨extendPacket3 0x41, extendPacket3 0x9, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x23, extendPacket3 0x11, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x62, extendPacket3 0x18, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x26, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x50, extendPacket3 0x28, extendPacket3 0x550⟩], [
      ⟨0, 1, extendPacket3 0x25bc⟩,
      ⟨0, 3, extendPacket3 0x1097⟩,
      ⟨0, 4, extendPacket3 0x408b⟩,
      ⟨1, 2, extendPacket3 0x216a⟩,
      ⟨1, 3, extendPacket3 0x2442⟩,
      ⟨1, 4, extendPacket3 0x31d5⟩,
      ⟨1, 5, extendPacket3 0xc68⟩,
      ⟨2, 4, extendPacket3 0x215c⟩,
      ⟨2, 5, extendPacket3 0x940⟩,
      ⟨3, 4, extendPacket3 0x1e⟩,
      ⟨3, 5, extendPacket3 0x1c8⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x29, extendPacket3 0x505⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x2d, extendPacket3 0x285⟩], [
      ⟨0, 1, extendPacket3 0x54d4⟩,
      ⟨0, 2, extendPacket3 0x13c1⟩,
      ⟨0, 4, extendPacket3 0x501c⟩,
      ⟨1, 2, extendPacket3 0x3503⟩,
      ⟨1, 3, extendPacket3 0x500⟩,
      ⟨1, 4, extendPacket3 0x7140⟩,
      ⟨1, 5, extendPacket3 0x500⟩,
      ⟨2, 3, extendPacket3 0x29e⟩,
      ⟨2, 4, extendPacket3 0x215c⟩,
      ⟨2, 5, extendPacket3 0x280⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x5, extendPacket3 0xb, extendPacket3 0x2d⟩,
      ⟨extendPacket3 0xd, extendPacket3 0xf, extendPacket3 0x2d⟩], [
      ⟨0, 1, extendPacket3 0x51d4⟩,
      ⟨0, 2, extendPacket3 0x1141⟩,
      ⟨0, 4, extendPacket3 0x501c⟩,
      ⟨1, 2, extendPacket3 0x302b⟩,
      ⟨1, 4, extendPacket3 0x7140⟩,
      ⟨2, 3, extendPacket3 0x1e⟩,
      ⟨2, 4, extendPacket3 0x215c⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x4c, extendPacket3 0x6, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0x7, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x18, extendPacket3 0xc, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x21, extendPacket3 0x4141⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x22, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x54, extendPacket3 0xa, extendPacket3 0x210c⟩,
      ⟨extendPacket3 0x49, extendPacket3 0xd, extendPacket3 0xa14⟩], [
      ⟨0, 1, extendPacket3 0x19c9⟩,
      ⟨0, 2, extendPacket3 0x43c3⟩,
      ⟨0, 3, extendPacket3 0x501c⟩,
      ⟨0, 5, extendPacket3 0x4143⟩,
      ⟨1, 2, extendPacket3 0x2222⟩,
      ⟨1, 3, extendPacket3 0x1e⟩,
      ⟨1, 5, extendPacket3 0x1fe⟩,
      ⟨2, 3, extendPacket3 0x356⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x14, extendPacket3 0x2a, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x2e, extendPacket3 0x4c8⟩,
      ⟨extendPacket3 0x2b, extendPacket3 0x15, extendPacket3 0x4c80⟩], [
      ⟨0, 1, extendPacket3 0x5d94⟩,
      ⟨0, 2, extendPacket3 0x51ca⟩,
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨0, 4, extendPacket3 0x501c⟩,
      ⟨0, 5, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x19c9⟩,
      ⟨1, 3, extendPacket3 0x1d01⟩,
      ⟨1, 4, extendPacket3 0x1d01⟩,
      ⟨1, 5, extendPacket3 0x1d01⟩,
      ⟨2, 3, extendPacket3 0x1c8⟩,
      ⟨2, 4, extendPacket3 0x1c8⟩,
      ⟨2, 5, extendPacket3 0x1c8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830
