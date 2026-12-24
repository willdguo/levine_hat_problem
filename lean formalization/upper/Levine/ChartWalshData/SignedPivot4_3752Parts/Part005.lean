import Levine.ChartWalshData.SignedPivot4_3752Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3752 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3752 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3752 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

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

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0xee], 7, ![
    ⟨extendPacket2 0xd1, extendPacket2 0x4141⟩,
    ⟨extendPacket2 0xe2, extendPacket2 0x7202⟩,
    ⟨extendPacket2 0x34, extendPacket2 0x7808⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x7a84⟩,
    ⟨extendPacket2 0x58, extendPacket2 0x7a90⟩,
    ⟨extendPacket2 0xa0, extendPacket2 0x1160⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket2 0x34, extendPacket2 0x4, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x93, extendPacket2 0x23, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x45, extendPacket2 0x25, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x41, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x42, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0xc7, extendPacket2 0x47, extendPacket2 0x303⟩,
      ⟨extendPacket2 0xca, extendPacket2 0x6a, extendPacket2 0x1e0⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x6c, extendPacket2 0x2a8⟩], [
      ⟨0, 1, extendPacket2 0x5421⟩,
      ⟨0, 2, extendPacket2 0x5d7d⟩,
      ⟨0, 3, extendPacket2 0x140⟩,
      ⟨0, 5, extendPacket2 0x140⟩,
      ⟨0, 6, extendPacket2 0x143e⟩,
      ⟨1, 2, extendPacket2 0x1c22⟩,
      ⟨1, 3, extendPacket2 0x1ea0⟩,
      ⟨1, 5, extendPacket2 0x145f⟩,
      ⟨1, 6, extendPacket2 0x5637⟩,
      ⟨2, 3, extendPacket2 0x14aa⟩,
      ⟨2, 5, extendPacket2 0x1c43⟩,
      ⟨2, 6, extendPacket2 0x201e⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xd1, extendPacket2 0x1, extendPacket2 0x4141⟩,
      ⟨extendPacket2 0xc1, extendPacket2 0x19, extendPacket2 0x55⟩,
      ⟨extendPacket2 0xc6, extendPacket2 0x1e, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x35, extendPacket2 0x4209⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x59, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x5e, extendPacket2 0x606⟩], [
      ⟨0, 1, extendPacket2 0x4268⟩,
      ⟨0, 2, extendPacket2 0x145f⟩,
      ⟨0, 3, extendPacket2 0x140⟩,
      ⟨0, 4, extendPacket2 0x415f⟩,
      ⟨0, 5, extendPacket2 0x401f⟩,
      ⟨0, 6, extendPacket2 0x151f⟩,
      ⟨1, 2, extendPacket2 0x5c3d⟩,
      ⟨1, 3, extendPacket2 0x1ea0⟩,
      ⟨1, 4, extendPacket2 0x94⟩,
      ⟨1, 5, extendPacket2 0x1649⟩,
      ⟨1, 6, extendPacket2 0x3636⟩,
      ⟨2, 3, extendPacket2 0x14aa⟩,
      ⟨2, 4, extendPacket2 0x94⟩,
      ⟨2, 5, extendPacket2 0x145f⟩,
      ⟨2, 6, extendPacket2 0x3420⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xd6, extendPacket2 0x6, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x1f, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x32, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0xcb, extendPacket2 0x33, extendPacket2 0x33⟩,
      ⟨extendPacket2 0xcc, extendPacket2 0x34, extendPacket2 0x198⟩], [
      ⟨0, 1, extendPacket2 0x5500⟩,
      ⟨0, 2, extendPacket2 0x5421⟩,
      ⟨0, 3, extendPacket2 0x3a3⟩,
      ⟨0, 4, extendPacket2 0x94⟩,
      ⟨0, 5, extendPacket2 0x121⟩,
      ⟨1, 2, extendPacket2 0x4209⟩,
      ⟨1, 3, extendPacket2 0x282⟩,
      ⟨1, 4, extendPacket2 0x216⟩,
      ⟨2, 3, extendPacket2 0x282⟩,
      ⟨2, 4, extendPacket2 0x81c⟩,
      ⟨2, 5, extendPacket2 0x81c⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7, extendPacket2 0x7, extendPacket2 0x303⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x2a, extendPacket2 0x186⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x2d, extendPacket2 0x285⟩], [
      ⟨0, 1, extendPacket2 0x401f⟩,
      ⟨0, 2, extendPacket2 0x5500⟩,
      ⟨0, 3, extendPacket2 0x1b5⟩,
      ⟨0, 5, extendPacket2 0x151f⟩,
      ⟨1, 2, extendPacket2 0x4803⟩,
      ⟨1, 3, extendPacket2 0xa9e⟩,
      ⟨1, 5, extendPacket2 0x216⟩,
      ⟨2, 3, extendPacket2 0x94⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752
