import Levine.ChartWalshData.SignedPivot4_412Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot4_412

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xdb00d5], 7, ![
    ⟨extendPacket1 0xd100b2, extendPacket1 0x70014242⟩,
    ⟨extendPacket1 0x6c00d1, extendPacket1 0x6887001⟩,
    ⟨extendPacket1 0xf20008, extendPacket1 0x43027f80⟩,
    ⟨extendPacket1 0x180050, extendPacket1 0x7f840144⟩,
    ⟨extendPacket1 0x8800c0, extendPacket1 0x5b902550⟩,
    ⟨extendPacket1 0x480064, extendPacket1 0x7ec07908⟩,
    ⟨extendPacket1 0xa800e0, extendPacket1 0x5ba02560⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa500b2, extendPacket1 0xb0001, extendPacket1 0x9094242⟩,
      ⟨extendPacket1 0x880041, extendPacket1 0x10001a, extendPacket1 0x19805005⟩,
      ⟨extendPacket1 0x1600b5, extendPacket1 0x160022, extendPacket1 0x12120909⟩,
      ⟨extendPacket1 0x2d0007, extendPacket1 0x1b0023, extendPacket1 0x2850348⟩,
      ⟨extendPacket1 0xe0086, extendPacket1 0x1e0029, extendPacket1 0x1e1806⟩], [
      ⟨0, 1, extendPacket1 0x527c5280⟩,
      ⟨0, 2, extendPacket1 0x51340934⟩,
      ⟨0, 3, extendPacket1 0x8740076⟩,
      ⟨0, 4, extendPacket1 0x408b4141⟩,
      ⟨0, 5, extendPacket1 0x33e⟩,
      ⟨1, 2, extendPacket1 0x42090934⟩,
      ⟨1, 3, extendPacket1 0xbc040fd⟩,
      ⟨1, 4, extendPacket1 0x44c1089⟩,
      ⟨1, 5, extendPacket1 0x1135⟩,
      ⟨2, 3, extendPacket1 0x1360c38⟩,
      ⟨2, 4, extendPacket1 0x41410000⟩,
      ⟨3, 4, extendPacket1 0xc3804c6⟩,
      ⟨3, 5, extendPacket1 0x76⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x230008, extendPacket1 0x50004, extendPacket1 0x30035280⟩,
      ⟨extendPacket1 0x180081, extendPacket1 0x8000a, extendPacket1 0x78005005⟩,
      ⟨extendPacket1 0x860089, extendPacket1 0xe000e, extendPacket1 0x18060285⟩,
      ⟨extendPacket1 0x410008, extendPacket1 0x190004, extendPacket1 0x50050000⟩], [
      ⟨0, 1, extendPacket1 0x52805280⟩,
      ⟨0, 2, extendPacket1 0x223b5074⟩,
      ⟨0, 3, extendPacket1 0x70470000⟩,
      ⟨0, 4, extendPacket1 0x10890000⟩,
      ⟨1, 2, extendPacket1 0x43c31089⟩,
      ⟨1, 3, extendPacket1 0x8745002⟩,
      ⟨1, 4, extendPacket1 0x7040000⟩,
      ⟨2, 3, extendPacket1 0x48ff02f4⟩,
      ⟨2, 4, extendPacket1 0x42090000⟩,
      ⟨3, 4, extendPacket1 0x44c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x4f003b, extendPacket1 0x7000f, extendPacket1 0x4834c80⟩,
      ⟨extendPacket1 0x3b0011, extendPacket1 0xd0012, extendPacket1 0x4834411⟩,
      ⟨extendPacket1 0x4f0019, extendPacket1 0x70016, extendPacket1 0x891⟩], [
      ⟨0, 1, extendPacket1 0x42f55280⟩,
      ⟨0, 2, extendPacket1 0x527c1cb1⟩,
      ⟨0, 3, extendPacket1 0x408b4209⟩,
      ⟨0, 4, extendPacket1 0x4209⟩,
      ⟨1, 2, extendPacket1 0x40774209⟩,
      ⟨1, 3, extendPacket1 0x4b00000⟩,
      ⟨2, 3, extendPacket1 0x50020eba⟩,
      ⟨2, 4, extendPacket1 0xeba⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x240033, extendPacket1 0x22000b, extendPacket1 0x48480303⟩,
      ⟨extendPacket1 0x7002a, extendPacket1 0x27001d, extendPacket1 0x48480186⟩,
      ⟨extendPacket1 0x240049, extendPacket1 0x22001e, extendPacket1 0x285⟩], [
      ⟨0, 1, extendPacket1 0x27e427f⟩,
      ⟨0, 2, extendPacket1 0x527c43c3⟩,
      ⟨0, 3, extendPacket1 0x88801bc⟩,
      ⟨0, 4, extendPacket1 0x408b⟩,
      ⟨0, 5, extendPacket1 0xfc0000⟩,
      ⟨1, 2, extendPacket1 0xfc43b5⟩,
      ⟨1, 3, extendPacket1 0x76⟩,
      ⟨1, 4, extendPacket1 0x408b⟩,
      ⟨2, 3, extendPacket1 0x18010000⟩,
      ⟨2, 4, extendPacket1 0x348⟩,
      ⟨2, 5, extendPacket1 0xfc0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_412
