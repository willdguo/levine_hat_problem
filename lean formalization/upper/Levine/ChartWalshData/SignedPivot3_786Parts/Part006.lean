import Levine.ChartWalshData.SignedPivot3_786Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x30046], 6, ![
    ⟨extendPacket2 0x330011, extendPacket2 0x32435541⟩,
    ⟨extendPacket2 0x540042, extendPacket2 0x12080c02⟩,
    ⟨extendPacket2 0x680008, extendPacket2 0x14807f80⟩,
    ⟨extendPacket2 0x400020, extendPacket2 0x6a640164⟩,
    ⟨extendPacket2 0x500030, extendPacket2 0x6a700170⟩,
    ⟨extendPacket2 0x600054, extendPacket2 0x6b001208⟩], [
    ⟨16, [
      ⟨extendPacket2 0x670011, extendPacket2 0x30001, extendPacket2 0x4b1441⟩,
      ⟨extendPacket2 0xf0008, extendPacket2 0x70004, extendPacket2 0x208a1980⟩,
      ⟨extendPacket2 0x140001, extendPacket2 0xa0019, extendPacket2 0x48480550⟩,
      ⟨extendPacket2 0x70052, extendPacket2 0x23001a, extendPacket2 0x9090c12⟩,
      ⟨extendPacket2 0x8000f, extendPacket2 0x240027, extendPacket2 0x61800483⟩], [
      ⟨0, 1, extendPacket2 0x319c08d7⟩,
      ⟨0, 2, extendPacket2 0x13c21cdd⟩,
      ⟨0, 3, extendPacket2 0x34804e2⟩,
      ⟨0, 4, extendPacket2 0x1f4⟩,
      ⟨0, 5, extendPacket2 0x3b950195⟩,
      ⟨1, 2, extendPacket2 0x10890882⟩,
      ⟨1, 3, extendPacket2 0x420908e3⟩,
      ⟨1, 4, extendPacket2 0x8b6⟩,
      ⟨1, 5, extendPacket2 0x31d0483⟩,
      ⟨2, 3, extendPacket2 0x41410543⟩,
      ⟨2, 5, extendPacket2 0x13940195⟩,
      ⟨3, 5, extendPacket2 0x48000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb0009, extendPacket2 0x15001d, extendPacket2 0x8a20285⟩,
      ⟨extendPacket2 0x1f0007, extendPacket2 0x1f0023, extendPacket2 0x208a0303⟩,
      ⟨extendPacket2 0x60000e, extendPacket2 0x20003e, extendPacket2 0x4b000186⟩,
      ⟨extendPacket2 0x1c0009, extendPacket2 0x2e001d, extendPacket2 0x2a80000⟩,
      ⟨extendPacket2 0x180009, extendPacket2 0x3c001d, extendPacket2 0x61800000⟩], [
      ⟨0, 1, extendPacket2 0x225e0543⟩,
      ⟨0, 2, extendPacket2 0x16d7⟩,
      ⟨0, 3, extendPacket2 0x13c20195⟩,
      ⟨0, 4, extendPacket2 0x10e80483⟩,
      ⟨0, 5, extendPacket2 0x285413c1⟩,
      ⟨1, 2, extendPacket2 0x79e⟩,
      ⟨1, 3, extendPacket2 0x94104d6⟩,
      ⟨1, 4, extendPacket2 0x3290483⟩,
      ⟨1, 5, extendPacket2 0xa090000⟩,
      ⟨2, 3, extendPacket2 0x5889066a⟩,
      ⟨2, 4, extendPacket2 0x10890329⟩,
      ⟨2, 5, extendPacket2 0x31d1394⟩,
      ⟨3, 4, extendPacket2 0x48610000⟩,
      ⟨3, 5, extendPacket2 0x9410055⟩,
      ⟨4, 5, extendPacket2 0x3290000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b0018, extendPacket2 0xd001c, extendPacket2 0x48030780⟩,
      ⟨extendPacket2 0x40017, extendPacket2 0x12003b, extendPacket2 0x78000303⟩,
      ⟨extendPacket2 0x13001f, extendPacket2 0x29003f, extendPacket2 0x30030483⟩], [
      ⟨0, 1, extendPacket2 0x32d40000⟩,
      ⟨0, 2, extendPacket2 0x3159f⟩,
      ⟨0, 3, extendPacket2 0x63280000⟩,
      ⟨0, 4, extendPacket2 0x31a80000⟩,
      ⟨0, 5, extendPacket2 0x388b1682⟩,
      ⟨1, 2, extendPacket2 0x79e⟩,
      ⟨1, 3, extendPacket2 0x5bc10000⟩,
      ⟨2, 3, extendPacket2 0x48000000⟩,
      ⟨2, 5, extendPacket2 0x1394⟩,
      ⟨3, 4, extendPacket2 0x48000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x170016, extendPacket2 0x3b0022, extendPacket2 0xa411e00⟩,
      ⟨extendPacket2 0x400053, extendPacket2 0x80003, extendPacket2 0x22444803⟩,
      ⟨extendPacket2 0x4f004a, extendPacket2 0xf0006, extendPacket2 0x50055280⟩,
      ⟨extendPacket2 0x38005b, extendPacket2 0x140007, extendPacket2 0x78000483⟩], [
      ⟨0, 1, extendPacket2 0x13940d94⟩,
      ⟨0, 2, extendPacket2 0x21154081⟩,
      ⟨0, 3, extendPacket2 0x7ad40000⟩,
      ⟨0, 4, extendPacket2 0x32810000⟩,
      ⟨0, 5, extendPacket2 0x550000⟩,
      ⟨1, 2, extendPacket2 0x516⟩,
      ⟨1, 3, extendPacket2 0x48550000⟩,
      ⟨1, 5, extendPacket2 0xc01⟩,
      ⟨2, 3, extendPacket2 0x9140000⟩,
      ⟨2, 5, extendPacket2 0x1201⟩,
      ⟨3, 4, extendPacket2 0x41410000⟩,
      ⟨3, 5, extendPacket2 0xa090000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x30062, extendPacket2 0x31000a, extendPacket2 0x21210066⟩,
      ⟨extendPacket2 0xc006a, extendPacket2 0x36000e, extendPacket2 0x1e00066⟩,
      ⟨extendPacket2 0x5b0062, extendPacket2 0x5000a, extendPacket2 0x20c10000⟩], [
      ⟨0, 1, extendPacket2 0x13940d94⟩,
      ⟨0, 2, extendPacket2 0x31c90c54⟩,
      ⟨0, 3, extendPacket2 0x13a00000⟩,
      ⟨0, 4, extendPacket2 0x31c90000⟩,
      ⟨0, 5, extendPacket2 0x31c90000⟩,
      ⟨1, 2, extendPacket2 0x13940516⟩,
      ⟨1, 3, extendPacket2 0x1ae10000⟩,
      ⟨1, 5, extendPacket2 0x9140000⟩,
      ⟨2, 3, extendPacket2 0x610034⟩,
      ⟨2, 4, extendPacket2 0x10890000⟩,
      ⟨2, 5, extendPacket2 0x13940000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 786 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 786 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 786 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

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

end Levine.ChartWalshPrice.SignedPivot3_786
