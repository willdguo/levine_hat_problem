import Levine.ChartWalshData.SignedPivot3_227Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x5e], 6, ![
    ⟨extendPacket6 0x39, extendPacket6 0x2f81⟩,
    ⟨extendPacket6 0x7a, extendPacket6 0xdc2⟩,
    ⟨extendPacket6 0x44, extendPacket6 0x6908⟩,
    ⟨extendPacket6 0x18, extendPacket6 0x7f84⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x550⟩,
    ⟨extendPacket6 0x68, extendPacket6 0x6ba0⟩], [
    ⟨16, [
      ⟨extendPacket6 0x21, extendPacket6 0x9, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x62, extendPacket6 0xa, extendPacket6 0x6006⟩,
      ⟨extendPacket6 0x1f, extendPacket6 0xf, extendPacket6 0x10c2⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x11, extendPacket6 0x20c1⟩], [
      ⟨0, 1, extendPacket6 0x225a⟩,
      ⟨0, 2, extendPacket6 0x41b4⟩,
      ⟨0, 3, extendPacket6 0x202d⟩,
      ⟨0, 4, extendPacket6 0x21e7⟩,
      ⟨1, 2, extendPacket6 0x41e6⟩,
      ⟨1, 3, extendPacket6 0x12d4⟩,
      ⟨1, 4, extendPacket6 0x16d⟩,
      ⟨2, 3, extendPacket6 0x10a3⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x63, extendPacket6 0x13, extendPacket6 0x2112⟩,
      ⟨extendPacket6 0x64, extendPacket6 0x14, extendPacket6 0x6018⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x16, extendPacket6 0x410a⟩], [
      ⟨0, 1, extendPacket6 0x2112⟩,
      ⟨0, 2, extendPacket6 0x2112⟩,
      ⟨0, 4, extendPacket6 0x198⟩,
      ⟨1, 2, extendPacket6 0x407e⟩,
      ⟨1, 4, extendPacket6 0x198⟩,
      ⟨2, 4, extendPacket6 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x65, extendPacket6 0xd, extendPacket6 0x909⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x19, extendPacket6 0x1111⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x1e, extendPacket6 0x1818⟩], [
      ⟨0, 1, extendPacket6 0x2b18⟩,
      ⟨0, 2, extendPacket6 0x408b⟩,
      ⟨0, 3, extendPacket6 0x5028⟩,
      ⟨0, 4, extendPacket6 0x9b7⟩,
      ⟨1, 2, extendPacket6 0x202d⟩,
      ⟨1, 3, extendPacket6 0x1221⟩,
      ⟨1, 4, extendPacket6 0x198⟩,
      ⟨2, 3, extendPacket6 0x10a3⟩,
      ⟨2, 4, extendPacket6 0x13f⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x68, extendPacket6 0x20, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x22, extendPacket6 0x6600⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x25, extendPacket6 0x2d00⟩], [
      ⟨0, 1, extendPacket6 0x2720⟩,
      ⟨0, 2, extendPacket6 0x2cb2⟩,
      ⟨1, 2, extendPacket6 0x41b4⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x6f, extendPacket6 0x27, extendPacket6 0x4b⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x2a, extendPacket6 0x66⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x2d, extendPacket6 0x2d⟩], [
      ⟨0, 1, extendPacket6 0x207f⟩,
      ⟨0, 2, extendPacket6 0x41b4⟩,
      ⟨0, 3, extendPacket6 0x13f⟩,
      ⟨0, 5, extendPacket6 0x402c⟩,
      ⟨1, 2, extendPacket6 0x207f⟩,
      ⟨1, 3, extendPacket6 0x277⟩,
      ⟨1, 5, extendPacket6 0x225⟩,
      ⟨2, 3, extendPacket6 0x13f⟩,
      ⟨2, 5, extendPacket6 0xa7⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x7, extendPacket6 0x7, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0x18, extendPacket6 0x8, extendPacket6 0x4b00⟩], [
      ⟨0, 1, extendPacket6 0x2b18⟩,
      ⟨0, 2, extendPacket6 0x4a26⟩,
      ⟨0, 3, extendPacket6 0xa0a⟩,
      ⟨1, 2, extendPacket6 0x6001⟩,
      ⟨2, 3, extendPacket6 0x4113⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 227 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 227 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 227 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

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

end Levine.ChartWalshPrice.SignedPivot3_227
