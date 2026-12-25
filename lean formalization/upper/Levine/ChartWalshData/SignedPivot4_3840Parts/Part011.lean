import Levine.ChartWalshData.SignedPivot4_3840Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_3840

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 3840 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3840 ledger0.rates packet5 = true)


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
def block5 : Section.Block 4 3840 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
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
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0xe2], 7, ![
    ⟨extendPacket6 0x71, extendPacket6 0x5001⟩,
    ⟨extendPacket6 0xa4, extendPacket6 0x2038⟩,
    ⟨extendPacket6 0xc8, extendPacket6 0x2280⟩,
    ⟨extendPacket6 0x10, extendPacket6 0x14⟩,
    ⟨extendPacket6 0x22, extendPacket6 0x6602⟩,
    ⟨extendPacket6 0xa0, extendPacket6 0x5840⟩,
    ⟨extendPacket6 0xc0, extendPacket6 0x5d00⟩], [
    ⟨16, [
      ⟨extendPacket6 0x6c, extendPacket6 0x6, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x61, extendPacket6 0x9, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0xc1, extendPacket6 0x29, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x2a, extendPacket6 0x5028⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x2d, extendPacket6 0x285⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x4b, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x66, extendPacket6 0x78⟩], [
      ⟨0, 1, extendPacket6 0x61fd⟩,
      ⟨0, 2, extendPacket6 0x31cb⟩,
      ⟨0, 3, extendPacket6 0x5002⟩,
      ⟨0, 4, extendPacket6 0x5280⟩,
      ⟨0, 5, extendPacket6 0x940⟩,
      ⟨0, 6, extendPacket6 0x1801⟩,
      ⟨1, 2, extendPacket6 0x282⟩,
      ⟨1, 3, extendPacket6 0x2096⟩,
      ⟨1, 5, extendPacket6 0x1141⟩,
      ⟨2, 3, extendPacket6 0x2096⟩,
      ⟨2, 5, extendPacket6 0x13c3⟩,
      ⟨3, 4, extendPacket6 0x43c1⟩,
      ⟨3, 5, extendPacket6 0x1141⟩,
      ⟨3, 6, extendPacket6 0x1c⟩,
      ⟨4, 5, extendPacket6 0x5500⟩,
      ⟨5, 6, extendPacket6 0x1443⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1d, extendPacket6 0x7, extendPacket6 0x5280⟩,
      ⟨extendPacket6 0xd8, extendPacket6 0xc, extendPacket6 0x2094⟩,
      ⟨extendPacket6 0xd, extendPacket6 0xf, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0x4, extendPacket6 0x22, extendPacket6 0x7878⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x25, extendPacket6 0xa41⟩], [
      ⟨0, 1, extendPacket6 0x61fd⟩,
      ⟨0, 2, extendPacket6 0x7088⟩,
      ⟨0, 3, extendPacket6 0x415f⟩,
      ⟨0, 4, extendPacket6 0x5500⟩,
      ⟨0, 5, extendPacket6 0x1141⟩,
      ⟨0, 6, extendPacket6 0xc42⟩,
      ⟨1, 2, extendPacket6 0x20be⟩,
      ⟨1, 3, extendPacket6 0x20be⟩,
      ⟨1, 4, extendPacket6 0x43c1⟩,
      ⟨1, 5, extendPacket6 0x29fe⟩,
      ⟨2, 3, extendPacket6 0x282⟩,
      ⟨2, 5, extendPacket6 0x940⟩,
      ⟨3, 4, extendPacket6 0x43c1⟩,
      ⟨4, 5, extendPacket6 0x5280⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x22, extendPacket6 0x10, extendPacket6 0x6600⟩,
      ⟨extendPacket6 0xc0, extendPacket6 0x40, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0x15, extendPacket6 0x43, extendPacket6 0x2d00⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x44, extendPacket6 0x1980⟩,
      ⟨extendPacket6 0x70, extendPacket6 0x68, extendPacket6 0x550⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x69, extendPacket6 0x55⟩,
      ⟨extendPacket6 0xa9, extendPacket6 0xd, extendPacket6 0x285⟩], [
      ⟨0, 1, extendPacket6 0x7094⟩,
      ⟨0, 2, extendPacket6 0x43c1⟩,
      ⟨0, 5, extendPacket6 0x4143⟩,
      ⟨0, 6, extendPacket6 0x4d01⟩,
      ⟨1, 2, extendPacket6 0x2214⟩,
      ⟨1, 4, extendPacket6 0x43c1⟩,
      ⟨1, 5, extendPacket6 0x3897⟩,
      ⟨1, 6, extendPacket6 0x2594⟩,
      ⟨2, 3, extendPacket6 0x29e⟩,
      ⟨2, 4, extendPacket6 0x6649⟩,
      ⟨2, 5, extendPacket6 0x3a09⟩,
      ⟨2, 6, extendPacket6 0x780⟩,
      ⟨3, 5, extendPacket6 0x1c⟩,
      ⟨3, 6, extendPacket6 0x51e⟩,
      ⟨4, 5, extendPacket6 0x4a81⟩,
      ⟨4, 6, extendPacket6 0xec0⟩,
      ⟨5, 6, extendPacket6 0x502⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x18, extendPacket6 0x4c, extendPacket6 0x1e00⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0x54, extendPacket6 0x1980⟩,
      ⟨extendPacket6 0x11, extendPacket6 0x61, extendPacket6 0x4141⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0x6e, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0xd5, extendPacket6 0x3, extendPacket6 0x6018⟩,
      ⟨extendPacket6 0xf7, extendPacket6 0x13, extendPacket6 0x1212⟩,
      ⟨extendPacket6 0x3f, extendPacket6 0x17, extendPacket6 0x3003⟩], [
      ⟨0, 1, extendPacket6 0x31cb⟩,
      ⟨0, 2, extendPacket6 0x634b⟩,
      ⟨0, 3, extendPacket6 0x5002⟩,
      ⟨0, 4, extendPacket6 0x1141⟩,
      ⟨0, 5, extendPacket6 0x4143⟩,
      ⟨0, 6, extendPacket6 0x4143⟩,
      ⟨1, 2, extendPacket6 0x208a⟩,
      ⟨1, 3, extendPacket6 0x208a⟩,
      ⟨1, 4, extendPacket6 0x6655⟩,
      ⟨1, 5, extendPacket6 0x31cb⟩,
      ⟨1, 6, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0x208a⟩,
      ⟨2, 4, extendPacket6 0x46c3⟩,
      ⟨2, 5, extendPacket6 0x31cb⟩,
      ⟨2, 6, extendPacket6 0x270a⟩,
      ⟨3, 4, extendPacket6 0x43c1⟩,
      ⟨3, 5, extendPacket6 0x940⟩,
      ⟨4, 6, extendPacket6 0x940⟩,
      ⟨5, 6, extendPacket6 0x502⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3840
