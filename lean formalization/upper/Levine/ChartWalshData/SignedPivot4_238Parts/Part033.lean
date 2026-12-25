import Levine.ChartWalshData.SignedPivot4_238Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0xb600b600b100b7, 0xba00ba000c00bb], 6, ![
    ⟨extendPacket4 0x310031009200f1, extendPacket4 0x554155416f025f01⟩,
    ⟨extendPacket4 0x52005200ac0052, extendPacket4 0x654265420e886542⟩,
    ⟨extendPacket4 0xd000d000f100d0, extendPacket4 0xa440a445f010a44⟩,
    ⟨extendPacket4 0x6c006c00d0006c, extendPacket4 0x4c804c80a4404c8⟩,
    ⟨extendPacket4 0x40004000400040, extendPacket4 0x320032003200320⟩,
    ⟨extendPacket4 0xe000e000e000e0, extendPacket4 0xa500a500a500a50⟩], [
    ⟨16, [
      ⟨extendPacket4 0x3e003e003e0021, extendPacket4 0xa000a00030005, extendPacket4 0x208a208a410a5005⟩,
      ⟨extendPacket4 0xf000f0021003e, extendPacket4 0xb000b000c000a, extendPacket4 0x4b004b5005410a⟩,
      ⟨extendPacket4 0x23002300110011, extendPacket4 0x13001300240021, extendPacket4 0x2121212111111111⟩,
      ⟨extendPacket4 0xe000e000e000e, extendPacket4 0x2e002e002b002e, extendPacket4 0x1980198001e001e⟩,
      ⟨extendPacket4 0x1c001c003e0021, extendPacket4 0x3c003c00030005, extendPacket4 0x78007800000000⟩], [
      ⟨0, 1, extendPacket4 0x217e217e41204120⟩,
      ⟨0, 2, extendPacket4 0x4120517f⟩,
      ⟨0, 3, extendPacket4 0x5f005f40574120⟩,
      ⟨0, 4, extendPacket4 0x26b026b00000000⟩,
      ⟨0, 5, extendPacket4 0x34803480177105f⟩,
      ⟨1, 2, extendPacket4 0x316⟩,
      ⟨1, 3, extendPacket4 0x205d205d023f0000⟩,
      ⟨1, 4, extendPacket4 0x2121212100000000⟩,
      ⟨1, 5, extendPacket4 0x17c017c023f0316⟩,
      ⟨2, 3, extendPacket4 0x2e302e31055005e⟩,
      ⟨2, 4, extendPacket4 0x123012300000000⟩,
      ⟨2, 5, extendPacket4 0x1055005e⟩,
      ⟨3, 4, extendPacket4 0x17c017c00000000⟩,
      ⟨3, 5, extendPacket4 0x2e302e3023f005e⟩,
      ⟨4, 5, extendPacket4 0x17c017c00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3100310002000d, extendPacket4 0x100010019001d, extendPacket4 0x414141410066002d⟩,
      ⟨extendPacket4 0x120012000c0003, extendPacket4 0x12001200320033, extendPacket4 0x4422442200780033⟩,
      ⟨extendPacket4 0x1000100130022, extendPacket4 0x250025003d0036, extendPacket4 0x550055000330066⟩,
      ⟨extendPacket4 0x130013002d001c, extendPacket4 0x370037003e003c, extendPacket4 0x330033002d0078⟩], [
      ⟨0, 1, extendPacket4 0x445744570000026b⟩,
      ⟨0, 2, extendPacket4 0x7430743023f017d⟩,
      ⟨0, 3, extendPacket4 0x31c026b⟩,
      ⟨0, 4, extendPacket4 0x4663466300000000⟩,
      ⟨0, 5, extendPacket4 0x40b040b0177017d⟩,
      ⟨1, 2, extendPacket4 0x1230123023f005e⟩,
      ⟨1, 3, extendPacket4 0x23f0000⟩,
      ⟨1, 5, extendPacket4 0x5f005f00540235⟩,
      ⟨2, 3, extendPacket4 0x540235⟩,
      ⟨2, 4, extendPacket4 0x123012300000123⟩,
      ⟨2, 5, extendPacket4 0x54005e⟩,
      ⟨3, 4, extendPacket4 0x1230000⟩,
      ⟨3, 5, extendPacket4 0x54005e⟩,
      ⟨4, 5, extendPacket4 0x17c017c01230123⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x63006300630012, extendPacket4 0x3000300050012, extendPacket4 0x3003300330036600⟩,
      ⟨extendPacket4 0x6c006c001f0082, extendPacket4 0x80008000f0006, extendPacket4 0x4c804c8140a6600⟩,
      ⟨extendPacket4 0x1d001d001d0012, extendPacket4 0x19001900160012, extendPacket4 0x5280528042090000⟩,
      ⟨extendPacket4 0x3f003f00920012, extendPacket4 0x2f002f00010012, extendPacket4 0x4b004b66000000⟩,
      ⟨extendPacket4 0x82008200630012, extendPacket4 0x6000600050012, extendPacket4 0x6600660000000000⟩], [
      ⟨0, 1, extendPacket4 0x74547454452b0348⟩,
      ⟨0, 2, extendPacket4 0x4663466366354740⟩,
      ⟨0, 3, extendPacket4 0x55fd55fd01230000⟩,
      ⟨0, 4, extendPacket4 0x500250024408471e⟩,
      ⟨0, 5, extendPacket4 0x123012300000000⟩,
      ⟨1, 2, extendPacket4 0x234a234a10012121⟩,
      ⟨1, 3, extendPacket4 0x5f005f040b0000⟩,
      ⟨1, 4, extendPacket4 0x31c2314⟩,
      ⟨1, 5, extendPacket4 0x123012300000000⟩,
      ⟨2, 3, extendPacket4 0x26b026b11220000⟩,
      ⟨2, 4, extendPacket4 0x3480348040b0000⟩,
      ⟨3, 4, extendPacket4 0x3c003c000000000⟩,
      ⟨3, 5, extendPacket4 0x26b026b00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_238
