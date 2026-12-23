import Levine.ChartWalshData.SignedPivot4_165Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 165 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_165


namespace Levine.ChartWalshPrice.SignedPivot4_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_165


namespace Levine.ChartWalshPrice.SignedPivot4_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x8f004c], 7, ![
    ⟨extendPacket1 0xb100b1, extendPacket1 0x53015301⟩,
    ⟨extendPacket1 0x5a005a, extendPacket1 0x18821882⟩,
    ⟨extendPacket1 0x6c0064, extendPacket1 0x6887908⟩,
    ⟨extendPacket1 0x100010, extendPacket1 0x40004⟩,
    ⟨extendPacket1 0x200020, extendPacket1 0x100010⟩,
    ⟨extendPacket1 0xc800c8, extendPacket1 0x78a078a0⟩,
    ⟨extendPacket1 0x880080, extendPacket1 0x79c00640⟩], [
    ⟨16, [
      ⟨extendPacket1 0x36003e, extendPacket1 0x60006, extendPacket1 0x1e006180⟩,
      ⟨extendPacket1 0x230023, extendPacket1 0x230023, extendPacket1 0x30032121⟩,
      ⟨extendPacket1 0x39001d, extendPacket1 0x410025, extendPacket1 0x2a8040a1⟩,
      ⟨extendPacket1 0xf003e, extendPacket1 0x470006, extendPacket1 0x4830000⟩], [
      ⟨0, 1, extendPacket1 0xbc051a9⟩,
      ⟨0, 2, extendPacket1 0x17232121⟩,
      ⟨0, 5, extendPacket1 0x10895002⟩,
      ⟨0, 6, extendPacket1 0x2090000⟩,
      ⟨1, 2, extendPacket1 0x8622121⟩,
      ⟨1, 5, extendPacket1 0x208a30a1⟩,
      ⟨1, 6, extendPacket1 0x9230000⟩,
      ⟨2, 5, extendPacket1 0x2121⟩,
      ⟨2, 6, extendPacket1 0x5a30000⟩,
      ⟨5, 6, extendPacket1 0x208a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x26002e, extendPacket1 0xe000e, extendPacket1 0xa0a208a⟩,
      ⟨extendPacket1 0x150033, extendPacket1 0x25002b, extendPacket1 0x24092222⟩,
      ⟨extendPacket1 0x29000d, extendPacket1 0x49002d, extendPacket1 0x2a8002a8⟩,
      ⟨extendPacket1 0x1f002e, extendPacket1 0x4f000e, extendPacket1 0x4830000⟩], [
      ⟨0, 1, extendPacket1 0x9231ae2⟩,
      ⟨0, 2, extendPacket1 0x3483a68⟩,
      ⟨0, 3, extendPacket1 0x10630000⟩,
      ⟨0, 5, extendPacket1 0x2090000⟩,
      ⟨0, 6, extendPacket1 0x2090000⟩,
      ⟨1, 2, extendPacket1 0xe89102b⟩,
      ⟨1, 3, extendPacket1 0x10890000⟩,
      ⟨1, 5, extendPacket1 0xa2⟩,
      ⟨1, 6, extendPacket1 0x9230000⟩,
      ⟨2, 3, extendPacket1 0x4080000⟩,
      ⟨2, 5, extendPacket1 0x268b2028⟩,
      ⟨2, 6, extendPacket1 0x5a30000⟩,
      ⟨3, 5, extendPacket1 0x208a0000⟩,
      ⟨5, 6, extendPacket1 0x208a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_165


namespace Levine.ChartWalshPrice.SignedPivot4_165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 165 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 165 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_165
