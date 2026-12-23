import Levine.ChartWalshData.SignedPivot4_2532Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0xd3007700510025002400f500760011], 7, ![
    ⟨extendPacket3 0x110091002200d2005100a2005100e2, extendPacket3 0x55414e416622787250417d2250417822⟩,
    ⟨extendPacket3 0x74002200f4006100d2001100220004, extendPacket3 0x7d286622662850117872554166227878⟩,
    ⟨extendPacket3 0xc8008800880088008800c800880088, extendPacket3 0x61806480648064806480618064806480⟩,
    ⟨extendPacket3 0xa200e0009100100010006000e00051, extendPacket3 0x7d221e444e410014001405441e445041⟩,
    ⟨extendPacket3 0x200030002000340034003000300020, extendPacket3 0x440050004478287828005000500044⟩,
    ⟨extendPacket3 0x7000f400f000400040007400f40040, extendPacket3 0x55066281e50050005007d2866280500⟩,
    ⟨extendPacket3 0xc00080008000c000c000c0008000c0, extendPacket3 0x1e001b001b001e001e001e001b001e00⟩], [
    ⟨16, [
      ⟨extendPacket3 0xd9003b00220071001b001100220004, extendPacket3 0x500070001000a000f000200020002, extendPacket3 0x20c140a16600500540a1414166006060⟩,
      ⟨extendPacket3 0x1e0071007c004a00110071001200d9, extendPacket3 0xe00090006000d0021000a0012000c, extendPacket3 0x208a500502a810a455005005424220c1⟩,
      ⟨extendPacket3 0x31004a0047002b001a000a0043003b, extendPacket3 0x11000e000b000f0026000d0013000d, extendPacket3 0x5050066420904b010c20066300340a1⟩,
      ⟨extendPacket3 0x4500db003b00c8004b002100d00004, extendPacket3 0x13000f000d00240027001200180002, extendPacket3 0x2d028504836180003311111e000000⟩,
      ⟨extendPacket3 0x4a00d000d200d80001004b00090004, extendPacket3 0x1c00180021002c00290017001d0002, extendPacket3 0x18060a1430302094005500330a410000⟩,
      ⟨extendPacket3 0x700047002600d700d3001100220004, extendPacket3 0x2000230023003b002b000200020002, extendPacket3 0x550004b121205050505000000000000⟩,
      ⟨extendPacket3 0x4002400220071001b001100220004, extendPacket3 0x2200380001000a000f000200020002, extendPacket3 0x18181818000000000000000000000000⟩,
      ⟨extendPacket3 0x35003b00220071001b001100220004, extendPacket3 0x3300070001000a000f000200020002, extendPacket3 0x2d0000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x127443fb443a52bd52c3007f318f7220⟩,
      ⟨0, 2, extendPacket3 0x3281440407aa550052800000005520a0⟩,
      ⟨0, 3, extendPacket3 0x1274565a40de6001408b52ff5bd11221⟩,
      ⟨0, 4, extendPacket3 0x1445000000000000000013fb00000000⟩,
      ⟨0, 5, extendPacket3 0x158b0a5f23ee6781408b000000000000⟩,
      ⟨1, 2, extendPacket3 0xbbb030f049b07800055005500000000⟩,
      ⟨1, 3, extendPacket3 0x2b1b035a031b000020f5005544501246⟩,
      ⟨1, 4, extendPacket3 0xa200325000000170000000067810000⟩,
      ⟨1, 5, extendPacket3 0xa75030f111007972720000000000000⟩,
      ⟨2, 3, extendPacket3 0x1b104da049b0780208a00550a0a604c⟩,
      ⟨2, 4, extendPacket3 0x550000000000000000005500000000⟩,
      ⟨2, 5, extendPacket3 0x270a208a000000000000⟩,
      ⟨3, 4, extendPacket3 0x7f1104000000170000000000000000⟩,
      ⟨3, 5, extendPacket3 0x117b000007800780000000000000⟩,
      ⟨4, 5, extendPacket3 0x1ce007f000007800000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x110012001900d2004100d900d900dd, extendPacket3 0x10012000c0001000900060005000e, extendPacket3 0x5500660020c130305050348034800c21⟩,
      ⟨extendPacket3 0xf007c00020034004a00d30039003f, extendPacket3 0xf002400110010000e000b000d000f, extendPacket3 0x48302a82244282818600c2128052409⟩,
      ⟨extendPacket3 0x3e0014003f00210034002b004a0024, extendPacket3 0x1e0028002f00220010001f000e0012, extendPacket3 0x1866060048311115028003318062828⟩,
      ⟨extendPacket3 0x41000d000600150024001e001b00dd, extendPacket3 0x31002d0033003200180025000f000e, extendPacket3 0x50051089060609091818208a04830000⟩,
      ⟨extendPacket3 0x110011001900d20041004400d900dd, extendPacket3 0x10041000c0001000900300005000e, extendPacket3 0x1441000000000000181800000000⟩], [
      ⟨0, 1, extendPacket3 0x631440407806a1c1274187e120b004d⟩,
      ⟨0, 2, extendPacket3 0x7d5048f23bb603c124815a100002d00⟩,
      ⟨0, 3, extendPacket3 0x7ff16d1031b000052800d8a5b842acd⟩,
      ⟨0, 4, extendPacket3 0x52d54404270a122140e219db00002a80⟩,
      ⟨0, 5, extendPacket3 0x4145408b4445183c0000388b00000000⟩,
      ⟨0, 6, extendPacket3 0x16d1000000000000000000000000⟩,
      ⟨1, 2, extendPacket3 0x32504b160160a2020df0780002a⟩,
      ⟨1, 3, extendPacket3 0x600100550000000001da6905002a⟩,
      ⟨1, 4, extendPacket3 0x1e423850055120b0a7500550000002a⟩,
      ⟨1, 5, extendPacket3 0x13c5238500000000000001f000000000⟩,
      ⟨2, 3, extendPacket3 0x158b270a00000000000007800000⟩,
      ⟨2, 4, extendPacket3 0x1ce0000000027200000005500000000⟩,
      ⟨2, 5, extendPacket3 0x4ce00000000018f00000000⟩,
      ⟨3, 4, extendPacket3 0x7f000000000000002a01da00000000⟩,
      ⟨3, 5, extendPacket3 0x117b43c500000000000000000000⟩,
      ⟨3, 6, extendPacket3 0x120b000000000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x1ce0000034e07aa0000007f00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x15002200d4003b00d2001b002b001b, extendPacket3 0x230002001200070002000f001f001d, extendPacket3 0x9092222606048033030480348030483⟩,
      ⟨extendPacket3 0xdd0019004500dd00d90041000f001f, extendPacket3 0x270005001a00160005001a0027001f, extendPacket3 0x8912a802805089134805050004b0483⟩,
      ⟨extendPacket3 0x3a00290004002e000b000f0014001b, extendPacket3 0x3c001500220035000700270028001d, extendPacket3 0x18608911860409204b0004b48480000⟩,
      ⟨extendPacket3 0x4e000b0041003b00d20024002b001b, extendPacket3 0x3e00170038000700020038001f001d, extendPacket3 0x1e0033500500000000181800000000⟩], [
      ⟨0, 1, extendPacket3 0x2a07ff4390001752bc390404a41246⟩,
      ⟨0, 2, extendPacket3 0x19b270a0000409c720a4b2444500000⟩,
      ⟨0, 3, extendPacket3 0x1e4000063300000000013fb0951126c⟩,
      ⟨0, 4, extendPacket3 0xd8a03314a9600004b24408b0000⟩,
      ⟨0, 5, extendPacket3 0x1390000040a160160000198e007f0000⟩,
      ⟨1, 2, extendPacket3 0xbbb242f0000409c67bd215003240780⟩,
      ⟨1, 3, extendPacket3 0x19b000003310000000013d1097b1221⟩,
      ⟨1, 4, extendPacket3 0x1ce007f00550017000001da030e0000⟩,
      ⟨1, 5, extendPacket3 0x13c50000114500000000018f408b0000⟩,
      ⟨2, 3, extendPacket3 0x1b1000000000000000000000a0a0000⟩,
      ⟨2, 4, extendPacket3 0x19b048f000000000000000000000000⟩,
      ⟨2, 5, extendPacket3 0x208a0000002a002a0000⟩,
      ⟨3, 4, extendPacket3 0xa0a0000000000000a0a0000⟩,
      ⟨3, 5, extendPacket3 0x550000180100000000002a097b0000⟩,
      ⟨4, 5, extendPacket3 0x19b0000114500000000007f00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 2532 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2532 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 2532 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532


namespace Levine.ChartWalshPrice.SignedPivot4_2532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2532
