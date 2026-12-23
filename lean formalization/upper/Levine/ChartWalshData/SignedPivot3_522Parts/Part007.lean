import Levine.ChartWalshData.SignedPivot3_522Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x46], 6, ![
    ⟨extendPacket3 0x11, extendPacket3 0x5541⟩,
    ⟨extendPacket3 0x42, extendPacket3 0x6022⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x144⟩,
    ⟨extendPacket3 0x30, extendPacket3 0x150⟩,
    ⟨extendPacket3 0x54, extendPacket3 0x7e28⟩], [
    ⟨16, [
      ⟨extendPacket3 0x11, extendPacket3 0x1, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0x31, extendPacket3 0x9, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x11, extendPacket3 0x4411⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x19, extendPacket3 0x55⟩], [
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨0, 4, extendPacket3 0x4402⟩,
      ⟨3, 4, extendPacket3 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x23, extendPacket3 0x303⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x27, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x25bc⟩,
      ⟨0, 2, extendPacket3 0x2397⟩,
      ⟨0, 5, extendPacket3 0x536⟩,
      ⟨1, 2, extendPacket3 0x2a2⟩,
      ⟨2, 5, extendPacket3 0x2a2⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x18, extendPacket3 0x1c, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x3a, extendPacket3 0x606⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x3e, extendPacket3 0x186⟩], [
      ⟨0, 1, extendPacket3 0x25bc⟩,
      ⟨0, 2, extendPacket3 0x2456⟩,
      ⟨0, 5, extendPacket3 0x536⟩,
      ⟨1, 2, extendPacket3 0x2a2⟩,
      ⟨2, 3, extendPacket3 0x55⟩,
      ⟨2, 5, extendPacket3 0x2a2⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x16, extendPacket3 0x22, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x3b, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x3f, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x4a, extendPacket3 0x6, extendPacket3 0x1980⟩], [
      ⟨0, 1, extendPacket3 0x20a0⟩,
      ⟨0, 2, extendPacket3 0x3797⟩,
      ⟨0, 5, extendPacket3 0x1136⟩,
      ⟨1, 2, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x7c1⟩,
      ⟨2, 4, extendPacket3 0x7c1⟩,
      ⟨2, 5, extendPacket3 0x8a2⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x19, extendPacket3 0x5, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x53, extendPacket3 0x3, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x5b, extendPacket3 0x7, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x28, extendPacket3 0xc, extendPacket3 0x5280⟩], [
      ⟨0, 1, extendPacket3 0x7088⟩,
      ⟨0, 2, extendPacket3 0x328b⟩,
      ⟨0, 3, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x2802⟩,
      ⟨2, 3, extendPacket3 0x288⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 522 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 522 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 522 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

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

end Levine.ChartWalshPrice.SignedPivot3_522
