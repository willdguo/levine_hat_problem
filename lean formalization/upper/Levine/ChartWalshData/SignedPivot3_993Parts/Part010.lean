import Levine.ChartWalshData.SignedPivot3_993Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x21], 6, ![
    ⟨extendPacket6 0x42, extendPacket6 0x7e02⟩,
    ⟨extendPacket6 0x54, extendPacket6 0x6008⟩,
    ⟨extendPacket6 0x8, extendPacket6 0x7f80⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x1864⟩,
    ⟨extendPacket6 0x31, extendPacket6 0x5001⟩,
    ⟨extendPacket6 0x50, extendPacket6 0x1870⟩], [
    ⟨16, [
      ⟨extendPacket6 0x8, extendPacket6 0x4, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0xa, extendPacket6 0xd, extendPacket6 0x66⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x26, extendPacket6 0x78⟩,
      ⟨extendPacket6 0x44, extendPacket6 0x2a, extendPacket6 0x6018⟩,
      ⟨extendPacket6 0x5a, extendPacket6 0x2d, extendPacket6 0x186⟩], [
      ⟨0, 1, extendPacket6 0x1215⟩,
      ⟨0, 2, extendPacket6 0x499d⟩,
      ⟨0, 3, extendPacket6 0x1241⟩,
      ⟨0, 4, extendPacket6 0x7800⟩,
      ⟨0, 5, extendPacket6 0x68a3⟩,
      ⟨1, 2, extendPacket6 0x2208⟩,
      ⟨1, 3, extendPacket6 0x20ea⟩,
      ⟨1, 4, extendPacket6 0x7096⟩,
      ⟨2, 3, extendPacket6 0xba0⟩,
      ⟨2, 5, extendPacket6 0x1b4⟩,
      ⟨3, 4, extendPacket6 0x588a⟩,
      ⟨3, 5, extendPacket6 0x8f6⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2, extendPacket6 0x9, extendPacket6 0x66⟩,
      ⟨extendPacket6 0x4, extendPacket6 0x22, extendPacket6 0x78⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x2b, extendPacket6 0x1e⟩], [
      ⟨0, 1, extendPacket6 0x588a⟩,
      ⟨0, 3, extendPacket6 0x7860⟩,
      ⟨0, 4, extendPacket6 0x7800⟩,
      ⟨0, 5, extendPacket6 0x896⟩,
      ⟨1, 3, extendPacket6 0x287c⟩,
      ⟨1, 4, extendPacket6 0x7096⟩,
      ⟨3, 4, extendPacket6 0x588a⟩,
      ⟨3, 5, extendPacket6 0x8f6⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x40, extendPacket6 0x8, extendPacket6 0x1860⟩,
      ⟨extendPacket6 0x14, extendPacket6 0xa, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0xe, extendPacket6 0x1e0⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x2f, extendPacket6 0x186⟩,
      ⟨extendPacket6 0x21, extendPacket6 0x38, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x2f, extendPacket6 0x17, extendPacket6 0x3003⟩], [
      ⟨0, 2, extendPacket6 0x299c⟩,
      ⟨0, 3, extendPacket6 0x2a9e⟩,
      ⟨0, 4, extendPacket6 0x1a83⟩,
      ⟨0, 5, extendPacket6 0x408b⟩,
      ⟨1, 3, extendPacket6 0x8f6⟩,
      ⟨1, 4, extendPacket6 0x6001⟩,
      ⟨2, 3, extendPacket6 0xa74⟩,
      ⟨2, 4, extendPacket6 0x1215⟩,
      ⟨2, 5, extendPacket6 0x180⟩,
      ⟨3, 4, extendPacket6 0x1835⟩,
      ⟨4, 5, extendPacket6 0x10a3⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x16, extendPacket6 0x3, extendPacket6 0xa0a⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x7, extendPacket6 0x410a⟩,
      ⟨extendPacket6 0x6d, extendPacket6 0x16, extendPacket6 0x4b00⟩], [
      ⟨0, 1, extendPacket6 0x7214⟩,
      ⟨0, 2, extendPacket6 0x2b1e⟩,
      ⟨0, 4, extendPacket6 0x281c⟩,
      ⟨1, 2, extendPacket6 0x2208⟩,
      ⟨1, 4, extendPacket6 0x7096⟩,
      ⟨2, 4, extendPacket6 0x302⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x12, extendPacket6 0x21, extendPacket6 0x4242⟩,
      ⟨extendPacket6 0x56, extendPacket6 0xb, extendPacket6 0x66⟩,
      ⟨extendPacket6 0x67, extendPacket6 0x1b, extendPacket6 0x4224⟩], [
      ⟨0, 1, extendPacket6 0x1a83⟩,
      ⟨0, 3, extendPacket6 0x4aab⟩,
      ⟨0, 4, extendPacket6 0x2208⟩,
      ⟨0, 5, extendPacket6 0x4aab⟩,
      ⟨1, 3, extendPacket6 0x8c2⟩,
      ⟨1, 4, extendPacket6 0x7096⟩,
      ⟨3, 4, extendPacket6 0x34⟩,
      ⟨3, 5, extendPacket6 0x8c2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 993 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 993 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 993 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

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

end Levine.ChartWalshPrice.SignedPivot3_993
