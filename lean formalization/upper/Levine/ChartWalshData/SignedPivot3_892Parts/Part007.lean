import Levine.ChartWalshData.SignedPivot3_892Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x42], 6, ![
    ⟨extendPacket3 0x31, extendPacket3 0x5601⟩,
    ⟨extendPacket3 0x24, extendPacket3 0x7b38⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x14⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x340⟩,
    ⟨extendPacket3 0x72, extendPacket3 0x7032⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2c, extendPacket3 0x6, extendPacket3 0x4b0⟩,
      ⟨extendPacket3 0xd, extendPacket3 0xf, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x11, extendPacket3 0x11, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x12, extendPacket3 0x78⟩], [
      ⟨0, 1, extendPacket3 0x108b⟩,
      ⟨0, 2, extendPacket3 0x16c3⟩,
      ⟨0, 3, extendPacket3 0x108b⟩,
      ⟨0, 4, extendPacket3 0x16c3⟩,
      ⟨1, 2, extendPacket3 0x67c⟩,
      ⟨1, 3, extendPacket3 0x1c8⟩,
      ⟨1, 4, extendPacket3 0x2fd⟩,
      ⟨2, 3, extendPacket3 0x1c8⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1d, extendPacket3 0x7, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x5, extendPacket3 0xb, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x18, extendPacket3 0xc, extendPacket3 0x2a80⟩], [
      ⟨0, 1, extendPacket3 0x2f82⟩,
      ⟨0, 2, extendPacket3 0x1c8⟩,
      ⟨1, 2, extendPacket3 0x2ca9⟩,
      ⟨1, 3, extendPacket3 0x32b⟩,
      ⟨2, 3, extendPacket3 0x1c8⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x19, extendPacket3 0x15, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x16, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x1a, extendPacket3 0x2828⟩], [
      ⟨0, 1, extendPacket3 0x2f82⟩,
      ⟨0, 2, extendPacket3 0x1c8⟩,
      ⟨1, 2, extendPacket3 0x2ca9⟩,
      ⟨1, 3, extendPacket3 0x2828⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x15, extendPacket3 0x3, extendPacket3 0x2d00⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x2d00⟩], [
      ⟨0, 1, extendPacket3 0x2f82⟩,
      ⟨0, 2, extendPacket3 0x648⟩,
      ⟨1, 2, extendPacket3 0x2b03⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1, extendPacket3 0x19, extendPacket3 0x55⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x1d, extendPacket3 0x55⟩], [
      ⟨0, 2, extendPacket3 0x301⟩,
      ⟨0, 4, extendPacket3 0x780⟩,
      ⟨1, 2, extendPacket3 0x301⟩,
      ⟨1, 4, extendPacket3 0x301⟩,
      ⟨2, 3, extendPacket3 0x1e⟩,
      ⟨2, 4, extendPacket3 0x549⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 892 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 892 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 892 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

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

end Levine.ChartWalshPrice.SignedPivot3_892
