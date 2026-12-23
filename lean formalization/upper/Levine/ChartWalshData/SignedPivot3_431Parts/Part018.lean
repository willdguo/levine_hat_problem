import Levine.ChartWalshData.SignedPivot3_431Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot3_431

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x60006000a0005], 6, ![
    ⟨extendPacket1 0x31003100310042, extendPacket1 0x5401540154016402⟩,
    ⟨extendPacket1 0x16001600540065, extendPacket1 0x1e0a1e0a7a082e09⟩,
    ⟨extendPacket1 0x80008004a0008, extendPacket1 0x7f807f801b827f80⟩,
    ⟨extendPacket1 0x60006000600060, extendPacket1 0x324032403240324⟩,
    ⟨extendPacket1 0x20002000200020, extendPacket1 0x140014001400140⟩,
    ⟨extendPacket1 0x70007000700070, extendPacket1 0x330033003300330⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1e001e001e0022, extendPacket1 0x6000600060009, extendPacket1 0x6180618061806006⟩,
      ⟨extendPacket1 0x190019002f0005, extendPacket1 0x1500150007000a, extendPacket1 0x20c120c134802805⟩,
      ⟨extendPacket1 0x2100210005002a, extendPacket1 0x290029000b000d, extendPacket1 0x4411441105281806⟩,
      ⟨extendPacket1 0x100010014000d, extendPacket1 0x390039001a000e, extendPacket1 0x55005550285005⟩,
      ⟨extendPacket1 0x260026001e0022, extendPacket1 0x3a003a00060009, extendPacket1 0x606060600000000⟩,
      ⟨extendPacket1 0x170017001e0022, extendPacket1 0x3b003b00060009, extendPacket1 0x303030300000000⟩], [
      ⟨0, 1, extendPacket1 0x483048320086880⟩,
      ⟨0, 2, extendPacket1 0x6297629714885002⟩,
      ⟨0, 3, extendPacket1 0x41554155456a0000⟩,
      ⟨0, 4, extendPacket1 0x483048350020000⟩,
      ⟨0, 5, extendPacket1 0x4081408100000000⟩,
      ⟨1, 2, extendPacket1 0x61d561d543411801⟩,
      ⟨1, 3, extendPacket1 0x1d401d413430000⟩,
      ⟨1, 4, extendPacket1 0x21e0000⟩,
      ⟨2, 3, extendPacket1 0x3480000⟩,
      ⟨2, 4, extendPacket1 0x23c223c200000000⟩,
      ⟨3, 4, extendPacket1 0x3420342022a0000⟩,
      ⟨4, 5, extendPacket1 0x1d401d400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x110011002a0002, extendPacket1 0x110011000c0019, extendPacket1 0x5500550010a46006⟩,
      ⟨extendPacket1 0x70007001b0025, extendPacket1 0x130013000d001a, extendPacket1 0x303030304832805⟩,
      ⟨extendPacket1 0x2800280011000a, extendPacket1 0x1400140011001d, extendPacket1 0x5280528014411806⟩,
      ⟨extendPacket1 0xf000f000a002d, extendPacket1 0x170017001c001e, extendPacket1 0x483048300665005⟩], [
      ⟨0, 1, extendPacket1 0x4694469400006880⟩,
      ⟨0, 2, extendPacket1 0x5481548155d75002⟩,
      ⟨0, 3, extendPacket1 0x4010000⟩,
      ⟨0, 4, extendPacket1 0x5570000⟩,
      ⟨1, 2, extendPacket1 0x43c343c343411801⟩,
      ⟨1, 3, extendPacket1 0x13430000⟩,
      ⟨1, 4, extendPacket1 0x12150000⟩,
      ⟨2, 3, extendPacket1 0x3480000⟩,
      ⟨2, 4, extendPacket1 0x1560000⟩,
      ⟨3, 4, extendPacket1 0x37c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x270027000f0027, extendPacket1 0x3000300170003, extendPacket1 0x4803480330034803⟩,
      ⟨extendPacket1 0x8000800240008, extendPacket1 0x4000400220004, extendPacket1 0x4c804c8078004c80⟩,
      ⟨extendPacket1 0x2f002f000b002f, extendPacket1 0x7000700250007, extendPacket1 0x483048348030483⟩], [
      ⟨0, 1, extendPacket1 0x4c804c806a154c80⟩,
      ⟨0, 2, extendPacket1 0x40814081521c4082⟩,
      ⟨0, 4, extendPacket1 0x100b0000⟩,
      ⟨0, 5, extendPacket1 0x100b0000⟩,
      ⟨1, 2, extendPacket1 0x882088228020881⟩,
      ⟨1, 3, extendPacket1 0xa200000⟩,
      ⟨1, 4, extendPacket1 0x22160000⟩,
      ⟨1, 5, extendPacket1 0x22220000⟩,
      ⟨2, 3, extendPacket1 0xa200000⟩,
      ⟨2, 4, extendPacket1 0x21e0000⟩,
      ⟨2, 5, extendPacket1 0x22a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6000600250007, extendPacket1 0x2a002a001b0013, extendPacket1 0x606060624094803⟩,
      ⟨extendPacket1 0x18001800210028, extendPacket1 0x2c002c00290014, extendPacket1 0x780078044114c80⟩,
      ⟨extendPacket1 0xe000e000e000f, extendPacket1 0x2e002e002e0017, extendPacket1 0x186018660180483⟩], [
      ⟨0, 1, extendPacket1 0x740b4c80⟩,
      ⟨0, 2, extendPacket1 0x51544082⟩,
      ⟨0, 3, extendPacket1 0x1620000⟩,
      ⟨0, 4, extendPacket1 0x4010000⟩,
      ⟨0, 5, extendPacket1 0x4350000⟩,
      ⟨1, 2, extendPacket1 0x4830483321d0881⟩,
      ⟨1, 3, extendPacket1 0x7c107c10a200000⟩,
      ⟨1, 4, extendPacket1 0x20080000⟩,
      ⟨1, 5, extendPacket1 0x203c0000⟩,
      ⟨2, 3, extendPacket1 0x61506150a200000⟩,
      ⟨2, 5, extendPacket1 0x340000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_431
