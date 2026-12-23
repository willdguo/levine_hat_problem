import Levine.ChartWalshData.SignedPivot4_235Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 235 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x6003300430075, 0x7a007c007c0009], 6, ![
    ⟨extendPacket0 0xf900d100f90052, extendPacket0 0x2c8153112c816542⟩,
    ⟨extendPacket0 0x3e008c00a400f9, extendPacket0 0x618a02987d082c81⟩,
    ⟨extendPacket0 0x18009a001800d0, extendPacket0 0x7f841c827f840644⟩,
    ⟨extendPacket0 0x280030002800a4, extendPacket0 0x7f9000147f907d08⟩,
    ⟨extendPacket0 0x480048005200e0, extendPacket0 0x7ca07ca065420650⟩,
    ⟨extendPacket0 0xc800c800800080, extendPacket0 0x79c079c005600560⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3e001600180029, extendPacket0 0x2000600040006, extendPacket0 0x208a1818348020c1⟩,
      ⟨extendPacket0 0x180019000f000f, extendPacket0 0x400210013000b, extendPacket0 0x34800891348020c1⟩,
      ⟨extendPacket0 0x26000f00180029, extendPacket0 0x6002700040006, extendPacket0 0x606108900000000⟩,
      ⟨extendPacket0 0x16001600180029, extendPacket0 0xa000600040006, extendPacket0 0x1212000000000000⟩,
      ⟨extendPacket0 0xe001600180029, extendPacket0 0xe000600040006, extendPacket0 0x1e000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2080113f30960cc1⟩,
      ⟨0, 2, extendPacket0 0x20800895208a0449⟩,
      ⟨0, 3, extendPacket0 0x2874⟩,
      ⟨0, 4, extendPacket0 0x2ca80000⟩,
      ⟨0, 5, extendPacket0 0x109400000000⟩,
      ⟨1, 2, extendPacket0 0x16a81801142324c3⟩,
      ⟨1, 3, extendPacket0 0x2e9000000000081⟩,
      ⟨1, 4, extendPacket0 0x18010000⟩,
      ⟨1, 5, extendPacket0 0x1ab00000000⟩,
      ⟨2, 3, extendPacket0 0x1297000000000000⟩,
      ⟨2, 5, extendPacket0 0x88800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_235
