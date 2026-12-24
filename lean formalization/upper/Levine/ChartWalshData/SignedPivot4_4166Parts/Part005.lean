import Levine.ChartWalshData.SignedPivot4_4166Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4166 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4166 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4166 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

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

end Levine.ChartWalshPrice.SignedPivot4_4166


namespace Levine.ChartWalshPrice.SignedPivot4_4166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xae], 7, ![
    ⟨extendPacket2 0x39, extendPacket2 0x2b81⟩,
    ⟨extendPacket2 0xea, extendPacket2 0xa82⟩,
    ⟨extendPacket2 0xfc, extendPacket2 0x1488⟩,
    ⟨extendPacket2 0x68, extendPacket2 0x7c84⟩,
    ⟨extendPacket2 0x28, extendPacket2 0x7ec0⟩,
    ⟨extendPacket2 0x78, extendPacket2 0x7c90⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x1120⟩], [
    ⟨16, [
      ⟨extendPacket2 0x68, extendPacket2 0x8, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0x28, extendPacket2 0x10, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x11, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0xaa, extendPacket2 0x1a, extendPacket2 0x8c4⟩,
      ⟨extendPacket2 0x29, extendPacket2 0x29, extendPacket2 0xa14⟩,
      ⟨extendPacket2 0x69, extendPacket2 0x31, extendPacket2 0x891⟩], [
      ⟨0, 1, extendPacket2 0x888⟩,
      ⟨0, 2, extendPacket2 0x12e0⟩,
      ⟨0, 3, extendPacket2 0x24d6⟩,
      ⟨0, 4, extendPacket2 0x2ec2⟩,
      ⟨0, 5, extendPacket2 0x483⟩,
      ⟨1, 2, extendPacket2 0x6c0⟩,
      ⟨1, 3, extendPacket2 0x29c⟩,
      ⟨1, 4, extendPacket2 0x45c⟩,
      ⟨2, 3, extendPacket2 0x1420⟩,
      ⟨2, 4, extendPacket2 0x1420⟩,
      ⟨3, 4, extendPacket2 0xdf⟩,
      ⟨3, 5, extendPacket2 0xdf⟩,
      ⟨4, 5, extendPacket2 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x6, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0x7, extendPacket2 0x140a⟩], [
      ⟨0, 1, extendPacket2 0x208a⟩,
      ⟨0, 2, extendPacket2 0x107c⟩,
      ⟨0, 3, extendPacket2 0x6c0⟩,
      ⟨1, 3, extendPacket2 0x22c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7, extendPacket2 0x17, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0x6f, extendPacket2 0x1f, extendPacket2 0x4b⟩], [
      ⟨0, 2, extendPacket2 0xcd4⟩,
      ⟨0, 3, extendPacket2 0x483⟩,
      ⟨1, 3, extendPacket2 0x243⟩,
      ⟨2, 3, extendPacket2 0x888⟩,
      ⟨3, 4, extendPacket2 0x243⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4166
