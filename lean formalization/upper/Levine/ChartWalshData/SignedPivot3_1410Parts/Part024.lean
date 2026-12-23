import Levine.ChartWalshData.SignedPivot3_1410Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot3_1410

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x1a001a002b0042], 6, ![
    ⟨extendPacket2 0x19001900190011, extendPacket2 0x2a812a812a815501⟩,
    ⟨extendPacket2 0x640064006c0024, extendPacket2 0x7e487e4801c87b58⟩,
    ⟨extendPacket2 0x72007200720008, extendPacket2 0x6002600260027f80⟩,
    ⟨extendPacket2 0x58005800500010, extendPacket2 0x7ac47ac405440054⟩,
    ⟨extendPacket2 0x20002000280020, extendPacket2 0x32003207ca00320⟩,
    ⟨extendPacket2 0x40004000400072, extendPacket2 0x510051005106002⟩], [
    ⟨16, [
      ⟨extendPacket2 0x10001000a0001, extendPacket2 0x290029001c0009, extendPacket2 0x505050519800055⟩,
      ⟨extendPacket2 0x7c007c007c0009, extendPacket2 0x2a002a002a000d, extendPacket2 0x198019801980055⟩,
      ⟨extendPacket2 0xe000e00040001, extendPacket2 0x2e002e00320009, extendPacket2 0x1e001e18180000⟩,
      ⟨extendPacket2 0xb000b000a0001, extendPacket2 0x350035001c0009, extendPacket2 0x483048300000000⟩], [
      ⟨0, 1, extendPacket2 0x6084608400000780⟩,
      ⟨0, 2, extendPacket2 0x408b408b08880301⟩,
      ⟨0, 3, extendPacket2 0x22a722a708880000⟩,
      ⟨0, 4, extendPacket2 0x2397239700000000⟩,
      ⟨0, 5, extendPacket2 0x8880000⟩,
      ⟨1, 2, extendPacket2 0x263a263a01b50564⟩,
      ⟨1, 3, extendPacket2 0x635063505280000⟩,
      ⟨1, 4, extendPacket2 0x70507051c9c0000⟩,
      ⟨1, 5, extendPacket2 0xe50000⟩,
      ⟨2, 3, extendPacket2 0x200f200f0000001c⟩,
      ⟨2, 4, extendPacket2 0x2312231210890000⟩,
      ⟨2, 5, extendPacket2 0x130013000000000⟩,
      ⟨3, 4, extendPacket2 0x10890000⟩,
      ⟨3, 5, extendPacket2 0x1500000⟩,
      ⟨4, 5, extendPacket2 0x11950000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf000f00070005, extendPacket2 0x700070007001b, extendPacket2 0x48304834209002d⟩,
      ⟨extendPacket2 0x50005000d000d, extendPacket2 0x1b001b001b001f, extendPacket2 0x50505054209002d⟩,
      ⟨extendPacket2 0xa000a00070005, extendPacket2 0x1c001c0007001b, extendPacket2 0x186018600000000⟩], [
      ⟨0, 1, extendPacket2 0x6084608408c40000⟩,
      ⟨0, 2, extendPacket2 0x4223422362a90301⟩,
      ⟨0, 3, extendPacket2 0x22a722a726f30000⟩,
      ⟨0, 4, extendPacket2 0x23972397669d0780⟩,
      ⟨1, 2, extendPacket2 0x2417241700a9001c⟩,
      ⟨1, 3, extendPacket2 0x635063500a90000⟩,
      ⟨1, 4, extendPacket2 0x705070508880000⟩,
      ⟨2, 3, extendPacket2 0x200f200f6001001c⟩,
      ⟨2, 4, extendPacket2 0x2312231260010528⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1900190019002c, extendPacket2 0x1000100010006, extendPacket2 0x2a802a802a8004c8⟩,
      ⟨extendPacket2 0x400040003000c, extendPacket2 0x32003200350016, extendPacket2 0x78007800030307f8⟩,
      ⟨extendPacket2 0x7d007d006b0024, extendPacket2 0x3000300050002, extendPacket2 0x1089108948031818⟩,
      ⟨extendPacket2 0x6b006b001e0031, extendPacket2 0x5000500060011, extendPacket2 0x4803480361801221⟩,
      ⟨extendPacket2 0x16001600190015, extendPacket2 0x6000600010013, extendPacket2 0xa0a0a0a00000909⟩], [
      ⟨0, 1, extendPacket2 0x32ab32ab01501d29⟩,
      ⟨0, 2, extendPacket2 0x422342230a200000⟩,
      ⟨0, 3, extendPacket2 0x4780000⟩,
      ⟨0, 4, extendPacket2 0x28022802669d16a0⟩,
      ⟨0, 5, extendPacket2 0x28022802228b0000⟩,
      ⟨1, 2, extendPacket2 0x400e400e60010635⟩,
      ⟨1, 4, extendPacket2 0x5002500205810971⟩,
      ⟨1, 5, extendPacket2 0x5002500205810000⟩,
      ⟨2, 4, extendPacket2 0x208a01a9⟩,
      ⟨2, 5, extendPacket2 0x20230000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x41004100090011, extendPacket2 0x9000900290001, extendPacket2 0x5005500508915500⟩,
      ⟨extendPacket2 0x640064000e0008, extendPacket2 0x20002002e0004, extendPacket2 0x7800780001986600⟩,
      ⟨extendPacket2 0x2a002a00750035, extendPacket2 0xc000c00030003, extendPacket2 0x1806180609092211⟩,
      ⟨extendPacket2 0x3300330009003d, extendPacket2 0xd000d00290007, extendPacket2 0x3003300300001111⟩], [
      ⟨0, 1, extendPacket2 0x6840684000a93482⟩,
      ⟨0, 2, extendPacket2 0x2a2f2a2f0000562b⟩,
      ⟨0, 3, extendPacket2 0x284e284e08210000⟩,
      ⟨0, 5, extendPacket2 0x93d0000⟩,
      ⟨1, 2, extendPacket2 0x261026100a92716⟩,
      ⟨1, 3, extendPacket2 0x5002500205280000⟩,
      ⟨1, 4, extendPacket2 0xc150000⟩,
      ⟨1, 5, extendPacket2 0x11c0000⟩,
      ⟨2, 3, extendPacket2 0x4c004c00000000⟩,
      ⟨2, 5, extendPacket2 0x11c0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x39003900490019, extendPacket2 0x11001100090005, extendPacket2 0x2121212128052a80⟩,
      ⟨extendPacket2 0x44004400220034, extendPacket2 0x120012000c000a, extendPacket2 0x3048304860064b00⟩,
      ⟨extendPacket2 0x360036003b0039, extendPacket2 0x160016000d0015, extendPacket2 0x1122112248032121⟩,
      ⟨extendPacket2 0x2f002f0049001d, extendPacket2 0x17001700090017, extendPacket2 0x4b004b000040a1⟩], [
      ⟨0, 1, extendPacket2 0x604d604d00000ea1⟩,
      ⟨0, 2, extendPacket2 0x4223422328ab4122⟩,
      ⟨0, 3, extendPacket2 0x4344122⟩,
      ⟨0, 4, extendPacket2 0x13001304416440a⟩,
      ⟨1, 2, extendPacket2 0x126d126d00e50ea1⟩,
      ⟨1, 3, extendPacket2 0xa20⟩,
      ⟨1, 4, extendPacket2 0x130013000002123⟩,
      ⟨2, 3, extendPacket2 0x4c0000⟩,
      ⟨2, 4, extendPacket2 0x130013000000481⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x25002500250004, extendPacket2 0xb000b000b0012, extendPacket2 0x280528050c0c7800⟩,
      ⟨extendPacket2 0x4e004e004e0025, extendPacket2 0xe000e000e000b, extendPacket2 0x60066006408c2805⟩,
      ⟨extendPacket2 0x4b004b0028002d, extendPacket2 0x1500150010000f, extendPacket2 0x480348034c805005⟩], [
      ⟨0, 1, extendPacket2 0x6a216a21284e2f82⟩,
      ⟨0, 2, extendPacket2 0x2a2f2a2f60a85303⟩,
      ⟨0, 3, extendPacket2 0x2a2f2a2f284e5002⟩,
      ⟨0, 4, extendPacket2 0x200f200f6c145002⟩,
      ⟨1, 2, extendPacket2 0x22222222604d0534⟩,
      ⟨1, 3, extendPacket2 0x4223422300002802⟩,
      ⟨1, 4, extendPacket2 0x4803480304d12802⟩,
      ⟨2, 3, extendPacket2 0x200f200f604d001c⟩,
      ⟨2, 4, extendPacket2 0x200f200f60010000⟩,
      ⟨3, 4, extendPacket2 0x4d10000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1410
