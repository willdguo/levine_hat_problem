import Levine.ChartWalshData.SignedPivot4_578Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_578

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 578 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 578 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_578

namespace Levine.ChartWalshPrice.SignedPivot4_578

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 578 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_578

namespace Levine.ChartWalshPrice.SignedPivot4_578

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

end Levine.ChartWalshPrice.SignedPivot4_578

namespace Levine.ChartWalshPrice.SignedPivot4_578

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x4100d30046004600b1006100f300f3, 0xbe006d00b900fb004e00be00bd004d], 6, ![
    ⟨extendPacket1 0x120031007200b1007200f200b100b9, extendPacket1 0x66625501672243016722712243013c81⟩,
    ⟨extendPacket1 0x24002400b1007200ac006400ac00ac, extendPacket1 0x782878284301672211a8793811a811a8⟩,
    ⟨extendPacket1 0x9000f20090009000b100900072007a, extendPacket1 0x160471221604160443011604672218a2⟩,
    ⟨extendPacket1 0xa000c800a000a00090003100900090, extendPacket1 0x16506890165016501604550116041604⟩,
    ⟨extendPacket1 0xd10090004400c4004800e000680068, extendPacket1 0x4241160479686f687e9017407ec07ec0⟩,
    ⟨extendPacket1 0x8800e00088008800e8008800c800c8, extendPacket1 0x698017406980698068c0698068906890⟩], [
    ⟨16, [
      ⟨extendPacket1 0x12001e002100210021003100210015, extendPacket1 0x1000e00060005000c000800090003, extendPacket1 0x42424092050505055500550055002828⟩,
      ⟨extendPacket1 0x24002f00110011002700410068007a, extendPacket1 0x2000f000a00090017001c00100004, extendPacket1 0x5028300311111111410a50054c8008a2⟩,
      ⟨extendPacket1 0x2200620063006300440025001a006f, extendPacket1 0xd0014000b000b0022001e00140007, extendPacket1 0x606600612121212502805051980208a⟩,
      ⟨extendPacket1 0x14004600420042002b003100210015, extendPacket1 0xe0016000d000e0025000800090003, extendPacket1 0x781806060606064422000000000000⟩,
      ⟨extendPacket1 0x410069002100210021003100210015, extendPacket1 0x14001900060005000c000800090003, extendPacket1 0x50050891000000000000000000000000⟩,
      ⟨extendPacket1 0x71001e002100210021003100210015, extendPacket1 0x18000e00060005000c000800090003, extendPacket1 0x44110000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x528060010416041e10ee0000109408a2⟩,
      ⟨0, 2, extendPacket1 0x56ef104f03b6059541584741034c2802⟩,
      ⟨0, 3, extendPacket1 0x408b58dc161d0601557805a446520000⟩,
      ⟨0, 4, extendPacket1 0x678401b0000000041aa430441800000⟩,
      ⟨0, 5, extendPacket1 0x416000000000000⟩,
      ⟨1, 2, extendPacket1 0x120b18570217103e132a04451094002a⟩,
      ⟨1, 3, extendPacket1 0x792892018b0595122101e113000000⟩,
      ⟨1, 4, extendPacket1 0x1036305500000000002a000012210000⟩,
      ⟨1, 5, extendPacket1 0x101c000000000000⟩,
      ⟨2, 3, extendPacket1 0x2170090024f02470000000006010000⟩,
      ⟨2, 4, extendPacket1 0x2170000007200720000140a0c3c0000⟩,
      ⟨3, 4, extendPacket1 0x530090000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x47003100440064004e0064004e0012, extendPacket1 0x1b000100100018000b0002000e0014, extendPacket1 0x424255002828303060062828408c2442⟩,
      ⟨extendPacket1 0x880024006500160048007a00070041, extendPacket1 0x2000020016001a0010002100170019, extendPacket1 0x618050282424140a660008a242094444⟩,
      ⟨extendPacket1 0x180015001700450006001e0049002e, extendPacket1 0x2400030017001d001b00230019001e, extendPacket1 0x2a8009090a0a24240606208a02856006⟩,
      ⟨extendPacket1 0xa000b00060086004e0064004e0012, extendPacket1 0x25000d001d001e000b0002000e0014, extendPacket1 0x9420c210606001e0000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x1a83187d24b620a076c4002a01f92802⟩,
      ⟨0, 2, extendPacket1 0x32d20445311d03940000000001210000⟩,
      ⟨0, 3, extendPacket1 0x42cf5c09140a078a74210000431f2414⟩,
      ⟨0, 4, extendPacket1 0x26e00000888000062ce000042144050⟩,
      ⟨0, 5, extendPacket1 0x434f0000000000000000282800000000⟩,
      ⟨1, 2, extendPacket1 0x971039c373e0000000003940853⟩,
      ⟨1, 3, extendPacket1 0x58660000039400f2000003be02b5⟩,
      ⟨1, 4, extendPacket1 0x40f200000888000000000000029f4214⟩,
      ⟨1, 5, extendPacket1 0x88800000000⟩,
      ⟨2, 3, extendPacket1 0x24f005800000000026d046f⟩,
      ⟨2, 4, extendPacket1 0x8fa00580000000000004050⟩,
      ⟨2, 5, extendPacket1 0x1800000000000000000000000000000⟩,
      ⟨3, 4, extendPacket1 0x2cf0000029f00db⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6004d00270007001d0062001d0029, extendPacket1 0xf001b001b00130006000500030009, extendPacket1 0x1e12214b000a0a1089222210892a80⟩,
      ⟨extendPacket1 0x65001200880026006f0023006f0068, extendPacket1 0x160024002000160007001900070010, extendPacket1 0x2d222261800a0a1089222210892a80⟩,
      ⟨extendPacket1 0x63002300390007001d0062001d0029, extendPacket1 0x190025002200130006000500030009, extendPacket1 0x3330032a8000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x50ee35536600041e13d8000003660000⟩,
      ⟨0, 2, extendPacket1 0x1036046f1380078a0121276a01210000⟩,
      ⟨0, 3, extendPacket1 0x244044553210000000034aa00002ed8⟩,
      ⟨0, 4, extendPacket1 0x42cf54114a140888000032ab00002c9c⟩,
      ⟨0, 5, extendPacket1 0x601410000000000000000000000⟩,
      ⟨1, 2, extendPacket1 0x1065078a018b0336000013d80000⟩,
      ⟨1, 3, extendPacket1 0x791065000000000000000000000000⟩,
      ⟨1, 4, extendPacket1 0x408b4630000000000000000000000000⟩,
      ⟨1, 5, extendPacket1 0x1126039c00000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x217000000000000000013c000000000⟩,
      ⟨2, 4, extendPacket1 0x2170601000008880000120b00000000⟩,
      ⟨3, 4, extendPacket1 0x53060108a200000000000000000601⟩,
      ⟨4, 5, extendPacket1 0x601090300000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2e0007004b00390069001200640046, extendPacket1 0x27002700230021001c00110022000e, extendPacket1 0x61804b004c802a800891424248300a0a⟩,
      ⟨extendPacket1 0x28002800180018001b0047000b0007, extendPacket1 0x28002800240024001d001b00250017, extendPacket1 0x2d0061804c802a800891424248300a0a⟩,
      ⟨extendPacket1 0x4b0019004b00390069001200640046, extendPacket1 0x31002900230021001c00110022000e, extendPacket1 0x4c802a80000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x30c53c22453c249403c459874172002a⟩,
      ⟨0, 2, extendPacket1 0x600155785520078a012112214158002a⟩,
      ⟨0, 3, extendPacket1 0x34800d8e104400000000416a00000e52⟩,
      ⟨0, 4, extendPacket1 0x43c000008d00000085003a508880c16⟩,
      ⟨0, 5, extendPacket1 0x9080000039c08880000190c00d80000⟩,
      ⟨1, 2, extendPacket1 0x1914000020a00336122101210000⟩,
      ⟨1, 3, extendPacket1 0x480300000000000008a20000002a⟩,
      ⟨1, 4, extendPacket1 0x40f2060108a20000000001e10000002a⟩,
      ⟨1, 5, extendPacket1 0x1800000039c00000000000008500000⟩,
      ⟨2, 3, extendPacket1 0x2a⟩,
      ⟨2, 4, extendPacket1 0x60108a208a2000000000888002a⟩,
      ⟨2, 5, extendPacket1 0x1800000018b018b0000140a00d80000⟩,
      ⟨3, 4, extendPacket1 0x601000000000000024400000601⟩,
      ⟨3, 5, extendPacket1 0x90800000000000000000d0600000000⟩,
      ⟨4, 5, extendPacket1 0x8880000000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_578

namespace Levine.ChartWalshPrice.SignedPivot4_578

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 578 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 578 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_578

namespace Levine.ChartWalshPrice.SignedPivot4_578

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 578 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_578

namespace Levine.ChartWalshPrice.SignedPivot4_578

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_578

namespace Levine.ChartWalshPrice.SignedPivot4_578

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x2f006200660041], 7, ![
    ⟨extendPacket2 0x31007100710092, extendPacket2 0x5501541154117062⟩,
    ⟨extendPacket2 0xf2006400b20024, extendPacket2 0x7122793870327828⟩,
    ⟨extendPacket2 0x24008800880088, extendPacket2 0x7828698069806980⟩,
    ⟨extendPacket2 0x10001000100010, extendPacket2 0x4000400040004⟩,
    ⟨extendPacket2 0x4000b200240020, extendPacket2 0x110703278280050⟩,
    ⟨extendPacket2 0xe8006000600051, extendPacket2 0x68c0014001405441⟩,
    ⟨extendPacket2 0x80008000800080, extendPacket2 0x1600160016001600⟩], [
    ⟨16, [
      ⟨extendPacket2 0x31007100880024, extendPacket2 0x1000100040002, extendPacket2 0x5500441161807800⟩,
      ⟨extendPacket2 0x240064002a0088, extendPacket2 0x40002000e0004, extendPacket2 0x5028601819806180⟩,
      ⟨extendPacket2 0x1500150024001a, extendPacket2 0x5000300100005, extendPacket2 0x909090978001980⟩,
      ⟨extendPacket2 0x1a008800880024, extendPacket2 0x22000400040002, extendPacket2 0x8a2618000000000⟩,
      ⟨extendPacket2 0x2b004b00880024, extendPacket2 0x23001500040002, extendPacket2 0x4834c8000000000⟩], [
      ⟨0, 1, extendPacket2 0x62b01f952805280⟩,
      ⟨0, 2, extendPacket2 0x5379468a12185b88⟩,
      ⟨0, 3, extendPacket2 0x12180000⟩,
      ⟨0, 4, extendPacket2 0x46a052800000⟩,
      ⟨0, 5, extendPacket2 0xe89000000000000⟩,
      ⟨1, 2, extendPacket2 0x2060694149d02802⟩,
      ⟨1, 3, extendPacket2 0x20990000⟩,
      ⟨1, 4, extendPacket2 0x94000000000⟩,
      ⟨1, 5, extendPacket2 0x2828000000000000⟩,
      ⟨2, 3, extendPacket2 0x29c20000⟩,
      ⟨2, 4, extendPacket2 0x1c828020000⟩,
      ⟨2, 5, extendPacket2 0x2802000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6400010071000a, extendPacket2 0x1400290001000d, extendPacket2 0x5028500544111980⟩,
      ⟨extendPacket2 0x610065004b002e, extendPacket2 0x19002b0007000f, extendPacket2 0x5005280504836180⟩,
      ⟨extendPacket2 0x45004a001e0004, extendPacket2 0x1d003c00160012, extendPacket2 0x2d180640927800⟩,
      ⟨extendPacket2 0xa002e0071000a, extendPacket2 0x2a003e0001000d, extendPacket2 0x186600600000000⟩,
      ⟨extendPacket2 0x2e00010071000a, extendPacket2 0x2e00290001000d, extendPacket2 0x186000000000000⟩], [
      ⟨0, 1, extendPacket2 0x694146b33281⟩,
      ⟨0, 2, extendPacket2 0x5379534846995a08⟩,
      ⟨0, 3, extendPacket2 0x5240000000007220⟩,
      ⟨0, 4, extendPacket2 0x528040b27220⟩,
      ⟨1, 2, extendPacket2 0x2802280228282982⟩,
      ⟨1, 3, extendPacket2 0x8a2⟩,
      ⟨1, 4, extendPacket2 0x2802280208a2⟩,
      ⟨1, 5, extendPacket2 0x2828000000000000⟩,
      ⟨2, 3, extendPacket2 0x2a000000000000⟩,
      ⟨2, 4, extendPacket2 0x20a00000⟩,
      ⟨2, 5, extendPacket2 0x20a0000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x500050061001e, extendPacket2 0xd000b00090017, extendPacket2 0x2409240944116180⟩,
      ⟨extendPacket2 0xf005e000e0014, extendPacket2 0x270016001e001a, extendPacket2 0x2409208a40927800⟩,
      ⟨extendPacket2 0x5002f002b002a, extendPacket2 0xd00170027001d, extendPacket2 0x48304831980⟩], [
      ⟨0, 1, extendPacket2 0x601216846b33281⟩,
      ⟨0, 2, extendPacket2 0x7c946995a08⟩,
      ⟨0, 3, extendPacket2 0x601060106016001⟩,
      ⟨0, 4, extendPacket2 0x62b40b20000⟩,
      ⟨0, 5, extendPacket2 0x601000006010000⟩,
      ⟨1, 2, extendPacket2 0x848001b28282982⟩,
      ⟨1, 3, extendPacket2 0x2060208a208a0000⟩,
      ⟨1, 4, extendPacket2 0x1c828020000⟩,
      ⟨1, 5, extendPacket2 0x28280000208a0000⟩,
      ⟨2, 3, extendPacket2 0x2a0000208a0180⟩,
      ⟨2, 4, extendPacket2 0x215920a00000⟩,
      ⟨2, 5, extendPacket2 0x2a0000208a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1f002a0011000e, extendPacket2 0x2f001c0021001f, extendPacket2 0x48308a255006018⟩,
      ⟨extendPacket2 0x6b004e00440065, extendPacket2 0x33001e0030002a, extendPacket2 0x483208a50282409⟩,
      ⟨extendPacket2 0x1f000400250071, extendPacket2 0x2f002200390030, extendPacket2 0x282805284411⟩], [
      ⟨0, 1, extendPacket2 0x40d8⟩,
      ⟨0, 2, extendPacket2 0x601000000006078⟩,
      ⟨0, 3, extendPacket2 0x6010000061240d8⟩,
      ⟨0, 4, extendPacket2 0x601000054b832f8⟩,
      ⟨0, 5, extendPacket2 0x6078⟩,
      ⟨1, 2, extendPacket2 0x280208b92828002a⟩,
      ⟨1, 3, extendPacket2 0x2a282820990000⟩,
      ⟨1, 4, extendPacket2 0x2a096a28110079⟩,
      ⟨1, 5, extendPacket2 0x282828280000062b⟩,
      ⟨2, 3, extendPacket2 0x8620000214a0000⟩,
      ⟨2, 4, extendPacket2 0x862215921600053⟩,
      ⟨2, 5, extendPacket2 0x20a0000000000000⟩,
      ⟨3, 4, extendPacket2 0x2a0053⟩,
      ⟨3, 5, extendPacket2 0x888000000000601⟩,
      ⟨4, 5, extendPacket2 0x888000000001459⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4f0061006f004b, extendPacket2 0x37000900170025, extendPacket2 0x10c2441124090483⟩,
      ⟨extendPacket2 0x4a00140045006f, extendPacket2 0x3a002a00190027, extendPacket2 0x10c2483024090483⟩,
      ⟨extendPacket2 0x4f002b006f004b, extendPacket2 0x37003500170025, extendPacket2 0xc2100000000⟩], [
      ⟨0, 1, extendPacket2 0x2a483206012802⟩,
      ⟨0, 2, extendPacket2 0x1332060106012828⟩,
      ⟨0, 3, extendPacket2 0x1318060106010000⟩,
      ⟨0, 4, extendPacket2 0x60100000000⟩,
      ⟨0, 5, extendPacket2 0xc0469100000000⟩,
      ⟨1, 2, extendPacket2 0x1132833282820a0⟩,
      ⟨1, 3, extendPacket2 0x11308a220a00000⟩,
      ⟨1, 4, extendPacket2 0x29e008880000⟩,
      ⟨1, 5, extendPacket2 0x601⟩,
      ⟨2, 4, extendPacket2 0x2159002a0000⟩,
      ⟨2, 5, extendPacket2 0xc0000000000000⟩,
      ⟨3, 4, extendPacket2 0x2a0000⟩,
      ⟨3, 5, extendPacket2 0xc0000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x430011004a006b, extendPacket2 0x430021002e0035, extendPacket2 0x2222144110c20483⟩,
      ⟨extendPacket2 0x62004f000f004f, extendPacket2 0x4a003700370037, extendPacket2 0x2222144110c20483⟩], [
      ⟨0, 1, extendPacket2 0x346a1411002a2802⟩,
      ⟨0, 2, extendPacket2 0x141101c02828⟩,
      ⟨0, 3, extendPacket2 0x712000012180000⟩,
      ⟨0, 4, extendPacket2 0x141112320000⟩,
      ⟨0, 5, extendPacket2 0x1c00000⟩,
      ⟨0, 6, extendPacket2 0x1318000000000000⟩,
      ⟨1, 2, extendPacket2 0x2142000020a0⟩,
      ⟨1, 3, extendPacket2 0x2173000000130000⟩,
      ⟨1, 4, extendPacket2 0x209100130000⟩,
      ⟨1, 5, extendPacket2 0x94000000601⟩,
      ⟨1, 6, extendPacket2 0x1519000000000000⟩,
      ⟨2, 3, extendPacket2 0x1c00000⟩,
      ⟨2, 4, extendPacket2 0x215901c00000⟩,
      ⟨2, 5, extendPacket2 0x94000000000⟩,
      ⟨3, 5, extendPacket2 0x1c00000⟩,
      ⟨3, 6, extendPacket2 0x601000000000000⟩,
      ⟨4, 5, extendPacket2 0x1c801c00000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_578

namespace Levine.ChartWalshPrice.SignedPivot4_578

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 578 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 578 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_578

namespace Levine.ChartWalshPrice.SignedPivot4_578

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 578 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_578
