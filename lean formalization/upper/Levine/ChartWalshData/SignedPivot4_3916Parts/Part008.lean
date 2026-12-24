import Levine.ChartWalshData.SignedPivot4_3916Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3916 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3916 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 3916 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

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

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x560056003a003b0078001e005d005c], 7, ![
    ⟨extendPacket3 0x710071009900110099009900220099, extendPacket3 0x5321532142c1554142c142c1660242c1⟩,
    ⟨extendPacket3 0x42004200b400b400aa00aa00110022, extendPacket3 0x60626062100810087182718255416602⟩,
    ⟨extendPacket3 0x8800880022002200b400b400b400b4, extendPacket3 0x17801780660266021008100810081008⟩,
    ⟨extendPacket3 0x2000200040004000c8004000c800c8, extendPacket3 0x640064060406041184060411841184⟩,
    ⟨extendPacket3 0xb400b400d800d8005000d800500050, extendPacket3 0x10081008119011900610119006100610⟩,
    ⟨extendPacket3 0x50005000e800e80060006000e800e8, extendPacket3 0x610061011e011e00660066011e011e0⟩,
    ⟨extendPacket3 0x800080008000800080008000800080, extendPacket3 0x68006800680068006800680068006800⟩], [
    ⟨16, [
      ⟨extendPacket3 0x420042006c00110056001e00e400b8, extendPacket3 0x2000200120001004e000600140030, extendPacket3 0x60606060019855001806208a06180660⟩,
      ⟨extendPacket3 0x8800880001002200b2000d001f0003, extendPacket3 0x4000400190004005a002d001f0033, extendPacket3 0x7800780050566000c12108934800033⟩,
      ⟨extendPacket3 0xbb00bb00ba001f000600b8005c0019, extendPacket3 0x70007001c001f005e003000240041, extendPacket3 0x48304830186004b001e01e001e00a41⟩,
      ⟨extendPacket3 0xf000f001c00e800b1001200130016, extendPacket3 0x170017002a002000690032002b0046, extendPacket3 0x30483048052801e0050522223300140a⟩,
      ⟨extendPacket3 0x1c001c0084001c00050019000c0046, extendPacket3 0x1c001c0032002a006d004100340056, extendPacket3 0x2a802a8007802a8002d0a4100781818⟩,
      ⟨extendPacket3 0xb300b300190034001a002a00e400b8, extendPacket3 0x430043004100420072004200140030, extendPacket3 0x480348030a4178001122198000000000⟩,
      ⟨extendPacket3 0x80008001600b30056001e00e400b8, extendPacket3 0x44004400460045004e000600140030, extendPacket3 0x198019800a0a48030000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x4824482400d0585b13584ad400004e63⟩,
      ⟨0, 2, extendPacket3 0x4b704b74cb43a5c12d910892a100000⟩,
      ⟨0, 3, extendPacket3 0x13f813f802d74f334862009307800000⟩,
      ⟨0, 4, extendPacket3 0x13be13be006114ef0660024466000473⟩,
      ⟨0, 5, extendPacket3 0x35615de02b602d72c110061⟩,
      ⟨0, 6, extendPacket3 0x388b388b48d3383b00004a4700004a71⟩,
      ⟨1, 2, extendPacket3 0x4d604d63e3b123f380c388b01442e03⟩,
      ⟨1, 3, extendPacket3 0x10380000590b000000000000⟩,
      ⟨1, 4, extendPacket3 0x38cd38cd000010892f8229835f0a2e03⟩,
      ⟨1, 5, extendPacket3 0x103900e629e205920473⟩,
      ⟨1, 6, extendPacket3 0x48034803383a28020000599800004e02⟩,
      ⟨2, 3, extendPacket3 0x181018102074e020087101a00000000⟩,
      ⟨2, 4, extendPacket3 0x1810181150e0407123f00000000123f⟩,
      ⟨2, 5, extendPacket3 0x6010601106f101a104c0000⟩,
      ⟨2, 6, extendPacket3 0x29832983480328022802000000002802⟩,
      ⟨3, 4, extendPacket3 0x10891089110801810087000001810000⟩,
      ⟨3, 5, extendPacket3 0x6100610061000001810000⟩,
      ⟨4, 5, extendPacket3 0x13000000660000002730213⟩,
      ⟨4, 6, extendPacket3 0x108900002802000000002a11⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x13001300e8006c00e400f400110022, extendPacket3 0xb000b002000120014000c00020002, extendPacket3 0x1221122101e001980618120c41416600⟩,
      ⟨extendPacket3 0x3c003c001d00ba0084006c000e00bb, extendPacket3 0x1400140033001c00340014001d0003, extendPacket3 0x780078040a1409200780198018620c1⟩,
      ⟨extendPacket3 0x120012000500f900b7000100f90001, extendPacket3 0x220022006b00210037001900220019, extendPacket3 0x22222222092440a10303555540a14444⟩,
      ⟨extendPacket3 0xe400e4000a005c0007006000b600b9, extendPacket3 0x300030006c002200470020002d0029, extendPacket3 0x6180618006601e04141066000660285⟩,
      ⟨extendPacket3 0x6c006c00b00007001b00f900110022, extendPacket3 0x34003400700047006b002100020002, extendPacket3 0x19801984830004b442240a100000000⟩,
      ⟨extendPacket3 0x1b001b000b006c00e400f400110022, extendPacket3 0x4f004f007500120014000c00020002, extendPacket3 0x48034803003300000000000000000000⟩,
      ⟨extendPacket3 0x34003400e8006c00e400f400110022, extendPacket3 0x500050002000120014000c00020002, extendPacket3 0x78007800000000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x70ce70ce4803145f00001108000060c5⟩,
      ⟨0, 2, extendPacket3 0x5a1b5a1b02d7585b4ad4000000000000⟩,
      ⟨0, 3, extendPacket3 0x5a7a5a7a4ad4000002504cd501814803⟩,
      ⟨0, 4, extendPacket3 0x4982498200d05d0c006148f148034ec6⟩,
      ⟨0, 5, extendPacket3 0x1a601a6013049e34e6348f148620213⟩,
      ⟨0, 6, extendPacket3 0x388b388b48d3145f0231000000000000⟩,
      ⟨1, 2, extendPacket3 0x280228022a05143e0087018100000000⟩,
      ⟨1, 3, extendPacket3 0x28022802020700004803110801e00601⟩,
      ⟨1, 4, extendPacket3 0x18110390707000049260601⟩,
      ⟨1, 5, extendPacket3 0x28022802000000611169000000610000⟩,
      ⟨1, 6, extendPacket3 0x28022802280210390106000000000000⟩,
      ⟨2, 3, extendPacket3 0x620648030000123f01810000⟩,
      ⟨2, 4, extendPacket3 0x1108110828b304b70601101a00000000⟩,
      ⟨2, 5, extendPacket3 0x490049000000000106f000000610000⟩,
      ⟨2, 6, extendPacket3 0x28022802000004070000000000000000⟩,
      ⟨3, 4, extendPacket3 0x18100b0060104b700a400a5⟩,
      ⟨3, 5, extendPacket3 0x61060100a400c4⟩,
      ⟨3, 6, extendPacket3 0x28022802280200000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x6100000430000000000000⟩,
      ⟨4, 6, extendPacket3 0x28022802298300000601000000000000⟩,
      ⟨5, 6, extendPacket3 0x61000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x100010022000e006200b500b8000f, extendPacket3 0x2900290004001e000a001d00300007, extendPacket3 0x114411446600410a60060505078004c8⟩,
      ⟨extendPacket3 0xba00ba00bb00b90001001f001d00b5, extendPacket3 0x2e002e000500290019001f0036001d, extendPacket3 0x1860186244240a14444048310890505⟩,
      ⟨extendPacket3 0x1d001d000f000d006000b900b3005c, extendPacket3 0x3500350007002b0020002900430024, extendPacket3 0x108910893048002d06600285030301e0⟩,
      ⟨extendPacket3 0x7000700f40056000200130016000d, extendPacket3 0x530053000a004e002a002b0045002d, extendPacket3 0x4b004b120c180622220303140a002d⟩,
      ⟨extendPacket3 0x1000100620018006200b500b8000f, extendPacket3 0x290029000c0058000a001d00300007, extendPacket3 0x600619800000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x10cf10cf125e5c3d4ad4000003370660⟩,
      ⟨0, 2, extendPacket3 0x181018104062d34000002b6143e00c4⟩,
      ⟨0, 3, extendPacket3 0x114e114e00004c044884066000000392⟩,
      ⟨0, 4, extendPacket3 0x49824ee44a2606010601⟩,
      ⟨0, 5, extendPacket3 0x1089108900005d0c0250069206010061⟩,
      ⟨0, 6, extendPacket3 0x10891089000064060000000006010000⟩,
      ⟨1, 2, extendPacket3 0x1a601a63a3d3c3c000001121169102c⟩,
      ⟨1, 3, extendPacket3 0x460046123f00004884060100001688⟩,
      ⟨1, 4, extendPacket3 0x10cf10cf000011080000498201250601⟩,
      ⟨1, 5, extendPacket3 0x460046000010392863011201810000⟩,
      ⟨1, 6, extendPacket3 0x460046000028020000000001250000⟩,
      ⟨2, 3, extendPacket3 0x1a601a662064c040000022501811089⟩,
      ⟨2, 4, extendPacket3 0x108910890000280200000000102d0000⟩,
      ⟨2, 5, extendPacket3 0x60100000000104c104d⟩,
      ⟨2, 6, extendPacket3 0x4e0200000000102d0000⟩,
      ⟨3, 4, extendPacket3 0x686022500000124⟩,
      ⟨3, 5, extendPacket3 0x20600610244000011ad⟩,
      ⟨3, 6, extendPacket3 0x2060000000000000000⟩,
      ⟨4, 5, extendPacket3 0x10891089000001810601000000000000⟩,
      ⟨4, 6, extendPacket3 0x10891089000029830000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf900f900b5000a001e00b3000700e4, extendPacket3 0x50005001b006c0006004300470014, extendPacket3 0x40a140a105051122410a030303480618⟩,
      ⟨extendPacket3 0xe000e0012001b001f00b20046000c, extendPacket3 0x3e003e0034006d001f005a00550034, extendPacket3 0x41144114660048030483060618180618⟩,
      ⟨extendPacket3 0x1a001a001700b000f9000a00180034, extendPacket3 0x660066005f00700021006a00580044, extendPacket3 0x1e001e04b00483040a1018633007800⟩,
      ⟨extendPacket3 0xbd00bd00b10004001c000b00090018, extendPacket3 0x7d007d00690072002c0073005a0058, extendPacket3 0x550055280518180528048328507800⟩,
      ⟨extendPacket3 0xf900f900b50015001e00b3000700e4, extendPacket3 0x50005001b00730006004300470014, extendPacket3 0x9090000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x4b344b34480310394bb3000071680000⟩,
      ⟨0, 2, extendPacket3 0x490049006b0396b48e500002c114862⟩,
      ⟨0, 3, extendPacket3 0x1c701c70000116949e306602c114982⟩,
      ⟨0, 4, extendPacket3 0x49a549a502075d6d060101814a1148a6⟩,
      ⟨0, 5, extendPacket3 0x4d354d35480300004ab5009300000392⟩,
      ⟨0, 6, extendPacket3 0x291029162b76406000000004c100000⟩,
      ⟨1, 2, extendPacket3 0x18101812c04000010890000157a0000⟩,
      ⟨1, 3, extendPacket3 0x4845484502070000590b0181157a0000⟩,
      ⟨1, 4, extendPacket3 0x61006100000131068600005b780000⟩,
      ⟨1, 5, extendPacket3 0x2910291000000001108018100000601⟩,
      ⟨1, 6, extendPacket3 0x28020000000000004c100000⟩,
      ⟨2, 3, extendPacket3 0x660060011089000000000000⟩,
      ⟨2, 4, extendPacket3 0x1812c0500000000123f0000⟩,
      ⟨2, 5, extendPacket3 0x18101812c040061106f00000000104d⟩,
      ⟨2, 6, extendPacket3 0x18101812a054c040000000028022802⟩,
      ⟨3, 4, extendPacket3 0x20700000000022502121089⟩,
      ⟨3, 5, extendPacket3 0x20700610061044500001089⟩,
      ⟨3, 6, extendPacket3 0x270027020728020000000028022802⟩,
      ⟨4, 5, extendPacket3 0x610601000000000213⟩,
      ⟨4, 6, extendPacket3 0x298328020000000000002802⟩,
      ⟨5, 6, extendPacket3 0x2910291280200000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x620062000e00f40003000c003400ba, extendPacket3 0xa000a001e000a003300340044001a, extendPacket3 0x600660066006120c2222019878000186⟩,
      ⟨extendPacket3 0x14001400340062001d0046001400e8, extendPacket3 0x5800580042000c00350056006c0020, extendPacket3 0x780078007800600640a11818484801e0⟩,
      ⟨extendPacket3 0x560056005600120019001800050002, extendPacket3 0x5a005a004e003400410058006e002a, extendPacket3 0x18061806180666002a80198028280066⟩,
      ⟨extendPacket3 0x620062000e001600b3000c001a00ba, extendPacket3 0xa000a001e0046004300340071001a, extendPacket3 0x140a4803000018600000⟩], [
      ⟨0, 1, extendPacket3 0x708870880000000062516180702c0000⟩,
      ⟨0, 2, extendPacket3 0x60b0000048e500002c110000⟩,
      ⟨0, 3, extendPacket3 0x48b2000000000000600101e0⟩,
      ⟨0, 4, extendPacket3 0x482448244a044c044e854982600148a6⟩,
      ⟨0, 5, extendPacket3 0x4c044e8500004c710392⟩,
      ⟨0, 6, extendPacket3 0x602660266206000062b760924c100000⟩,
      ⟨1, 2, extendPacket3 0x143e00003999143e0000⟩,
      ⟨1, 3, extendPacket3 0x123f0000399900000181⟩,
      ⟨1, 4, extendPacket3 0x280228020000000028024890582e4803⟩,
      ⟨1, 5, extendPacket3 0x28631108143e0272⟩,
      ⟨1, 6, extendPacket3 0x2802280200001039280259984c100000⟩,
      ⟨2, 3, extendPacket3 0x62070000000000000000⟩,
      ⟨2, 4, extendPacket3 0x388b2a040000000000000000⟩,
      ⟨2, 5, extendPacket3 0x2a040061101a00610000⟩,
      ⟨2, 6, extendPacket3 0x280204070000381828020000⟩,
      ⟨3, 4, extendPacket3 0x270027128e00000000000000000124⟩,
      ⟨3, 5, extendPacket3 0x610124⟩,
      ⟨3, 6, extendPacket3 0x2700272a0500000000280200000000⟩,
      ⟨4, 5, extendPacket3 0x9300610000⟩,
      ⟨4, 6, extendPacket3 0x9328020000⟩,
      ⟨5, 6, extendPacket3 0x28020000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xb500b50013000300b5000600ba0017, extendPacket3 0x390039002d0035001d005e0019005f, extendPacket3 0x5500553300221144440c1201864803⟩,
      ⟨extendPacket3 0x900090018000900b600be00e8001b, extendPacket3 0x6d006d00580059002e006e0020006b, extendPacket3 0x55005533002211444408a201e040a1⟩,
      ⟨extendPacket3 0xb500b50013000300b500bf0002001a, extendPacket3 0x390039002d0035001d007700290072, extendPacket3 0x4b0006608a2⟩], [
      ⟨0, 1, extendPacket3 0x4ad4000000002802⟩,
      ⟨0, 2, extendPacket3 0x60106014a0467310000000000004803⟩,
      ⟨0, 3, extendPacket3 0x4f3348840660018101e0⟩,
      ⟨0, 4, extendPacket3 0x2910291110801e04ee400f2480348c7⟩,
      ⟨0, 5, extendPacket3 0x7800780000001814ad402b604724927⟩,
      ⟨0, 6, extendPacket3 0x2910291620665370000000000002802⟩,
      ⟨1, 2, extendPacket3 0x610061000000000000000000002802⟩,
      ⟨1, 3, extendPacket3 0x4884000001e02802⟩,
      ⟨1, 4, extendPacket3 0x610061000000000601280249260000⟩,
      ⟨1, 5, extendPacket3 0x280205922802⟩,
      ⟨1, 6, extendPacket3 0x610061000000000000000000000000⟩,
      ⟨2, 3, extendPacket3 0x270027000066000000000000000000⟩,
      ⟨2, 4, extendPacket3 0x3b0d01310000000000000000⟩,
      ⟨2, 5, extendPacket3 0x31003102a052a040000000000000000⟩,
      ⟨2, 6, extendPacket3 0x600166000000000000002802⟩,
      ⟨3, 4, extendPacket3 0x270027000001310087009300a40000⟩,
      ⟨3, 5, extendPacket3 0x87066000a40061⟩,
      ⟨3, 6, extendPacket3 0x270027000000000000000000002802⟩,
      ⟨4, 5, extendPacket3 0x291029111080150060100f200000061⟩,
      ⟨4, 6, extendPacket3 0x110801310000280200000000⟩,
      ⟨5, 6, extendPacket3 0x2910291000000000000280200002802⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xbc00bc00be00b7002a000700bd000e, extendPacket3 0x540054006e003700420047005e001e, extendPacket3 0x2d002d0008a222111980090928056006⟩,
      ⟨extendPacket3 0x15001500bf00bd0018001500b100b6, extendPacket3 0x7100710077005b00580075006a002e, extendPacket3 0x2d002d0008a222111980090928056006⟩], [
      ⟨0, 1, extendPacket3 0x6180600100000000⟩,
      ⟨0, 2, extendPacket3 0x3100310280267310000000000000000⟩,
      ⟨0, 3, extendPacket3 0xd04f3349820000000001e0⟩,
      ⟨0, 4, extendPacket3 0x1e001e000004803000048a6⟩,
      ⟨0, 5, extendPacket3 0x7800780013001810000009300004982⟩,
      ⟨0, 6, extendPacket3 0x28022802280265376086609200000000⟩,
      ⟨1, 2, extendPacket3 0x108901250000⟩,
      ⟨1, 3, extendPacket3 0x7109000001e00000⟩,
      ⟨1, 4, extendPacket3 0x398d710901252802⟩,
      ⟨1, 5, extendPacket3 0x399901812802⟩,
      ⟨1, 6, extendPacket3 0x4884489000000000⟩,
      ⟨2, 3, extendPacket3 0x280266000000000001250000⟩,
      ⟨2, 4, extendPacket3 0x280201310000108900000000⟩,
      ⟨2, 5, extendPacket3 0x601060100002a040000101a00000000⟩,
      ⟨2, 6, extendPacket3 0x28022802000066000000000028020000⟩,
      ⟨3, 4, extendPacket3 0x13100000000012500a5⟩,
      ⟨3, 5, extendPacket3 0x61000000000000014400c4⟩,
      ⟨3, 6, extendPacket3 0x280200002802000000000000⟩,
      ⟨4, 5, extendPacket3 0x6101500000000000000000⟩,
      ⟨4, 6, extendPacket3 0x280201312802280228020000⟩,
      ⟨5, 6, extendPacket3 0x28022802000000000000280228020000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 3916 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3916 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 3916 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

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

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0x57001f], 7, ![
    ⟨extendPacket4 0x110011, extendPacket4 0x55415541⟩,
    ⟨extendPacket4 0x4200aa, extendPacket4 0x60627182⟩,
    ⟨extendPacket4 0x8800b4, extendPacket4 0x17801008⟩,
    ⟨extendPacket4 0x200040, extendPacket4 0x640604⟩,
    ⟨extendPacket4 0xb400d8, extendPacket4 0x10081190⟩,
    ⟨extendPacket4 0x500060, extendPacket4 0x6100660⟩,
    ⟨extendPacket4 0x800080, extendPacket4 0x68006800⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1100bb, extendPacket4 0x10003, extendPacket4 0x14412442⟩,
      ⟨extendPacket4 0x4200f4, extendPacket4 0x2000c, extendPacket4 0x6060120c⟩,
      ⟨extendPacket4 0x880060, extendPacket4 0x40020, extendPacket4 0x7800660⟩,
      ⟨extendPacket4 0xb90003, extendPacket4 0xd0033, extendPacket4 0x42243003⟩,
      ⟨extendPacket4 0xd000c, extendPacket4 0x1d0034, extendPacket4 0x2d0078⟩,
      ⟨extendPacket4 0x80009, extendPacket4 0x440059, extendPacket4 0x19800055⟩,
      ⟨extendPacket4 0x1400bb, extendPacket4 0x580003, extendPacket4 0x28280000⟩], [
      ⟨0, 1, extendPacket4 0x282414cd⟩,
      ⟨0, 2, extendPacket4 0x4e450000⟩,
      ⟨0, 3, extendPacket4 0x49e30557⟩,
      ⟨0, 4, extendPacket4 0x114f04d6⟩,
      ⟨0, 5, extendPacket4 0x113⟩,
      ⟨0, 6, extendPacket4 0x60460557⟩,
      ⟨1, 2, extendPacket4 0x28450000⟩,
      ⟨1, 3, extendPacket4 0x610181⟩,
      ⟨1, 4, extendPacket4 0x612802⟩,
      ⟨1, 5, extendPacket4 0x2983⟩,
      ⟨1, 6, extendPacket4 0x60600181⟩,
      ⟨2, 3, extendPacket4 0x311123f⟩,
      ⟨2, 4, extendPacket4 0x1108101b⟩,
      ⟨2, 5, extendPacket4 0x107a⟩,
      ⟨2, 6, extendPacket4 0x29830000⟩,
      ⟨3, 4, extendPacket4 0x2604b7⟩,
      ⟨3, 5, extendPacket4 0x601⟩,
      ⟨3, 6, extendPacket4 0x28020425⟩,
      ⟨4, 5, extendPacket4 0xf3⟩,
      ⟨4, 6, extendPacket4 0x388b0092⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x620011, extendPacket4 0xa0001, extendPacket4 0x60064141⟩,
      ⟨extendPacket4 0x3c001e, extendPacket4 0x140006, extendPacket4 0x780208a⟩,
      ⟨extendPacket4 0x1c000f, extendPacket4 0x1c0007, extendPacket4 0x2a8004b⟩,
      ⟨extendPacket4 0x12002a, extendPacket4 0x220042, extendPacket4 0x44221980⟩,
      ⟨extendPacket4 0x30034, extendPacket4 0x230044, extendPacket4 0x21217800⟩,
      ⟨extendPacket4 0x50011, extendPacket4 0x590001, extendPacket4 0x2d0000⟩], [
      ⟨0, 1, extendPacket4 0x2d55396b⟩,
      ⟨0, 2, extendPacket4 0x174e5879⟩,
      ⟨0, 3, extendPacket4 0x470000⟩,
      ⟨0, 4, extendPacket4 0x145f0000⟩,
      ⟨0, 5, extendPacket4 0x4f830000⟩,
      ⟨0, 6, extendPacket4 0x10896112⟩,
      ⟨1, 2, extendPacket4 0x612890⟩,
      ⟨1, 3, extendPacket4 0x60460000⟩,
      ⟨1, 4, extendPacket4 0x610000⟩,
      ⟨1, 5, extendPacket4 0x28020000⟩,
      ⟨1, 6, extendPacket4 0x2890⟩,
      ⟨2, 3, extendPacket4 0x2900000⟩,
      ⟨2, 4, extendPacket4 0x11080000⟩,
      ⟨2, 6, extendPacket4 0x2802⟩,
      ⟨3, 4, extendPacket4 0x260000⟩,
      ⟨3, 6, extendPacket4 0x260000⟩,
      ⟨4, 6, extendPacket4 0x10890000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6c001d, extendPacket4 0x340035, extendPacket4 0x1981221⟩,
      ⟨extendPacket4 0xe00b7, extendPacket4 0x3e0037, extendPacket4 0x208a0330⟩,
      ⟨extendPacket4 0xb100b2, extendPacket4 0x49005a, extendPacket4 0x21210c12⟩,
      ⟨extendPacket4 0xbf0006, extendPacket4 0x77005e, extendPacket4 0x331806⟩,
      ⟨extendPacket4 0x6c00b1, extendPacket4 0x340069, extendPacket4 0x505⟩], [
      ⟨0, 1, extendPacket4 0x58eb154c⟩,
      ⟨0, 2, extendPacket4 0x3110425⟩,
      ⟨0, 3, extendPacket4 0x58eb145f⟩,
      ⟨0, 4, extendPacket4 0x1810113⟩,
      ⟨0, 5, extendPacket4 0x3111108⟩,
      ⟨0, 6, extendPacket4 0x6046101b⟩,
      ⟨1, 2, extendPacket4 0x2ab42983⟩,
      ⟨1, 3, extendPacket4 0x486203a5⟩,
      ⟨1, 4, extendPacket4 0x38ad0000⟩,
      ⟨1, 5, extendPacket4 0x2ab401e0⟩,
      ⟨1, 6, extendPacket4 0x60460181⟩,
      ⟨2, 3, extendPacket4 0x1810425⟩,
      ⟨2, 4, extendPacket4 0x92⟩,
      ⟨2, 6, extendPacket4 0x3112802⟩,
      ⟨3, 4, extendPacket4 0x108904b7⟩,
      ⟨3, 5, extendPacket4 0x444⟩,
      ⟨4, 5, extendPacket4 0x92⟩,
      ⟨4, 6, extendPacket4 0x92⟩,
      ⟨5, 6, extendPacket4 0x2900000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xba0012, extendPacket4 0x2e0032, extendPacket4 0x60064242⟩,
      ⟨extendPacket4 0x340017, extendPacket4 0x50005f, extendPacket4 0x78004b4b⟩,
      ⟨extendPacket4 0x56000a, extendPacket4 0x5a006a, extendPacket4 0x18060924⟩,
      ⟨extendPacket4 0xba0005, extendPacket4 0x2e006d, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x7088145f⟩,
      ⟨0, 2, extendPacket4 0x48444910⟩,
      ⟨0, 3, extendPacket4 0x588a4d54⟩,
      ⟨0, 4, extendPacket4 0x4844590b⟩,
      ⟨0, 5, extendPacket4 0x48445f6b⟩,
      ⟨0, 6, extendPacket4 0x60464d54⟩,
      ⟨1, 2, extendPacket4 0x2863388b⟩,
      ⟨1, 3, extendPacket4 0x536⟩,
      ⟨1, 4, extendPacket4 0x28636001⟩,
      ⟨1, 5, extendPacket4 0x28632863⟩,
      ⟨1, 6, extendPacket4 0x28630113⟩,
      ⟨2, 3, extendPacket4 0x260224⟩,
      ⟨2, 4, extendPacket4 0x1089⟩,
      ⟨2, 5, extendPacket4 0x107a⟩,
      ⟨2, 6, extendPacket4 0x2802⟩,
      ⟨3, 4, extendPacket4 0x260000⟩,
      ⟨3, 5, extendPacket4 0x260601⟩,
      ⟨3, 6, extendPacket4 0x28240601⟩,
      ⟨4, 6, extendPacket4 0x2802⟩,
      ⟨5, 6, extendPacket4 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1f006c, extendPacket4 0x3f0014, extendPacket4 0x10890198⟩,
      ⟨extendPacket4 0x1a0046, extendPacket4 0x660056, extendPacket4 0x10c21818⟩,
      ⟨extendPacket4 0x170018, extendPacket4 0x7b0058, extendPacket4 0x4b1980⟩], [
      ⟨0, 1, extendPacket4 0x266180⟩,
      ⟨0, 2, extendPacket4 0x10890000⟩,
      ⟨0, 3, extendPacket4 0x596a1108⟩,
      ⟨0, 4, extendPacket4 0x4982⟩,
      ⟨0, 6, extendPacket4 0x181701a⟩,
      ⟨1, 2, extendPacket4 0x473998⟩,
      ⟨1, 3, extendPacket4 0x48032890⟩,
      ⟨1, 4, extendPacket4 0x474910⟩,
      ⟨1, 6, extendPacket4 0x4910⟩,
      ⟨2, 3, extendPacket4 0x1810000⟩,
      ⟨2, 4, extendPacket4 0x10890000⟩,
      ⟨2, 6, extendPacket4 0x1813819⟩,
      ⟨3, 6, extendPacket4 0x2802⟩,
      ⟨4, 6, extendPacket4 0x10890092⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb700b8, extendPacket4 0x330030, extendPacket4 0x3302d0⟩,
      ⟨extendPacket4 0xb00bd, extendPacket4 0x67005d, extendPacket4 0x3302d0⟩], [
      ⟨0, 2, extendPacket4 0x6010444⟩,
      ⟨0, 3, extendPacket4 0x660⟩,
      ⟨0, 4, extendPacket4 0x1810092⟩,
      ⟨0, 5, extendPacket4 0x7800444⟩,
      ⟨0, 6, extendPacket4 0x1810444⟩,
      ⟨1, 2, extendPacket4 0x260000⟩,
      ⟨1, 4, extendPacket4 0x260000⟩,
      ⟨1, 6, extendPacket4 0x260000⟩,
      ⟨2, 3, extendPacket4 0x601⟩,
      ⟨2, 4, extendPacket4 0x3110092⟩,
      ⟨2, 5, extendPacket4 0x5100000⟩,
      ⟨2, 6, extendPacket4 0x3110000⟩,
      ⟨3, 4, extendPacket4 0x92⟩,
      ⟨3, 5, extendPacket4 0x601⟩,
      ⟨3, 6, extendPacket4 0x601⟩,
      ⟨4, 5, extendPacket4 0x2900092⟩,
      ⟨4, 6, extendPacket4 0x92⟩,
      ⟨5, 6, extendPacket4 0x2900000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xbc00be, extendPacket4 0x54006e, extendPacket4 0x7800186⟩,
      ⟨extendPacket4 0xb2005e, extendPacket4 0x6a000e, extendPacket4 0x6060186⟩,
      ⟨extendPacket4 0x5300be, extendPacket4 0x3006e, extendPacket4 0x21210000⟩,
      ⟨extendPacket4 0xdb00be, extendPacket4 0x7006e, extendPacket4 0x22220000⟩,
      ⟨extendPacket4 0xfb00be, extendPacket4 0xf006e, extendPacket4 0x2850000⟩], [
      ⟨0, 1, extendPacket4 0x5360000⟩,
      ⟨0, 2, extendPacket4 0x1810000⟩,
      ⟨0, 3, extendPacket4 0x4d350660⟩,
      ⟨0, 4, extendPacket4 0x5100000⟩,
      ⟨0, 5, extendPacket4 0x712⟩,
      ⟨0, 6, extendPacket4 0x536⟩,
      ⟨1, 2, extendPacket4 0x2a920000⟩,
      ⟨1, 3, extendPacket4 0x48030000⟩,
      ⟨1, 5, extendPacket4 0x260092⟩,
      ⟨1, 6, extendPacket4 0x260092⟩,
      ⟨2, 3, extendPacket4 0x1a70000⟩,
      ⟨2, 4, extendPacket4 0x2900000⟩,
      ⟨2, 5, extendPacket4 0x6010000⟩,
      ⟨2, 6, extendPacket4 0x1810000⟩,
      ⟨3, 5, extendPacket4 0x260444⟩,
      ⟨3, 6, extendPacket4 0x260425⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 3916 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3916 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916

namespace Levine.ChartWalshPrice.SignedPivot4_3916

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 3916 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3916
