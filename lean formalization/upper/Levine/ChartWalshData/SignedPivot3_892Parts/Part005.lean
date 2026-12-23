import Levine.ChartWalshData.SignedPivot3_892Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x26, 0x3a], 5, ![
    ⟨extendPacket1 0x19, extendPacket1 0x2ac1⟩,
    ⟨extendPacket1 0x3a, extendPacket1 0x1ab2⟩,
    ⟨extendPacket1 0x58, extendPacket1 0x6a94⟩,
    ⟨extendPacket1 0x2c, extendPacket1 0x4b8⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x1500⟩], [
    ⟨16, [
      ⟨extendPacket1 0xf, extendPacket1 0xb, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x14, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x15, extendPacket1 0x505⟩,
      ⟨extendPacket1 0xe, extendPacket1 0x1e, extendPacket1 0x6006⟩], [
      ⟨0, 1, extendPacket1 0x201b⟩,
      ⟨0, 2, extendPacket1 0x8f⟩,
      ⟨0, 3, extendPacket1 0x2513⟩,
      ⟨0, 4, extendPacket1 0x587⟩,
      ⟨1, 2, extendPacket1 0x402e⟩,
      ⟨1, 3, extendPacket1 0x1485⟩,
      ⟨1, 4, extendPacket1 0x1e⟩,
      ⟨2, 3, extendPacket1 0x4526⟩,
      ⟨3, 4, extendPacket1 0x1414⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x19, extendPacket1 0x1, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x41, extendPacket1 0x5, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x16, extendPacket1 0xa, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x23, extendPacket1 0x3, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x6d, extendPacket1 0xd, extendPacket1 0x2d⟩], [
      ⟨0, 1, extendPacket1 0x2a1b⟩,
      ⟨0, 2, extendPacket1 0xd0⟩,
      ⟨0, 3, extendPacket1 0xa8f⟩,
      ⟨1, 2, extendPacket1 0x20a0⟩,
      ⟨1, 3, extendPacket1 0xbb⟩,
      ⟨2, 3, extendPacket1 0x1e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 892 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 892 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 892 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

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

end Levine.ChartWalshPrice.SignedPivot3_892
