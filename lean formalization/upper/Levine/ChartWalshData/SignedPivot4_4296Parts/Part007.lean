import Levine.ChartWalshData.SignedPivot4_4296Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 4296 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4296 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 4296 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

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

end Levine.ChartWalshPrice.SignedPivot4_4296


namespace Levine.ChartWalshPrice.SignedPivot4_4296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x1e], 7, ![
    ⟨extendPacket4 0x39, extendPacket4 0x2b81⟩,
    ⟨extendPacket4 0x8a, extendPacket4 0x982⟩,
    ⟨extendPacket4 0x94, extendPacket4 0x6808⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x504⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x140⟩,
    ⟨extendPacket4 0x78, extendPacket4 0x7a90⟩,
    ⟨extendPacket4 0xc0, extendPacket4 0x1420⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1e, extendPacket4 0x6, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x27, extendPacket4 0x7, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x11, extendPacket4 0x2a80⟩], [
      ⟨0, 1, extendPacket4 0x282⟩,
      ⟨0, 2, extendPacket4 0x2208⟩,
      ⟨0, 4, extendPacket4 0x2a80⟩,
      ⟨1, 2, extendPacket4 0x2891⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x41, extendPacket4 0x21, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0xcb, extendPacket4 0x23, extendPacket4 0x891⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x28, extendPacket4 0x1980⟩], [
      ⟨0, 1, extendPacket4 0x2019⟩,
      ⟨0, 2, extendPacket4 0x4890⟩,
      ⟨0, 3, extendPacket4 0xd78⟩,
      ⟨0, 5, extendPacket4 0x41cc⟩,
      ⟨0, 6, extendPacket4 0x1414⟩,
      ⟨1, 2, extendPacket4 0x2891⟩,
      ⟨1, 5, extendPacket4 0x1d4⟩,
      ⟨3, 5, extendPacket4 0x10a3⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7, extendPacket4 0x17, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x2e, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x1, extendPacket4 0x39, extendPacket4 0x55⟩], [
      ⟨0, 1, extendPacket4 0x93⟩,
      ⟨0, 2, extendPacket4 0x81b⟩,
      ⟨0, 3, extendPacket4 0xc3f⟩,
      ⟨0, 4, extendPacket4 0x888⟩,
      ⟨0, 5, extendPacket4 0x19ff⟩,
      ⟨0, 6, extendPacket4 0x1414⟩,
      ⟨1, 3, extendPacket4 0x147⟩,
      ⟨1, 4, extendPacket4 0x147⟩,
      ⟨1, 5, extendPacket4 0x93⟩,
      ⟨2, 3, extendPacket4 0x95c⟩,
      ⟨2, 4, extendPacket4 0x95c⟩,
      ⟨2, 5, extendPacket4 0x81b⟩,
      ⟨3, 4, extendPacket4 0x147⟩,
      ⟨4, 5, extendPacket4 0x1d4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4296
