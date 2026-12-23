import Levine.ChartWalshData.SignedPivot3_1281Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x3], 6, ![
    ⟨extendPacket4 0x73, extendPacket4 0x1443⟩,
    ⟨extendPacket4 0x34, extendPacket4 0x7908⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x5980⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x124⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x170⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x2600⟩], [
    ⟨16, [
      ⟨extendPacket4 0xf, extendPacket4 0x7, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x12, extendPacket4 0x78⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x15, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x19f⟩,
      ⟨0, 2, extendPacket4 0x650⟩,
      ⟨0, 3, extendPacket4 0x1a8⟩,
      ⟨0, 4, extendPacket4 0x10db⟩,
      ⟨1, 2, extendPacket4 0x2208⟩,
      ⟨1, 4, extendPacket4 0x10bd⟩,
      ⟨2, 4, extendPacket4 0x34⟩,
      ⟨2, 5, extendPacket4 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7, extendPacket4 0x23, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x31, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x653⟩,
      ⟨0, 4, extendPacket4 0x168b⟩,
      ⟨1, 4, extendPacket4 0x1144⟩,
      ⟨1, 5, extendPacket4 0x601⟩,
      ⟨4, 5, extendPacket4 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x53, extendPacket4 0x9, extendPacket4 0x1144⟩,
      ⟨extendPacket4 0x67, extendPacket4 0xb, extendPacket4 0x2424⟩,
      ⟨extendPacket4 0x68, extendPacket4 0xc, extendPacket4 0x10a4⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0xd, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x5c, extendPacket4 0xe, extendPacket4 0x210c⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0xf, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x245b⟩,
      ⟨0, 2, extendPacket4 0x10d8⟩,
      ⟨0, 3, extendPacket4 0x1a8⟩,
      ⟨1, 3, extendPacket4 0x920⟩,
      ⟨2, 3, extendPacket4 0x920⟩,
      ⟨2, 5, extendPacket4 0x2409⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x43, extendPacket4 0x11, extendPacket4 0x33⟩,
      ⟨extendPacket4 0x78, extendPacket4 0x14, extendPacket4 0x5050⟩,
      ⟨extendPacket4 0x4c, extendPacket4 0x16, extendPacket4 0x78⟩,
      ⟨extendPacket4 0x3f, extendPacket4 0x17, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x1a, extendPacket4 0x6018⟩], [
      ⟨0, 1, extendPacket4 0x32d3⟩,
      ⟨0, 2, extendPacket4 0x3⟩,
      ⟨0, 3, extendPacket4 0x10d8⟩,
      ⟨0, 4, extendPacket4 0x34⟩,
      ⟨1, 2, extendPacket4 0x631c⟩,
      ⟨1, 3, extendPacket4 0x7b29⟩,
      ⟨2, 3, extendPacket4 0x920⟩,
      ⟨3, 4, extendPacket4 0x51⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x73, extendPacket4 0x1, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x36, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x47, extendPacket4 0x3, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x14, extendPacket4 0xa, extendPacket4 0x5028⟩], [
      ⟨0, 1, extendPacket4 0x75c5⟩,
      ⟨0, 4, extendPacket4 0x1688⟩,
      ⟨0, 5, extendPacket4 0x3480⟩,
      ⟨1, 2, extendPacket4 0x2208⟩,
      ⟨1, 3, extendPacket4 0x5889⟩,
      ⟨1, 4, extendPacket4 0x1089⟩,
      ⟨1, 5, extendPacket4 0x1089⟩,
      ⟨2, 3, extendPacket4 0x920⟩,
      ⟨2, 5, extendPacket4 0x2409⟩,
      ⟨3, 4, extendPacket4 0x1a8⟩,
      ⟨3, 5, extendPacket4 0x1a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x48, extendPacket4 0x4, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x24, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x34, extendPacket4 0x2, extendPacket4 0x7800⟩], [
      ⟨0, 1, extendPacket4 0x1714⟩,
      ⟨0, 2, extendPacket4 0x1714⟩,
      ⟨1, 2, extendPacket4 0x4800⟩,
      ⟨1, 5, extendPacket4 0x6481⟩,
      ⟨2, 5, extendPacket4 0x2595⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 1281 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1281 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 1281 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281
