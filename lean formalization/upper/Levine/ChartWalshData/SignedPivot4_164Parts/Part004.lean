import Levine.ChartWalshData.SignedPivot4_164Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 164 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_164


namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_164


namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x41], 7, ![
    ⟨extendPacket1 0x92, extendPacket1 0x6042⟩,
    ⟨extendPacket1 0xa4, extendPacket1 0x7e48⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x4⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x10⟩,
    ⟨extendPacket1 0xf1, extendPacket1 0x5201⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x620⟩], [
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x3480⟩,
      ⟨extendPacket1 0x3e, extendPacket1 0x7, extendPacket1 0x208a⟩,
      ⟨extendPacket1 0x1a, extendPacket1 0x45, extendPacket1 0x10c2⟩,
      ⟨extendPacket1 0x2c, extendPacket1 0x46, extendPacket1 0x4c8⟩], [
      ⟨0, 1, extendPacket1 0x726b⟩,
      ⟨0, 5, extendPacket1 0x4268⟩,
      ⟨0, 6, extendPacket1 0x4a⟩,
      ⟨1, 5, extendPacket1 0x46c0⟩,
      ⟨1, 6, extendPacket1 0x64b⟩,
      ⟨5, 6, extendPacket1 0x1688⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x36, extendPacket1 0x3, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x41, extendPacket1 0x4242⟩,
      ⟨extendPacket1 0x24, extendPacket1 0x42, extendPacket1 0x4848⟩], [
      ⟨0, 1, extendPacket1 0xa6b⟩,
      ⟨0, 5, extendPacket1 0x4268⟩,
      ⟨0, 6, extendPacket1 0x4a⟩,
      ⟨1, 5, extendPacket1 0x46c0⟩,
      ⟨1, 6, extendPacket1 0x184b⟩,
      ⟨5, 6, extendPacket1 0x1688⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_164


namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 164 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 164 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_164
