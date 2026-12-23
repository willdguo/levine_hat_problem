import Levine.ChartWalshData.SignedPivot3_993Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 7 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 7 0 [0x44], 6, ![
    ⟨extendPacket9 0x31, extendPacket9 0x5001⟩,
    ⟨extendPacket9 0x32, extendPacket9 0x6332⟩,
    ⟨extendPacket9 0x8, extendPacket9 0x7f80⟩,
    ⟨extendPacket9 0x10, extendPacket9 0x14⟩,
    ⟨extendPacket9 0x20, extendPacket9 0x540⟩,
    ⟨extendPacket9 0x54, extendPacket9 0x6008⟩], [
    ⟨16, [
      ⟨extendPacket9 0xb, extendPacket9 0x7, extendPacket9 0x483⟩,
      ⟨extendPacket9 0x13, extendPacket9 0xb, extendPacket9 0x303⟩,
      ⟨extendPacket9 0x18, extendPacket9 0xc, extendPacket9 0x780⟩], [
      ⟨0, 1, extendPacket9 0x5288⟩,
      ⟨0, 2, extendPacket9 0x4589⟩,
      ⟨0, 3, extendPacket9 0x408b⟩,
      ⟨1, 2, extendPacket9 0x578a⟩,
      ⟨1, 3, extendPacket9 0x408b⟩,
      ⟨2, 3, extendPacket9 0x4c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x3, extendPacket9 0x3, extendPacket9 0x3300⟩,
      ⟨extendPacket9 0x8, extendPacket9 0x4, extendPacket9 0x3300⟩], [
      ⟨0, 1, extendPacket9 0x73c0⟩,
      ⟨0, 2, extendPacket9 0x500a⟩,
      ⟨1, 2, extendPacket9 0x6341⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x2, extendPacket9 0x1a, extendPacket9 0x66⟩,
      ⟨extendPacket9 0xa, extendPacket9 0x1e, extendPacket9 0x66⟩], [
      ⟨1, 2, extendPacket9 0x536⟩,
      ⟨1, 4, extendPacket9 0x780⟩,
      ⟨2, 3, extendPacket9 0x16⟩,
      ⟨2, 4, extendPacket9 0x340⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x1b, extendPacket9 0xf, extendPacket9 0x483⟩,
      ⟨extendPacket9 0x11, extendPacket9 0x11, extendPacket9 0x4141⟩,
      ⟨extendPacket9 0x12, extendPacket9 0x12, extendPacket9 0x4242⟩,
      ⟨extendPacket9 0x39, extendPacket9 0x5, extendPacket9 0x780⟩], [
      ⟨0, 1, extendPacket9 0x1203⟩,
      ⟨0, 2, extendPacket9 0x4149⟩,
      ⟨0, 3, extendPacket9 0x408b⟩,
      ⟨0, 4, extendPacket9 0x4149⟩,
      ⟨1, 2, extendPacket9 0x578a⟩,
      ⟨1, 3, extendPacket9 0x408b⟩,
      ⟨1, 4, extendPacket9 0x43cb⟩,
      ⟨2, 3, extendPacket9 0x4c0⟩]⟩]⟩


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
theorem packet9_ok : packet9.valid 3 993 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 993 ledger0.rates packet9 = true)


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
def block9 : Section.Block 3 993 := ⟨ledger0, packet9, ⟨packet9_ok⟩⟩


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
theorem paid9 : Section.Scores.paid block9 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993
