import Levine.ChartWalshData.SignedPivot4_2593Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_2593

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

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0xff002d], 7, ![
    ⟨extendPacket4 0x7100aa, extendPacket4 0x50013082⟩,
    ⟨extendPacket4 0xaa0071, extendPacket4 0x30825001⟩,
    ⟨extendPacket4 0xb400b4, extendPacket4 0x51085108⟩,
    ⟨extendPacket4 0x480040, extendPacket4 0x7a840504⟩,
    ⟨extendPacket4 0x500050, extendPacket4 0x5100510⟩,
    ⟨extendPacket4 0x600068, extendPacket4 0x5407ac0⟩,
    ⟨extendPacket4 0x880080, extendPacket4 0x56a02920⟩], [
    ⟨16, [
      ⟨extendPacket4 0x210031, extendPacket4 0x11000a, extendPacket4 0x11110505⟩,
      ⟨extendPacket4 0x3f002f, extendPacket4 0x17000f, extendPacket4 0x10890483⟩,
      ⟨extendPacket4 0x180028, extendPacket4 0x180028, extendPacket4 0x19801980⟩,
      ⟨extendPacket4 0x60036, extendPacket4 0x1e002d, extendPacket4 0x18181806⟩], [
      ⟨0, 1, extendPacket4 0x1089104b⟩,
      ⟨0, 2, extendPacket4 0x102f0000⟩,
      ⟨0, 3, extendPacket4 0x414⟩,
      ⟨0, 4, extendPacket4 0x1580000⟩,
      ⟨0, 5, extendPacket4 0x8a2⟩,
      ⟨1, 2, extendPacket4 0x41751177⟩,
      ⟨1, 3, extendPacket4 0x58a0013c⟩,
      ⟨1, 4, extendPacket4 0x1580000⟩,
      ⟨1, 5, extendPacket4 0x8a2⟩,
      ⟨1, 6, extendPacket4 0x95c⟩,
      ⟨2, 3, extendPacket4 0x182b0414⟩,
      ⟨2, 4, extendPacket4 0x4700000⟩,
      ⟨2, 5, extendPacket4 0x8a2⟩,
      ⟨2, 6, extendPacket4 0x4d60000⟩,
      ⟨3, 4, extendPacket4 0x1580000⟩,
      ⟨3, 5, extendPacket4 0x13c⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1e00c2, extendPacket4 0x60021, extendPacket4 0x61804242⟩,
      ⟨extendPacket4 0x390019, extendPacket4 0x90022, extendPacket4 0x2a800a41⟩,
      ⟨extendPacket4 0x270007, extendPacket4 0xf0027, extendPacket4 0x4b004803⟩], [
      ⟨0, 1, extendPacket4 0x7004408b⟩,
      ⟨0, 2, extendPacket4 0xc2⟩,
      ⟨0, 3, extendPacket4 0x50020000⟩,
      ⟨0, 4, extendPacket4 0x5280000⟩,
      ⟨0, 5, extendPacket4 0x4a69⟩,
      ⟨0, 6, extendPacket4 0x4d60000⟩,
      ⟨1, 2, extendPacket4 0x70044175⟩,
      ⟨1, 3, extendPacket4 0x2a800000⟩,
      ⟨1, 5, extendPacket4 0xae2⟩,
      ⟨1, 6, extendPacket4 0x95c⟩,
      ⟨2, 3, extendPacket4 0x1bf10000⟩,
      ⟨2, 5, extendPacket4 0x8a2⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 2593 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2593 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 2593 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593
