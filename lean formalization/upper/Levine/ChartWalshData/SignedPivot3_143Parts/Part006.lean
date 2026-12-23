import Levine.ChartWalshData.SignedPivot3_143Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x21], 6, ![
    ⟨extendPacket2 0x12, extendPacket2 0x6662⟩,
    ⟨extendPacket2 0x4, extendPacket2 0x7878⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x6880⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x71, extendPacket2 0x4221⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket2 0x12, extendPacket2 0x1, extendPacket2 0x660⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x2, extendPacket2 0x1860⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x24, extendPacket2 0x1e00⟩], [
      ⟨0, 1, extendPacket2 0x2b60⟩,
      ⟨0, 2, extendPacket2 0x2e28⟩,
      ⟨0, 5, extendPacket2 0x601⟩,
      ⟨1, 2, extendPacket2 0x3921⟩,
      ⟨1, 5, extendPacket2 0x1a83⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x3, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x2, extendPacket2 0x9, extendPacket2 0x660⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x25, extendPacket2 0x1860⟩], [
      ⟨0, 1, extendPacket2 0x2d00⟩,
      ⟨0, 2, extendPacket2 0x2848⟩,
      ⟨0, 3, extendPacket2 0x660⟩,
      ⟨0, 5, extendPacket2 0x61⟩,
      ⟨1, 2, extendPacket2 0x3921⟩,
      ⟨1, 5, extendPacket2 0x1a83⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6, extendPacket2 0xb, extendPacket2 0x618⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x26, extendPacket2 0x198⟩,
      ⟨extendPacket2 0x18, extendPacket2 0x2c, extendPacket2 0x780⟩], [
      ⟨0, 1, extendPacket2 0x2d18⟩,
      ⟨0, 2, extendPacket2 0x2e28⟩,
      ⟨0, 3, extendPacket2 0x328⟩,
      ⟨0, 5, extendPacket2 0x601⟩,
      ⟨1, 2, extendPacket2 0x20b9⟩,
      ⟨1, 3, extendPacket2 0x8bb⟩,
      ⟨1, 5, extendPacket2 0x31b⟩,
      ⟨2, 3, extendPacket2 0x888⟩,
      ⟨3, 5, extendPacket2 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x14, extendPacket2 0xa, extendPacket2 0x6060⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0x27, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x2d, extendPacket2 0x1e0⟩], [
      ⟨0, 1, extendPacket2 0x2b60⟩,
      ⟨0, 2, extendPacket2 0x4849⟩,
      ⟨0, 3, extendPacket2 0x6329⟩,
      ⟨0, 5, extendPacket2 0x6060⟩,
      ⟨1, 2, extendPacket2 0x20a1⟩,
      ⟨1, 3, extendPacket2 0x8a3⟩,
      ⟨1, 5, extendPacket2 0x303⟩,
      ⟨2, 3, extendPacket2 0x888⟩,
      ⟨3, 5, extendPacket2 0x303⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1c, extendPacket2 0x2e, extendPacket2 0x4b0⟩,
      ⟨extendPacket2 0x67, extendPacket2 0x13, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x2f, extendPacket2 0x17, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x1ab0⟩,
      ⟨0, 2, extendPacket2 0x8a3⟩,
      ⟨0, 3, extendPacket2 0x529⟩,
      ⟨0, 4, extendPacket2 0x548⟩,
      ⟨0, 5, extendPacket2 0x1421⟩,
      ⟨1, 2, extendPacket2 0x33⟩,
      ⟨1, 3, extendPacket2 0x890⟩,
      ⟨1, 4, extendPacket2 0xbf2⟩,
      ⟨1, 5, extendPacket2 0x890⟩,
      ⟨2, 3, extendPacket2 0x888⟩,
      ⟨2, 4, extendPacket2 0x8a3⟩,
      ⟨2, 5, extendPacket2 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 143 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 143 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 143 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_143


namespace Levine.ChartWalshPrice.SignedPivot3_143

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

end Levine.ChartWalshPrice.SignedPivot3_143
