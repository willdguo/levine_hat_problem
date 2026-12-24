import Levine.ChartWalshData.SignedPivot4_4081Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4081 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4081


namespace Levine.ChartWalshPrice.SignedPivot4_4081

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

end Levine.ChartWalshPrice.SignedPivot4_4081


namespace Levine.ChartWalshPrice.SignedPivot4_4081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x7e], 7, ![
    ⟨extendPacket2 0xd1, extendPacket2 0x4a41⟩,
    ⟨extendPacket2 0x22, extendPacket2 0x6602⟩,
    ⟨extendPacket2 0xf4, extendPacket2 0x6708⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x1504⟩,
    ⟨extendPacket2 0x50, extendPacket2 0xa10⟩,
    ⟨extendPacket2 0x60, extendPacket2 0xa60⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x6080⟩], [
    ⟨16, [
      ⟨extendPacket2 0xd1, extendPacket2 0x1, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x7, extendPacket2 0x4b4b⟩,
      ⟨extendPacket2 0x56, extendPacket2 0xe, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x19, extendPacket2 0x5500⟩], [
      ⟨0, 1, extendPacket2 0x48db⟩,
      ⟨0, 2, extendPacket2 0x4dd9⟩,
      ⟨0, 3, extendPacket2 0x53b8⟩,
      ⟨1, 2, extendPacket2 0x635⟩,
      ⟨1, 3, extendPacket2 0x1333⟩,
      ⟨1, 4, extendPacket2 0x4485⟩,
      ⟨2, 3, extendPacket2 0x1108⟩,
      ⟨3, 4, extendPacket2 0x1108⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6, extendPacket2 0x1e, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x2b, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x2c, extendPacket2 0x2828⟩], [
      ⟨0, 1, extendPacket2 0x28da⟩,
      ⟨0, 4, extendPacket2 0xa0a⟩,
      ⟨0, 5, extendPacket2 0x48ba⟩,
      ⟨1, 2, extendPacket2 0x208a⟩,
      ⟨1, 4, extendPacket2 0x40e⟩,
      ⟨1, 5, extendPacket2 0x40ea⟩,
      ⟨2, 4, extendPacket2 0x40e⟩,
      ⟨2, 5, extendPacket2 0x23b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4081


namespace Levine.ChartWalshPrice.SignedPivot4_4081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4081 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4081 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4081
