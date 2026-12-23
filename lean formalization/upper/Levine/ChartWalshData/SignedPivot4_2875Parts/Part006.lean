import Levine.ChartWalshData.SignedPivot4_2875Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2875 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2875 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2875 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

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

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xb5, 0xe9], 6, ![
    ⟨extendPacket1 0x4a, extendPacket1 0x18c2⟩,
    ⟨extendPacket1 0x19, extendPacket1 0x2ac1⟩,
    ⟨extendPacket1 0xe8, extendPacket1 0x38c4⟩,
    ⟨extendPacket1 0x5c, extendPacket1 0x6c8⟩,
    ⟨extendPacket1 0x70, extendPacket1 0x150⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x4660⟩], [
    ⟨16, [
      ⟨extendPacket1 0x4a, extendPacket1 0x1, extendPacket1 0x10c2⟩,
      ⟨extendPacket1 0x53, extendPacket1 0x3, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x25, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x27, extendPacket1 0x40a1⟩], [
      ⟨0, 1, extendPacket1 0x2a6⟩,
      ⟨0, 2, extendPacket1 0xf0⟩,
      ⟨0, 5, extendPacket1 0x2d9⟩,
      ⟨1, 2, extendPacket1 0x3003⟩,
      ⟨1, 5, extendPacket1 0x6025⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x19, extendPacket1 0x2, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x9, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0xf, extendPacket1 0xb, extendPacket1 0x4b⟩], [
      ⟨0, 1, extendPacket1 0x807⟩,
      ⟨0, 3, extendPacket1 0xa51⟩,
      ⟨1, 3, extendPacket1 0x229⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x14, extendPacket1 0x2c, extendPacket1 0x5028⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x2e, extendPacket1 0x5028⟩], [
      ⟨0, 1, extendPacket1 0x1250⟩,
      ⟨0, 3, extendPacket1 0xa51⟩,
      ⟨1, 3, extendPacket1 0x878⟩,
      ⟨1, 5, extendPacket1 0x4020⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875
