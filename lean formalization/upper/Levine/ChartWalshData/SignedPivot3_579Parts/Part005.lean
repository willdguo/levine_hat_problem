import Levine.ChartWalshData.SignedPivot3_579Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x33, 0x39], 5, ![
    ⟨extendPacket1 0x34, extendPacket1 0x7928⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0x2a, extendPacket1 0x18a2⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x150⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x2a44⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11, extendPacket1 0x2, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x4, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x7, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x9, extendPacket1 0x1860⟩], [
      ⟨0, 1, extendPacket1 0x1513⟩,
      ⟨0, 2, extendPacket1 0x8a6⟩,
      ⟨0, 3, extendPacket1 0x1963⟩,
      ⟨1, 2, extendPacket1 0x483⟩,
      ⟨1, 3, extendPacket1 0x14c⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x34, extendPacket1 0x1, extendPacket1 0x5028⟩,
      ⟨extendPacket1 0x3b, extendPacket1 0x6, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x74, extendPacket1 0x11, extendPacket1 0x120c⟩,
      ⟨extendPacket1 0x65, extendPacket1 0x13, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0x5e, extendPacket1 0x15, extendPacket1 0xa0a⟩], [
      ⟨0, 1, extendPacket1 0x507d⟩,
      ⟨0, 2, extendPacket1 0x511b⟩,
      ⟨0, 4, extendPacket1 0x1949⟩,
      ⟨1, 2, extendPacket1 0x1147⟩,
      ⟨1, 4, extendPacket1 0x917⟩,
      ⟨2, 4, extendPacket1 0x27b⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x21, extendPacket1 0xa, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x3, extendPacket1 0xc21⟩,
      ⟨extendPacket1 0x70, extendPacket1 0x18, extendPacket1 0xa14⟩,
      ⟨extendPacket1 0x44, extendPacket1 0x19, extendPacket1 0x4224⟩], [
      ⟨0, 1, extendPacket1 0x4d35⟩,
      ⟨0, 3, extendPacket1 0x1963⟩,
      ⟨0, 4, extendPacket1 0x4b65⟩,
      ⟨1, 3, extendPacket1 0x1513⟩,
      ⟨3, 4, extendPacket1 0x119⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x15, extendPacket1 0xb, extendPacket1 0x2121⟩,
      ⟨extendPacket1 0x1a, extendPacket1 0xc, extendPacket1 0x1122⟩,
      ⟨extendPacket1 0x3f, extendPacket1 0xf, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x1112⟩,
      ⟨0, 2, extendPacket1 0x2026⟩,
      ⟨1, 2, extendPacket1 0x133⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1e, extendPacket1 0x5, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0xb, extendPacket1 0xe, extendPacket1 0x4c80⟩,
      ⟨extendPacket1 0x51, extendPacket1 0x12, extendPacket1 0x2d00⟩], [
      ⟨0, 1, extendPacket1 0x6136⟩,
      ⟨0, 2, extendPacket1 0x2880⟩,
      ⟨0, 3, extendPacket1 0x5826⟩,
      ⟨0, 4, extendPacket1 0x2802⟩,
      ⟨1, 2, extendPacket1 0x5b0⟩,
      ⟨1, 3, extendPacket1 0x140a⟩,
      ⟨1, 4, extendPacket1 0x518⟩,
      ⟨2, 3, extendPacket1 0xa8⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x7b, extendPacket1 0x16, extendPacket1 0x606⟩,
      ⟨extendPacket1 0x4f, extendPacket1 0x17, extendPacket1 0x606⟩], [
      ⟨0, 1, extendPacket1 0x1420⟩,
      ⟨0, 2, extendPacket1 0x1112⟩,
      ⟨0, 4, extendPacket1 0x204⟩,
      ⟨1, 2, extendPacket1 0x1138⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 579 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 579 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 579 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579


namespace Levine.ChartWalshPrice.SignedPivot3_579

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_579
