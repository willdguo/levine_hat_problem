import Levine.ChartWalshData.SignedPivot3_1491Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [0x44], 6, ![
    ⟨extendPacket3 0x11, extendPacket3 0x5501⟩,
    ⟨extendPacket3 0x32, extendPacket3 0x6322⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x30, extendPacket3 0x544⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x510⟩,
    ⟨extendPacket3 0x64, extendPacket3 0x5548⟩], [
    ⟨16, [
      ⟨extendPacket3 0xa, extendPacket3 0xe, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x13, extendPacket3 0x33⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x19, extendPacket3 0x55⟩], [
      ⟨0, 1, extendPacket3 0x4bf⟩,
      ⟨0, 3, extendPacket3 0x40c7⟩,
      ⟨0, 4, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x22⟩,
      ⟨1, 3, extendPacket3 0x45e7⟩,
      ⟨1, 4, extendPacket3 0x4136⟩,
      ⟨2, 3, extendPacket3 0x4c⟩,
      ⟨3, 4, extendPacket3 0x19f⟩,
      ⟨4, 5, extendPacket3 0x10c5⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x11, extendPacket3 0x1, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x9, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x45, extendPacket3 0x29, extendPacket3 0x505⟩], [
      ⟨0, 3, extendPacket3 0x445a⟩,
      ⟨0, 5, extendPacket3 0x4d1⟩,
      ⟨3, 5, extendPacket3 0x1116⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x2, extendPacket3 0xa, extendPacket3 0x6600⟩], [
      ⟨0, 1, extendPacket3 0x4114⟩,
      ⟨0, 2, extendPacket3 0x4416⟩,
      ⟨0, 3, extendPacket3 0x502⟩,
      ⟨1, 2, extendPacket3 0x2200⟩,
      ⟨1, 3, extendPacket3 0x6789⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xb, extendPacket3 0x17, extendPacket3 0x891⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x1d, extendPacket3 0x891⟩], [
      ⟨0, 1, extendPacket3 0x49d⟩,
      ⟨0, 3, extendPacket3 0x408b⟩,
      ⟨0, 4, extendPacket3 0x5002⟩,
      ⟨1, 2, extendPacket3 0x880⟩,
      ⟨1, 3, extendPacket3 0x4589⟩,
      ⟨1, 4, extendPacket3 0x4114⟩,
      ⟨2, 3, extendPacket3 0x880⟩,
      ⟨3, 4, extendPacket3 0x1d3⟩,
      ⟨4, 5, extendPacket3 0x10c5⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 1491 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1491 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 1491 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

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

end Levine.ChartWalshPrice.SignedPivot3_1491
