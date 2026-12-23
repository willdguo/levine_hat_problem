import Levine.ChartWalshData.SignedPivot3_1292Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x2a002a002a0028004200180009005a], 6, ![
    ⟨extendPacket2 0x110011001100110011001900720019, extendPacket2 0x550155015501550155012a8157022a81⟩,
    ⟨extendPacket2 0x3c003c003c007a0034007a0034003c, extendPacket2 0x6880688068828827908288279080688⟩,
    ⟨extendPacket2 0x7200720072003c0008003c0019007a, extendPacket2 0x57025702570206887f8006882a812882⟩,
    ⟨extendPacket2 0x280028002800280020002000200020, extendPacket2 0x7ea47ea47ea47ea40124012401240124⟩,
    ⟨extendPacket2 0x680068006800680030006000600068, extendPacket2 0x4eb04eb04eb04eb00170313031304eb0⟩,
    ⟨extendPacket2 0x500050005000500072005800500050, extendPacket2 0x304030403040304057024fc030403040⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1100110011001100040019000d0005, extendPacket2 0x100010001000100120001000e000b, extendPacket2 0x550055005500550000782a80002d002d⟩,
      ⟨extendPacket2 0x5f005f005f0054000c005f000b000b, extendPacket2 0x70007000700140016000700150015, extendPacket2 0x4830483048348300078048300330033⟩,
      ⟨extendPacket2 0x54005400540006000100050006000e, extendPacket2 0x1200120012001e0019000d001b001e, extendPacket2 0x4830483048301e0000552d00001e001e⟩,
      ⟨extendPacket2 0xf000f000f000700090003000d0005, extendPacket2 0x27002700270027001d0013000e000b, extendPacket2 0x4b004b004b03480055030300000000⟩,
      ⟨extendPacket2 0xa000a000a000400040019000d0005, extendPacket2 0x2c002c002c003400120001000e000b, extendPacket2 0x19801980198000780000000000000000⟩,
      ⟨extendPacket2 0x400040004001100040019000d0005, extendPacket2 0x3200320032000100120001000e000b, extendPacket2 0x780078007800000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x44084408440825c40d9420d80a0a0c0b⟩,
      ⟨0, 2, extendPacket2 0x51c051c051c57ce091704830917009b⟩,
      ⟨0, 3, extendPacket2 0x31a831a831a8145800002930134700af⟩,
      ⟨0, 4, extendPacket2 0x5064506450644408000022a5032904b7⟩,
      ⟨0, 5, extendPacket2 0x214721472147255a0000051c00000000⟩,
      ⟨1, 2, extendPacket2 0x9c009c009c0888051c0e42031d009b⟩,
      ⟨1, 3, extendPacket2 0x8200820082008880000016011700000⟩,
      ⟨1, 4, extendPacket2 0xa800a800a8000000002027011e08bc⟩,
      ⟨1, 5, extendPacket2 0x10450000000000000000⟩,
      ⟨2, 3, extendPacket2 0x888088808880aa0003405e3023700af⟩,
      ⟨2, 4, extendPacket2 0x2280000202702370000⟩,
      ⟨2, 5, extendPacket2 0x10471047104706010000000000000000⟩,
      ⟨3, 4, extendPacket2 0x8880888088800000000000000340034⟩,
      ⟨3, 5, extendPacket2 0x888088808880000000001ab00000000⟩,
      ⟨4, 5, extendPacket2 0x1073107310731071000001ab00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x50005000500050005000600540054, extendPacket2 0xb000b000b000d000b001e00120012, extendPacket2 0x2d002d002d2121002d060648304830⟩,
      ⟨extendPacket2 0xb000b000b0003000d00020064000f, extendPacket2 0x15001500150013000f002a00220027, extendPacket2 0x33003300332121002d060648483048⟩,
      ⟨extendPacket2 0xe000e000e00050005000600040004, extendPacket2 0x1e001e001e000d000b001e00320032, extendPacket2 0x1e001e001e00000000000000787878⟩], [
      ⟨0, 1, extendPacket2 0x10db10db10db01010d9420d800000418⟩,
      ⟨0, 2, extendPacket2 0x41f041f041f010109172ad2000020d8⟩,
      ⟨0, 3, extendPacket2 0x19f019f019f0101000021b800000000⟩,
      ⟨0, 4, extendPacket2 0x41f041f041f01010000226e700924c0⟩,
      ⟨0, 5, extendPacket2 0x230e700918c8⟩,
      ⟨1, 2, extendPacket2 0x41f041f041f2850051c084300000888⟩,
      ⟨1, 3, extendPacket2 0x10731073107320d80000016000000000⟩,
      ⟨1, 4, extendPacket2 0x41f041f041f20ec0000202708090888⟩,
      ⟨1, 5, extendPacket2 0x19f09170000⟩,
      ⟨2, 3, extendPacket2 0x1370137013708220034003400000000⟩,
      ⟨2, 4, extendPacket2 0x24a400000000⟩,
      ⟨2, 5, extendPacket2 0x48300001040⟩,
      ⟨3, 4, extendPacket2 0x340034003400aa0000214700000000⟩,
      ⟨3, 5, extendPacket2 0x19f012a0000⟩,
      ⟨4, 5, extendPacket2 0x218c105a50ff⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x10001000100460019002500720019, extendPacket2 0x390039003900060005000500010001, extendPacket2 0x5500550055000a0a2a80240955002a80⟩,
      ⟨extendPacket2 0x2d002d002d00430034006600340025, extendPacket2 0x300030003000b0002000e00020003, extendPacket2 0x528052805280030378002d0078002409⟩,
      ⟨extendPacket2 0x4e004e004e0014003100790052005f, extendPacket2 0x600060006000c0009001100090007, extendPacket2 0x410a410a410a50285005111106060483⟩,
      ⟨extendPacket2 0x280028002800680014001a00660046, extendPacket2 0x8000800080010000a0012000b0006, extendPacket2 0x660066006600483028281980210c0a0a⟩,
      ⟨extendPacket2 0x140014001400790039005c00260019, extendPacket2 0xa000a000a0011000d001400130001, extendPacket2 0x2828282828281111280501980a0a0000⟩,
      ⟨extendPacket2 0x5a005a005a0046001c002500720019, extendPacket2 0xc000c000c0006000e000500010001, extendPacket2 0x8a208a208a2000002a8000000000000⟩], [
      ⟨0, 1, extendPacket2 0x164616461646019f5d9400007a03225a⟩,
      ⟨0, 2, extendPacket2 0x41144114411452d20b95245b00000813⟩,
      ⟨0, 3, extendPacket2 0x348034803480515150002930165b0000⟩,
      ⟨0, 4, extendPacket2 0x554c554c554c5151000038bf02030000⟩,
      ⟨0, 5, extendPacket2 0x75087508750800000000000000000000⟩,
      ⟨1, 2, extendPacket2 0x19f019f019f0a0a079e0cc000000e89⟩,
      ⟨1, 3, extendPacket2 0x2ef92ef92ef9028200000000311d0000⟩,
      ⟨1, 4, extendPacket2 0x888000030c808090000⟩,
      ⟨2, 3, extendPacket2 0x92309230923022802b6048300000000⟩,
      ⟨2, 4, extendPacket2 0x20d800000000⟩,
      ⟨3, 4, extendPacket2 0xaa0000000000000000⟩,
      ⟨3, 5, extendPacket2 0x1ab00000000⟩,
      ⟨4, 5, extendPacket2 0x1ab00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x7200720072002a002100600002000a, extendPacket2 0x4000400040022001100100029002c, extendPacket2 0x55005500550010c24411303022220186⟩,
      ⟨extendPacket2 0x680068006800020038000400460001, extendPacket2 0x1000100010002a0014003400030039, extendPacket2 0x4830483048302442780018600a0a0505⟩,
      ⟨extendPacket2 0x79007900790001002900010014001c, extendPacket2 0x1100110011003900150039000a000a, extendPacket2 0x11111111111155002211005528280780⟩,
      ⟨extendPacket2 0x4500450045006b0024003900020043, extendPacket2 0x13001300130003001a00090029000d, extendPacket2 0xc210c210c2161801818280500000303⟩,
      ⟨extendPacket2 0x7200720072002a002c00600002000a, extendPacket2 0x4000400040022001e00100029002c, extendPacket2 0x618000000000000⟩], [
      ⟨0, 1, extendPacket2 0x483048304834114348000001b4e0e12⟩,
      ⟨0, 2, extendPacket2 0x554c554c554c0000560128500000009b⟩,
      ⟨0, 3, extendPacket2 0x88808880888418a0000285013730034⟩,
      ⟨0, 4, extendPacket2 0x557855785578554c0000289b000000af⟩,
      ⟨0, 5, extendPacket2 0x750a00000843331e009b⟩,
      ⟨1, 2, extendPacket2 0x6010a0a000000000000⟩,
      ⟨1, 3, extendPacket2 0x82008200820225a1803000019790130⟩,
      ⟨1, 4, extendPacket2 0xca4⟩,
      ⟨1, 5, extendPacket2 0x309d0000000030030483⟩,
      ⟨2, 3, extendPacket2 0x601016000000034⟩,
      ⟨2, 4, extendPacket2 0x30030000022d⟩,
      ⟨2, 5, extendPacket2 0x483000001540000009b⟩,
      ⟨3, 4, extendPacket2 0x15400000104⟩,
      ⟨3, 5, extendPacket2 0x10db00000154012a0000⟩,
      ⟨4, 5, extendPacket2 0x11bb00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x4b004b004b002d0011004600190068, extendPacket2 0xd000d000d00050001000600040010, extendPacket2 0xc210c210c21420955000a0a2a8004b0⟩,
      ⟨extendPacket2 0x660066006600280025005a00090071, extendPacket2 0xe000e000e00080003000a003c0011, extendPacket2 0xc0c0c0c0c0c2a80240908a202854411⟩,
      ⟨extendPacket2 0x770077007700390008001c0039004d, extendPacket2 0xf000f000f00090004000c000c0013, extendPacket2 0x2d002d002d2805618002a8280540a1⟩,
      ⟨extendPacket2 0x4b004b004b006e002d004600190068, extendPacket2 0xd000d000d000e0007000600040010, extendPacket2 0x408c1089000000000000⟩], [
      ⟨0, 1, extendPacket2 0x41f041f041f6c58348020d800000483⟩,
      ⟨0, 2, extendPacket2 0x1259519f249000000000⟩,
      ⟨0, 3, extendPacket2 0x81408140814401500000b6a11700000⟩,
      ⟨0, 4, extendPacket2 0x20ec03290034⟩,
      ⟨0, 5, extendPacket2 0x51c031d0000⟩,
      ⟨1, 2, extendPacket2 0xe8920880a0a00000000⟩,
      ⟨1, 3, extendPacket2 0x82008200820021c000000cb28500000⟩,
      ⟨1, 4, extendPacket2 0x20ec00004024⟩,
      ⟨2, 3, extendPacket2 0x1a4f000000cb02820000⟩,
      ⟨2, 4, extendPacket2 0x202700810000⟩,
      ⟨2, 5, extendPacket2 0x810000⟩,
      ⟨3, 4, extendPacket2 0x11440000⟩,
      ⟨3, 5, extendPacket2 0x11e0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x2600260026005700280007000f005a, extendPacket2 0x16001600160007000c00270027000c, extendPacket2 0xc120c120c1203033480030310890186⟩,
      ⟨extendPacket2 0x3700370037005200150043002d0066, extendPacket2 0x1700170017000a0013000b0006000e, extendPacket2 0x4803480348030606240903031089210c⟩,
      ⟨extendPacket2 0x5100510051007f001d0007000f002e, extendPacket2 0x1900190019000f0017002700270016, extendPacket2 0x4411441144110505108900000000208a⟩], [
      ⟨0, 1, extendPacket2 0x515351535153009e348020d820590c90⟩,
      ⟨0, 2, extendPacket2 0x401740174017164404832e5100810000⟩,
      ⟨0, 3, extendPacket2 0x480348034803019f14080329000020d8⟩,
      ⟨0, 4, extendPacket2 0x1458145814580000140820ec000024c0⟩,
      ⟨0, 5, extendPacket2 0x278d311d0000⟩,
      ⟨1, 2, extendPacket2 0x5800580058002822088084300000282⟩,
      ⟨1, 3, extendPacket2 0x14f014f014f00282212301ab0000019f⟩,
      ⟨1, 4, extendPacket2 0x4b704b704b70000212320ec00000888⟩,
      ⟨1, 5, extendPacket2 0x19f011e0000⟩,
      ⟨2, 3, extendPacket2 0xa800a800a812c701ab01600000009b⟩,
      ⟨2, 4, extendPacket2 0x3400340034000001ab202700000282⟩,
      ⟨2, 5, extendPacket2 0x810000⟩,
      ⟨3, 4, extendPacket2 0x10db10db10db00000000000000000000⟩,
      ⟨3, 5, extendPacket2 0x1ab00000000⟩,
      ⟨4, 5, extendPacket2 0x202700000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 1292 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1292 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 1292 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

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

end Levine.ChartWalshPrice.SignedPivot3_1292
