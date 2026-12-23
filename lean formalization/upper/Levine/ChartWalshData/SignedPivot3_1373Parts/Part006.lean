import Levine.ChartWalshData.SignedPivot3_1373Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x620062006200620071002d0013003a], 6, ![
    ⟨extendPacket2 0x110011001100110052005200110019, extendPacket2 0x55015501550155012202220255012a81⟩,
    ⟨extendPacket2 0x740074007400740034001900440044, extendPacket2 0x3d283d283d283d2879182a813c483c48⟩,
    ⟨extendPacket2 0x80008000800080008004c00080052, extendPacket2 0x7f807f807f807f807f8043c87f802202⟩,
    ⟨extendPacket2 0x600060006000600011006800520068, extendPacket2 0x450445044504450455013a8422023a84⟩,
    ⟨extendPacket2 0x520052005200520030003800600030, extendPacket2 0x220222022202220201607ee045040160⟩,
    ⟨extendPacket2 0x700070007000700060007800400070, extendPacket2 0x455045504550455045043ad044304550⟩], [
    ⟨16, [
      ⟨extendPacket2 0x11001100110011000800190019000a, extendPacket2 0x1000100010001000400020005001c, extendPacket2 0x550055005500550007802a802a800186⟩,
      ⟨extendPacket2 0x8000800080008003c0007000f0070, extendPacket2 0x400040004000400060007000f0020, extendPacket2 0x78007800780078006184b0034800550⟩,
      ⟨extendPacket2 0x7c007c007c007c0006000200040001, extendPacket2 0x60006000600060023001900220029, extendPacket2 0x2a802a802a802a8001e600618180055⟩,
      ⟨extendPacket2 0x5000500050005000e000e000c000b, extendPacket2 0xb000b000b000b0027002d00260035, extendPacket2 0x2d002d002d002d0186018606180483⟩,
      ⟨extendPacket2 0xd000d000d000d000800190019000a, extendPacket2 0xf000f000f000f000400020005001c, extendPacket2 0x50055005500550050000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x58bc58bc58bc58bc23bd2a8000000c90⟩,
      ⟨0, 2, extendPacket2 0x5c095c095c095c09208a20371e1e0207⟩,
      ⟨0, 3, extendPacket2 0x410841084108410800002208110c0a8f⟩,
      ⟨0, 4, extendPacket2 0x204f00000085⟩,
      ⟨0, 5, extendPacket2 0x24700000a72⟩,
      ⟨1, 2, extendPacket2 0x2aa02aa02aa02aa25ba6ba008880460⟩,
      ⟨1, 3, extendPacket2 0x182918291829182900000282269508f0⟩,
      ⟨1, 4, extendPacket2 0x550⟩,
      ⟨1, 5, extendPacket2 0x18028218010945⟩,
      ⟨2, 3, extendPacket2 0x9150915091509150000491501850207⟩,
      ⟨2, 4, extendPacket2 0x409500000148⟩,
      ⟨2, 5, extendPacket2 0x1ad0980061f0207⟩,
      ⟨3, 4, extendPacket2 0xc5000001cd⟩,
      ⟨3, 5, extendPacket2 0xc5000000fd⟩,
      ⟨4, 5, extendPacket2 0x148⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4000400040004000400050011000f, extendPacket2 0x220022002200220012001e00010007, extendPacket2 0x505050505050505018180c2155003003⟩,
      ⟨extendPacket2 0x1000100010001000c00090008003a, extendPacket2 0x290029002900290016002a0004000c, extendPacket2 0x5050505050505050019808911e001806⟩,
      ⟨extendPacket2 0x4000400040004003a000b00070005, extendPacket2 0x2200220022002200250033000b001b, extendPacket2 0x180604b04b002805⟩,
      ⟨extendPacket2 0x4000400040004000a00050011000f, extendPacket2 0x220022002200220035001e00010007, extendPacket2 0x186000000000000⟩], [
      ⟨0, 1, extendPacket2 0x11141114111411141801000041103086⟩,
      ⟨0, 2, extendPacket2 0x1ad00c51e1e0207⟩,
      ⟨0, 3, extendPacket2 0x41084108410841080000000041102a05⟩,
      ⟨0, 4, extendPacket2 0x282042000002887⟩,
      ⟨0, 5, extendPacket2 0x500050005000502208007800000000⟩,
      ⟨1, 2, extendPacket2 0x1c9c083528022802⟩,
      ⟨1, 3, extendPacket2 0x5181518151815181000000002a801884⟩,
      ⟨1, 4, extendPacket2 0x1801084d00000000⟩,
      ⟨1, 5, extendPacket2 0x500050005000503da3084d00000000⟩,
      ⟨2, 3, extendPacket2 0x8f022080207⟩,
      ⟨2, 4, extendPacket2 0x60704e500000000⟩,
      ⟨2, 5, extendPacket2 0x282486500000000⟩,
      ⟨3, 4, extendPacket2 0x42000000085⟩,
      ⟨3, 5, extendPacket2 0x500050005000500000007800000000⟩,
      ⟨4, 5, extendPacket2 0x485447000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x680068006800680011003a004c0044, extendPacket2 0xc000c000c000c0008000900060002, extendPacket2 0x2a802a802a802a805500180603483048⟩,
      ⟨extendPacket2 0x1c001c001c001c00340050005d0023, extendPacket2 0xe000e000e000e000200180007000d, extendPacket2 0x2a802a802a802a87800444404c83003⟩,
      ⟨extendPacket2 0x23002300230023005a000c00430029, extendPacket2 0x190019001900190005003400090011, extendPacket2 0x3003300330033003198004c8330020c1⟩,
      ⟨extendPacket2 0x570057005700570025001e00160074, extendPacket2 0x1b001b001b001b000a0005000a0012, extendPacket2 0x2d002d002d002d24096180140a2828⟩,
      ⟨extendPacket2 0x2b002b002b002b002d0055001e007b, extendPacket2 0x1d001d001d001d000e0006000e0015, extendPacket2 0x480348034803480310890909208a08a2⟩,
      ⟨extendPacket2 0x5f005f005f005f00110023004c0044, extendPacket2 0x1f001f001f001f0008000b00060002, extendPacket2 0x50055005500550050000300300000000⟩], [
      ⟨0, 1, extendPacket2 0x393e393e393e393e180128bf31ce0000⟩,
      ⟨0, 2, extendPacket2 0x111411141114111401ad6395079a2a05⟩,
      ⟨0, 3, extendPacket2 0x22b505183a09⟩,
      ⟨0, 4, extendPacket2 0x27f⟩,
      ⟨1, 2, extendPacket2 0x2aa02aa02aa02aa08880bbf22081074⟩,
      ⟨1, 3, extendPacket2 0x498049804980498064821a8300001801⟩,
      ⟨1, 4, extendPacket2 0x93d093d093d093d0000000000000078⟩,
      ⟨2, 3, extendPacket2 0x91509150915091501ad405002820282⟩,
      ⟨2, 4, extendPacket2 0x2117211721172117000044080000027f⟩,
      ⟨2, 5, extendPacket2 0x40ed00000000⟩,
      ⟨3, 4, extendPacket2 0x49d00000000⟩,
      ⟨4, 5, extendPacket2 0x440800000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x700070007000700043004c00030019, extendPacket2 0x200020002000200009000400290001, extendPacket2 0x5500550055005503300034830032a80⟩,
      ⟨extendPacket2 0xc000c000c000c00620068000b000e, extendPacket2 0x2600260026002600110008002d002e, extendPacket2 0x7f807f807f807f822222a804803208a⟩,
      ⟨extendPacket2 0x140014001400140056002400440016, extendPacket2 0xa000a000a000a0013000c00020006, extendPacket2 0x50285028502850281818484830480a0a⟩,
      ⟨extendPacket2 0x79007900790079006a007600550019, extendPacket2 0xd000d000d000d0015000d00030001, extendPacket2 0x618061806180618008a2410a48480000⟩,
      ⟨extendPacket2 0x43004300430043005e006f00030019, extendPacket2 0x110011001100110017000f00290001, extendPacket2 0x33003300330033000198208a00000000⟩], [
      ⟨0, 1, extendPacket2 0x141414141414141423a5208a3c5e0000⟩,
      ⟨0, 2, extendPacket2 0x468a468a468a468a21274120481d0000⟩,
      ⟨0, 3, extendPacket2 0x2208000055042a80⟩,
      ⟨0, 4, extendPacket2 0x11141114111411140000000000000000⟩,
      ⟨0, 5, extendPacket2 0x44082a80⟩,
      ⟨1, 2, extendPacket2 0x2aa02aa02aa02aa2a98220828022a05⟩,
      ⟨1, 3, extendPacket2 0x79ab79ab79ab79ab112402820c150888⟩,
      ⟨1, 4, extendPacket2 0x3003000000000000⟩,
      ⟨1, 5, extendPacket2 0x78007800780078000000007c83080d⟩,
      ⟨2, 3, extendPacket2 0x888088808880888000009f8210f0282⟩,
      ⟨2, 4, extendPacket2 0x2208220822082208032f000000000000⟩,
      ⟨2, 5, extendPacket2 0x2d202d202d202d20000000000000207⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x3a003a003a003a0019006a005a0004, extendPacket2 0x1c001c001c001c000c0011000c0032, extendPacket2 0x18061806180618062a8008a255003048⟩,
      ⟨extendPacket2 0x65006500650065006600730024005d, extendPacket2 0x30003000300030003001300120003, extendPacket2 0x28282828282828280a0a222278001441⟩,
      ⟨extendPacket2 0x6d006d006d006d006e007400680035, extendPacket2 0x7000700070007000700140014000b, extendPacket2 0x2a802a802a802a8208a28282a802409⟩,
      ⟨extendPacket2 0x3f003f003f003f0019006d00790004, extendPacket2 0x17001700170017000c001600150032, extendPacket2 0x3480348034803480000002a807800000⟩,
      ⟨extendPacket2 0x320032003200320019006a005a0004, extendPacket2 0x18001800180018000c0011000c0032, extendPacket2 0x6060606060606060000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x14141414141414142a80280255040078⟩,
      ⟨0, 2, extendPacket2 0xf0a0f0a0f0a0f0a028222b5529e0000⟩,
      ⟨0, 3, extendPacket2 0x5000500050005000000000055043003⟩,
      ⟨0, 4, extendPacket2 0x41102802⟩,
      ⟨0, 5, extendPacket2 0x2802⟩,
      ⟨1, 2, extendPacket2 0x282a282a282a282a0888088828020000⟩,
      ⟨1, 3, extendPacket2 0x18011801180118012802000000000418⟩,
      ⟨1, 4, extendPacket2 0x2a802a802a802a800000000015911949⟩,
      ⟨1, 5, extendPacket2 0x1949⟩,
      ⟨2, 3, extendPacket2 0x31f031f031f031f0282000000000000⟩,
      ⟨2, 4, extendPacket2 0x2820282028202820000000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x190019001900190077003d003a0068, extendPacket2 0x5000500050005000b000e001c0008, extendPacket2 0x2a802a802a802a800a0a528018062a80⟩,
      ⟨extendPacket2 0x74007400740074007f00380035007e, extendPacket2 0x2000200020002000f00100013000e, extendPacket2 0x2d002d002d002d00208a52802805208a⟩,
      ⟨extendPacket2 0x260026002600260038003d003d0067, extendPacket2 0x120012001200120014000e0017000f, extendPacket2 0x1e001e001e001e002a80000050050a0a⟩,
      ⟨extendPacket2 0x5a005a005a005a0077003d00320068, extendPacket2 0x14001400140014000b000e00180008, extendPacket2 0x19801980198019800000000060060000⟩], [
      ⟨0, 1, extendPacket2 0x39163916391639162a80000070960888⟩,
      ⟨0, 2, extendPacket2 0x139613961396139602820000481d0282⟩,
      ⟨0, 3, extendPacket2 0x55040000⟩,
      ⟨0, 4, extendPacket2 0x5000500050005000000000000000000⟩,
      ⟨1, 2, extendPacket2 0x88842d228022a05⟩,
      ⟨1, 3, extendPacket2 0x280202820c150000⟩,
      ⟨1, 4, extendPacket2 0x2395239523952395280212ce00000000⟩,
      ⟨2, 3, extendPacket2 0x28250a1210f0000⟩,
      ⟨2, 4, extendPacket2 0x23952395239523950282409500000000⟩,
      ⟨3, 4, extendPacket2 0x108900000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x900090009000900020026002c0026, extendPacket2 0x2d002d002d002d0031001500160016, extendPacket2 0x2a802a802a802a800660140a04c8140a⟩,
      ⟨extendPacket2 0x370037003700370015003f0076003f, extendPacket2 0x13001300130013001a0017001a0017, extendPacket2 0xa0a0a0a0a0a0a0a0c21140a0942140a⟩,
      ⟨extendPacket2 0x2e002e002e002e00290026002b0026, extendPacket2 0x16001600160016001c0015001d0016, extendPacket2 0x208a208a208a208a0a41000004830000⟩,
      ⟨extendPacket2 0x90009000900090002002600150026, extendPacket2 0x2d002d002d002d0031001500230016, extendPacket2 0x9090000⟩], [
      ⟨0, 1, extendPacket2 0x208a208a208a208a23a50282049d361c⟩,
      ⟨0, 2, extendPacket2 0x282028202820282272022b50e972802⟩,
      ⟨0, 3, extendPacket2 0x3070000⟩,
      ⟨0, 4, extendPacket2 0x2820282028202822268000015910000⟩,
      ⟨0, 5, extendPacket2 0x2208000001850000⟩,
      ⟨1, 2, extendPacket2 0x8880888088808882e05220825da2a05⟩,
      ⟨1, 3, extendPacket2 0x2802280228022802048500002cd70000⟩,
      ⟨1, 4, extendPacket2 0x2a802a802a802a80212714141d190000⟩,
      ⟨1, 5, extendPacket2 0x280228022802280225a2000008880000⟩,
      ⟨2, 3, extendPacket2 0x28202820282028206070000208a0000⟩,
      ⟨2, 4, extendPacket2 0x282028202820282034f000000000000⟩,
      ⟨2, 5, extendPacket2 0x2820282028202820528000000000000⟩,
      ⟨3, 4, extendPacket2 0x60000000000000⟩,
      ⟨4, 5, extendPacket2 0x60000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 1373 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1373 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 1373 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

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

end Levine.ChartWalshPrice.SignedPivot3_1373
