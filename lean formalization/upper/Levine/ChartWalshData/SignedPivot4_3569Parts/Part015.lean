import Levine.ChartWalshData.SignedPivot4_3569Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_3569

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3569 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xb200b200b200810081008100560036, 0x8c008c008c00de00b800d600580038], 6, ![
    ⟨extendPacket0 0x7100710071002a002a004200710071, extendPacket0 0x54015401540119821982674254015401⟩,
    ⟨extendPacket0 0x3c003c003c003400340008004a002a, extendPacket0 0x78807880788780878087f8018c21982⟩,
    ⟨extendPacket0 0x220022002200480040002000200040, extendPacket0 0x6602660266027ea40124006400640124⟩,
    ⟨extendPacket0 0xd800d800d800500058003400bc0030, extendPacket0 0x48b048b048b001307eb0780831880070⟩,
    ⟨extendPacket0 0x4000400040006800680050005000dc, extendPacket0 0x124012401247ec07ec00130013030c8⟩,
    ⟨extendPacket0 0xe800e800e800f900f9009100800080, extendPacket0 0x48c048c048c01d811d81634136003600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x53005300530034001e0008006a006a, extendPacket0 0x50005000500020003000200060006, extendPacket0 0x3003300330037800208a528008a208a2⟩,
      ⟨extendPacket0 0x1e001e001e0062006a004a001a001a, extendPacket0 0x6000600060005000500030012000a, extendPacket0 0x208a208a208a600608a210c208a208a2⟩,
      ⟨extendPacket0 0xd800d800d80064006c0062006a006a, extendPacket0 0x800080008000a000a000500060006, extendPacket0 0x483048304830181802a8222200000000⟩,
      ⟨extendPacket0 0xa900a900a9000600180014006a006a, extendPacket0 0x900090009000f000c000c00060006, extendPacket0 0x89108910891001e2a80606000000000⟩,
      ⟨extendPacket0 0xd000d000d0034001e0008006a006a, extendPacket0 0x130013001300020003000200060006, extendPacket0 0x50285028502800000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x508a508a508a684f215f52c700000000⟩,
      ⟨0, 2, extendPacket0 0x3003300330030968085b427b00000000⟩,
      ⟨0, 3, extendPacket0 0x48374837483718f30968600000000000⟩,
      ⟨0, 4, extendPacket0 0x50525052505200000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x20da20da20da684f2930000008020802⟩,
      ⟨1, 3, extendPacket0 0x1e001e001e00000220800000000098e⟩,
      ⟨1, 4, extendPacket0 0xd800d800d800000000000008ce0000⟩,
      ⟨2, 3, extendPacket0 0x1d4036300730192016a⟩,
      ⟨2, 4, extendPacket0 0x16a00d2⟩,
      ⟨3, 4, extendPacket0 0x1e001e001e000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3569
