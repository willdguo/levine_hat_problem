import Levine.ChartWalshData.SignedPivot4_3840Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3840 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3840 ledger0.rates packet2 = true)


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
def block2 : Section.Block 4 3840 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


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
theorem paid2 : Section.Scores.paid block2 = true :=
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
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x21], 7, ![
    ⟨extendPacket3 0x82, extendPacket3 0x3e42⟩,
    ⟨extendPacket3 0x94, extendPacket3 0x2048⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x2280⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x5824⟩,
    ⟨extendPacket3 0x71, extendPacket3 0x5001⟩,
    ⟨extendPacket3 0x90, extendPacket3 0x5830⟩,
    ⟨extendPacket3 0xc0, extendPacket3 0x5d00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x16, extendPacket3 0x3, extendPacket3 0x1e00⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x9, extendPacket3 0x2424⟩,
      ⟨extendPacket3 0x90, extendPacket3 0x20, extendPacket3 0x4830⟩,
      ⟨extendPacket3 0xd8, extendPacket3 0x2c, extendPacket3 0x2094⟩,
      ⟨extendPacket3 0xc0, extendPacket3 0x40, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x44, extendPacket3 0x780⟩], [
      ⟨0, 1, extendPacket3 0x1f81⟩,
      ⟨0, 2, extendPacket3 0x2208⟩,
      ⟨0, 3, extendPacket3 0x7b4⟩,
      ⟨0, 5, extendPacket3 0x2208⟩,
      ⟨0, 6, extendPacket3 0x1801⟩,
      ⟨2, 3, extendPacket3 0x2b6⟩,
      ⟨2, 5, extendPacket3 0x2b6⟩,
      ⟨2, 6, extendPacket3 0x780⟩,
      ⟨3, 5, extendPacket3 0x4837⟩,
      ⟨3, 6, extendPacket3 0x4803⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x14, extendPacket3 0xa, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x21, extendPacket3 0x6600⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x22, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x2b, extendPacket3 0x1e1e⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x4d, extendPacket3 0x1806⟩], [
      ⟨0, 1, extendPacket3 0x3f0b⟩,
      ⟨0, 2, extendPacket3 0x1117⟩,
      ⟨0, 3, extendPacket3 0x2208⟩,
      ⟨0, 5, extendPacket3 0x31d7⟩,
      ⟨0, 6, extendPacket3 0x5002⟩,
      ⟨1, 3, extendPacket3 0x415f⟩,
      ⟨2, 3, extendPacket3 0x916⟩,
      ⟨3, 5, extendPacket3 0x4837⟩,
      ⟨3, 6, extendPacket3 0xc14⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xd6, extendPacket3 0x43, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x47, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x65, extendPacket3 0x1122⟩,
      ⟨extendPacket3 0x18, extendPacket3 0x6c, extendPacket3 0x3480⟩,
      ⟨extendPacket3 0xca, extendPacket3 0xd, extendPacket3 0x4422⟩], [
      ⟨0, 1, extendPacket3 0xc14⟩,
      ⟨0, 2, extendPacket3 0x2c9e⟩,
      ⟨0, 3, extendPacket3 0x7e2a⟩,
      ⟨0, 5, extendPacket3 0x2b2a⟩,
      ⟨0, 6, extendPacket3 0x4417⟩,
      ⟨1, 2, extendPacket3 0x208a⟩,
      ⟨1, 3, extendPacket3 0x4803⟩,
      ⟨1, 6, extendPacket3 0x502⟩,
      ⟨2, 3, extendPacket3 0x4a81⟩,
      ⟨2, 5, extendPacket3 0x282⟩,
      ⟨2, 6, extendPacket3 0x502⟩,
      ⟨3, 5, extendPacket3 0x922⟩,
      ⟨3, 6, extendPacket3 0x4423⟩,
      ⟨5, 6, extendPacket3 0x502⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x1c, extendPacket3 0x4e, extendPacket3 0x660⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x66, extendPacket3 0x78⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x6f, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x96, extendPacket3 0xb, extendPacket3 0x606⟩], [
      ⟨0, 1, extendPacket3 0x2208⟩,
      ⟨0, 2, extendPacket3 0x2e56⟩,
      ⟨0, 3, extendPacket3 0xc20⟩,
      ⟨0, 5, extendPacket3 0x7e⟩,
      ⟨0, 6, extendPacket3 0xe96⟩,
      ⟨1, 2, extendPacket3 0x2242⟩,
      ⟨1, 3, extendPacket3 0x4a⟩,
      ⟨2, 3, extendPacket3 0x916⟩,
      ⟨3, 5, extendPacket3 0x34⟩,
      ⟨3, 6, extendPacket3 0xc14⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xde, extendPacket3 0x7, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0xdc, extendPacket3 0xe, extendPacket3 0x408c⟩,
      ⟨extendPacket3 0x5e, extendPacket3 0xf, extendPacket3 0x6006⟩], [
      ⟨0, 1, extendPacket3 0x2208⟩,
      ⟨0, 2, extendPacket3 0x20c0⟩,
      ⟨0, 3, extendPacket3 0x6357⟩,
      ⟨1, 2, extendPacket3 0x2242⟩,
      ⟨1, 3, extendPacket3 0x4a⟩,
      ⟨2, 3, extendPacket3 0x282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840
