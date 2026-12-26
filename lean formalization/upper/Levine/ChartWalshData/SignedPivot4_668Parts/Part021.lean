import Levine.ChartWalshData.SignedPivot4_668Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_668

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0xa100a100a100a100220023002300a4, 0xd900f50000], 3, ![
    ⟨extendPacket1 0x20002000200020001000400070001, extendPacket1 0x6666666666666666555578784b4b5555⟩,
    ⟨extendPacket1 0x40004000400040004000b00080002, extendPacket1 0x787878787878787878784cb37f806666⟩,
    ⟨extendPacket1 0x80008000800080008001300130008, extendPacket1 0x7f807f807f807f807f80333733377f80⟩], [
    ⟨16, [
      ⟨extendPacket1 0x80008000800080004000b00140009, extendPacket1 0x40004000400040002000200050005, extendPacket1 0x780078007800780060604c8000780891⟩,
      ⟨extendPacket1 0xa000a000a000a00090017001b000b, extendPacket1 0x50005000500050005000500060007, extendPacket1 0x198019801980198020c1484804b00891⟩,
      ⟨extendPacket1 0xc000c000c000c000d001c001c0009, extendPacket1 0x60006000600060007000700070005, extendPacket1 0x19801980198019840a104c804c80000⟩,
      ⟨extendPacket1 0xe000e000e000e0004000b00140009, extendPacket1 0x70007000700070002000200050005, extendPacket1 0x60186018601860180000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x2a982a982a982a982d636fdd15e93c19⟩,
      ⟨0, 2, extendPacket1 0x51a951a951a951a948180c1119b0244a⟩,
      ⟨1, 2, extendPacket1 0x43a243a243a243a225f0649809391cc1⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x40004000400040001000f000f0002, extendPacket1 0x20002000200020001000300030002, extendPacket1 0x18181818181818185050348030036600⟩,
      ⟨extendPacket1 0x60006000600060008001800130008, extendPacket1 0x30003000300030004000600040004, extendPacket1 0x18181818181818185280348030036600⟩,
      ⟨extendPacket1 0x4000400040004000c000f000f0002, extendPacket1 0x20002000200020006000300030002, extendPacket1 0x2d0000000000000⟩], [
      ⟨0, 1, extendPacket1 0x2a982a982a982a981cd0269112367800⟩,
      ⟨0, 2, extendPacket1 0x3049304930493049481874112e036042⟩,
      ⟨1, 2, extendPacket1 0x224222422242224216c164983a093641⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_668
