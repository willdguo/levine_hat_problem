import Levine.ChartWalshData.SignedPivot3_1410Parts.Part031

namespace Levine.ChartWalshPrice.SignedPivot3_1410

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 7 1 [0x35005c], 6, ![
    ⟨extendPacket4 0x720019, extendPacket4 0x60022a81⟩,
    ⟨extendPacket4 0x110072, extendPacket4 0x55016002⟩,
    ⟨extendPacket4 0x80064, extendPacket4 0x7f807e48⟩,
    ⟨extendPacket4 0x700050, extendPacket4 0x6640544⟩,
    ⟨extendPacket4 0x640020, extendPacket4 0x7e480320⟩,
    ⟨extendPacket4 0x400048, extendPacket4 0x5107a90⟩], [
    ⟨16, [
      ⟨extendPacket4 0x11000f, extendPacket4 0x20007, extendPacket4 0x5500004b⟩,
      ⟨extendPacket4 0x80002, extendPacket4 0x4001a, extendPacket4 0x78000066⟩,
      ⟨extendPacket4 0x70000d, extendPacket4 0x8001d, extendPacket4 0x660002d⟩,
      ⟨extendPacket4 0x2000f, extendPacket4 0x90007, extendPacket4 0x22440000⟩,
      ⟨extendPacket4 0x5000f, extendPacket4 0x1a0007, extendPacket4 0x9240000⟩], [
      ⟨0, 1, extendPacket4 0x6190201b⟩,
      ⟨0, 2, extendPacket4 0x631c2222⟩,
      ⟨0, 3, extendPacket4 0x604d2057⟩,
      ⟨0, 4, extendPacket4 0x2a3b⟩,
      ⟨1, 2, extendPacket4 0x3c16201b⟩,
      ⟨1, 3, extendPacket4 0x413e213f⟩,
      ⟨1, 4, extendPacket4 0x213f⟩,
      ⟨2, 3, extendPacket4 0xc59004c⟩,
      ⟨2, 4, extendPacket4 0x9550a6c⟩,
      ⟨3, 4, extendPacket4 0x240000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7002c, extendPacket4 0x130024, extendPacket4 0x4b04c8⟩,
      ⟨extendPacket4 0xf0001, extendPacket4 0x170029, extendPacket4 0x4b0550⟩,
      ⟨extendPacket4 0x7007c, extendPacket4 0x13002c, extendPacket4 0x198⟩], [
      ⟨0, 1, extendPacket4 0x61900000⟩,
      ⟨0, 2, extendPacket4 0x411a16f0⟩,
      ⟨0, 3, extendPacket4 0x2a8⟩,
      ⟨0, 4, extendPacket4 0xb04⟩,
      ⟨0, 5, extendPacket4 0x1018⟩,
      ⟨1, 2, extendPacket4 0x60010000⟩,
      ⟨2, 3, extendPacket4 0x679⟩,
      ⟨2, 4, extendPacket4 0x4c0b04⟩,
      ⟨2, 5, extendPacket4 0x91⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xa000e, extendPacket4 0xd002e, extendPacket4 0x10a40198⟩,
      ⟨extendPacket4 0xd000c, extendPacket4 0x1e0034, extendPacket4 0x10a40198⟩], [
      ⟨0, 1, extendPacket4 0x11180000⟩,
      ⟨0, 2, extendPacket4 0x1910000⟩,
      ⟨0, 3, extendPacket4 0x240000⟩,
      ⟨1, 2, extendPacket4 0x28c004c⟩,
      ⟨1, 3, extendPacket4 0x2e40168⟩,
      ⟨1, 4, extendPacket4 0x11540000⟩,
      ⟨1, 5, extendPacket4 0x91⟩,
      ⟨2, 3, extendPacket4 0x239⟩,
      ⟨2, 4, extendPacket4 0x191004c⟩,
      ⟨3, 4, extendPacket4 0x240351⟩,
      ⟨3, 5, extendPacket4 0x91⟩,
      ⟨4, 5, extendPacket4 0x91⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x190019, extendPacket4 0x60001, extendPacket4 0x2a802a80⟩,
      ⟨extendPacket4 0x23007d, extendPacket4 0x230005, extendPacket4 0x30031089⟩,
      ⟨extendPacket4 0x7a0016, extendPacket4 0x50006, extendPacket4 0x1e000a0a⟩,
      ⟨extendPacket4 0x1b0022, extendPacket4 0xf000a, extendPacket4 0x4836006⟩,
      ⟨extendPacket4 0x19002d, extendPacket4 0x6000d, extendPacket4 0x5005⟩], [
      ⟨0, 1, extendPacket4 0x6818⟩,
      ⟨0, 2, extendPacket4 0x2a8e0888⟩,
      ⟨0, 3, extendPacket4 0x408b031d⟩,
      ⟨0, 4, extendPacket4 0xb04⟩,
      ⟨0, 5, extendPacket4 0x208a0000⟩,
      ⟨1, 2, extendPacket4 0x1801426f⟩,
      ⟨1, 3, extendPacket4 0x470b2057⟩,
      ⟨1, 5, extendPacket4 0x10890000⟩,
      ⟨2, 3, extendPacket4 0x1911305⟩,
      ⟨2, 4, extendPacket4 0xb04⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x610049, extendPacket4 0xa0009, extendPacket4 0x50052805⟩,
      ⟨extendPacket4 0x780034, extendPacket4 0xc000c, extendPacket4 0x19803300⟩,
      ⟨extendPacket4 0x690046, extendPacket4 0xe000e, extendPacket4 0x28051806⟩,
      ⟨extendPacket4 0x1e0039, extendPacket4 0x150011, extendPacket4 0x61802121⟩,
      ⟨extendPacket4 0x610052, extendPacket4 0xa0012, extendPacket4 0x2222⟩], [
      ⟨0, 1, extendPacket4 0xa20⟩,
      ⟨0, 2, extendPacket4 0x1910a20⟩,
      ⟨0, 3, extendPacket4 0x6001213f⟩,
      ⟨0, 4, extendPacket4 0x60012a3b⟩,
      ⟨1, 2, extendPacket4 0x7e113003⟩,
      ⟨1, 3, extendPacket4 0x780213f⟩,
      ⟨1, 4, extendPacket4 0x213f⟩,
      ⟨2, 3, extendPacket4 0x49d0124⟩,
      ⟨2, 4, extendPacket4 0x1910855⟩,
      ⟨3, 4, extendPacket4 0x351⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x630023, extendPacket4 0x30023, extendPacket4 0x30033003⟩,
      ⟨extendPacket4 0x6b006b, extendPacket4 0x70003, extendPacket4 0x48034803⟩,
      ⟨extendPacket4 0x640064, extendPacket4 0x100004, extendPacket4 0x78007800⟩], [
      ⟨0, 1, extendPacket4 0x70886ab0⟩,
      ⟨0, 2, extendPacket4 0x48030a20⟩,
      ⟨0, 4, extendPacket4 0x60010000⟩,
      ⟨0, 5, extendPacket4 0x1221⟩,
      ⟨1, 2, extendPacket4 0xc157220⟩,
      ⟨1, 3, extendPacket4 0x5400000⟩,
      ⟨1, 4, extendPacket4 0x11540000⟩,
      ⟨1, 5, extendPacket4 0x208a⟩,
      ⟨2, 3, extendPacket4 0x5400000⟩,
      ⟨2, 4, extendPacket4 0x9550000⟩,
      ⟨2, 5, extendPacket4 0x1221⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x130003, extendPacket4 0xb0033, extendPacket4 0x3030303⟩,
      ⟨extendPacket4 0x16003b, extendPacket4 0x11000b, extendPacket4 0xa0a0303⟩,
      ⟨extendPacket4 0x750003, extendPacket4 0x120033, extendPacket4 0x9090000⟩], [
      ⟨0, 1, extendPacket4 0x408b6090⟩,
      ⟨0, 2, extendPacket4 0x91952e6⟩,
      ⟨0, 3, extendPacket4 0x408b2173⟩,
      ⟨0, 4, extendPacket4 0x408b2b1f⟩,
      ⟨0, 5, extendPacket4 0x3003⟩,
      ⟨1, 2, extendPacket4 0xa040000⟩,
      ⟨1, 3, extendPacket4 0x408b201b⟩,
      ⟨1, 4, extendPacket4 0x408b201b⟩,
      ⟨1, 5, extendPacket4 0x208a⟩,
      ⟨2, 3, extendPacket4 0x3510000⟩,
      ⟨2, 4, extendPacket4 0x3510855⟩,
      ⟨2, 5, extendPacket4 0x2e4⟩,
      ⟨3, 4, extendPacket4 0x351⟩,
      ⟨3, 5, extendPacket4 0x168⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1410
