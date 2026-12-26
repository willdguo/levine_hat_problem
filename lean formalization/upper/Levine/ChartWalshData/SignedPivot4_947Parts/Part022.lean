import Levine.ChartWalshData.SignedPivot4_947Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot4_947

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x1c00b9001e0039], 7, ![
    ⟨extendPacket2 0x3900fa003900f2, extendPacket2 0x2a810f822a817002⟩,
    ⟨extendPacket2 0xfa006c00f2006c, extendPacket2 0xf82048870020488⟩,
    ⟨extendPacket2 0x6c0039006c0039, extendPacket2 0x4882a8104882a81⟩,
    ⟨extendPacket2 0x18001800180018, extendPacket2 0x7f847f847f847f84⟩,
    ⟨extendPacket2 0x80008800800080, extendPacket2 0x15106a9015101510⟩,
    ⟨extendPacket2 0x40004000400040, extendPacket2 0x320032003200320⟩,
    ⟨extendPacket2 0xa000a000a000a8, extendPacket2 0x1540154015406ac0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x39009600210021, extendPacket2 0x100030009000c, extendPacket2 0x2a800a0a50055005⟩,
      ⟨extendPacket2 0x96003900270027, extendPacket2 0x6000400170017, extendPacket2 0xa0a2a8048034803⟩,
      ⟨extendPacket2 0x18001800060006, extendPacket2 0x80008001e001b, extendPacket2 0x780618018061806⟩,
      ⟨extendPacket2 0x21001e00210021, extendPacket2 0x900130009000c, extendPacket2 0x505410a00000000⟩,
      ⟨extendPacket2 0x43009600210021, extendPacket2 0x1300030009000c, extendPacket2 0x3003000000000000⟩,
      ⟨extendPacket2 0x16009600210021, extendPacket2 0x1600030009000c, extendPacket2 0x1212000000000000⟩,
      ⟨extendPacket2 0xe009600210021, extendPacket2 0x1e00030009000c, extendPacket2 0x1e000000000000⟩], [
      ⟨0, 1, extendPacket2 0x8070a2010db5050⟩,
      ⟨0, 2, extendPacket2 0xcd62ee4022510db⟩,
      ⟨0, 3, extendPacket2 0x130561f8080541bf⟩,
      ⟨0, 4, extendPacket2 0x22ad0166008d5164⟩,
      ⟨1, 2, extendPacket2 0x17606e650500265⟩,
      ⟨1, 3, extendPacket2 0x3127417241ff0265⟩,
      ⟨1, 4, extendPacket2 0x112202a851240000⟩,
      ⟨2, 3, extendPacket2 0x11ad208a02250845⟩,
      ⟨2, 4, extendPacket2 0x8f0000000000cd⟩,
      ⟨3, 4, extendPacket2 0x176408b008d00cd⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xba0021002c002c, extendPacket2 0x22000c00240022, extendPacket2 0x8a2550005280528⟩,
      ⟨extendPacket2 0x2c002700150015, extendPacket2 0x24001700250026, extendPacket2 0x528410a09090909⟩,
      ⟨extendPacket2 0x150090000b000b, extendPacket2 0x25001800330035, extendPacket2 0x90914140c210c21⟩,
      ⟨extendPacket2 0x1b0006002c002c, extendPacket2 0x3b001b00240022, extendPacket2 0x483001e00000000⟩], [
      ⟨0, 1, extendPacket2 0xf870000080504d1⟩,
      ⟨0, 2, extendPacket2 0xaaf25a20c590845⟩,
      ⟨0, 3, extendPacket2 0x1f96167000001f9⟩,
      ⟨0, 4, extendPacket2 0x8f04d10aad0000⟩,
      ⟨0, 5, extendPacket2 0x3de000001740134⟩,
      ⟨1, 2, extendPacket2 0x78002a804d10c59⟩,
      ⟨1, 3, extendPacket2 0x140a41ed01f90000⟩,
      ⟨1, 4, extendPacket2 0x140a0237000005e5⟩,
      ⟨1, 5, extendPacket2 0x2a8000001740134⟩,
      ⟨2, 3, extendPacket2 0x112200000000⟩,
      ⟨2, 4, extendPacket2 0x5a50aed⟩,
      ⟨2, 5, extendPacket2 0x176000001740134⟩,
      ⟨3, 4, extendPacket2 0x51a900000000⟩,
      ⟨4, 5, extendPacket2 0x2250265⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2f00ba000d000d, extendPacket2 0x170021002d002e, extendPacket2 0x108908a202850285⟩,
      ⟨extendPacket2 0xd002c002a002a, extendPacket2 0x2d0022003a0039, extendPacket2 0x1089052801860186⟩,
      ⟨extendPacket2 0x2f001500130013, extendPacket2 0x170026003b003d, extendPacket2 0x90903030303⟩,
      ⟨extendPacket2 0x2f000b000d000d, extendPacket2 0x170035002d002e, extendPacket2 0x48300000000⟩], [
      ⟨0, 1, extendPacket2 0x1f90da012730000⟩,
      ⟨0, 2, extendPacket2 0xf9704d11273⟩,
      ⟨0, 3, extendPacket2 0x1f90000157e00cd⟩,
      ⟨0, 4, extendPacket2 0x8f044e02250000⟩,
      ⟨0, 5, extendPacket2 0x8f02a800000000⟩,
      ⟨1, 2, extendPacket2 0x1f9009f000004d1⟩,
      ⟨1, 3, extendPacket2 0x1f90000008d0265⟩,
      ⟨1, 4, extendPacket2 0x11ad000000000000⟩,
      ⟨1, 5, extendPacket2 0x16600000000⟩,
      ⟨2, 3, extendPacket2 0x1f941720225153e⟩,
      ⟨2, 4, extendPacket2 0x8f408b00000265⟩,
      ⟨2, 5, extendPacket2 0x8f03ce00000000⟩,
      ⟨3, 4, extendPacket2 0x11220000008d00cd⟩,
      ⟨3, 5, extendPacket2 0x10db000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3000d00180018, extendPacket2 0x33002e00080008, extendPacket2 0x30310a461806180⟩,
      ⟨extendPacket2 0x17002a001e001e, extendPacket2 0x4f003900160013, extendPacket2 0x30310a461806180⟩], [
      ⟨0, 1, extendPacket2 0x2354035100006001⟩,
      ⟨0, 2, extendPacket2 0x227266c00000000⟩,
      ⟨0, 3, extendPacket2 0x3511044000061f8⟩,
      ⟨0, 4, extendPacket2 0x22721ec00006001⟩,
      ⟨0, 5, extendPacket2 0x8f02a800000000⟩,
      ⟨0, 6, extendPacket2 0x227000000000000⟩,
      ⟨1, 2, extendPacket2 0x17606e660010000⟩,
      ⟨1, 3, extendPacket2 0x2173104461f804d1⟩,
      ⟨1, 4, extendPacket2 0x11220000600105e5⟩,
      ⟨1, 5, extendPacket2 0x3de016600000000⟩,
      ⟨1, 6, extendPacket2 0x1122000000000000⟩,
      ⟨2, 3, extendPacket2 0x104404d10000⟩,
      ⟨2, 4, extendPacket2 0x5a50000⟩,
      ⟨2, 5, extendPacket2 0x2a800000000⟩,
      ⟨3, 4, extendPacket2 0x104405280528⟩,
      ⟨4, 5, extendPacket2 0x16600000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_947
