import Levine.ChartWalshData.SignedPivot3_732Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 732 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 732 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 732 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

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

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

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
    ⟨extendPacket4 0x51, extendPacket4 0x4141⟩,
    ⟨extendPacket4 0x56, extendPacket4 0xa0a⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x6b80⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x164⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x170⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket4 0x8, extendPacket4 0x24, extendPacket4 0x780⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x27, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x39, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x3a, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x2d7⟩,
      ⟨0, 2, extendPacket4 0x2d7⟩,
      ⟨0, 3, extendPacket4 0x40b5⟩,
      ⟨0, 4, extendPacket4 0x1a1⟩,
      ⟨1, 2, extendPacket4 0x282⟩,
      ⟨1, 3, extendPacket4 0x2d7⟩,
      ⟨1, 4, extendPacket4 0x282⟩,
      ⟨2, 3, extendPacket4 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7, extendPacket4 0x3, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x1d, extendPacket4 0x285⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x1e, extendPacket4 0x186⟩], [
      ⟨0, 1, extendPacket4 0x2d7⟩,
      ⟨0, 2, extendPacket4 0x2d7⟩,
      ⟨0, 3, extendPacket4 0x40b5⟩,
      ⟨0, 4, extendPacket4 0x1a1⟩,
      ⟨1, 2, extendPacket4 0x282⟩,
      ⟨1, 3, extendPacket4 0x2d7⟩,
      ⟨1, 4, extendPacket4 0x282⟩,
      ⟨2, 3, extendPacket4 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x17, extendPacket4 0x1b, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x49, extendPacket4 0x3d, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x4e, extendPacket4 0x3e, extendPacket4 0x186⟩], [
      ⟨0, 1, extendPacket4 0x2d7⟩,
      ⟨0, 2, extendPacket4 0x2d7⟩,
      ⟨0, 3, extendPacket4 0x4114⟩,
      ⟨0, 5, extendPacket4 0x195⟩,
      ⟨1, 2, extendPacket4 0x282⟩,
      ⟨1, 3, extendPacket4 0x55⟩,
      ⟨1, 5, extendPacket4 0x282⟩,
      ⟨2, 3, extendPacket4 0x4141⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x51, extendPacket4 0x1, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x4, extendPacket4 0x4b00⟩,
      ⟨extendPacket4 0x68, extendPacket4 0xc, extendPacket4 0x2244⟩,
      ⟨extendPacket4 0x39, extendPacket4 0xd, extendPacket4 0x2805⟩], [
      ⟨0, 1, extendPacket4 0xa00⟩,
      ⟨0, 2, extendPacket4 0x6343⟩,
      ⟨0, 3, extendPacket4 0x55⟩,
      ⟨1, 3, extendPacket4 0xa00⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1e, extendPacket4 0x6, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x3e, extendPacket4 0xe, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x6f, extendPacket4 0xf, extendPacket4 0x210c⟩], [
      ⟨0, 1, extendPacket4 0x288⟩,
      ⟨0, 2, extendPacket4 0x2202⟩,
      ⟨0, 3, extendPacket4 0x4114⟩,
      ⟨1, 3, extendPacket4 0xa⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_732
