import Levine.ChartWalshData.SignedPivot3_1313Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot3_1313

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x280014], 6, ![
    ⟨extendPacket2 0x110061, extendPacket2 0x55010451⟩,
    ⟨extendPacket2 0x2a0022, extendPacket2 0x18c26742⟩,
    ⟨extendPacket2 0x3c0008, extendPacket2 0x6887f80⟩,
    ⟨extendPacket2 0x680060, extendPacket2 0x2e845104⟩,
    ⟨extendPacket2 0x780034, extendPacket2 0x2ed07908⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x50205020⟩], [
    ⟨16, [
      ⟨extendPacket2 0x110008, extendPacket2 0x10004, extendPacket2 0x55005500⟩,
      ⟨extendPacket2 0x70001, extendPacket2 0x70009, extendPacket2 0x41415500⟩,
      ⟨extendPacket2 0x10008, extendPacket2 0x190004, extendPacket2 0x14410000⟩], [
      ⟨0, 1, extendPacket2 0x45f14120⟩,
      ⟨0, 2, extendPacket2 0x5103146c⟩,
      ⟨0, 3, extendPacket2 0x48304c0⟩,
      ⟨0, 4, extendPacket2 0x44f0000⟩,
      ⟨1, 2, extendPacket2 0x16705041⟩,
      ⟨1, 3, extendPacket2 0x10715041⟩,
      ⟨1, 4, extendPacket2 0x126d0000⟩,
      ⟨2, 3, extendPacket2 0x1122⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x440003, extendPacket2 0x140023, extendPacket2 0x28500033⟩,
      ⟨extendPacket2 0x5000b, extendPacket2 0x2d0027, extendPacket2 0x28280033⟩,
      ⟨extendPacket2 0x40003, extendPacket2 0x340023, extendPacket2 0x780000⟩], [
      ⟨0, 1, extendPacket2 0x58140000⟩,
      ⟨0, 2, extendPacket2 0x9e0011⟩,
      ⟨0, 3, extendPacket2 0x208a0000⟩,
      ⟨0, 5, extendPacket2 0x143e0000⟩,
      ⟨1, 2, extendPacket2 0x8445002⟩,
      ⟨1, 3, extendPacket2 0x1a290000⟩,
      ⟨1, 4, extendPacket2 0x1a290000⟩,
      ⟨1, 5, extendPacket2 0x5814518c⟩,
      ⟨2, 3, extendPacket2 0x8880000⟩,
      ⟨2, 4, extendPacket2 0xcc0000⟩,
      ⟨2, 5, extendPacket2 0x4834120⟩,
      ⟨3, 4, extendPacket2 0x208a0000⟩,
      ⟨3, 5, extendPacket2 0x30a90000⟩,
      ⟨4, 5, extendPacket2 0x10710000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x60009, extendPacket2 0x1e000d, extendPacket2 0x6062244⟩,
      ⟨extendPacket2 0x20002, extendPacket2 0x2a002a, extendPacket2 0x6062244⟩], [
      ⟨0, 1, extendPacket2 0xcc26c8⟩,
      ⟨0, 2, extendPacket2 0x14a0054e⟩,
      ⟨0, 3, extendPacket2 0x18e⟩,
      ⟨0, 4, extendPacket2 0x146c0000⟩,
      ⟨1, 2, extendPacket2 0x1ab72705⟩,
      ⟨1, 3, extendPacket2 0x2d0030c⟩,
      ⟨1, 4, extendPacket2 0x10230000⟩,
      ⟨1, 5, extendPacket2 0x9e23c5⟩,
      ⟨2, 3, extendPacket2 0x816030c⟩,
      ⟨2, 4, extendPacket2 0x2820000⟩,
      ⟨2, 5, extendPacket2 0x6010000⟩,
      ⟨3, 4, extendPacket2 0xcc0000⟩,
      ⟨3, 5, extendPacket2 0x9e018e⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x68002a, extendPacket2 0x80006, extendPacket2 0x2a8010c2⟩,
      ⟨extendPacket2 0x53000a, extendPacket2 0xb002e, extendPacket2 0x42421980⟩,
      ⟨extendPacket2 0x780022, extendPacket2 0x100002, extendPacket2 0x2d02442⟩,
      ⟨extendPacket2 0x430043, extendPacket2 0x130003, extendPacket2 0x22110303⟩,
      ⟨extendPacket2 0x3a0069, extendPacket2 0x1a0005, extendPacket2 0x18062a80⟩,
      ⟨extendPacket2 0x3d004b, extendPacket2 0x1d0007, extendPacket2 0x50050483⟩], [
      ⟨0, 1, extendPacket2 0x541f2104⟩,
      ⟨0, 2, extendPacket2 0x40210c0b⟩,
      ⟨0, 3, extendPacket2 0x30370000⟩,
      ⟨0, 4, extendPacket2 0x50500000⟩,
      ⟨1, 2, extendPacket2 0x1e347ac1⟩,
      ⟨1, 3, extendPacket2 0x30650000⟩,
      ⟨1, 4, extendPacket2 0x1a7b0000⟩,
      ⟨1, 5, extendPacket2 0x518c⟩,
      ⟨2, 3, extendPacket2 0x81619aa⟩,
      ⟨2, 5, extendPacket2 0x588a⟩,
      ⟨3, 4, extendPacket2 0x208a0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x30034, extendPacket2 0x330010, extendPacket2 0x3037800⟩,
      ⟨extendPacket2 0x3b0055, extendPacket2 0x30011, extendPacket2 0x48035050⟩,
      ⟨extendPacket2 0x2d0077, extendPacket2 0x50013, extendPacket2 0x52800a0a⟩,
      ⟨extendPacket2 0x79005d, extendPacket2 0x90015, extendPacket2 0x198002d0⟩,
      ⟨extendPacket2 0x3001e, extendPacket2 0x330016, extendPacket2 0x208a⟩], [
      ⟨0, 1, extendPacket2 0x412040ae⟩,
      ⟨0, 2, extendPacket2 0x500219f8⟩,
      ⟨0, 3, extendPacket2 0x11220000⟩,
      ⟨0, 4, extendPacket2 0x101018e⟩,
      ⟨0, 5, extendPacket2 0x1010000⟩,
      ⟨1, 2, extendPacket2 0x2386⟩,
      ⟨1, 3, extendPacket2 0x8880000⟩,
      ⟨1, 4, extendPacket2 0x2820b84⟩,
      ⟨1, 5, extendPacket2 0x9e0000⟩,
      ⟨2, 4, extendPacket2 0x282030c⟩,
      ⟨2, 5, extendPacket2 0x2820000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x160042, extendPacket2 0x6000a, extendPacket2 0xa0a2244⟩,
      ⟨extendPacket2 0x420068, extendPacket2 0xa000c, extendPacket2 0x6062a80⟩,
      ⟨extendPacket2 0x45004a, extendPacket2 0xd000e, extendPacket2 0xc0c08c4⟩], [
      ⟨0, 1, extendPacket2 0x8880000⟩,
      ⟨0, 2, extendPacket2 0x143e0000⟩,
      ⟨0, 3, extendPacket2 0x9e0000⟩,
      ⟨1, 2, extendPacket2 0x143e3be1⟩,
      ⟨1, 3, extendPacket2 0x81613a0⟩,
      ⟨2, 3, extendPacket2 0x21c030c⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x7f0023, extendPacket2 0x17000b, extendPacket2 0x410a1212⟩,
      ⟨extendPacket2 0x2b002b, extendPacket2 0x1b000f, extendPacket2 0x48030c12⟩,
      ⟨extendPacket2 0x170016, extendPacket2 0x1f0012, extendPacket2 0x9091e00⟩], [
      ⟨0, 1, extendPacket2 0x30c⟩,
      ⟨0, 2, extendPacket2 0x40211d38⟩,
      ⟨0, 3, extendPacket2 0x412004c0⟩,
      ⟨0, 4, extendPacket2 0x4c0⟩,
      ⟨1, 2, extendPacket2 0x2821122⟩,
      ⟨1, 3, extendPacket2 0x2821161⟩,
      ⟨1, 4, extendPacket2 0x2c1⟩,
      ⟨2, 3, extendPacket2 0x8881b28⟩,
      ⟨2, 4, extendPacket2 0x1824⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1313
