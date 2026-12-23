import Levine.ChartWalshData.SignedPivot3_786Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x43], 6, ![
    ⟨extendPacket3 0x71, extendPacket3 0x3e41⟩,
    ⟨extendPacket3 0x34, extendPacket3 0x7908⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x164⟩,
    ⟨extendPacket3 0x30, extendPacket3 0x170⟩,
    ⟨extendPacket3 0x42, extendPacket3 0xc02⟩], [
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x14, extendPacket3 0xa, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0xe, extendPacket3 0x2a8⟩], [
      ⟨0, 1, extendPacket3 0x2ad6⟩,
      ⟨0, 2, extendPacket3 0x2802⟩,
      ⟨0, 3, extendPacket3 0x2208⟩,
      ⟨1, 2, extendPacket3 0x19c⟩,
      ⟨1, 3, extendPacket3 0x942⟩,
      ⟨2, 3, extendPacket3 0x1a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4, extendPacket3 0x12, extendPacket3 0x78⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x16, extendPacket3 0x78⟩], [
      ⟨0, 1, extendPacket3 0xb96⟩,
      ⟨0, 2, extendPacket3 0x942⟩,
      ⟨1, 2, extendPacket3 0xa0a⟩,
      ⟨2, 4, extendPacket3 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18, extendPacket3 0x1c, extendPacket3 0x4b00⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x23, extendPacket3 0x4b00⟩], [
      ⟨0, 1, extendPacket3 0x4716⟩,
      ⟨0, 2, extendPacket3 0xa0a⟩,
      ⟨0, 3, extendPacket3 0xa0a⟩,
      ⟨0, 4, extendPacket3 0xa0a⟩,
      ⟨0, 5, extendPacket3 0x1208⟩,
      ⟨1, 2, extendPacket3 0x4114⟩,
      ⟨1, 3, extendPacket3 0x4120⟩,
      ⟨1, 4, extendPacket3 0x4120⟩,
      ⟨1, 5, extendPacket3 0x5d95⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf, extendPacket3 0x27, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x3b, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x602⟩,
      ⟨0, 2, extendPacket3 0xc5d⟩,
      ⟨0, 3, extendPacket3 0xc69⟩,
      ⟨0, 4, extendPacket3 0xc69⟩,
      ⟨0, 5, extendPacket3 0xc08⟩,
      ⟨1, 2, extendPacket3 0xa0a⟩,
      ⟨1, 3, extendPacket3 0x88b⟩,
      ⟨1, 4, extendPacket3 0x88b⟩,
      ⟨1, 5, extendPacket3 0xd94⟩,
      ⟨2, 5, extendPacket3 0x51f⟩,
      ⟨3, 5, extendPacket3 0x483⟩,
      ⟨4, 5, extendPacket3 0x483⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x59, extendPacket3 0xd, extendPacket3 0x40a1⟩,
      ⟨extendPacket3 0x13, extendPacket3 0x29, extendPacket3 0x1221⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x3f, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x45, extendPacket3 0x3, extendPacket3 0x4209⟩], [
      ⟨0, 1, extendPacket3 0x1ad6⟩,
      ⟨0, 2, extendPacket3 0x1802⟩,
      ⟨0, 3, extendPacket3 0x281⟩,
      ⟨0, 4, extendPacket3 0x1089⟩,
      ⟨0, 5, extendPacket3 0x2d4⟩,
      ⟨1, 2, extendPacket3 0x499f⟩,
      ⟨1, 3, extendPacket3 0x40e9⟩,
      ⟨1, 4, extendPacket3 0x1a8⟩,
      ⟨1, 5, extendPacket3 0x19c⟩,
      ⟨2, 4, extendPacket3 0x1a8⟩,
      ⟨2, 5, extendPacket3 0x19c⟩,
      ⟨3, 5, extendPacket3 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 786 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 786 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 786 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786
