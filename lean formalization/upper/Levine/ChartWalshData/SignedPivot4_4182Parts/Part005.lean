import Levine.ChartWalshData.SignedPivot4_4182Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4182 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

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

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x2e], 7, ![
    ⟨extendPacket2 0x91, extendPacket2 0x4901⟩,
    ⟨extendPacket2 0xe2, extendPacket2 0x7922⟩,
    ⟨extendPacket2 0xf4, extendPacket2 0x6728⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x1e04⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x1c40⟩,
    ⟨extendPacket2 0xd0, extendPacket2 0x1e10⟩,
    ⟨extendPacket2 0xa8, extendPacket2 0x6280⟩], [
    ⟨16, [
      ⟨extendPacket2 0x73, extendPacket2 0x3, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x62, extendPacket2 0x12, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0x25, extendPacket2 0x1d, extendPacket2 0xc21⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x24, extendPacket2 0x7800⟩], [
      ⟨0, 1, extendPacket2 0x7057⟩,
      ⟨0, 2, extendPacket2 0x40a1⟩,
      ⟨0, 3, extendPacket2 0xacb⟩,
      ⟨0, 4, extendPacket2 0x4d8b⟩,
      ⟨0, 5, extendPacket2 0x4a40⟩,
      ⟨1, 2, extendPacket2 0x3e61⟩,
      ⟨1, 4, extendPacket2 0x10b⟩,
      ⟨1, 5, extendPacket2 0x3240⟩,
      ⟨2, 3, extendPacket2 0xc21⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x65, extendPacket2 0x5, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x6, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x22, extendPacket2 0xa, extendPacket2 0x2222⟩], [
      ⟨0, 1, extendPacket2 0x29fc⟩,
      ⟨0, 2, extendPacket2 0x95c⟩,
      ⟨1, 2, extendPacket2 0x21ab⟩,
      ⟨1, 3, extendPacket2 0x208a⟩,
      ⟨2, 3, extendPacket2 0xae1⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xc0, extendPacket2 0x8, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x11, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x17, extendPacket2 0x4b00⟩], [
      ⟨0, 1, extendPacket2 0x58a0⟩,
      ⟨0, 2, extendPacket2 0x48f6⟩,
      ⟨0, 3, extendPacket2 0xbc0⟩,
      ⟨0, 4, extendPacket2 0xd00⟩,
      ⟨1, 2, extendPacket2 0xd00⟩,
      ⟨1, 3, extendPacket2 0x13c1⟩,
      ⟨1, 4, extendPacket2 0x1501⟩,
      ⟨2, 3, extendPacket2 0x6c0⟩,
      ⟨2, 4, extendPacket2 0xe97⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182


namespace Levine.ChartWalshPrice.SignedPivot4_4182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4182 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4182 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4182
