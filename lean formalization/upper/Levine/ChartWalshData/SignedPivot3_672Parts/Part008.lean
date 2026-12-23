import Levine.ChartWalshData.SignedPivot3_672Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_672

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

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x6], 6, ![
    ⟨extendPacket4 0x51, extendPacket4 0x7701⟩,
    ⟨extendPacket4 0x16, extendPacket4 0x1e0a⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x14⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x2320⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x2240⟩], [
    ⟨16, [
      ⟨extendPacket4 0x6, extendPacket4 0xa, extendPacket4 0x606⟩,
      ⟨extendPacket4 0xe, extendPacket4 0xe, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x29, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x2d, extendPacket4 0x285⟩], [
      ⟨0, 1, extendPacket4 0x2720⟩,
      ⟨0, 2, extendPacket4 0x1a1⟩,
      ⟨1, 2, extendPacket4 0x2e3⟩,
      ⟨1, 5, extendPacket4 0x2681⟩,
      ⟨2, 5, extendPacket4 0x1a1⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8, extendPacket4 0x4, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x23, extendPacket4 0x303⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x27, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x2720⟩,
      ⟨0, 2, extendPacket4 0x1a1⟩,
      ⟨1, 2, extendPacket4 0x2e3⟩,
      ⟨1, 5, extendPacket4 0x2681⟩,
      ⟨2, 5, extendPacket4 0x1a1⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x18, extendPacket4 0xc, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x2b, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x2f, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x2720⟩,
      ⟨0, 2, extendPacket4 0x1a1⟩,
      ⟨1, 2, extendPacket4 0x2e3⟩,
      ⟨1, 5, extendPacket4 0x2681⟩,
      ⟨2, 5, extendPacket4 0x1a1⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x16, extendPacket4 0x2, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x6, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x51, extendPacket4 0x1, extendPacket4 0x3300⟩,
      ⟨extendPacket4 0x47, extendPacket4 0x3, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x4f, extendPacket4 0x7, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x38e0⟩,
      ⟨0, 2, extendPacket4 0x67a1⟩,
      ⟨1, 2, extendPacket4 0x342⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 672 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 672 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 672 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672
