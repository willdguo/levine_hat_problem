import Levine.ChartWalshData.SignedPivot4_2874Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2874 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2874 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2874 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0xe400e400e400610061006300670093, 0x590059005900d60038005900b900ac], 6, ![
    ⟨extendPacket1 0xa200a200a200820082009c00420011, extendPacket1 0x2222222222222242224243c867425541⟩,
    ⟨extendPacket1 0x11001100110008009c00d900d90094, extendPacket1 0x5541554155417f8043c86fc16fc13c48⟩,
    ⟨extendPacket1 0xa000a000a000f4006800680068008a, extendPacket1 0x4444444444443d0c7ec47ec47ec45dc2⟩,
    ⟨extendPacket1 0x5400540054004500d9004a005c0028, extendPacket1 0x7948794879482c096fc118c206c87fe0⟩,
    ⟨extendPacket1 0x700070007000700070007000700068, extendPacket1 0x1500150015001500150015001507ec4⟩,
    ⟨extendPacket1 0xc800c800c800e000e800e800e000b0, extendPacket1 0x3a803a803a8045603ae03ae045604450⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa200a200a200fc00450045005c00a1, extendPacket1 0x1000100010006000a000300080021, extendPacket1 0x222222222222408c2409240904c81111⟩,
      ⟨extendPacket1 0x20002000200450018002200c10024, extendPacket1 0x50005000500080014000c00160022, extendPacket1 0x660066006624092a80060600551818⟩,
      ⟨extendPacket1 0x130013001300f2002b00c1002c002b, extendPacket1 0x70007000700110019001600180025, extendPacket1 0x30033003300321120483005506180891⟩,
      ⟨extendPacket1 0x450045004500c1006a00a2000d000c, extendPacket1 0xa000a000a001c00210028002e002a, extendPacket1 0x240924092409005508a2222202850198⟩,
      ⟨extendPacket1 0xc100c100c1006a001c0004005c00a1, extendPacket1 0x160016001600230026003100080021, extendPacket1 0x550055005508a202a8007800000000⟩,
      ⟨extendPacket1 0x2400240024001400450045005c00a1, extendPacket1 0x18001800180024000a000300080021, extendPacket1 0x18181818181848480000000000000000⟩,
      ⟨extendPacket1 0xc800c800c8001c00450045005c00a1, extendPacket1 0x20002000200026000a000300080021, extendPacket1 0x2a802a802a8005280000000000000000⟩,
      ⟨extendPacket1 0x2f002f002f00fc00450045005c00a1, extendPacket1 0x2b002b002b0006000a000300080021, extendPacket1 0x4830483048300000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x36843684368429b60250245f02701922⟩,
      ⟨0, 2, extendPacket1 0x20f520f520f522082c780252027000d9⟩,
      ⟨0, 3, extendPacket1 0x282028202822208202700000000015c⟩,
      ⟨0, 4, extendPacket1 0x22772027007f06200000⟩,
      ⟨0, 5, extendPacket1 0x282028202820072022f022d00000000⟩,
      ⟨1, 2, extendPacket1 0x10d410d410d42f9c2c78040500f20851⟩,
      ⟨1, 3, extendPacket1 0x305e305e305e062a00ad2420080500d9⟩,
      ⟨1, 4, extendPacket1 0x5d005d005d03440282007f007f0000⟩,
      ⟨1, 5, extendPacket1 0x6870687068745c34828205a020f0000⟩,
      ⟨2, 3, extendPacket1 0xd0000007f080500d9⟩,
      ⟨2, 4, extendPacket1 0x5d005d005d007f0c20007f007f0000⟩,
      ⟨2, 5, extendPacket1 0x7248280000008d00d9⟩,
      ⟨3, 4, extendPacket1 0x185c185c185c007f00ad0000007f0000⟩,
      ⟨3, 5, extendPacket1 0x2a802a802a8000000000007f000000d9⟩,
      ⟨4, 5, extendPacket1 0x7f00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1100110011000e00c1002d001e0011, extendPacket1 0x2000200020017001c000700090001, extendPacket1 0x414141414141618000555280208a4141⟩,
      ⟨extendPacket1 0xa000a000a000270002000f0018000f, extendPacket1 0x40004000400290025000b00140007, extendPacket1 0x4444444444444b00006604832a80004b⟩,
      ⟨extendPacket1 0x61006100610012002f001800060027, extendPacket1 0x12001200120031002b0014001d000f, extendPacket1 0x441144114411222210891e000a0a410a⟩,
      ⟨extendPacket1 0xd000d000d0001a001a0017001e0011, extendPacket1 0x140014001400330031001f00090001, extendPacket1 0x41144114411408a208a2480300000000⟩,
      ⟨extendPacket1 0x1100110011000e0004002d001e0011, extendPacket1 0x20002000200170032000700090001, extendPacket1 0x1818000000000000⟩], [
      ⟨0, 1, extendPacket1 0x213321ec025208884945⟩,
      ⟨0, 2, extendPacket1 0x23b1187e14f3208a4945⟩,
      ⟨0, 3, extendPacket1 0xad4bb122854114⟩,
      ⟨0, 4, extendPacket1 0x166422020070000⟩,
      ⟨0, 5, extendPacket1 0x22050000000000000000⟩,
      ⟨1, 2, extendPacket1 0x45804580458439b2141142300f220f5⟩,
      ⟨1, 3, extendPacket1 0x4b1e00ad0d4400f200d9⟩,
      ⟨1, 4, extendPacket1 0x119011901194b61007f040500000000⟩,
      ⟨1, 5, extendPacket1 0x43e40943000000000000⟩,
      ⟨2, 3, extendPacket1 0x113d0252087a2053⟩,
      ⟨2, 4, extendPacket1 0x51c051c051c000010f6108900000000⟩,
      ⟨2, 5, extendPacket1 0x7f000000000000⟩,
      ⟨3, 4, extendPacket1 0x7f00af008d0000⟩,
      ⟨3, 5, extendPacket1 0x119000000000000⟩,
      ⟨4, 5, extendPacket1 0x7f000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x26002600260008001e0013002a001e, extendPacket1 0x1d001d001d00020003002e00050006, extendPacket1 0xa140a140a141e006180300301866180⟩,
      ⟨extendPacket1 0x6a006a006a0006002d0029000b0028, extendPacket1 0x21002100210015000e003600330008, extendPacket1 0x8a208a208a21e00408c280504836180⟩,
      ⟨extendPacket1 0x2d002d002d000800f200260021001e, extendPacket1 0x2e002e002e00020011003d00360006, extendPacket1 0x2850285028500002112180605050000⟩,
      ⟨extendPacket1 0xb000b000b000800060013002a001e, extendPacket1 0x330033003300020017002e00050006, extendPacket1 0x33003300330000001e000000000000⟩], [
      ⟨0, 1, extendPacket1 0x7f007f007f3f15619e000001334114⟩,
      ⟨0, 2, extendPacket1 0x22552255225523b1007f1026042f4114⟩,
      ⟨0, 3, extendPacket1 0x2a802a802a80000000000b1300004114⟩,
      ⟨0, 4, extendPacket1 0x222a222a222a00002141000003430000⟩,
      ⟨0, 5, extendPacket1 0x2a802a802a8000000000000003430000⟩,
      ⟨1, 2, extendPacket1 0x5d005d005d3c2345c31026008d20f5⟩,
      ⟨1, 3, extendPacket1 0x40504050405000044da291b00002053⟩,
      ⟨1, 4, extendPacket1 0x14d114d114d11e260119202502820000⟩,
      ⟨1, 5, extendPacket1 0x2820282028200000000000002820000⟩,
      ⟨2, 3, extendPacket1 0x2d432d432d4300000166022d000000d9⟩,
      ⟨2, 4, extendPacket1 0x51c051c051c0000007f1089014c0000⟩,
      ⟨2, 5, extendPacket1 0x2df02df02df000000000000014c0000⟩,
      ⟨3, 4, extendPacket1 0x38d638d638d60000000000af00000000⟩,
      ⟨3, 5, extendPacket1 0x2a802a802a8000000000000000000000⟩,
      ⟨4, 5, extendPacket1 0x5d005d005d00000000000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1a001a001a002f0068001c0027001d, extendPacket1 0x3100310031002b00040025002b002b, extendPacket1 0x19801980198034801e00078009091089⟩,
      ⟨extendPacket1 0x18001800180021007600d900150085, extendPacket1 0x3400340034003c00070002003a0003, extendPacket1 0x61806180618005051e00078024090909⟩,
      ⟨extendPacket1 0x540054005400290068001c00d9008a, extendPacket1 0x800080008003e0004002500020004, extendPacket1 0x7800780078002805000000002d001980⟩,
      ⟨extendPacket1 0x1a001a001a008a0068001c0027001d, extendPacket1 0x3100310031000300040025002b002b, extendPacket1 0x19800000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x3398339833980c2022a503e408051922⟩,
      ⟨0, 2, extendPacket1 0x22082208220823b11ca907e10000110c⟩,
      ⟨0, 3, extendPacket1 0x24281089⟩,
      ⟨0, 4, extendPacket1 0x22050000000024280000⟩,
      ⟨0, 5, extendPacket1 0x8880888088800000000028227140123⟩,
      ⟨1, 2, extendPacket1 0x4050405040500f163c23047a00000851⟩,
      ⟨1, 3, extendPacket1 0x74567456745619b500000000093600d9⟩,
      ⟨1, 4, extendPacket1 0x5084508450840f6400000000008d0000⟩,
      ⟨1, 5, extendPacket1 0x52065206520619c70000051c0a0a102f⟩,
      ⟨2, 3, extendPacket1 0x54105410541000000000000000000d9⟩,
      ⟨2, 5, extendPacket1 0x2820282028200000000000000000185⟩,
      ⟨3, 4, extendPacket1 0x280228022802000000000000008d0000⟩,
      ⟨3, 5, extendPacket1 0x28022802280200000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874
