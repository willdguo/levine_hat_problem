import Levine.ChartWalshData.SignedPivot3_165Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_165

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
    ⟨extendPacket3 0x63, extendPacket3 0x3e43⟩,
    ⟨extendPacket3 0x64, extendPacket3 0x7508⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x4⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x150⟩,
    ⟨extendPacket3 0x40, extendPacket3 0xc20⟩], [
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x2c, extendPacket3 0x26, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x31, extendPacket3 0x330⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x32, extendPacket3 0x1818⟩], [
      ⟨0, 1, extendPacket3 0x1e00⟩,
      ⟨0, 2, extendPacket3 0x1e00⟩,
      ⟨0, 4, extendPacket3 0x1f98⟩,
      ⟨0, 5, extendPacket3 0x1828⟩,
      ⟨1, 2, extendPacket3 0x198⟩,
      ⟨1, 4, extendPacket3 0x198⟩,
      ⟨1, 5, extendPacket3 0x531⟩,
      ⟨2, 5, extendPacket3 0x4a9⟩,
      ⟨4, 5, extendPacket3 0x4a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7, extendPacket3 0x3, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x7, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x7b0⟩,
      ⟨0, 2, extendPacket3 0x563⟩,
      ⟨1, 2, extendPacket3 0x628⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x17, extendPacket3 0xb, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0xf, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x7b0⟩,
      ⟨0, 2, extendPacket3 0x563⟩,
      ⟨1, 2, extendPacket3 0x628⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_165


namespace Levine.ChartWalshPrice.SignedPivot3_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 165 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 165 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_165


namespace Levine.ChartWalshPrice.SignedPivot3_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 165 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_165


namespace Levine.ChartWalshPrice.SignedPivot3_165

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

end Levine.ChartWalshPrice.SignedPivot3_165
