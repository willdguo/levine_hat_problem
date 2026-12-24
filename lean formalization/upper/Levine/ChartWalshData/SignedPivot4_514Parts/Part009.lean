import Levine.ChartWalshData.SignedPivot4_514Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 514 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 514 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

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

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0x19001900160011], 7, ![
    ⟨extendPacket4 0xba00ba00f500a2, extendPacket4 0x482048233097b06⟩,
    ⟨extendPacket4 0x64006400b20064, extendPacket4 0x7b087b087b027b08⟩,
    ⟨extendPacket4 0x91009100080008, extendPacket4 0x480148017f807f80⟩,
    ⟨extendPacket4 0x18001800740091, extendPacket4 0x7f847f847b0c4801⟩,
    ⟨extendPacket4 0xc000c000c000c0, extendPacket4 0x1e101e101e101e10⟩,
    ⟨extendPacket4 0x40004000400040, extendPacket4 0x340034003400340⟩,
    ⟨extendPacket4 0xe000e000e000e0, extendPacket4 0x1e201e201e201e20⟩], [
    ⟨16, [
      ⟨extendPacket4 0xc000c0003b004c, extendPacket4 0x100010000f0056, extendPacket4 0x1e001e00048304b0⟩,
      ⟨extendPacket4 0x2d002d003500b1, extendPacket4 0x1e001e00110058, extendPacket4 0x5005500524094830⟩,
      ⟨extendPacket4 0x3a003a003d00d5, extendPacket4 0x3100310015005a, extendPacket4 0x942094210892211⟩,
      ⟨extendPacket4 0x11001100b500dd, extendPacket4 0x3400340021005e, extendPacket4 0x4141414130480891⟩,
      ⟨extendPacket4 0x22002200070002, extendPacket4 0x39003900230061, extendPacket4 0x6060606004b6600⟩], [
      ⟨0, 1, extendPacket4 0xef10ef103302831⟩,
      ⟨0, 2, extendPacket4 0x1b3c0000⟩,
      ⟨0, 3, extendPacket4 0x436043609716a40⟩,
      ⟨0, 4, extendPacket4 0x33006781⟩,
      ⟨0, 5, extendPacket4 0x14c014c23b76001⟩,
      ⟨1, 2, extendPacket4 0x1801180101c70000⟩,
      ⟨1, 3, extendPacket4 0x5af65af601ca0000⟩,
      ⟨1, 4, extendPacket4 0x7060706078004b0⟩,
      ⟨1, 5, extendPacket4 0x4830483019c60000⟩,
      ⟨1, 6, extendPacket4 0x330⟩,
      ⟨2, 3, extendPacket4 0x83d083d04b008bb⟩,
      ⟨2, 4, extendPacket4 0x780064a⟩,
      ⟨2, 5, extendPacket4 0x97109710c060000⟩,
      ⟨2, 6, extendPacket4 0x330⟩,
      ⟨3, 4, extendPacket4 0x2fa⟩,
      ⟨3, 5, extendPacket4 0x83d083d00000000⟩,
      ⟨3, 6, extendPacket4 0x2fa⟩,
      ⟨4, 5, extendPacket4 0x706070607800780⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x9a009a003c0008, extendPacket4 0x510051002c0004, extendPacket4 0x4b004b003480780⟩,
      ⟨extendPacket4 0x380038003a0033, extendPacket4 0x58005800360009, extendPacket4 0x5500550010c20303⟩,
      ⟨extendPacket4 0x130013001d002c, extendPacket4 0x5d005d00450026, extendPacket4 0x330033108904c8⟩,
      ⟨extendPacket4 0x1a001a00260017, extendPacket4 0x610061004a002b, extendPacket4 0x10c210c20606004b⟩,
      ⟨extendPacket4 0x31003100d30008, extendPacket4 0x640064004b0004, extendPacket4 0x4141414105050000⟩], [
      ⟨0, 1, extendPacket4 0x18011801124d0b8b⟩,
      ⟨0, 2, extendPacket4 0x8bb08bb02f70330⟩,
      ⟨0, 3, extendPacket4 0x57a057a000d0000⟩,
      ⟨0, 4, extendPacket4 0x86008615c04b00⟩,
      ⟨0, 5, extendPacket4 0x57a057a033001ca⟩,
      ⟨0, 6, extendPacket4 0x138a0000⟩,
      ⟨1, 2, extendPacket4 0x4830483001c701ca⟩,
      ⟨1, 3, extendPacket4 0x5940594001ca08bb⟩,
      ⟨1, 4, extendPacket4 0x1546154601c70780⟩,
      ⟨1, 5, extendPacket4 0x5301530119c60000⟩,
      ⟨1, 6, extendPacket4 0x706070601c70000⟩,
      ⟨2, 3, extendPacket4 0x8bb08bb00000000⟩,
      ⟨2, 4, extendPacket4 0x4271427101c70000⟩,
      ⟨2, 5, extendPacket4 0x971097108b60dc1⟩,
      ⟨2, 6, extendPacket4 0x27c027c01c70000⟩,
      ⟨3, 4, extendPacket4 0x330033000004aca⟩,
      ⟨3, 5, extendPacket4 0x8bb08bb01ca0971⟩,
      ⟨3, 6, extendPacket4 0x330033000000000⟩,
      ⟨4, 5, extendPacket4 0x706070601c70000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x60006000c0003b, extendPacket4 0x7000700010000d, extendPacket4 0x33003301e004803⟩,
      ⟨extendPacket4 0xda00da003200c0, extendPacket4 0x71007100320010, extendPacket4 0x2d002d066001e00⟩,
      ⟨extendPacket4 0x40004002e001f, extendPacket4 0x720072004e002f, extendPacket4 0x1860186061801441⟩,
      ⟨extendPacket4 0x2f002f00d50022, extendPacket4 0x77007700510031, extendPacket4 0x1089108911114242⟩,
      ⟨extendPacket4 0x37003700dd003b, extendPacket4 0x7f007f0055000d, extendPacket4 0x909090908910000⟩], [
      ⟨0, 1, extendPacket4 0x1801180100001b31⟩,
      ⟨0, 2, extendPacket4 0x2acb5f0a⟩,
      ⟨0, 3, extendPacket4 0x21405bba⟩,
      ⟨0, 4, extendPacket4 0x27c027c2140138a⟩,
      ⟨0, 5, extendPacket4 0x5fc05fc3030588a⟩,
      ⟨0, 6, extendPacket4 0x33000000⟩,
      ⟨1, 2, extendPacket4 0x117011704c800000⟩,
      ⟨1, 3, extendPacket4 0x1ca01ca41410971⟩,
      ⟨1, 4, extendPacket4 0x706070641410780⟩,
      ⟨1, 5, extendPacket4 0xa410a4150310971⟩,
      ⟨1, 6, extendPacket4 0x43604364b000000⟩,
      ⟨2, 3, extendPacket4 0x8bb08bb01ca057a⟩,
      ⟨2, 4, extendPacket4 0x2f7064a⟩,
      ⟨2, 5, extendPacket4 0x971⟩,
      ⟨3, 4, extendPacket4 0x4aca⟩,
      ⟨3, 5, extendPacket4 0x8bb08bb00000971⟩,
      ⟨4, 5, extendPacket4 0x70607060780064a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xde00de00c800c8, extendPacket4 0x3000300140014, extendPacket4 0x6600660061806180⟩,
      ⟨extendPacket4 0x1e001e000f002e, extendPacket4 0x13001300270047, extendPacket4 0x4092409220c1210c⟩,
      ⟨extendPacket4 0xd800d8003400db, extendPacket4 0x1800180028004d, extendPacket4 0x2094209448485005⟩,
      ⟨extendPacket4 0x600060015001d, extendPacket4 0x1b001b0041004e, extendPacket4 0x606060609091089⟩], [
      ⟨0, 1, extendPacket4 0x2270227028313bbd⟩,
      ⟨0, 2, extendPacket4 0x1c70000⟩,
      ⟨0, 3, extendPacket4 0x86008601ca43bd⟩,
      ⟨0, 4, extendPacket4 0x27c027c26c02b01⟩,
      ⟨0, 5, extendPacket4 0x31f70000⟩,
      ⟨0, 6, extendPacket4 0x78d6001⟩,
      ⟨1, 2, extendPacket4 0x45f104b0⟩,
      ⟨1, 3, extendPacket4 0x22f622f6483008bb⟩,
      ⟨1, 4, extendPacket4 0x6331633146c10780⟩,
      ⟨1, 5, extendPacket4 0x59400000⟩,
      ⟨1, 6, extendPacket4 0xa410000⟩,
      ⟨2, 3, extendPacket4 0x1ca⟩,
      ⟨2, 4, extendPacket4 0x1c701ca⟩,
      ⟨2, 5, extendPacket4 0x1c70000⟩,
      ⟨2, 6, extendPacket4 0x1ca⟩,
      ⟨3, 4, extendPacket4 0x57a057a00004aca⟩,
      ⟨3, 5, extendPacket4 0x1ca0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2b002b00db0035, extendPacket4 0x50005004f001a, extendPacket4 0x4803480350050909⟩,
      ⟨extendPacket4 0x18001800120024, extendPacket4 0x8000800620022, extendPacket4 0x7800780044224848⟩,
      ⟨extendPacket4 0xb500b5001a00d1, extendPacket4 0x26002600660028, extendPacket4 0x3048304811224141⟩,
      ⟨extendPacket4 0xf000f00210035, extendPacket4 0x2700270069001a, extendPacket4 0x4b004b05050000⟩], [
      ⟨0, 1, extendPacket4 0x4d4a4d4a483d4830⟩,
      ⟨0, 2, extendPacket4 0xa410000⟩,
      ⟨0, 3, extendPacket4 0x11704b00⟩,
      ⟨0, 5, extendPacket4 0x1ca01ca000d0000⟩,
      ⟨0, 6, extendPacket4 0x7800000⟩,
      ⟨1, 2, extendPacket4 0x7241724144360000⟩,
      ⟨1, 3, extendPacket4 0x78007800414c08bb⟩,
      ⟨1, 4, extendPacket4 0x4c064c06000001ca⟩,
      ⟨1, 5, extendPacket4 0x30303030503101ca⟩,
      ⟨2, 3, extendPacket4 0x5770000⟩,
      ⟨2, 4, extendPacket4 0x4a4c4a4c00000000⟩,
      ⟨2, 5, extendPacket4 0x83d083d00000000⟩,
      ⟨2, 6, extendPacket4 0x3300000⟩,
      ⟨3, 4, extendPacket4 0xa41⟩,
      ⟨3, 5, extendPacket4 0x8bb08bb000d0971⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3e003e00dc003d, extendPacket4 0x430043006c001e, extendPacket4 0x6180618019801089⟩,
      ⟨extendPacket4 0xb100b1006000b5, extendPacket4 0x5400540070002a, extendPacket4 0x4830483003303048⟩,
      ⟨extendPacket4 0xb000b00d200d9, extendPacket4 0x5500550072002c, extendPacket4 0x8910891186020c1⟩,
      ⟨extendPacket4 0xd500d500da003d, extendPacket4 0x5600560076001e, extendPacket4 0x2121212102d00000⟩], [
      ⟨0, 1, extendPacket4 0x6781678112402831⟩,
      ⟨0, 2, extendPacket4 0x83d083d140a3030⟩,
      ⟨0, 3, extendPacket4 0x11700330⟩,
      ⟨0, 4, extendPacket4 0x27c027c12401801⟩,
      ⟨0, 5, extendPacket4 0x3301801⟩,
      ⟨0, 6, extendPacket4 0x7800000⟩,
      ⟨1, 2, extendPacket4 0x600160010dc101ca⟩,
      ⟨1, 3, extendPacket4 0x9710971⟩,
      ⟨1, 4, extendPacket4 0x600160010ef101ca⟩,
      ⟨1, 5, extendPacket4 0x1ca⟩,
      ⟨1, 6, extendPacket4 0x436043603300000⟩,
      ⟨2, 3, extendPacket4 0x1ca01ca01ca0000⟩,
      ⟨2, 4, extendPacket4 0x2f701ca⟩,
      ⟨2, 5, extendPacket4 0x57701ca⟩,
      ⟨3, 4, extendPacket4 0x1ca01ca00000a41⟩,
      ⟨3, 5, extendPacket4 0x8bb⟩,
      ⟨4, 5, extendPacket4 0x7800000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3500350047002a, extendPacket4 0x16001600030035, extendPacket4 0x909090948031980⟩,
      ⟨extendPacket4 0x24002400080011, extendPacket4 0x22002200040038, extendPacket4 0x484848484b001111⟩,
      ⟨extendPacket4 0xd100d100330019, extendPacket4 0x240024000b003c, extendPacket4 0x4141414103030891⟩], [
      ⟨0, 1, extendPacket4 0x427c0000⟩,
      ⟨0, 2, extendPacket4 0x3301f81⟩,
      ⟨0, 3, extendPacket4 0xa411170⟩,
      ⟨0, 4, extendPacket4 0x780⟩,
      ⟨1, 2, extendPacket4 0x433d433d48300000⟩,
      ⟨1, 3, extendPacket4 0x1ca0000⟩,
      ⟨1, 4, extendPacket4 0x14c014c00000000⟩,
      ⟨1, 5, extendPacket4 0x14c014c00000000⟩,
      ⟨2, 3, extendPacket4 0x8bb⟩,
      ⟨2, 4, extendPacket4 0xa410a4100000330⟩,
      ⟨2, 5, extendPacket4 0x971097100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x33003300280026, extendPacket4 0xd000d00540043, extendPacket4 0x303030319800c0c⟩,
      ⟨extendPacket4 0x3c003c001300d3, extendPacket4 0x2a002a005b0049, extendPacket4 0x348034811110505⟩,
      ⟨extendPacket4 0x170017001b0015, extendPacket4 0x2f002f005f004a, extendPacket4 0x4b004b08910909⟩], [
      ⟨0, 1, extendPacket4 0x64a064a12400b8d⟩,
      ⟨0, 2, extendPacket4 0x1afb0000⟩,
      ⟨0, 3, extendPacket4 0x11700b8d⟩,
      ⟨0, 4, extendPacket4 0x4b00⟩,
      ⟨0, 5, extendPacket4 0x1ca01ca00000000⟩,
      ⟨1, 2, extendPacket4 0x83d083d04b00000⟩,
      ⟨1, 3, extendPacket4 0x97108bb⟩,
      ⟨1, 4, extendPacket4 0x4c064c0607800780⟩,
      ⟨1, 5, extendPacket4 0x330033000000000⟩,
      ⟨2, 3, extendPacket4 0x1ca057a⟩,
      ⟨2, 4, extendPacket4 0x4a4c4a4c03300000⟩,
      ⟨2, 5, extendPacket4 0x971097100000000⟩,
      ⟨3, 4, extendPacket4 0x4aca⟩,
      ⟨3, 5, extendPacket4 0x8bb08bb00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x9000900060028, extendPacket4 0x3c003c001a0054, extendPacket4 0x28052805001e1980⟩,
      ⟨extendPacket4 0xd700d7000e0013, extendPacket4 0x3f003f001e0059, extendPacket4 0x5050505001e1111⟩,
      ⟨extendPacket4 0x1500150006001b, extendPacket4 0x460046001a005d, extendPacket4 0x2d002d0000000891⟩], [
      ⟨0, 1, extendPacket4 0xef10ef103300000⟩,
      ⟨0, 2, extendPacket4 0x83d083d03301f81⟩,
      ⟨0, 3, extendPacket4 0x14c014c00001170⟩,
      ⟨0, 4, extendPacket4 0x780⟩,
      ⟨0, 6, extendPacket4 0x6cc06cc00000000⟩,
      ⟨1, 2, extendPacket4 0xa410a4105770000⟩,
      ⟨1, 3, extendPacket4 0x2b872b8700000000⟩,
      ⟨1, 4, extendPacket4 0x6001600107800000⟩,
      ⟨1, 5, extendPacket4 0x2b012b0100000000⟩,
      ⟨1, 6, extendPacket4 0x2c072c0700000000⟩,
      ⟨2, 3, extendPacket4 0xd08bb⟩,
      ⟨2, 4, extendPacket4 0x4a4c4a4c03300330⟩,
      ⟨3, 4, extendPacket4 0x64a064a00000000⟩,
      ⟨3, 6, extendPacket4 0x1ca01ca00000000⟩,
      ⟨4, 5, extendPacket4 0x706070600000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x26002600010006, extendPacket4 0x4b004b00390013, extendPacket4 0xc0c0c0c0055001e⟩,
      ⟨extendPacket4 0xd300d30009000e, extendPacket4 0x4d004d003d0017, extendPacket4 0xc210c210055001e⟩,
      ⟨extendPacket4 0xd000d00010006, extendPacket4 0x4e004e00390013, extendPacket4 0x2d002d00000000⟩], [
      ⟨0, 1, extendPacket4 0xb0d0b0d00000330⟩,
      ⟨0, 2, extendPacket4 0xc8d0c8d033d0336⟩,
      ⟨0, 3, extendPacket4 0x14c014c00000000⟩,
      ⟨0, 5, extendPacket4 0x3300000⟩,
      ⟨0, 6, extendPacket4 0x27c027c00000000⟩,
      ⟨1, 2, extendPacket4 0x83d083d0000057a⟩,
      ⟨1, 4, extendPacket4 0x780⟩,
      ⟨1, 6, extendPacket4 0x436043600000000⟩,
      ⟨2, 3, extendPacket4 0x860086000d0000⟩,
      ⟨2, 4, extendPacket4 0x3300330⟩,
      ⟨2, 5, extendPacket4 0x5770000⟩,
      ⟨4, 5, extendPacket4 0x7800000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2000200d400d7, extendPacket4 0x6900690068003b, extendPacket4 0x2244224422440055⟩,
      ⟨extendPacket4 0xdc00dc002900df, extendPacket4 0x6a006a006d003f, extendPacket4 0x8c408c422440055⟩,
      ⟨extendPacket4 0x29002900d400d7, extendPacket4 0x6c006c0068003b, extendPacket4 0x2a802a8000000000⟩], [
      ⟨0, 1, extendPacket4 0x2270227000000000⟩,
      ⟨0, 2, extendPacket4 0x2b0c0f3d⟩,
      ⟨0, 3, extendPacket4 0x14c014c08b60330⟩,
      ⟨0, 4, extendPacket4 0x4c80⟩,
      ⟨0, 5, extendPacket4 0x5fc05fc11700330⟩,
      ⟨1, 2, extendPacket4 0x2140214000000000⟩,
      ⟨1, 3, extendPacket4 0x86008600000000⟩,
      ⟨1, 4, extendPacket4 0x4b004b0000000000⟩,
      ⟨1, 5, extendPacket4 0xa410a4118010000⟩,
      ⟨2, 3, extendPacket4 0x1ca01ca000d0971⟩,
      ⟨2, 4, extendPacket4 0x4a4c4a4c00000330⟩,
      ⟨2, 5, extendPacket4 0x971057a⟩,
      ⟨3, 4, extendPacket4 0x4aca⟩,
      ⟨3, 5, extendPacket4 0x8bb08bb00000000⟩,
      ⟨4, 5, extendPacket4 0x706070600000780⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514
