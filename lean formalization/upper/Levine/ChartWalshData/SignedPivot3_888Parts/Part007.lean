import Levine.ChartWalshData.SignedPivot3_888Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x3], 6, ![
    ⟨extendPacket3 0x3, extendPacket3 0x3333⟩,
    ⟨extendPacket3 0x24, extendPacket3 0x7b38⟩,
    ⟨extendPacket3 0x48, extendPacket3 0x6b80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x14⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x340⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket3 0x3, extendPacket3 0x1, extendPacket3 0x33⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x13, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x4c, extendPacket3 0x16, extendPacket3 0x78⟩], [
      ⟨0, 1, extendPacket3 0x8bf⟩,
      ⟨0, 2, extendPacket3 0x968⟩,
      ⟨0, 4, extendPacket3 0x1e3⟩,
      ⟨1, 2, extendPacket3 0x1d⟩,
      ⟨1, 4, extendPacket3 0x895⟩,
      ⟨2, 4, extendPacket3 0x941⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4b, extendPacket3 0x5, extendPacket3 0x33⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x12, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x4f, extendPacket3 0x17, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x8bf⟩,
      ⟨0, 2, extendPacket3 0x968⟩,
      ⟨0, 4, extendPacket3 0x1e3⟩,
      ⟨1, 2, extendPacket3 0x1d⟩,
      ⟨1, 4, extendPacket3 0x895⟩,
      ⟨2, 4, extendPacket3 0x941⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x17, extendPacket3 0x1b, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x43, extendPacket3 0x21, extendPacket3 0x33⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x36, extendPacket3 0x78⟩], [
      ⟨0, 1, extendPacket3 0x8bf⟩,
      ⟨0, 2, extendPacket3 0x968⟩,
      ⟨0, 3, extendPacket3 0x1e3⟩,
      ⟨0, 4, extendPacket3 0x1e3⟩,
      ⟨0, 5, extendPacket3 0x1d7⟩,
      ⟨1, 2, extendPacket3 0x1d⟩,
      ⟨1, 3, extendPacket3 0x29⟩,
      ⟨1, 4, extendPacket3 0x895⟩,
      ⟨1, 5, extendPacket3 0x1d⟩,
      ⟨2, 4, extendPacket3 0x941⟩,
      ⟨3, 4, extendPacket3 0x1c9⟩,
      ⟨4, 5, extendPacket3 0x1c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x27, extendPacket3 0x3, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x1a, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x37, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x4088⟩,
      ⟨0, 2, extendPacket3 0x95f⟩,
      ⟨0, 3, extendPacket3 0x1e0⟩,
      ⟨0, 4, extendPacket3 0x1d7⟩,
      ⟨0, 5, extendPacket3 0x1d7⟩,
      ⟨1, 2, extendPacket3 0x1d⟩,
      ⟨1, 3, extendPacket3 0x4829⟩,
      ⟨1, 4, extendPacket3 0x4095⟩,
      ⟨1, 5, extendPacket3 0x1d⟩,
      ⟨2, 4, extendPacket3 0x941⟩,
      ⟨3, 4, extendPacket3 0x1c9⟩,
      ⟨4, 5, extendPacket3 0x1c9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 888 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 888 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 888 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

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

end Levine.ChartWalshPrice.SignedPivot3_888
