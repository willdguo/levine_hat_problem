import Levine.ChartWalshData.SignedPivot4_5280Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 5280 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 3 0

def packet8 : Section.Packet :=
  ⟨3, masks 8 3 [0x620062006200620061006600e900c1], 7, ![
    ⟨extendPacket8 0xf100f100f100f1008200f100c200c2, extendPacket8 0x20412041204120410662204112221222⟩,
    ⟨extendPacket8 0x94009400940094009400c200d400d4, extendPacket8 0x1868186818681868186812220c280c28⟩,
    ⟨extendPacket8 0xe800e800e800e800e800e8005100e8, extendPacket8 0xa800a800a800a800a800a8041010a80⟩,
    ⟨extendPacket8 0x8000800080008000800080006000c0, extendPacket8 0x60046004600460046004600415047444⟩,
    ⟨extendPacket8 0xc200c200c200c200b100d4007000d0, extendPacket8 0x122212221222122234010c2815107450⟩,
    ⟨extendPacket8 0x900090009000900090009000a000b1, extendPacket8 0x60106010601060106010601061403401⟩,
    ⟨extendPacket8 0xe000e000e000e000e000e000e800e0, extendPacket8 0x7500750075007500750075000a807500⟩], [
    ⟨16, [
      ⟨extendPacket8 0x9400940094009400f800fe00410016, extendPacket8 0x2000200020002002c0016001c0003, extendPacket8 0x18601860186018600a14140a41140a0a⟩,
      ⟨extendPacket8 0xe100e100e100e1001e00e1003c002a, extendPacket8 0x290029002900290047002900420005, extendPacket8 0x55005500550055208a005502a808a2⟩,
      ⟨extendPacket8 0xf800f800f800f8009e0011009e003c, extendPacket8 0x2c002c002c002c004f0041004b0006, extendPacket8 0xa140a140a140a1401861441018602a8⟩,
      ⟨extendPacket8 0x11001100110011001a009e000b0016, extendPacket8 0x410041004100410065005e00550003, extendPacket8 0x550055005500550001e0018600330000⟩,
      ⟨extendPacket8 0x1c001c001c001c000c008e001d0016, extendPacket8 0x4e004e004e004e0066007600560003, extendPacket8 0x2a802a802a802a80078019842090000⟩,
      ⟨extendPacket8 0x15001500150015001800fe00410016, extendPacket8 0x63006300630063006c0016001c0003, extendPacket8 0x24092409240924092a80000000000000⟩,
      ⟨extendPacket8 0x1800180018001800f800fe00410016, extendPacket8 0x6c006c006c006c002c0016001c0003, extendPacket8 0x61806180618061800000000000000000⟩], [
      ⟨0, 1, extendPacket8 0x4900490049004908e8112808a2002a⟩,
      ⟨0, 2, extendPacket8 0x888000003d70282⟩,
      ⟨0, 3, extendPacket8 0x415d415d415d415d2416415503d70000⟩,
      ⟨0, 4, extendPacket8 0x215c215c215c215c0000052203d70000⟩,
      ⟨0, 5, extendPacket8 0x215c215c215c215c0529415500000000⟩,
      ⟨0, 6, extendPacket8 0x114311431143114302a8004108880000⟩,
      ⟨1, 2, extendPacket8 0x19a819a819a819a800001128406b0888⟩,
      ⟨1, 3, extendPacket8 0x19a819a819a819a82115239701550000⟩,
      ⟨1, 4, extendPacket8 0x13c113c113c113c124160000002a0000⟩,
      ⟨1, 5, extendPacket8 0x888088808880888213f23bd00000000⟩,
      ⟨1, 6, extendPacket8 0x2cd42cd42cd42cd40da1140a00000000⟩,
      ⟨2, 3, extendPacket8 0x41144114411441140000239741140000⟩,
      ⟨2, 4, extendPacket8 0x52200000000⟩,
      ⟨2, 5, extendPacket8 0x23972397239723970000239700000000⟩,
      ⟨2, 6, extendPacket8 0x1b001b001b001b000000000041140000⟩,
      ⟨3, 4, extendPacket8 0x6502211501550000⟩,
      ⟨3, 5, extendPacket8 0x60016001600160012115211500000000⟩,
      ⟨3, 6, extendPacket8 0x110a110a110a110a2115211503d70000⟩,
      ⟨4, 5, extendPacket8 0x6502213f00000000⟩,
      ⟨4, 6, extendPacket8 0x30353035303530350000140a01550000⟩,
      ⟨5, 6, extendPacket8 0x5000500050005002115211500000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1900190019001900820019001600fe, extendPacket8 0x50005000500050001000500030007, extendPacket8 0x2a802a802a802a8006602a80140a140a⟩,
      ⟨extendPacket8 0x140014001400140094000f00310002, extendPacket8 0xa000a000a000a00020017000c0009, extendPacket8 0x28282828282828281860048350054422⟩,
      ⟨extendPacket8 0xd000d000d000d00fe000900210014, extendPacket8 0xf000f000f000f0007002d0014000a, extendPacket8 0x2a802a802a802a8140a280544115028⟩,
      ⟨extendPacket8 0x1900190019001900120006000600fe, extendPacket8 0x50005000500050021003a001b0007, extendPacket8 0x22220606001e0000⟩,
      ⟨extendPacket8 0x1900190019001900040019001600fe, extendPacket8 0x50005000500050022000500030007, extendPacket8 0x2828000000000000⟩], [
      ⟨0, 1, extendPacket8 0x19a819a819a819a8004a23970000002a⟩,
      ⟨0, 2, extendPacket8 0x215c215c215c215c05030000103c1117⟩,
      ⟨0, 3, extendPacket8 0x604860486048604800002115155f5003⟩,
      ⟨0, 4, extendPacket8 0x215c215c215c215c301c2115017f0000⟩,
      ⟨0, 5, extendPacket8 0x282600100000000⟩,
      ⟨0, 6, extendPacket8 0x501e501e501e501e0000441c00000000⟩,
      ⟨1, 2, extendPacket8 0x8eb08eb08eb08eb110902820436051d⟩,
      ⟨1, 3, extendPacket8 0x8c108c108c108c10000213f155f4409⟩,
      ⟨1, 4, extendPacket8 0x13c113c113c113c124160000017f0000⟩,
      ⟨1, 5, extendPacket8 0x888002a00000000⟩,
      ⟨1, 6, extendPacket8 0x30353035303530350000000000000000⟩,
      ⟨2, 3, extendPacket8 0x28202820282028200002b1f445d0000⟩,
      ⟨2, 4, extendPacket8 0x282445d0000⟩,
      ⟨2, 5, extendPacket8 0xa0a00000000⟩,
      ⟨2, 6, extendPacket8 0x241d00000000⟩,
      ⟨3, 4, extendPacket8 0x2437041c0000⟩,
      ⟨4, 5, extendPacket8 0x52200000000⟩,
      ⟨4, 6, extendPacket8 0x30353035303530350000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2a002a002a002a004f001f002a0006, extendPacket8 0x140014001400140017003f0041001b, extendPacket8 0x8a208a208a208a2208a300308a20a0a⟩,
      ⟨extendPacket8 0x4f004f004f004f00e000e000fe000a, extendPacket8 0x17001700170017004000400043004d, extendPacket8 0x208a208a208a208a55005500140a08a2⟩,
      ⟨extendPacket8 0x400040004000400080008001b001c, extendPacket8 0x2200220022002200440044004d004e, extendPacket8 0x28282828282828287f8066004c8002a8⟩,
      ⟨extendPacket8 0x2a002a002a002a000a0007000d0006, extendPacket8 0x14001400140014004d0053004e001b, extendPacket8 0x8a2030350280000⟩,
      ⟨extendPacket8 0x2a002a002a002a001c001f002a0006, extendPacket8 0x14001400140014004e003f0041001b, extendPacket8 0x2a8000000000000⟩], [
      ⟨0, 1, extendPacket8 0x19a819a819a819a81e2a1380002a002a⟩,
      ⟨0, 2, extendPacket8 0x29d429d429d429d40529211553800282⟩,
      ⟨0, 3, extendPacket8 0x282600113c10000⟩,
      ⟨0, 4, extendPacket8 0x217621762176217626be000000000282⟩,
      ⟨0, 5, extendPacket8 0x60486048604860480000600100000000⟩,
      ⟨0, 6, extendPacket8 0x501e501e501e501e16a2211500000282⟩,
      ⟨1, 2, extendPacket8 0x8eb08eb08eb08eb11231b224daa0888⟩,
      ⟨1, 3, extendPacket8 0x88811020deb0000⟩,
      ⟨1, 4, extendPacket8 0x8eb08eb08eb08eb243c1e0000000888⟩,
      ⟨1, 5, extendPacket8 0x8eb08eb08eb08eb0000110200000000⟩,
      ⟨1, 6, extendPacket8 0x2a351f00000888⟩,
      ⟨2, 3, extendPacket8 0x6001600100000000⟩,
      ⟨2, 4, extendPacket8 0x2694052200000000⟩,
      ⟨2, 6, extendPacket8 0x781000002820000⟩,
      ⟨3, 6, extendPacket8 0x2820000⟩,
      ⟨4, 6, extendPacket8 0x2416211500000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1d001d001d001d0016000100020012, extendPacket8 0x270027002700270003006900290011, extendPacket8 0x52805280528052800a0a050560606060⟩,
      ⟨extendPacket8 0xe000e000e000e00002001800140004, extendPacket8 0x400040004000400009006c002a0012, extendPacket8 0x55005500550055002222078060606060⟩,
      ⟨extendPacket8 0x80008000800080014001700020012, extendPacket8 0x44004400440044000a007b00290011, extendPacket8 0x7800780078007802828030300000000⟩,
      ⟨extendPacket8 0x1d001d001d001d0016000e00020012, extendPacket8 0x270027002700270003007e00290011, extendPacket8 0x18600000000⟩], [
      ⟨0, 1, extendPacket8 0x1e2a239714201420⟩,
      ⟨0, 2, extendPacket8 0x23de23de23de23de0000000041140000⟩,
      ⟨0, 3, extendPacket8 0x282411405496548⟩,
      ⟨0, 4, extendPacket8 0x301c211500000000⟩,
      ⟨0, 5, extendPacket8 0x60486048604860480000000020400000⟩,
      ⟨0, 6, extendPacket8 0x30563056305630560000441c00000000⟩,
      ⟨1, 2, extendPacket8 0x13c113c113c113c10000028241140000⟩,
      ⟨1, 3, extendPacket8 0x60016001600160010888211511437142⟩,
      ⟨1, 4, extendPacket8 0x2416000000000000⟩,
      ⟨1, 5, extendPacket8 0x11431143114311430000000020400000⟩,
      ⟨1, 6, extendPacket8 0x30563056305630560000000000000000⟩,
      ⟨2, 3, extendPacket8 0x60016001600160010000211500000000⟩,
      ⟨2, 4, extendPacket8 0x28200000000⟩,
      ⟨2, 5, extendPacket8 0x2820282028202820000000000000000⟩,
      ⟨2, 6, extendPacket8 0x7820782078207820000241d00000000⟩,
      ⟨3, 4, extendPacket8 0x211500000000⟩,
      ⟨3, 5, extendPacket8 0x60016001600160010000000000000000⟩,
      ⟨3, 6, extendPacket8 0x60016001600160010000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x90009000900090031002a0012001a, extendPacket8 0x2d002d002d002d0018000600310055, extendPacket8 0x2805280528052805500508a2606001e0⟩,
      ⟨extendPacket8 0x5000500050005000600160004000c, extendPacket8 0x4b004b004b004b002b001200320056, extendPacket8 0x2d002d002d002d0014140a0a606001e0⟩,
      ⟨extendPacket8 0x10001000100010021003c0012001a, extendPacket8 0x690069006900690030001400310055, extendPacket8 0x505050505050505441102a800000000⟩], [
      ⟨0, 1, extendPacket8 0x14200a20⟩,
      ⟨0, 2, extendPacket8 0x490049004900490000000041140888⟩,
      ⟨0, 3, extendPacket8 0x60486048604860482115000005490549⟩,
      ⟨0, 4, extendPacket8 0x215c215c215c215c1420000000000000⟩,
      ⟨0, 5, extendPacket8 0x6048604860486048243c000020400000⟩,
      ⟨0, 6, extendPacket8 0x49004900490049000000000000051d⟩,
      ⟨1, 2, extendPacket8 0xa430a430a430a430000028241140282⟩,
      ⟨1, 3, extendPacket8 0x11431143114311432115000011431143⟩,
      ⟨1, 4, extendPacket8 0x13c113c113c113c11420002a00000000⟩,
      ⟨1, 5, extendPacket8 0x8c108c108c108c13036000020400000⟩,
      ⟨1, 6, extendPacket8 0x3df43df43df43df40000000000001117⟩,
      ⟨2, 3, extendPacket8 0x21152115211521150000000000000000⟩,
      ⟨2, 4, extendPacket8 0x88800000000⟩,
      ⟨3, 4, extendPacket8 0x4417000000000000⟩,
      ⟨3, 5, extendPacket8 0x4114000000000000⟩,
      ⟨3, 6, extendPacket8 0x301f301f301f301f0000000000000000⟩,
      ⟨4, 5, extendPacket8 0x4417000000000000⟩,
      ⟨4, 6, extendPacket8 0x30353035303530350000000000000000⟩,
      ⟨5, 6, extendPacket8 0x5000500050005000000000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x56005600560056008e00db00a200f8, extendPacket8 0x12001200120012006700070009001c, extendPacket8 0xa0a0a0a0a0a0a0a019810c206060a14⟩,
      ⟨extendPacket8 0x99009900990099000e005b007600e0, extendPacket8 0xd000d000d000d006f000f000b0040, extendPacket8 0x285028502850285411410a40a0a5500⟩,
      ⟨extendPacket8 0xfc00fc00fc00fc00ea002500f3001e, extendPacket8 0xe000e000e000e000d0011000d0047, extendPacket8 0x408c408c408c408c44220c214422410a⟩,
      ⟨extendPacket8 0x2700270027002700fc00e700b20018, extendPacket8 0x1b001b001b001b000e00130011005c, extendPacket8 0x480348034803480310a4004b03301e00⟩,
      ⟨extendPacket8 0x5600560056005600330054003700fc, extendPacket8 0x12001200120012001100180017000e, extendPacket8 0x30030c0c4803408c⟩,
      ⟨extendPacket8 0x56005600560056002500db008300fa, extendPacket8 0x1200120012001200120007001d0015, extendPacket8 0x2409000003304092⟩,
      ⟨extendPacket8 0x56005600560056008e00db009500f8, extendPacket8 0x1200120012001200670007001e001c, extendPacket8 0x2d0000⟩], [
      ⟨0, 1, extendPacket8 0x29b729b729b729b71ca823bd02a80a0a⟩,
      ⟨0, 2, extendPacket8 0x23972397239723970d8b2b5e03fd19b5⟩,
      ⟨0, 3, extendPacket8 0x411441144114411426be411403d71688⟩,
      ⟨0, 4, extendPacket8 0x213f213f213f213f0503217e002a13bf⟩,
      ⟨0, 5, extendPacket8 0x2a8000000000000⟩,
      ⟨0, 6, extendPacket8 0x2a8441c0000079f⟩,
      ⟨1, 2, extendPacket8 0x2a802a802a802a81109002a499c07b5⟩,
      ⟨1, 3, extendPacket8 0x213f213f213f213f7122303d09f7145e⟩,
      ⟨1, 4, extendPacket8 0x8880888088808881109002a08880563⟩,
      ⟨1, 5, extendPacket8 0x2a000000000000⟩,
      ⟨1, 6, extendPacket8 0x2a00000000199f⟩,
      ⟨2, 3, extendPacket8 0x6a0b6a0b6a0b6a0b0282299d445d468b⟩,
      ⟨2, 4, extendPacket8 0xa200a200a200a200000000041140282⟩,
      ⟨2, 5, extendPacket8 0x282000000000000⟩,
      ⟨2, 6, extendPacket8 0x28200000000051d⟩,
      ⟨3, 4, extendPacket8 0x602b602b602b602b0000241d01554114⟩,
      ⟨3, 5, extendPacket8 0x4114000000000000⟩,
      ⟨3, 6, extendPacket8 0x4114000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0xc000c000c000c006800f800e1004f, extendPacket8 0x66006600660066000c002c003c0027, extendPacket8 0x2a802a802a802a82a800a140055208a⟩,
      ⟨extendPacket8 0x65006500650065007e004200f80028, extendPacket8 0x3000300030003000f000a0058000c, extendPacket8 0x2828282828282828208a22220a147800⟩,
      ⟨extendPacket8 0x68006800680068005900a5001900d0, extendPacket8 0xc000c000c000c0014001900640010, extendPacket8 0x2a802a802a802a801e00002d20c15050⟩,
      ⟨extendPacket8 0xc000c000c000c00db007e000f00c6, extendPacket8 0x660066006600660015001e00670013, extendPacket8 0x10c2208a34804848⟩,
      ⟨extendPacket8 0xc000c000c000c00cd00890093002e, extendPacket8 0x660066006600660016002500050017, extendPacket8 0x4c8089112214092⟩,
      ⟨extendPacket8 0xc000c000c000c006800f80085004f, extendPacket8 0x66006600660066000c002c00060027, extendPacket8 0xc210000⟩], [
      ⟨0, 1, extendPacket8 0x19a819a819a819a8004a000014201e00⟩,
      ⟨0, 2, extendPacket8 0x215c215c215c215c0000299d03fd113d⟩,
      ⟨0, 3, extendPacket8 0x60486048604860480282211502a83561⟩,
      ⟨0, 4, extendPacket8 0x215c215c215c215c329e213f02a813bf⟩,
      ⟨0, 5, extendPacket8 0x211531290282⟩,
      ⟨0, 6, extendPacket8 0x501e501e501e501e0000000012940000⟩,
      ⟨1, 2, extendPacket8 0x8eb08eb08eb08eb0000028209f70f3d⟩,
      ⟨1, 3, extendPacket8 0x8c108c108c108c10888000008a229e3⟩,
      ⟨1, 4, extendPacket8 0x13c113c113c113c12c9e13aa08a20dbf⟩,
      ⟨1, 5, extendPacket8 0x2a002a002a002a000000002523140a⟩,
      ⟨1, 6, extendPacket8 0x301f301f301f301f000000000c940000⟩,
      ⟨2, 3, extendPacket8 0x2820282028202820000299d01550549⟩,
      ⟨2, 4, extendPacket8 0x78a015502d6⟩,
      ⟨2, 5, extendPacket8 0x2820282028202820000028200000282⟩,
      ⟨2, 6, extendPacket8 0x2820282028202820000241d01550000⟩,
      ⟨3, 4, extendPacket8 0x211500004409⟩,
      ⟨3, 5, extendPacket8 0x211501552408⟩,
      ⟨3, 6, extendPacket8 0x1550000⟩,
      ⟨4, 5, extendPacket8 0x1550000⟩,
      ⟨4, 6, extendPacket8 0x30353035303530350000301701550000⟩,
      ⟨5, 6, extendPacket8 0x1550000⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0xe500e500e500e500a7003300090008, extendPacket8 0xb000b000b000b00130003007c0044, extendPacket8 0x50055005500550050a0a30030a416600⟩,
      ⟨extendPacket8 0x3300330033003300b30068001f00c0, extendPacket8 0x110011001100110019000c007f0008, extendPacket8 0x300330033003300342242a80004b4444⟩,
      ⟨extendPacket8 0x4200420042004200a50099004700d6, extendPacket8 0x18001800180018001a000d0007000b, extendPacket8 0x6006600660066006002d028503034242⟩,
      ⟨extendPacket8 0xe500e500e500e5002700aa00b400ea, extendPacket8 0xb000b000b000b001b000e000a000d, extendPacket8 0x4803180609246006⟩,
      ⟨extendPacket8 0xe500e500e500e500a7003300e50008, extendPacket8 0xb000b000b000b00130003000e0044, extendPacket8 0x2d0000⟩], [
      ⟨0, 1, extendPacket8 0x303530353035303502a8301708880f17⟩,
      ⟨0, 2, extendPacket8 0x239700000a0a⟩,
      ⟨0, 3, extendPacket8 0x211521152115211523972115028226f4⟩,
      ⟨0, 4, extendPacket8 0x213f213f213f213f2115000002820000⟩,
      ⟨0, 5, extendPacket8 0x3d70000⟩,
      ⟨0, 6, extendPacket8 0x501e501e501e501e000000000a0a02a8⟩,
      ⟨1, 2, extendPacket8 0x110209f70000⟩,
      ⟨1, 3, extendPacket8 0x5034503450345034499c301700005560⟩,
      ⟨1, 4, extendPacket8 0xd8008880000⟩,
      ⟨1, 5, extendPacket8 0x9dd0000⟩,
      ⟨1, 6, extendPacket8 0x30353035303530350000241d0a0a1420⟩,
      ⟨2, 3, extendPacket8 0x155051d⟩,
      ⟨3, 4, extendPacket8 0x413e413e413e413e0000000000000000⟩,
      ⟨3, 6, extendPacket8 0x6001⟩,
      ⟨4, 6, extendPacket8 0x30353035303530350000000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x7c007c007c007c006a00960027000e, extendPacket8 0x60006000600060005001a000f005f, extendPacket8 0x2a802a802a802a808a206064803001e⟩,
      ⟨extendPacket8 0xa700a700a700a7007c004d00a4003e, extendPacket8 0x130013001300130006001d0012000f, extendPacket8 0xa0a0a0a0a0a0a0a02a8028518186006⟩,
      ⟨extendPacket8 0xaa00aa00aa00aa0096008f00e300ec, extendPacket8 0x1c001c001c001c000b001f00150016, extendPacket8 0x8a208a208a208a20a0a048300336018⟩,
      ⟨extendPacket8 0x7c007c007c007c006a009600f5000e, extendPacket8 0x60006000600060005001a0016005f, extendPacket8 0x50280000⟩], [
      ⟨0, 1, extendPacket8 0x2a002a002a002a002a239708a2051d⟩,
      ⟨0, 2, extendPacket8 0xa0a0a0a0a0a0a0a0282000051280000⟩,
      ⟨0, 3, extendPacket8 0x2824114002a6548⟩,
      ⟨0, 4, extendPacket8 0x2a002a002a002a00000000017f007e⟩,
      ⟨0, 6, extendPacket8 0x441c0000002a⟩,
      ⟨1, 2, extendPacket8 0x888088808880888088802820deb0000⟩,
      ⟨1, 3, extendPacket8 0x888211508a20549⟩,
      ⟨1, 4, extendPacket8 0x2a002a002a002a0000000009f70563⟩,
      ⟨1, 6, extendPacket8 0x2a⟩,
      ⟨2, 3, extendPacket8 0x8880888088808880000211540410000⟩,
      ⟨2, 4, extendPacket8 0x28202820282028200000000445d0000⟩,
      ⟨2, 6, extendPacket8 0x241d00000000⟩,
      ⟨3, 4, extendPacket8 0x2a002a002a002a000000000000651c⟩,
      ⟨3, 6, extendPacket8 0x54⟩,
      ⟨4, 6, extendPacket8 0x54⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 4 5280 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 2 0

def packet9 : Section.Packet :=
  ⟨2, masks 8 2 [0x9a003900e100a7], 7, ![
    ⟨extendPacket9 0xb100c200c20021, extendPacket9 0x3401122212225411⟩,
    ⟨extendPacket9 0xd4003400d400c2, extendPacket9 0xc2879280c281222⟩,
    ⟨extendPacket9 0xc20051000800e8, extendPacket9 0x122241017f800a80⟩,
    ⟨extendPacket9 0x60008000600010, extendPacket9 0x1504600415040014⟩,
    ⟨extendPacket9 0x900070005100d4, extendPacket9 0x6010151041010c28⟩,
    ⟨extendPacket9 0x40004000700040, extendPacket9 0x1440144015101440⟩,
    ⟨extendPacket9 0xe800e800a000e0, extendPacket9 0xa800a8061407500⟩], [
    ⟨16, [
      ⟨extendPacket9 0x41002100160021, extendPacket9 0x19001400030001, extendPacket9 0x41144411140a4411⟩,
      ⟨extendPacket9 0x10006001e0031, extendPacket9 0x39001b00070009, extendPacket9 0x551414410a5005⟩,
      ⟨extendPacket9 0x170082003100f8, extendPacket9 0x3f00210018000c, extendPacket9 0x4b4b066050050a14⟩,
      ⟨extendPacket9 0x3c001100210016, extendPacket9 0x42002400300012, extendPacket9 0x2a8144144111e00⟩,
      ⟨extendPacket9 0x2a000200410021, extendPacket9 0x44002900380001, extendPacket9 0x8a2422441140000⟩], [
      ⟨0, 1, extendPacket9 0x2899411412141420⟩,
      ⟨0, 2, extendPacket9 0x2293000044770000⟩,
      ⟨0, 3, extendPacket9 0x12d811695057⟩,
      ⟨0, 4, extendPacket9 0x11910bc1420⟩,
      ⟨0, 5, extendPacket9 0x107000000000⟩,
      ⟨1, 2, extendPacket9 0x2a411442690a20⟩,
      ⟨1, 3, extendPacket9 0x19cb402705630000⟩,
      ⟨1, 4, extendPacket9 0x6889751204b60000⟩,
      ⟨1, 5, extendPacket9 0x18cf613200000000⟩,
      ⟨1, 6, extendPacket9 0x888000000000000⟩,
      ⟨2, 3, extendPacket9 0x7cb000005490a1f⟩,
      ⟨2, 4, extendPacket9 0x6283151341140a20⟩,
      ⟨2, 5, extendPacket9 0x6cf054905490000⟩,
      ⟨2, 6, extendPacket9 0x282000000000000⟩,
      ⟨3, 4, extendPacket9 0x245c05490000⟩,
      ⟨3, 5, extendPacket9 0x104200c01d50000⟩,
      ⟨4, 5, extendPacket9 0x4010000005490000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x4f004f0008002a, extendPacket9 0x47004700040006, extendPacket9 0x208a208a078008a2⟩,
      ⟨extendPacket9 0x18000f0006000b, extendPacket9 0x580067002b0007, extendPacket9 0x780348006064803⟩,
      ⟨extendPacket9 0x19001c000e003c, extendPacket9 0x61006a002f0014, extendPacket9 0x20c10528018602a8⟩,
      ⟨extendPacket9 0xf001a0008001d, extendPacket9 0x67007100040015, extendPacket9 0x483112200004209⟩,
      ⟨extendPacket9 0x1c004f0008002a, extendPacket9 0x6a004700040006, extendPacket9 0x348000000000000⟩], [
      ⟨0, 1, extendPacket9 0x203b002a0000412b⟩,
      ⟨0, 2, extendPacket9 0x22b9002a07cb0a0a⟩,
      ⟨0, 3, extendPacket9 0x2a80000⟩,
      ⟨0, 4, extendPacket9 0x5630000412b⟩,
      ⟨0, 5, extendPacket9 0x245c028200000000⟩,
      ⟨0, 6, extendPacket9 0x282000000000000⟩,
      ⟨1, 2, extendPacket9 0x1688002a02820888⟩,
      ⟨1, 3, extendPacket9 0x1169002a05630000⟩,
      ⟨1, 4, extendPacket9 0x114300000a20⟩,
      ⟨1, 5, extendPacket9 0x44d200c00000000⟩,
      ⟨2, 3, extendPacket9 0x2a8000001d50000⟩,
      ⟨2, 4, extendPacket9 0x140a00000282⟩,
      ⟨2, 5, extendPacket9 0x282000007cb0000⟩,
      ⟨3, 4, extendPacket9 0x549054900000000⟩,
      ⟨3, 5, extendPacket9 0x549000000000000⟩,
      ⟨3, 6, extendPacket9 0x282000000000000⟩,
      ⟨4, 6, extendPacket9 0x282000000000000⟩,
      ⟨5, 6, extendPacket9 0x28200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x21001e004f001b, extendPacket9 0x1100430017000f, extendPacket9 0x4411410a208a08a2⟩,
      ⟨extendPacket9 0xfe009e001c00fe, extendPacket9 0x46004b004e0016, extendPacket9 0x140a018602a8140a⟩,
      ⟨extendPacket9 0x1d000d00120006, extendPacket9 0x53004e0061001a, extendPacket9 0x5028408c22221e00⟩,
      ⟨extendPacket9 0xb001e004f000d, extendPacket9 0x5500430017001d, extendPacket9 0x330000000002a8⟩], [
      ⟨0, 1, extendPacket9 0x245c6889002a002a⟩,
      ⟨0, 2, extendPacket9 0x341b02a802821e00⟩,
      ⟨0, 3, extendPacket9 0x202602a8140a⟩,
      ⟨0, 4, extendPacket9 0x140a0000002a002a⟩,
      ⟨0, 5, extendPacket9 0x2a0000⟩,
      ⟨0, 6, extendPacket9 0x44d088802820000⟩,
      ⟨1, 2, extendPacket9 0x2a002a272102a8⟩,
      ⟨1, 3, extendPacket9 0x2a0549002a⟩,
      ⟨1, 4, extendPacket9 0x602b0000002a002a⟩,
      ⟨1, 6, extendPacket9 0x49c0000⟩,
      ⟨2, 3, extendPacket9 0x411425890000⟩,
      ⟨2, 4, extendPacket9 0x203b000020c008a2⟩,
      ⟨2, 5, extendPacket9 0x22420000⟩,
      ⟨2, 6, extendPacket9 0x28223970000⟩,
      ⟨3, 4, extendPacket9 0x2a⟩,
      ⟨3, 6, extendPacket9 0x25890000⟩,
      ⟨4, 6, extendPacket9 0x4010000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x16001300180056, extendPacket9 0x6000d002c0032, extendPacket9 0x1e00212166000a0a⟩,
      ⟨extendPacket9 0x94001500020013, extendPacket9 0x2200160049004b, extendPacket9 0x1860212166001122⟩,
      ⟨extendPacket9 0x82001300180018, extendPacket9 0x24000d002c004c, extendPacket9 0x660000000001e00⟩,
      ⟨extendPacket9 0x16001300180005, extendPacket9 0x6000d002c0059, extendPacket9 0x528⟩], [
      ⟨0, 1, extendPacket9 0x142031650000002a⟩,
      ⟨0, 2, extendPacket9 0x142001196635140a⟩,
      ⟨0, 4, extendPacket9 0x11690000002a⟩,
      ⟨0, 5, extendPacket9 0x140a000002a80000⟩,
      ⟨0, 6, extendPacket9 0x2a8140a⟩,
      ⟨1, 2, extendPacket9 0xa20600105630a20⟩,
      ⟨1, 3, extendPacket9 0x61320000002a⟩,
      ⟨1, 4, extendPacket9 0x71420000002a⟩,
      ⟨1, 5, extendPacket9 0x18e500000563002a⟩,
      ⟨1, 6, extendPacket9 0x4b61143⟩,
      ⟨2, 3, extendPacket9 0x600100000a0a⟩,
      ⟨2, 4, extendPacket9 0x400d00000a20⟩,
      ⟨2, 5, extendPacket9 0x6e5000060010a0a⟩,
      ⟨2, 6, extendPacket9 0x60010a0a⟩,
      ⟨3, 4, extendPacket9 0x2a⟩,
      ⟨4, 5, extendPacket9 0x2a⟩,
      ⟨4, 6, extendPacket9 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x56000400140082, extendPacket9 0x260032004a0022, extendPacket9 0xa0a484818600660⟩,
      ⟨extendPacket9 0x40017000a0094, extendPacket9 0x32003f004d0030, extendPacket9 0x2828484818601860⟩,
      ⟨extendPacket9 0x12000400140008, extendPacket9 0x340032004a0044, extendPacket9 0x2222000000001e00⟩], [
      ⟨0, 1, extendPacket9 0x3056499c18341420⟩,
      ⟨0, 2, extendPacket9 0x245c10701169140a⟩,
      ⟨0, 3, extendPacket9 0x2a80000⟩,
      ⟨0, 4, extendPacket9 0x54900001420⟩,
      ⟨0, 5, extendPacket9 0x45000000000⟩,
      ⟨0, 6, extendPacket9 0x37d140a⟩,
      ⟨1, 2, extendPacket9 0x1e2a28ae0c140a20⟩,
      ⟨1, 3, extendPacket9 0x88805630000⟩,
      ⟨1, 4, extendPacket9 0x888000000000a20⟩,
      ⟨1, 5, extendPacket9 0x1169⟩,
      ⟨1, 6, extendPacket9 0x5630000⟩,
      ⟨2, 3, extendPacket9 0x6118270b0000⟩,
      ⟨2, 4, extendPacket9 0x282140a00000a20⟩,
      ⟨2, 5, extendPacket9 0x45000000a0a⟩,
      ⟨2, 6, extendPacket9 0x3570a0a⟩,
      ⟨3, 4, extendPacket9 0x54900000000⟩,
      ⟨3, 5, extendPacket9 0x45000000000⟩,
      ⟨3, 6, extendPacket9 0x25890000⟩,
      ⟨4, 5, extendPacket9 0x563⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x5000b00040003, extendPacket9 0xb005500620043, extendPacket9 0x21214c8018602121⟩,
      ⟨extendPacket9 0x130018001a0015, extendPacket9 0xd005800650051, extendPacket9 0x21214c8018602121⟩], [
      ⟨0, 1, extendPacket9 0x2011411418340549⟩,
      ⟨0, 2, extendPacket9 0x201112d811690000⟩,
      ⟨0, 3, extendPacket9 0x2a802a80000⟩,
      ⟨0, 4, extendPacket9 0x54900001143⟩,
      ⟨0, 6, extendPacket9 0x888037d0000⟩,
      ⟨1, 2, extendPacket9 0x142028840c140000⟩,
      ⟨1, 3, extendPacket9 0x114308a205630000⟩,
      ⟨1, 4, extendPacket9 0x1420⟩,
      ⟨1, 6, extendPacket9 0x5632100⟩,
      ⟨2, 3, extendPacket9 0x5496118270b0000⟩,
      ⟨2, 4, extendPacket9 0x140a00000000⟩,
      ⟨2, 6, extendPacket9 0x28203570000⟩,
      ⟨3, 4, extendPacket9 0x54900000000⟩,
      ⟨3, 6, extendPacket9 0x28225890000⟩,
      ⟨4, 6, extendPacket9 0x2100⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0xe0065000c0050, extendPacket9 0x5e000600660028, extendPacket9 0x208a282805501414⟩,
      ⟨extendPacket9 0xa00a700e100c9, extendPacket9 0x6c000700780005, extendPacket9 0x8a20a0a00554c80⟩,
      ⟨extendPacket9 0xa200b400b400d2, extendPacket9 0xc000a000a000a, extendPacket9 0x606092409241212⟩,
      ⟨extendPacket9 0xc700e5006800d9, extendPacket9 0xf000e000c000d, extendPacket9 0xc0c002d2a805280⟩,
      ⟨extendPacket9 0x5200270093003a, extendPacket9 0x14000f0011000e, extendPacket9 0x2222480312211806⟩,
      ⟨extendPacket9 0xe00b200590050, extendPacket9 0x5e001100140028, extendPacket9 0x33034800000⟩,
      ⟨extendPacket9 0xe0044000c0050, extendPacket9 0x5e001200660028, extendPacket9 0x601800000000⟩], [
      ⟨0, 1, extendPacket9 0x38de43bc06340000⟩,
      ⟨0, 2, extendPacket9 0x3b1175d0f56⟩,
      ⟨0, 3, extendPacket9 0x245c002a00004448⟩,
      ⟨0, 4, extendPacket9 0x3b1037d0000⟩,
      ⟨0, 5, extendPacket9 0x2a8140a⟩,
      ⟨0, 6, extendPacket9 0x245c000002a80000⟩,
      ⟨1, 2, extendPacket9 0x104728ae0f430a0a⟩,
      ⟨1, 3, extendPacket9 0x467002a04b60015⟩,
      ⟨1, 4, extendPacket9 0x2a611800000000⟩,
      ⟨1, 5, extendPacket9 0x8a2000004b60000⟩,
      ⟨1, 6, extendPacket9 0xcef000005630000⟩,
      ⟨2, 3, extendPacket9 0x282411467ca089d⟩,
      ⟨2, 4, extendPacket9 0x20c00000⟩,
      ⟨2, 5, extendPacket9 0x282000003570000⟩,
      ⟨2, 6, extendPacket9 0x3570000⟩,
      ⟨3, 4, extendPacket9 0x445d0000⟩,
      ⟨3, 5, extendPacket9 0x1d50015⟩,
      ⟨3, 6, extendPacket9 0x1d50000⟩,
      ⟨4, 5, extendPacket9 0x1d50000⟩,
      ⟨4, 6, extendPacket9 0x282000001d50000⟩,
      ⟨5, 6, extendPacket9 0x282000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x44003400ca00e0, extendPacket9 0x12000200050040, extendPacket9 0x483050284c805500⟩,
      ⟨extendPacket9 0xf500f600dc001e, extendPacket9 0x13000300060056, extendPacket9 0x1818410a5280410a⟩,
      ⟨extendPacket9 0xe3009300a200e3, extendPacket9 0x15000500090003, extendPacket9 0x4422112206064422⟩,
      ⟨extendPacket9 0x86003400aa00f5, extendPacket9 0x160002000d0011, extendPacket9 0x140a000018065028⟩], [
      ⟨0, 1, extendPacket9 0x2cfe413e1214140a⟩,
      ⟨0, 2, extendPacket9 0x3056002a43964448⟩,
      ⟨0, 3, extendPacket9 0x11690000⟩,
      ⟨0, 4, extendPacket9 0x401011690000140a⟩,
      ⟨1, 2, extendPacket9 0x2a000040c1002a⟩,
      ⟨1, 3, extendPacket9 0x8a20000⟩,
      ⟨1, 4, extendPacket9 0x600151640000002a⟩,
      ⟨1, 6, extendPacket9 0x1143⟩,
      ⟨2, 3, extendPacket9 0x61e0000⟩,
      ⟨2, 4, extendPacket9 0x6001514e0000002a⟩,
      ⟨2, 6, extendPacket9 0x549⟩,
      ⟨4, 6, extendPacket9 0x549⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x65002a008500f3, extendPacket9 0x300410012000b, extendPacket9 0x282808a20c214224⟩,
      ⟨extendPacket9 0x730009009b0037, extendPacket9 0x5007c00150013, extendPacket9 0x22222a800c214209⟩,
      ⟨extendPacket9 0xa70042008500e5, extendPacket9 0x7000900120019, extendPacket9 0xa0a22220000002d⟩], [
      ⟨0, 1, extendPacket9 0x305628840a200015⟩,
      ⟨0, 2, extendPacket9 0x245c000005490000⟩,
      ⟨0, 3, extendPacket9 0x28202a84101⟩,
      ⟨0, 4, extendPacket9 0x37d4114⟩,
      ⟨0, 6, extendPacket9 0x28200000000⟩,
      ⟨1, 2, extendPacket9 0x1e2a28840a200000⟩,
      ⟨1, 3, extendPacket9 0x8a2056302bd⟩,
      ⟨1, 4, extendPacket9 0x2884056302a8⟩,
      ⟨1, 5, extendPacket9 0x288400000000⟩,
      ⟨1, 6, extendPacket9 0x202600000000⟩,
      ⟨2, 3, extendPacket9 0x470a0000⟩,
      ⟨2, 4, extendPacket9 0x3570000⟩,
      ⟨2, 6, extendPacket9 0x28200000000⟩,
      ⟨3, 4, extendPacket9 0x4588003f⟩,
      ⟨3, 6, extendPacket9 0x28200000000⟩,
      ⟨4, 6, extendPacket9 0x28200000000⟩,
      ⟨5, 6, extendPacket9 0x28200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet9_ok : packet9.valid 4 5280 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5280 ledger0.rates packet9 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280

namespace Levine.ChartWalshPrice.SignedPivot4_5280

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block9 : Section.Block 4 5280 := ⟨ledger0, packet9, ⟨packet9_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5280
