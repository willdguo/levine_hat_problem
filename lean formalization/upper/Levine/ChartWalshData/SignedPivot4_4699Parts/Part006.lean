import Levine.ChartWalshData.SignedPivot4_4699Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4699 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4699 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 4699 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699


namespace Levine.ChartWalshPrice.SignedPivot4_4699

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x8e008e008e00a4002200610096001e], 7, ![
    ⟨extendPacket3 0x31003100310011001100e200c50039, extendPacket3 0x5401540154015541554137027d092b81⟩,
    ⟨extendPacket3 0xe200e200e200e200d400f400e200ea, extendPacket3 0x37023702370237022848290837024882⟩,
    ⟨extendPacket3 0xf400f400f4000800080008000800f4, extendPacket3 0x2908290829087f807f807f807f802908⟩,
    ⟨extendPacket3 0x880088008800a00080008000740080, extendPacket3 0x3b843b843b844544440444046d0c4404⟩,
    ⟨extendPacket3 0x200020002000d400e2003100200020, extendPacket3 0x1400140014028483702540101400140⟩,
    ⟨extendPacket3 0x400040004000400040006000400040, extendPacket3 0x14201420142014201420156014201420⟩,
    ⟨extendPacket3 0x980098009800b00090009000900098, extendPacket3 0x3b903b903b9045504410441044103b90⟩], [
    ⟨16, [
      ⟨extendPacket3 0x4d004d004d00a00019007c0027001e, extendPacket3 0xd000d000d00080005000e00030006, extendPacket3 0x408c408c408c444420c1120c4803410a⟩,
      ⟨extendPacket3 0x110011001100270091002700080019, extendPacket3 0x110011001100130009001300040011, extendPacket3 0x144114411441420911440a0a78000a41⟩,
      ⟨extendPacket3 0x700070007007c004d002f002f0007, extendPacket3 0x1700170017001c000f001700070017, extendPacket3 0x484848484848120c408c300330034b4b⟩,
      ⟨extendPacket3 0xa000a000a00a2002f00450027001e, extendPacket3 0x3a003a003a00220017001a00030006, extendPacket3 0x18061806180622221089280500000000⟩,
      ⟨extendPacket3 0x7a007a007a00020048007c0027001e, extendPacket3 0x4200420042002a0024000e00030006, extendPacket3 0xc120c120c1206606180000000000000⟩,
      ⟨extendPacket3 0x4b004b004b00130019007c0027001e, extendPacket3 0x4300430043002b0005000e00030006, extendPacket3 0x8910891089130030000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x541554155415771e7c83032873f44217⟩,
      ⟨0, 2, extendPacket3 0x11341fd42b2a4b5503db⟩,
      ⟨0, 3, extendPacket3 0x44b644b644b6506b5502330100000000⟩,
      ⟨0, 4, extendPacket3 0x400140014001506b1221122100000000⟩,
      ⟨0, 5, extendPacket3 0x144940dc000000000000⟩,
      ⟨0, 6, extendPacket3 0x4b704b704b700000000000000000000⟩,
      ⟨1, 2, extendPacket3 0x34803480348031500000328094209d1⟩,
      ⟨1, 3, extendPacket3 0x15e015e015e208a04fe088800000000⟩,
      ⟨1, 4, extendPacket3 0x76b076b076b005d088801aa0000415f⟩,
      ⟨1, 5, extendPacket3 0x15e015e015e000020c3000000000000⟩,
      ⟨1, 6, extendPacket3 0x1ca01ca01ca00000000000000000000⟩,
      ⟨2, 3, extendPacket3 0xa9e0a9e0a9e005d04b7051d00000000⟩,
      ⟨2, 4, extendPacket3 0x15e015e015e005d0888051d00000159⟩,
      ⟨2, 5, extendPacket3 0x9420942094200000183000000000000⟩,
      ⟨3, 4, extendPacket3 0x21602160216005d000004b700000000⟩,
      ⟨3, 5, extendPacket3 0x14141414141410a30000000000000000⟩,
      ⟨3, 6, extendPacket3 0x1ca01ca01ca00000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x160016001600080011001e0007002a, extendPacket3 0x6000600060004000100070013002a, extendPacket3 0x140a140a140a61805500208a480310a4⟩,
      ⟨extendPacket3 0x7c007c007c00420008004d00280013, extendPacket3 0xc000c000c000a0004001e0014002b, extendPacket3 0x120c120c120c60061e00408c78001221⟩,
      ⟨extendPacket3 0x1b001b001b004a00450002000f000d, extendPacket3 0x2b002b002b000e000b00290017002d, extendPacket3 0x4830483048301860909006630030285⟩,
      ⟨extendPacket3 0xd000d000d0008002700140007002a, extendPacket3 0x2d002d002d00040013002a0013002a, extendPacket3 0x2850285028500004209606000000000⟩], [
      ⟨0, 1, extendPacket3 0x137f137f137f40c8411601aa73f443dd⟩,
      ⟨0, 2, extendPacket3 0x4230423042341021d56208a4b550211⟩,
      ⟨0, 3, extendPacket3 0x15e015e015e41020183349e00004006⟩,
      ⟨0, 4, extendPacket3 0x43dd000000000000⟩,
      ⟨0, 5, extendPacket3 0x1414141414140000000007ff00001030⟩,
      ⟨1, 2, extendPacket3 0x15e015e015e208a0a43000009424095⟩,
      ⟨1, 3, extendPacket3 0x1ca01ca01ca21400888051d00000424⟩,
      ⟨1, 4, extendPacket3 0x4901aa00000000⟩,
      ⟨1, 5, extendPacket3 0x216021602160000000025f700001414⟩,
      ⟨1, 6, extendPacket3 0x1169⟩,
      ⟨2, 3, extendPacket3 0x1ca01ca01ca0197000004b700004006⟩,
      ⟨2, 4, extendPacket3 0x301458800000000⟩,
      ⟨2, 5, extendPacket3 0x421700000000⟩,
      ⟨3, 4, extendPacket3 0x141400000000⟩,
      ⟨3, 5, extendPacket3 0x14141414141400000000051d00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x270027002700110005001600480027, extendPacket3 0x7000700070001002b000300240007, extendPacket3 0xa0a0a0a0a0a144105281e004b004209⟩,
      ⟨extendPacket3 0x2a002a002a0019001c00080013004d, extendPacket3 0x2a002a002a0005002e0004002b000d, extendPacket3 0x8a208a208a220c105281e0003034209⟩,
      ⟨extendPacket3 0x1c001c001c002f00050016001b0027, extendPacket3 0x3c003c003c0017002b0003002f0007, extendPacket3 0x2a802a802a834800000000048030000⟩], [
      ⟨0, 1, extendPacket3 0x16021602160254dc08881fb440980211⟩,
      ⟨0, 2, extendPacket3 0x81c081c081c14490942173c03450000⟩,
      ⟨0, 3, extendPacket3 0x481003db⟩,
      ⟨0, 4, extendPacket3 0x14140000000000000000⟩,
      ⟨0, 5, extendPacket3 0x14141414141400000534000000000000⟩,
      ⟨1, 2, extendPacket3 0xc3f0c3f0c3f4095004909220a070159⟩,
      ⟨1, 3, extendPacket3 0x1e8a1e8a1e8a000000000000034844b1⟩,
      ⟨1, 4, extendPacket3 0x243d243d243d21400000000000000000⟩,
      ⟨1, 5, extendPacket3 0x76b076b076b00000000000000001414⟩,
      ⟨1, 6, extendPacket3 0x1169⟩,
      ⟨2, 3, extendPacket3 0x8880888088800000000000000000159⟩,
      ⟨2, 4, extendPacket3 0x201e201e201e01970000000000000000⟩,
      ⟨2, 5, extendPacket3 0xc3f0c3f0c3f00000534000000000000⟩,
      ⟨3, 4, extendPacket3 0x2820282028200000000000000000000⟩,
      ⟨3, 5, extendPacket3 0x154a154a154a00000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x4230423042300000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4699
