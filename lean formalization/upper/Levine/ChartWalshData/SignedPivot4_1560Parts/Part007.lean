import Levine.ChartWalshData.SignedPivot4_1560Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1560 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1560 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 8 4 [0x2200220075007500d6008600710086008600740073008600510072002200f2, 0xf400f4000a007900f90078002a00fa007a005b007900ba0086005d007900a8], 6, ![
    ⟨extendPacket0 0x910091007100b200f20031006c0031003100310064003100f2003100840039, extendPacket0 0x104110415f012322292255010da855015501550172285501292255013d682a81⟩,
    ⟨extendPacket0 0x8000800ba0071007100b200b200b200f200b2007100f2000800640091006c, extendPacket0 0x7f807f805ca25f015f01232223222322292223225f0129227f80722810410da8⟩,
    ⟨extendPacket0 0x5000500050005000500050007900500050005000fa0058003100f2005000b2, extendPacket0 0xa040a040a040a040a040a0420810a040a040a0456a27584550129220a042322⟩,
    ⟨extendPacket0 0xf200f20024002c00c000600050006000600024005000680020005000b20050, extendPacket0 0x29222922782807a84f100a500a040a500a5078280a0475d000500a0423220a04⟩,
    ⟨extendPacket0 0x840084008000800064004800800048004800800080004000500080004800c8, extendPacket0 0x3d683d684510451072287580451075807580451045100a000a04451075803090⟩,
    ⟨extendPacket0 0xc000c000e000e000e8008400e800c4008400e800e000cc008400e8008000a0, extendPacket0 0x4f104f104f404f4030c03d6830c037683d6830c04f4048e83d6830c045104540⟩], [
    ⟨16, [
      ⟨extendPacket0 0x80008002100130056003100b20031003100b2002100310039003100150039, extendPacket0 0x2000200050017001900010002000100010002000a00010006000100030001, extendPacket0 0x1e001e0055000330140a55002222550055002222050555002a80550021212a80⟩,
      ⟨extendPacket0 0x1500150024002300270028001b004800480024004500590070001600b20016, extendPacket0 0x11001100080023001b0018001e001000100008000b00090018001600080016, extendPacket0 0x9090909780003030a0a07800483618061802828240920c10a141e0022221e00⟩,
      ⟨extendPacket0 0x760076009e00b0000600560023004900490015001e0001004100270023002f, extendPacket0 0x180018000a0024001d002a0026001d001d00090015000d001c0017000a0017, extendPacket0 0x140a140a208a44440606140a3300209420940909208a144100554b0003033480⟩,
      ⟨extendPacket0 0x26002600050002001a0006004f002600260003002a00180049003100150039, extendPacket0 0x1c001c000d00250021002e0027002600260013001c0014001e000100030001, extendPacket0 0x6060606090900661860061814410606060603030186618020c1000000000000⟩,
      ⟨extendPacket0 0x10001004b0011004a001e000a0016001600b2002100310039003100150039, extendPacket0 0x250025001300320025003a002a002a002a0002000a00010006000100030001, extendPacket0 0x5050505048344110066409201e0121212120000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1e521e520bf30473236e5520254114001400043b657b25140528165439950e42⟩,
      ⟨0, 2, extendPacket0 0x121d121d5403024f0b1905022173071c07160a0a208a548105285d5400002a80⟩,
      ⟨0, 3, extendPacket0 0x10c010c0512b0000092e550a0502131c13160139302914002804000024710000⟩,
      ⟨0, 4, extendPacket0 0x10891089084f063c081744080502618061801049634d410a2101050211703204⟩,
      ⟨0, 5, extendPacket0 0x1089108900000265081750221472140014000000000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x111311130a2044081e520b8122a622be229e000003342429090500000a0a0000⟩,
      ⟨1, 3, extendPacket0 0x3240324208a0000030e0844002a22be229e2060124421010284000000630000⟩,
      ⟨1, 4, extendPacket0 0x96709670dcf4647127e04a3050200000000072e410a21010b815143115a2887⟩,
      ⟨1, 5, extendPacket0 0x360f360f00000000321e03c5228c000000000000000000000072000000000000⟩,
      ⟨2, 3, extendPacket0 0x30e030e002a0000030e005800c9021e0214000002e7018b0058000000000000⟩,
      ⟨2, 4, extendPacket0 0x29402940000015b0237000000c90395039f00000000018b0284000000000000⟩,
      ⟨2, 5, extendPacket0 0x30e030e000000001254005800c9023402140000000000720072000000000000⟩,
      ⟨3, 4, extendPacket0 0x490049000000001063021600000395039f1063024f00000000000005280000⟩,
      ⟨3, 5, extendPacket0 0x23842384000000000000000000c9023402140000000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x314000001a10000000000000000000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d001d001b00210021000100150001000100450015002900080022004500b2, extendPacket0 0x130013001700060006000d0005000d000d000d000300150002001c00070004, extendPacket0 0x40a140a140920505550011112828111111110505240902851980222205052222⟩,
      ⟨extendPacket0 0x2e002e001e002c009000180029001800180046009e0019001100130018002a, extendPacket0 0x1e001e001a0008000c0014000c00140014001e00050019000c001d0014001c, extendPacket0 0x210c210c410a052841141980280519801980140a208a08911111330007801122⟩,
      ⟨extendPacket0 0x590059004e004300130019004500190019000a000b00700019001a000d0013, extendPacket0 0x230023001e0013000f0019000d0019001900260016001c000e00240017001d, extendPacket0 0x20c120c1001e003330300891002d08910891018604830a140891112202853300⟩,
      ⟨extendPacket0 0x900090000a004e00450001001500010001004f0015002900080022004500b2, extendPacket0 0x2400240026001d0016000d0005000d000d002b000300150002001c00070004, extendPacket0 0x411441140186001e242400000000000000001089000000000000000000000000⟩,
      ⟨extendPacket0 0x440044001b00210021000100150001000100450015002900080022004500b2, extendPacket0 0x300030001700060006000d0005000d000d000d000300150002001c00070004, extendPacket0 0x78007800000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x601a601a0aa20b7b187407140000071c0d1c3205657b0000052843060c940b40⟩,
      ⟨0, 2, extendPacket0 0x4e02091e0a200b8120430b81018b0315208a01170d8c000000000000⟩,
      ⟨0, 3, extendPacket0 0x10c010c04234033e227d1102080c11021102115a000001170905115a07042a80⟩,
      ⟨0, 4, extendPacket0 0x6300630314026520601089000010891089050243450a0a0000410a0cf73204⟩,
      ⟨0, 5, extendPacket0 0x1089108903140000000000000000000000002199000000000000311000000000⟩,
      ⟨1, 2, extendPacket0 0x631463140e73074d09040a2000000a200a20093504fb0b81108900000a0a0000⟩,
      ⟨1, 3, extendPacket0 0x330d330d00000502535e0b8120690b810b811a4300000b8110d1000000000a93⟩,
      ⟨1, 4, extendPacket0 0x62ed62ed0082015b062607140000071c0d1c0502464700000000514301d30000⟩,
      ⟨1, 5, extendPacket0 0x528d528d00820000000000000000000000000206000000000072000000000000⟩,
      ⟨2, 3, extendPacket0 0x3240324026f024f030e0a5200000a520058022c0000009c0000002a0000002a⟩,
      ⟨2, 4, extendPacket0 0x2be02be024503140237018b0000018b0b810000008200000000002a080c002a⟩,
      ⟨2, 5, extendPacket0 0x29402940314000000000072000000720072128f000000000000002a00000000⟩,
      ⟨3, 4, extendPacket0 0x4900490151015b0000039d00000395039f104900000a0a0000000005280000⟩,
      ⟨3, 5, extendPacket0 0x20a020a000000000000000000000000000001089000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x19a019a00000000000000000000000000000000000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x45004500b0000d00430029004b004700470031004e00410047000500480005, extendPacket0 0x1500150024000e000b00150016002300230001001d001d0025000b0010000b, extendPacket0 0x2d002d4444408c21212a804092004b004b5500408c1441004b212155002121⟩,
      ⟨extendPacket0 0x4d004d000f001e001500490027000f000f0016000f000f004f004300110043, extendPacket0 0x170017002b00190012001d001700330033001a002700230027001500220015, extendPacket0 0x2d002d10c24092212120c1410a004b004b1e0004c81441004b212155002121⟩,
      ⟨extendPacket0 0x450045002e000f00430007000e00470047002700b000410047000500480005, extendPacket0 0x150015002e002b000b0023001b00230023001b0028001d0025000b0010000b, extendPacket0 0x186004b00000a410198000000004b00444400000000000000000000⟩,
      ⟨extendPacket0 0x4500450011004100430029004b004700470031004e00410047000500480005, extendPacket0 0x15001500310036000b00150016002300230001001d001d0025000b0010000b, extendPacket0 0x55000055000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x49004912e64553021d242920432588258850500f08101505024033050200b3⟩,
      ⟨0, 2, extendPacket0 0x440801710000018b208a000000000a0a4214158b0d8c013900002039⟩,
      ⟨0, 3, extendPacket0 0x1264039c2344018b00c9000000005552184e158b0000011300002013⟩,
      ⟨0, 4, extendPacket0 0x594e0616206021014010210121014408436f15170000514344412887⟩,
      ⟨0, 5, extendPacket0 0x1458024f000001a10000000000000000507a15170000000054810000⟩,
      ⟨1, 2, extendPacket0 0x904090402c7405100000b810000000000000000058004890905206000000160⟩,
      ⟨1, 3, extendPacket0 0xa200a20000001d3104920a00000000000000000145800c40000206000000160⟩,
      ⟨1, 4, extendPacket0 0x4900490d4d405101130714000007360d3605280000000000007123505029e7⟩,
      ⟨1, 5, extendPacket0 0x14580000000003c50000000000000000124400000058000000000000⟩,
      ⟨2, 3, extendPacket0 0xb900b90024502ed00000000000000000000000002cd018b0000000000000000⟩,
      ⟨2, 4, extendPacket0 0x31400000a0a011a00000a0a000000a8018b0000000000000000⟩,
      ⟨2, 5, extendPacket0 0x151024f00000a52000000000000000001f901d30000000000000000⟩,
      ⟨3, 4, extendPacket0 0x1d3106303c5011a0246024c1063024f00c40000000000000000⟩,
      ⟨3, 5, extendPacket0 0x151015b000002640000000000000000024f00c40000000000000000⟩,
      ⟨4, 5, extendPacket0 0x15b000000000000002a002a00000000000000000000410a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1560 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1560 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1560 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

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

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x75007500760073, 0x5a005a002a005c], 6, ![
    ⟨extendPacket1 0x71007100390071, extendPacket1 0x5f015f012a815f01⟩,
    ⟨extendPacket1 0xb200b200f20064, extendPacket1 0x2322232229227228⟩,
    ⟨extendPacket1 0x500050005000f2, extendPacket1 0xa040a040a042922⟩,
    ⟨extendPacket1 0x240024002c0050, extendPacket1 0x7828782807a80a04⟩,
    ⟨extendPacket1 0x80008000800080, extendPacket1 0x4510451045104510⟩,
    ⟨extendPacket1 0xe800e800e800e8, extendPacket1 0x30c030c030c030c0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x210021002c0021, extendPacket1 0x5000500080009, extendPacket1 0x5500550002a85005⟩,
      ⟨extendPacket1 0x13001300450045, extendPacket1 0x170017000d000b, extendPacket1 0x3030303002d2409⟩,
      ⟨extendPacket1 0x160016004b0016, extendPacket1 0x1a001a00130016, extendPacket1 0x1e001e000483140a⟩,
      ⟨extendPacket1 0x2b002b00220022, extendPacket1 0x2300230016001c, extendPacket1 0x4803480306066006⟩], [
      ⟨0, 1, extendPacket1 0x5f585f580ac33a09⟩,
      ⟨0, 2, extendPacket1 0x544154410807564c⟩,
      ⟨0, 3, extendPacket1 0x1e521e5204fb061c⟩,
      ⟨0, 4, extendPacket1 0x1f411f4100c9564c⟩,
      ⟨0, 5, extendPacket1 0x4907490700000000⟩,
      ⟨1, 2, extendPacket1 0xa0a0a0a0807204a⟩,
      ⟨1, 3, extendPacket1 0x1a69⟩,
      ⟨1, 4, extendPacket1 0x20702070000204a⟩,
      ⟨1, 5, extendPacket1 0x113011300000000⟩,
      ⟨2, 3, extendPacket1 0x63f0227⟩,
      ⟨2, 4, extendPacket1 0x20d0000⟩,
      ⟨3, 4, extendPacket1 0x20d⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xb200b200150015, extendPacket1 0x2000200090003, extendPacket1 0x2222222228282121⟩,
      ⟨extendPacket1 0x2e002e001b0003, extendPacket1 0x2e002e00170015, extendPacket1 0x208a208a48302121⟩,
      ⟨extendPacket1 0x190019000e0015, extendPacket1 0x310031001e0003, extendPacket1 0x2d002d060180000⟩,
      ⟨extendPacket1 0x4c004c00150015, extendPacket1 0x38003800090003, extendPacket1 0x78007800000000⟩], [
      ⟨0, 1, extendPacket1 0xf080f0822644033⟩,
      ⟨0, 2, extendPacket1 0x115a115a00000139⟩,
      ⟨0, 3, extendPacket1 0x2a0000⟩,
      ⟨0, 4, extendPacket1 0x115a115a68544307⟩,
      ⟨0, 5, extendPacket1 0x3d403d400000000⟩,
      ⟨1, 2, extendPacket1 0x217321732a492060⟩,
      ⟨1, 3, extendPacket1 0x297e297e082d0000⟩,
      ⟨1, 4, extendPacket1 0x705070500006367⟩,
      ⟨1, 5, extendPacket1 0x21b321b300000000⟩,
      ⟨2, 3, extendPacket1 0x2a002a002a0000⟩,
      ⟨2, 5, extendPacket1 0x1089108900000000⟩,
      ⟨3, 4, extendPacket1 0x1390139403a0000⟩,
      ⟨3, 5, extendPacket1 0xc000c000000000⟩,
      ⟨4, 5, extendPacket1 0x1089108900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2400240039001a, extendPacket1 0x8000800010024, extendPacket1 0x282828282a8010c2⟩,
      ⟨extendPacket1 0x50005001a000f, extendPacket1 0xd000d00220027, extendPacket1 0x9090909198010c2⟩,
      ⟨extendPacket1 0x4300430023001a, extendPacket1 0x13001300230024, extendPacket1 0x2121212133000000⟩], [
      ⟨0, 1, extendPacket1 0x2e512e510b101170⟩,
      ⟨0, 2, extendPacket1 0xb190b190000002a⟩,
      ⟨0, 3, extendPacket1 0x139013900000000⟩,
      ⟨0, 4, extendPacket1 0x207020700000000⟩,
      ⟨0, 5, extendPacket1 0x128400c0⟩,
      ⟨1, 2, extendPacket1 0xa200a2000000113⟩,
      ⟨1, 3, extendPacket1 0x2060206000000000⟩,
      ⟨1, 4, extendPacket1 0x2765276500000000⟩,
      ⟨1, 5, extendPacket1 0x288d00c0⟩,
      ⟨2, 3, extendPacket1 0x2a002a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xa000a004a004a, extendPacket1 0x2600260026002c, extendPacket1 0x10c210c210c20186⟩,
      ⟨extendPacket1 0xf000f000f002e, extendPacket1 0x2b002b002b002e, extendPacket1 0x10c210c210c20186⟩], [
      ⟨0, 1, extendPacket1 0x2a002a002a3804⟩,
      ⟨0, 2, extendPacket1 0x115a115a208a0000⟩,
      ⟨0, 3, extendPacket1 0x1170117008e40000⟩,
      ⟨0, 5, extendPacket1 0xc000c01040320e⟩,
      ⟨1, 2, extendPacket1 0x113011320430113⟩,
      ⟨1, 3, extendPacket1 0x113011308070807⟩,
      ⟨1, 5, extendPacket1 0x1284⟩,
      ⟨2, 5, extendPacket1 0xc000c010400000⟩,
      ⟨3, 5, extendPacket1 0xc000c010400000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1560 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1560 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1560 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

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

end Levine.ChartWalshPrice.SignedPivot4_1560

namespace Levine.ChartWalshPrice.SignedPivot4_1560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x86, 0x5b], 6, ![
    ⟨extendPacket2 0x31, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0xb2, extendPacket2 0x2322⟩,
    ⟨extendPacket2 0x50, extendPacket2 0xa04⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x50⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x7580⟩,
    ⟨extendPacket2 0x84, extendPacket2 0x3d68⟩], [
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x1, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x9, extendPacket2 0x5050⟩,
      ⟨extendPacket2 0x41, extendPacket2 0xd, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x18, extendPacket2 0x14, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x29, extendPacket2 0x15, extendPacket2 0x285⟩], [
      ⟨0, 1, extendPacket2 0x704⟩,
      ⟨0, 2, extendPacket2 0x502⟩,
      ⟨0, 3, extendPacket2 0x5183⟩,
      ⟨0, 4, extendPacket2 0x489⟩,
      ⟨1, 3, extendPacket2 0x38d⟩,
      ⟨1, 4, extendPacket2 0x704⟩,
      ⟨2, 3, extendPacket2 0x25e⟩,
      ⟨2, 4, extendPacket2 0x206⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x9, extendPacket2 0x1d, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x7, extendPacket2 0x23, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0x46, extendPacket2 0x2e, extendPacket2 0x1e⟩], [
      ⟨0, 1, extendPacket2 0x262f⟩,
      ⟨0, 2, extendPacket2 0x38d⟩,
      ⟨0, 3, extendPacket2 0x1d3⟩,
      ⟨0, 4, extendPacket2 0x2101⟩,
      ⟨0, 5, extendPacket2 0x1f9⟩,
      ⟨1, 2, extendPacket2 0x987⟩,
      ⟨1, 3, extendPacket2 0x1d3⟩,
      ⟨1, 4, extendPacket2 0x704⟩,
      ⟨1, 5, extendPacket2 0xb81⟩,
      ⟨2, 4, extendPacket2 0x206⟩,
      ⟨2, 5, extendPacket2 0x25e⟩,
      ⟨3, 4, extendPacket2 0x58⟩,
      ⟨3, 5, extendPacket2 0x58⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1560
