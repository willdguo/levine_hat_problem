import Levine.ChartWalshData.SignedPivot4_5584Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot4_5584

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x4e0041], 7, ![
    ⟨extendPacket2 0x1100a2, extendPacket2 0x55417102⟩,
    ⟨extendPacket2 0x620034, extendPacket2 0x6d027908⟩,
    ⟨extendPacket2 0xf40088, extendPacket2 0x65086980⟩,
    ⟨extendPacket2 0x200020, extendPacket2 0x1640164⟩,
    ⟨extendPacket2 0x300030, extendPacket2 0x1700170⟩,
    ⟨extendPacket2 0x4800d1, extendPacket2 0x75804941⟩,
    ⟨extendPacket2 0x800080, extendPacket2 0x16001600⟩], [
    ⟨16, [
      ⟨extendPacket2 0xe50088, extendPacket2 0x50004, extendPacket2 0x30486180⟩,
      ⟨extendPacket2 0x10014, extendPacket2 0x19000a, extendPacket2 0x41146060⟩,
      ⟨extendPacket2 0x86000a, extendPacket2 0x1e000d, extendPacket2 0x1e01e0⟩,
      ⟨extendPacket2 0x480088, extendPacket2 0x200004, extendPacket2 0x61800000⟩,
      ⟨extendPacket2 0xa0088, extendPacket2 0x2a0004, extendPacket2 0x10c20000⟩], [
      ⟨0, 1, extendPacket2 0x12d46001⟩,
      ⟨0, 2, extendPacket2 0x325e6888⟩,
      ⟨0, 3, extendPacket2 0x54d473a0⟩,
      ⟨0, 4, extendPacket2 0x41140000⟩,
      ⟨0, 5, extendPacket2 0x520a08dc⟩,
      ⟨1, 2, extendPacket2 0x208a0000⟩,
      ⟨1, 3, extendPacket2 0x7141ae2⟩,
      ⟨1, 4, extendPacket2 0x19f0000⟩,
      ⟨1, 5, extendPacket2 0x208a0000⟩,
      ⟨2, 3, extendPacket2 0x19f08e8⟩,
      ⟨2, 4, extendPacket2 0x19f0000⟩,
      ⟨3, 5, extendPacket2 0x1ca0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb001e, extendPacket2 0x330007, extendPacket2 0x4803208a⟩,
      ⟨extendPacket2 0x910004, extendPacket2 0x410012, extendPacket2 0x41413048⟩,
      ⟨extendPacket2 0x16001a, extendPacket2 0x460015, extendPacket2 0xa0a10c2⟩,
      ⟨extendPacket2 0x7001e, extendPacket2 0x470007, extendPacket2 0x3480000⟩], [
      ⟨0, 1, extendPacket2 0x7dc3120a⟩,
      ⟨0, 2, extendPacket2 0x1ca3a09⟩,
      ⟨0, 4, extendPacket2 0x408b208a⟩,
      ⟨0, 5, extendPacket2 0x600108dc⟩,
      ⟨0, 6, extendPacket2 0x479f0000⟩,
      ⟨1, 2, extendPacket2 0x802019f⟩,
      ⟨1, 3, extendPacket2 0x61⟩,
      ⟨1, 4, extendPacket2 0x80201ab⟩,
      ⟨1, 5, extendPacket2 0x8020000⟩,
      ⟨1, 6, extendPacket2 0x1d970000⟩,
      ⟨2, 3, extendPacket2 0x61⟩,
      ⟨2, 4, extendPacket2 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x110086, extendPacket2 0x1001b, extendPacket2 0x1441001e⟩,
      ⟨extendPacket2 0x42004d, extendPacket2 0xa002e, extendPacket2 0x2442002d⟩,
      ⟨extendPacket2 0x430043, extendPacket2 0x130031, extendPacket2 0x30030033⟩], [
      ⟨0, 1, extendPacket2 0x351f019f⟩,
      ⟨0, 2, extendPacket2 0x1b1c⟩,
      ⟨0, 3, extendPacket2 0x1ca01fe⟩,
      ⟨0, 4, extendPacket2 0x12810000⟩,
      ⟨0, 5, extendPacket2 0x943⟩,
      ⟨1, 2, extendPacket2 0x120a⟩,
      ⟨1, 3, extendPacket2 0x27cb0922⟩,
      ⟨1, 4, extendPacket2 0x208a019f⟩,
      ⟨1, 5, extendPacket2 0x19f⟩,
      ⟨2, 3, extendPacket2 0x977⟩,
      ⟨2, 5, extendPacket2 0x55⟩,
      ⟨3, 4, extendPacket2 0x1fe⟩,
      ⟨3, 5, extendPacket2 0x55⟩,
      ⟨4, 5, extendPacket2 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b0016, extendPacket2 0x2b0043, extendPacket2 0x8a21e00⟩,
      ⟨extendPacket2 0x1a0008, extendPacket2 0x320044, extendPacket2 0x8a21e00⟩], [
      ⟨0, 1, extendPacket2 0x29421395⟩,
      ⟨0, 2, extendPacket2 0x1b1c⟩,
      ⟨0, 3, extendPacket2 0x6ea0000⟩,
      ⟨0, 4, extendPacket2 0x1ca0000⟩,
      ⟨0, 5, extendPacket2 0x208a0000⟩,
      ⟨0, 6, extendPacket2 0x600⟩,
      ⟨1, 2, extendPacket2 0x916⟩,
      ⟨1, 3, extendPacket2 0xf430000⟩,
      ⟨1, 4, extendPacket2 0x8020000⟩,
      ⟨1, 6, extendPacket2 0x600⟩,
      ⟨2, 6, extendPacket2 0x600⟩,
      ⟨3, 4, extendPacket2 0x610000⟩,
      ⟨3, 5, extendPacket2 0x1ab0000⟩,
      ⟨4, 5, extendPacket2 0x1ab0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5584
