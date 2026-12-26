import Levine.ChartWalshData.SignedPivot5_1939Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_1939

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1939 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0xb800b800530072], 3, ![
    ⟨extendPacket0 0x1000100030001, extendPacket0 0x5555555533335555⟩,
    ⟨extendPacket0 0x4000400410008, extendPacket0 0x7878787854457f80⟩,
    ⟨extendPacket0 0x18001800800012, extendPacket0 0x7f847f8414106662⟩], [
    ⟨16, [
      ⟨extendPacket0 0x4000400030008, extendPacket0 0x2000200010002, extendPacket0 0x6060606000337800⟩,
      ⟨extendPacket0 0x5000500410013, extendPacket0 0x3000300020005, extendPacket0 0xc210c2144443003⟩,
      ⟨extendPacket0 0x1800180042001b, extendPacket0 0x4000400030007, extendPacket0 0x1e001e0044224803⟩,
      ⟨extendPacket0 0x19001900c10008, extendPacket0 0x5000500060002, extendPacket0 0x20c120c100550000⟩,
      ⟨extendPacket0 0x1d001d00030008, extendPacket0 0x7000700010002, extendPacket0 0x5280528000000000⟩], [
      ⟨0, 1, extendPacket0 0x2c672c6754ab7e01⟩,
      ⟨0, 2, extendPacket0 0x5603560350541688⟩,
      ⟨1, 2, extendPacket0 0x3ac53ac510df6c16⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1939
