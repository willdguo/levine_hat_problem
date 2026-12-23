import Levine.ChartWalshData.SignedPivot3_173Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x2a], 6, ![
    ⟨extendPacket6 0x39, extendPacket6 0x2b81⟩,
    ⟨extendPacket6 0x6c, extendPacket6 0x16c8⟩,
    ⟨extendPacket6 0x5a, extendPacket6 0x982⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x4⟩,
    ⟨extendPacket6 0x28, extendPacket6 0x7ed0⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x1060⟩], [
    ⟨16, [
      ⟨extendPacket6 0xf, extendPacket6 0x7, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0x11, extendPacket6 0x11, extendPacket6 0x1111⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x23, extendPacket6 0x2121⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x24, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0x4, extendPacket6 0x32, extendPacket6 0x1818⟩], [
      ⟨0, 1, extendPacket6 0x182b⟩,
      ⟨0, 2, extendPacket6 0x2802⟩,
      ⟨0, 4, extendPacket6 0x9f3⟩,
      ⟨0, 5, extendPacket6 0x21f1⟩,
      ⟨1, 2, extendPacket6 0x17b⟩,
      ⟨1, 4, extendPacket6 0x9b⟩,
      ⟨1, 5, extendPacket6 0x1038⟩,
      ⟨2, 5, extendPacket6 0xe3⟩,
      ⟨4, 5, extendPacket6 0x9b⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1f, extendPacket6 0xf, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x16, extendPacket6 0x410a⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x2b, extendPacket6 0x2d00⟩,
      ⟨extendPacket6 0xb, extendPacket6 0x35, extendPacket6 0x4803⟩], [
      ⟨0, 1, extendPacket6 0x86b⟩,
      ⟨0, 2, extendPacket6 0x299a⟩,
      ⟨0, 3, extendPacket6 0x98b⟩,
      ⟨0, 4, extendPacket6 0x49e3⟩,
      ⟨0, 5, extendPacket6 0x2189⟩,
      ⟨1, 2, extendPacket6 0x483⟩,
      ⟨1, 3, extendPacket6 0x9b⟩,
      ⟨1, 4, extendPacket6 0x408b⟩,
      ⟨1, 5, extendPacket6 0x483⟩,
      ⟨2, 5, extendPacket6 0x9b⟩,
      ⟨4, 5, extendPacket6 0x408b⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xe, extendPacket6 0x1e, extendPacket6 0x198⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x2c, extendPacket6 0x1980⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x3a, extendPacket6 0x1818⟩], [
      ⟨0, 1, extendPacket6 0x8f0⟩,
      ⟨0, 2, extendPacket6 0x888⟩,
      ⟨0, 4, extendPacket6 0x968⟩,
      ⟨0, 5, extendPacket6 0x198⟩,
      ⟨1, 2, extendPacket6 0x11d8⟩,
      ⟨1, 4, extendPacket6 0x10a3⟩,
      ⟨1, 5, extendPacket6 0x9b⟩,
      ⟨2, 4, extendPacket6 0x78⟩,
      ⟨4, 5, extendPacket6 0x9b⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x44, extendPacket6 0x12, extendPacket6 0x6018⟩,
      ⟨extendPacket6 0x2c, extendPacket6 0x22, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0x3d, extendPacket6 0x4830⟩,
      ⟨extendPacket6 0x39, extendPacket6 0x1, extendPacket6 0x2a80⟩], [
      ⟨0, 1, extendPacket6 0x2b60⟩,
      ⟨0, 2, extendPacket6 0x888⟩,
      ⟨0, 3, extendPacket6 0x888⟩,
      ⟨0, 4, extendPacket6 0x6812⟩,
      ⟨0, 5, extendPacket6 0xa72⟩,
      ⟨1, 2, extendPacket6 0x1e0⟩,
      ⟨1, 3, extendPacket6 0xe3⟩,
      ⟨1, 4, extendPacket6 0x487b⟩,
      ⟨1, 5, extendPacket6 0x78⟩,
      ⟨2, 4, extendPacket6 0x4010⟩,
      ⟨2, 5, extendPacket6 0x78⟩,
      ⟨3, 4, extendPacket6 0x4010⟩,
      ⟨3, 5, extendPacket6 0x78⟩,
      ⟨4, 5, extendPacket6 0x40f3⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x4a, extendPacket6 0xc, extendPacket6 0x186⟩,
      ⟨extendPacket6 0x29, extendPacket6 0x9, extendPacket6 0x285⟩,
      ⟨extendPacket6 0x45, extendPacket6 0xb, extendPacket6 0x505⟩,
      ⟨extendPacket6 0x26, extendPacket6 0xe, extendPacket6 0x606⟩], [
      ⟨0, 1, extendPacket6 0x601⟩,
      ⟨0, 2, extendPacket6 0x198⟩,
      ⟨1, 2, extendPacket6 0x702⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 173 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 173 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 173 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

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

end Levine.ChartWalshPrice.SignedPivot3_173
