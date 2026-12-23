import Levine.ChartWalshData.SignedPivot3_807Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 7 3 [0x570055001400260016006400170025, 0x1b00190028006a005a0028002b0069], 5, ![
    ⟨extendPacket1 0x110022002900110021001100190012, extendPacket1 0x5541656229d15541565155412ac16672⟩,
    ⟨extendPacket1 0x6a0011002a00220012006a001a0021, extendPacket1 0xee255411ae2656266720ee219f25651⟩,
    ⟨extendPacket1 0x200020006800100020006800680010, extendPacket1 0x3040304688400140304688468840014⟩,
    ⟨extendPacket1 0x3c003c007c00740074003c007c0074, extendPacket1 0x4e804e810e86f686f6804e810e86f68⟩,
    ⟨extendPacket1 0x780078004000480048007800400048, extendPacket1 0x6890689014006b806b80689014006b80⟩], [
    ⟨16, [
      ⟨extendPacket1 0x110022002a001100210002001a0012, extendPacket1 0x10001000200010001000600020001, extendPacket1 0x41414422186041414411442218604242⟩,
      ⟨extendPacket1 0x4a0011000300220012003c00140047, extendPacket1 0x600020003000200020008000c000b, extendPacket1 0x1e0414103036060606004c818604242⟩,
      ⟨extendPacket1 0x3c003c004100480001002d001a0012, extendPacket1 0x80008000500100005000900020001, extendPacket1 0x4c804c841416180055040a100000000⟩,
      ⟨extendPacket1 0x47001e0056002d00130047001a0012, extendPacket1 0xb0009000a00190007000b00020001, extendPacket1 0x4b410a0a0a40a12121004b00000000⟩,
      ⟨extendPacket1 0x12002d0014001100210002001a0012, extendPacket1 0x12000a000c00010001000600020001, extendPacket1 0x442240a1502800000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x4783014c0303410062c5447f28ec422a⟩,
      ⟨0, 2, extendPacket1 0x348000041c100000743448008880000⟩,
      ⟨0, 3, extendPacket1 0x40b046a00c4416101a6441e08664217⟩,
      ⟨0, 4, extendPacket1 0x448000000000018b0000000000000000⟩,
      ⟨1, 2, extendPacket1 0xb000001420000023b0002a34e10000⟩,
      ⟨1, 3, extendPacket1 0x9a01b51e6e00610000002a14200076⟩,
      ⟨1, 4, extendPacket1 0x2a0000000021010000000000000000⟩,
      ⟨2, 3, extendPacket1 0x408b00000000000000000000⟩,
      ⟨3, 4, extendPacket1 0x1a10000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 807 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 807 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 807 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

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

end Levine.ChartWalshPrice.SignedPivot3_807
