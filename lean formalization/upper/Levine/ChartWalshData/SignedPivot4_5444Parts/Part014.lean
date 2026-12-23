import Levine.ChartWalshData.SignedPivot4_5444Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5444 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x24002400240024, 0x7a005a009800b8], 6, ![
    ⟨extendPacket0 0xd100d100d100d1, extendPacket0 0x3b013b013b013b01⟩,
    ⟨extendPacket0 0x8a008a008a008a, extendPacket0 0x5da25da25da25da2⟩,
    ⟨extendPacket0 0x48004800400040, extendPacket0 0x558455842a042a04⟩,
    ⟨extendPacket0 0x34003c003c0034, extendPacket0 0x792806a806a87928⟩,
    ⟨extendPacket0 0x50005000580058, extendPacket0 0x2a102a1055905590⟩,
    ⟨extendPacket0 0xc800c800c800c8, extendPacket0 0x11c011c011c011c0⟩], [
    ⟨16, [
      ⟨extendPacket0 0xbe0013001b001b, extendPacket0 0xa000700070007, extendPacket0 0x208a122148034c80⟩,
      ⟨extendPacket0 0x810074007c00be, extendPacket0 0x11000c000c000a, extendPacket0 0x111150282828208a⟩,
      ⟨extendPacket0 0x1800fe00f600fe, extendPacket0 0x14000e000e000e, extendPacket0 0x34800a0a410a0a0a⟩,
      ⟨extendPacket0 0xfd000b00030018, extendPacket0 0x1d001300130014, extendPacket0 0x505480321216600⟩,
      ⟨extendPacket0 0x770013001b001b, extendPacket0 0x1f000700070007, extendPacket0 0x1e000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2c2e5bc262ea4da4⟩,
      ⟨0, 2, extendPacket0 0x3b13018929512802⟩,
      ⟨0, 3, extendPacket0 0x236d1b2028022b76⟩,
      ⟨0, 4, extendPacket0 0x28020147298b2208⟩,
      ⟨1, 2, extendPacket0 0x8f749520a200af2⟩,
      ⟨1, 3, extendPacket0 0x4c0416b416b2184⟩,
      ⟨1, 4, extendPacket0 0x8f74b4b082d4408⟩,
      ⟨2, 3, extendPacket0 0x2a00000000002a⟩,
      ⟨2, 4, extendPacket0 0x211000000000000⟩,
      ⟨3, 4, extendPacket0 0x23b000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x130081003c00e5, extendPacket0 0x7001100080009, extendPacket0 0x2222111102a84209⟩,
      ⟨extendPacket0 0xe5001800180074, extendPacket0 0x900140014000c, extendPacket0 0x420955004c805028⟩,
      ⟨extendPacket0 0x7c00f500f50003, extendPacket0 0xc001d001d0013, extendPacket0 0x2828420942241221⟩,
      ⟨extendPacket0 0xb007f007f00e5, extendPacket0 0x13001f001f0009, extendPacket0 0x480306180c0c0000⟩], [
      ⟨0, 1, extendPacket0 0x20194e28478c53cd⟩,
      ⟨0, 2, extendPacket0 0xa0a13190a0a1100⟩,
      ⟨0, 3, extendPacket0 0x2a390233097e132f⟩,
      ⟨0, 4, extendPacket0 0x14f0a0a03841a83⟩,
      ⟨1, 2, extendPacket0 0x2a000008dd4141⟩,
      ⟨1, 3, extendPacket0 0x40244408478c0171⟩,
      ⟨1, 4, extendPacket0 0x4b4b083901890825⟩,
      ⟨2, 3, extendPacket0 0x2a0000002a002a⟩,
      ⟨2, 4, extendPacket0 0x21900000000⟩,
      ⟨3, 4, extendPacket0 0x233002a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5444
