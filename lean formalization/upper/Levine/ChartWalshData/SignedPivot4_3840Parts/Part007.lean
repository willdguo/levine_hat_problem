import Levine.ChartWalshData.SignedPivot4_3840Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3840 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3840 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3840 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840


namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xe2, 0x94], 6, ![
    ⟨extendPacket2 0xb1, extendPacket2 0xd01⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0xd0, extendPacket2 0x5d14⟩,
    ⟨extendPacket2 0x22, extendPacket2 0x6602⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x540⟩,
    ⟨extendPacket2 0xa4, extendPacket2 0x2038⟩], [
    ⟨8, [
      ⟨extendPacket2 0xd8, extendPacket2 0x6, extendPacket2 0x2094⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x8, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x15, extendPacket2 0x1414⟩,
      ⟨extendPacket2 0xf2, extendPacket2 0xc, extendPacket2 0x1212⟩,
      ⟨extendPacket2 0xfa, extendPacket2 0xe, extendPacket2 0x4092⟩], [
      ⟨0, 1, extendPacket2 0x1206⟩,
      ⟨0, 2, extendPacket2 0x1c⟩,
      ⟨0, 3, extendPacket2 0x780⟩,
      ⟨1, 2, extendPacket2 0x600c⟩,
      ⟨1, 3, extendPacket2 0x31cb⟩,
      ⟨1, 4, extendPacket2 0x1206⟩,
      ⟨2, 3, extendPacket2 0x780⟩,
      ⟨2, 4, extendPacket2 0x1c⟩,
      ⟨3, 4, extendPacket2 0x780⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x8, extendPacket2 0x2, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x9b, extendPacket2 0xb, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x93, extendPacket2 0x9, extendPacket2 0x303⟩], [
      ⟨0, 1, extendPacket2 0x1c5⟩,
      ⟨0, 3, extendPacket2 0x780⟩,
      ⟨1, 3, extendPacket2 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840
