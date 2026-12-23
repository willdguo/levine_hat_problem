import Levine.ChartWalshData.SignedPivot3_984Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot3_984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x14005900120043], 6, ![
    ⟨extendPacket2 0x75005200210051, extendPacket2 0x3a39743250154701⟩,
    ⟨extendPacket2 0x16002400440024, extendPacket2 0x1e0a7d386a387d38⟩,
    ⟨extendPacket2 0x68003100680008, extendPacket2 0x6880500168807f80⟩,
    ⟨extendPacket2 0x54007000520010, extendPacket2 0x6a2c171474320014⟩,
    ⟨extendPacket2 0x40002000400020, extendPacket2 0x1240054012400540⟩,
    ⟨extendPacket2 0x60006800600052, extendPacket2 0x1700688017007432⟩], [
    ⟨16, [
      ⟨extendPacket2 0xb000600210008, extendPacket2 0x7000b00010004, extendPacket2 0x483140a50052d00⟩,
      ⟨extendPacket2 0x3c004100440041, extendPacket2 0xc000c00020009, extendPacket2 0x2a8441160180505⟩,
      ⟨extendPacket2 0x49001300490049, extendPacket2 0xd000d0005000d, extendPacket2 0x2805300320942805⟩,
      ⟨extendPacket2 0x140004000d0008, extendPacket2 0x18001200070004, extendPacket2 0x2828601810890000⟩,
      ⟨extendPacket2 0x2000600210008, extendPacket2 0x1a000b00010004, extendPacket2 0x606000000000000⟩], [
      ⟨0, 1, extendPacket2 0xee7745e715923c2⟩,
      ⟨0, 2, extendPacket2 0x6be4644f115d0c43⟩,
      ⟨0, 3, extendPacket2 0x5a0730b100000502⟩,
      ⟨0, 4, extendPacket2 0x2828600100000000⟩,
      ⟨1, 2, extendPacket2 0xd8a0000208a0356⟩,
      ⟨1, 3, extendPacket2 0x527002a00002802⟩,
      ⟨1, 4, extendPacket2 0x502001e00000000⟩,
      ⟨2, 3, extendPacket2 0x887509a0000001e⟩,
      ⟨3, 4, extendPacket2 0x1204000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x210043002c0018, extendPacket2 0x900150006000c, extendPacket2 0x5005212102a86600⟩,
      ⟨extendPacket2 0x9000200040042, extendPacket2 0x1d001900120028, extendPacket2 0x2805242400784422⟩,
      ⟨extendPacket2 0x8004500090013, extendPacket2 0x24001e00150029, extendPacket2 0x1980050502d02222⟩,
      ⟨extendPacket2 0x1e0043002c0018, extendPacket2 0x2600150006000c, extendPacket2 0x6180000000000000⟩], [
      ⟨0, 1, extendPacket2 0xbc01441409025a2⟩,
      ⟨0, 2, extendPacket2 0x114334e140904708⟩,
      ⟨0, 3, extendPacket2 0x7142614d00000000⟩,
      ⟨0, 4, extendPacket2 0x280d000003480000⟩,
      ⟨0, 5, extendPacket2 0x328e00000000420a⟩,
      ⟨1, 2, extendPacket2 0x6889101143e92143⟩,
      ⟨1, 3, extendPacket2 0x16600000000⟩,
      ⟨1, 4, extendPacket2 0xbea0000⟩,
      ⟨1, 5, extendPacket2 0x348000000002441⟩,
      ⟨2, 3, extendPacket2 0x480c409500000000⟩,
      ⟨2, 4, extendPacket2 0xbc00000⟩,
      ⟨2, 5, extendPacket2 0x4803000000000000⟩,
      ⟨3, 4, extendPacket2 0xf000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x160011004d0004, extendPacket2 0x2001400170012, extendPacket2 0x140a4141408c0078⟩,
      ⟨extendPacket2 0x1d00170041000c, extendPacket2 0x5001f00210016, extendPacket2 0x5028004b41140078⟩,
      ⟨extendPacket2 0x42001e004c0004, extendPacket2 0xa002300260012, extendPacket2 0x4422410a01980000⟩], [
      ⟨0, 1, extendPacket2 0x31ec5d10529e0356⟩,
      ⟨0, 2, extendPacket2 0x596a408b408e0000⟩,
      ⟨0, 3, extendPacket2 0x8a2103b00000000⟩,
      ⟨0, 4, extendPacket2 0x44db408e4708⟩,
      ⟨0, 5, extendPacket2 0x480343c6051c⟩,
      ⟨1, 2, extendPacket2 0x6001115d0353037c⟩,
      ⟨1, 3, extendPacket2 0x502017814410000⟩,
      ⟨1, 4, extendPacket2 0x44e08884095⟩,
      ⟨1, 5, extendPacket2 0x14c0d8a0000⟩,
      ⟨2, 3, extendPacket2 0x4803101100000000⟩,
      ⟨2, 4, extendPacket2 0x8880348⟩,
      ⟨2, 5, extendPacket2 0xbc00000⟩,
      ⟨3, 4, extendPacket2 0x15200000000⟩,
      ⟨4, 5, extendPacket2 0x51c⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4b004c001b0045, extendPacket2 0x170022000d001b, extendPacket2 0x48304b04422002d⟩,
      ⟨extendPacket2 0x1f000b0012004d, extendPacket2 0x1f00250018001f, extendPacket2 0x48348304422002d⟩,
      ⟨extendPacket2 0x4b0018001b0045, extendPacket2 0x170028000d001b, extendPacket2 0x4c8000000000⟩], [
      ⟨0, 1, extendPacket2 0x24f008a20bc0⟩,
      ⟨0, 2, extendPacket2 0x480c50b048180941⟩,
      ⟨0, 3, extendPacket2 0x4803144105020000⟩,
      ⟨0, 4, extendPacket2 0x40900000⟩,
      ⟨0, 5, extendPacket2 0x281c00000000⟩,
      ⟨1, 2, extendPacket2 0x8960031037c⟩,
      ⟨1, 3, extendPacket2 0x502000000000000⟩,
      ⟨1, 4, extendPacket2 0x310000⟩,
      ⟨1, 5, extendPacket2 0x209400000000⟩,
      ⟨2, 3, extendPacket2 0x888509a0502001e⟩,
      ⟨3, 4, extendPacket2 0x5020000⟩,
      ⟨3, 5, extendPacket2 0x88800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x15001500160003, extendPacket2 0x210006000a0021, extendPacket2 0x21210909140a0033⟩,
      ⟨extendPacket2 0x30047001f000b, extendPacket2 0x230007001f0025, extendPacket2 0x21210909140a0033⟩], [
      ⟨0, 1, extendPacket2 0x26e5088803480bc0⟩,
      ⟨0, 2, extendPacket2 0x101111580941⟩,
      ⟨0, 3, extendPacket2 0x51c805020000⟩,
      ⟨0, 4, extendPacket2 0x12100000⟩,
      ⟨0, 5, extendPacket2 0x64a000000000000⟩,
      ⟨1, 2, extendPacket2 0x1b0362⟩,
      ⟨1, 4, extendPacket2 0x1b0000⟩,
      ⟨1, 5, extendPacket2 0x348000000000000⟩,
      ⟨2, 3, extendPacket2 0x509a05020000⟩,
      ⟨2, 5, extendPacket2 0x1e⟩,
      ⟨3, 4, extendPacket2 0x5020000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_984
