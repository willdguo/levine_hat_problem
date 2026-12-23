import Levine.ChartWalshData.SignedPivot3_1288Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x6f0047], 6, ![
    ⟨extendPacket5 0x190071, extendPacket5 0x2a817c01⟩,
    ⟨extendPacket5 0x420042, extendPacket5 0x4e424e42⟩,
    ⟨extendPacket5 0x540008, extendPacket5 0x50087f80⟩,
    ⟨extendPacket5 0x280020, extendPacket5 0x7ea40124⟩,
    ⟨extendPacket5 0x380030, extendPacket5 0x7ef00170⟩,
    ⟨extendPacket5 0x600054, extendPacket5 0x29005008⟩], [
    ⟨16, [
      ⟨extendPacket5 0x650008, extendPacket5 0xd0004, extendPacket5 0x2d2a80⟩,
      ⟨extendPacket5 0x50059, extendPacket5 0x2d000d, extendPacket5 0x5050285⟩,
      ⟨extendPacket5 0x30005, extendPacket5 0x330029, extendPacket5 0x3302805⟩,
      ⟨extendPacket5 0xc0008, extendPacket5 0x340004, extendPacket5 0x6180000⟩], [
      ⟨0, 1, extendPacket5 0x631c1688⟩,
      ⟨0, 2, extendPacket5 0x4b1e2c81⟩,
      ⟨0, 3, extendPacket5 0xda02802⟩,
      ⟨0, 4, extendPacket5 0x9b60000⟩,
      ⟨0, 5, extendPacket5 0x2172c81⟩,
      ⟨1, 2, extendPacket5 0x1458⟩,
      ⟨1, 3, extendPacket5 0x44080000⟩,
      ⟨1, 4, extendPacket5 0x443c0000⟩,
      ⟨1, 5, extendPacket5 0x631c0601⟩,
      ⟨2, 3, extendPacket5 0x402a02b6⟩,
      ⟨2, 4, extendPacket5 0x401e0066⟩,
      ⟨2, 5, extendPacket5 0x49090316⟩,
      ⟨3, 4, extendPacket5 0xa10000⟩,
      ⟨3, 5, extendPacket5 0x9170194⟩,
      ⟨4, 5, extendPacket5 0x9230000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x190003, extendPacket5 0x10013, extendPacket5 0x2a800033⟩,
      ⟨extendPacket5 0xf000b, extendPacket5 0x70017, extendPacket5 0x20c10033⟩,
      ⟨extendPacket5 0x90003, extendPacket5 0x190013, extendPacket5 0xa410000⟩], [
      ⟨0, 1, extendPacket5 0x21151688⟩,
      ⟨0, 2, extendPacket5 0x23970601⟩,
      ⟨0, 3, extendPacket5 0x9230000⟩,
      ⟨0, 4, extendPacket5 0x9230000⟩,
      ⟨1, 2, extendPacket5 0x245140a⟩,
      ⟨1, 3, extendPacket5 0x2d00000⟩,
      ⟨1, 4, extendPacket5 0x2450000⟩,
      ⟨2, 4, extendPacket5 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x60006, extendPacket5 0x1e003a, extendPacket5 0x1806001e⟩,
      ⟨extendPacket5 0xa000e, extendPacket5 0x2a003e, extendPacket5 0x1806001e⟩], [
      ⟨0, 1, extendPacket5 0x2a804408⟩,
      ⟨0, 2, extendPacket5 0x982140a⟩,
      ⟨0, 3, extendPacket5 0x2820000⟩,
      ⟨0, 4, extendPacket5 0x9820000⟩,
      ⟨0, 5, extendPacket5 0x2825002⟩,
      ⟨1, 2, extendPacket5 0x5002140a⟩,
      ⟨1, 3, extendPacket5 0x12f80000⟩,
      ⟨1, 4, extendPacket5 0x402a0000⟩,
      ⟨1, 5, extendPacket5 0x6a0b5280⟩,
      ⟨2, 3, extendPacket5 0x950034⟩,
      ⟨2, 4, extendPacket5 0x50020034⟩,
      ⟨2, 5, extendPacket5 0x5002120b⟩,
      ⟨3, 4, extendPacket5 0xc70000⟩,
      ⟨3, 5, extendPacket5 0x950000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x4d0071, extendPacket5 0x50001, extendPacket5 0x52807800⟩,
      ⟨extendPacket5 0x160033, extendPacket5 0x60003, extendPacket5 0x1e003003⟩,
      ⟨extendPacket5 0x28003b, extendPacket5 0x80007, extendPacket5 0x4c804803⟩], [
      ⟨0, 1, extendPacket5 0xb006e88⟩,
      ⟨0, 2, extendPacket5 0x59804e09⟩,
      ⟨0, 3, extendPacket5 0x9820000⟩,
      ⟨1, 2, extendPacket5 0x5414140a⟩,
      ⟨1, 3, extendPacket5 0x44080000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x5b0051, extendPacket5 0x30009, extendPacket5 0x24420505⟩,
      ⟨extendPacket5 0x6a0062, extendPacket5 0xa000a, extendPacket5 0x660606⟩,
      ⟨extendPacket5 0x7c0013, extendPacket5 0xc000b, extendPacket5 0x24240303⟩], [
      ⟨0, 1, extendPacket5 0x27460483⟩,
      ⟨0, 2, extendPacket5 0x23020316⟩,
      ⟨0, 3, extendPacket5 0x23020194⟩,
      ⟨1, 2, extendPacket5 0x6010000⟩,
      ⟨1, 3, extendPacket5 0x6670194⟩,
      ⟨2, 3, extendPacket5 0x340000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 1288 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1288 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 1288 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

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

end Levine.ChartWalshPrice.SignedPivot3_1288
