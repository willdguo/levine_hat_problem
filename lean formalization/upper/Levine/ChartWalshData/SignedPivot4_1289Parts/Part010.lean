import Levine.ChartWalshData.SignedPivot4_1289Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 4 1289 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1289 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 4 1289 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 3 0

def packet6 : Section.Packet :=
  ⟨3, masks 8 3 [0x340034003400930058003800550095], 7, ![
    ⟨extendPacket6 0x310031003100310039003100f200f2, extendPacket6 0x55015501550155012a81550118021802⟩,
    ⟨extendPacket6 0xf200f200f2006400f200f200310031, extendPacket6 0x1802180218027e081802180255015501⟩,
    ⟨extendPacket6 0x8000800080008006c006c00080008, extendPacket6 0x7f807f807f807f80018801887f807f80⟩,
    ⟨extendPacket6 0xb000b000b0005200180018005000b0, extendPacket6 0x78447844784460427f847f8406247844⟩,
    ⟨extendPacket6 0x640064006400200080008000800020, extendPacket6 0x7e087e087e0800507810781078100050⟩,
    ⟨extendPacket6 0x400040004000400048004000640040, extendPacket6 0x62006200620062079a006207e080620⟩,
    ⟨extendPacket6 0x800080008000b000a000a800a000c4, extendPacket6 0x7810781078107844784007c078400648⟩], [
    ⟨16, [
      ⟨extendPacket6 0x310031003100310039003100800031, extendPacket6 0x10001000100010001000100100002, extendPacket6 0x55005500550055002a80550078005500⟩,
      ⟨extendPacket6 0x390039003900160018001800e40042, extendPacket6 0x500050005001a0008000800300009, extendPacket6 0x2a802a802a800c121980780006186006⟩,
      ⟨extendPacket6 0x4200420042001e001e001e00160028, extendPacket6 0xa000a000a001e0016001600310014, extendPacket6 0x6006600660064092208a208a0a0a1e00⟩,
      ⟨extendPacket6 0x260026002600150027002f00020002, extendPacket6 0x1a001a001a00230017001700490029, extendPacket6 0x18061806180609090303048324422244⟩,
      ⟨extendPacket6 0x2700270027001d001d000500110007, extendPacket6 0x530053005300270025002d00520043, extendPacket6 0x3030303030310891089090950500942⟩,
      ⟨extendPacket6 0x2f002f002f00310039003100800031, extendPacket6 0x570057005700010001000100100002, extendPacket6 0x4830483048300000000000000000000⟩], [
      ⟨0, 1, extendPacket6 0x443444344434780032ab0c73050c4982⟩,
      ⟨0, 2, extendPacket6 0x30033003300354ab235c14be030d3a2d⟩,
      ⟨0, 3, extendPacket6 0x4982498249826180115a480308da3003⟩,
      ⟨0, 4, extendPacket6 0x410e32ab1d2928021801⟩,
      ⟨0, 5, extendPacket6 0x95b101710db0000⟩,
      ⟨0, 6, extendPacket6 0x5280528052800000000000010db1087⟩,
      ⟨1, 2, extendPacket6 0x3182318231820528192d18cd0a560a2e⟩,
      ⟨1, 3, extendPacket6 0x1801180118010c25180138d9078058d8⟩,
      ⟨1, 4, extendPacket6 0x1237123712370c25000018010dd60528⟩,
      ⟨1, 5, extendPacket6 0x18011801180114560780⟩,
      ⟨1, 6, extendPacket6 0x44541106⟩,
      ⟨2, 3, extendPacket6 0x2b2b2b2b2b2b01d70181215921590000⟩,
      ⟨2, 4, extendPacket6 0x7800780078001d7012c014d2b0f0329⟩,
      ⟨2, 5, extendPacket6 0x18108da014d00002704⟩,
      ⟨2, 6, extendPacket6 0x2a802a802a800000000000028020000⟩,
      ⟨3, 4, extendPacket6 0xa360a360a3600000000280200000000⟩,
      ⟨3, 5, extendPacket6 0x5c⟩,
      ⟨3, 6, extendPacket6 0x8da0a72⟩,
      ⟨4, 5, extendPacket6 0xa560000⟩,
      ⟨4, 6, extendPacket6 0x8da0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xf800f800f800390021002900310022, extendPacket6 0x2c002c002c00050009000900020039, extendPacket6 0x1e001e001e02a800505028555000606⟩,
      ⟨extendPacket6 0xa000a000a002400f400060008002a, extendPacket6 0x2e002e002e0022001c001e0004003d, extendPacket6 0x10c210c210c228280618001e78000186⟩,
      ⟨extendPacket6 0x2c002c002c002c0006002c00220027, extendPacket6 0x34003400340026001e002400190053, extendPacket6 0x780078007800528001e02a824240303⟩,
      ⟨extendPacket6 0x16001600160023000300030005002f, extendPacket6 0x5200520052002900330033002a0057, extendPacket6 0x12121212121203030303003309240483⟩,
      ⟨extendPacket6 0xb000b000b002b0021002900310022, extendPacket6 0x6700670067002d0009000900020039, extendPacket6 0x4b004b004b004830000000000000000⟩], [
      ⟨0, 1, extendPacket6 0x528052805284e0232ab1017050c0000⟩,
      ⟨0, 2, extendPacket6 0x1ca81ca81ca803290a72000021590000⟩,
      ⟨0, 3, extendPacket6 0x61801ead06cd18250000⟩,
      ⟨0, 4, extendPacket6 0x143614361436000000ad101718010000⟩,
      ⟨0, 5, extendPacket6 0x14361436143600000adf046518010000⟩,
      ⟨0, 6, extendPacket6 0xdb60db60db600000000000000000000⟩,
      ⟨1, 2, extendPacket6 0x2b2b2b2b2b2b090d095b08da50020baf⟩,
      ⟨1, 3, extendPacket6 0x10db10db10db660008770abe16fe0df2⟩,
      ⟨1, 4, extendPacket6 0xa360a360a360000207518011c8c0000⟩,
      ⟨1, 5, extendPacket6 0xa360a360a36280208da0a7213d60000⟩,
      ⟨1, 6, extendPacket6 0x30033003300300000000000000000574⟩,
      ⟨2, 3, extendPacket6 0x32903290329208e058500cc215902f4⟩,
      ⟨2, 4, extendPacket6 0x181018101810000018108da28020000⟩,
      ⟨2, 5, extendPacket6 0x6010601060102a8018102a800000780⟩,
      ⟨2, 6, extendPacket6 0xbb70bb70bb7000000000000000002f4⟩,
      ⟨3, 4, extendPacket6 0x4040abe00240000⟩,
      ⟨3, 5, extendPacket6 0x2a802a802a800000000060100240000⟩,
      ⟨4, 5, extendPacket6 0xa7200000000⟩,
      ⟨4, 6, extendPacket6 0xa360a360a3600000000000000000000⟩,
      ⟨5, 6, extendPacket6 0xa360a360a3600000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2e002e002e004c0026002e001e0008, extendPacket6 0x1e001e001e0016004e004e00350004, extendPacket6 0x210c210c210c01980c0c410a21121980⟩,
      ⟨extendPacket6 0x200020002001a0019001a00f80011, extendPacket6 0x2a002a002a002c00510062004c0012, extendPacket6 0x24242424242401e00891198001e01111⟩,
      ⟨extendPacket6 0xe400e400e40060004c002b000a0019, extendPacket6 0x5000500050003000540063004d0016, extendPacket6 0x6180618061806600198480308a20891⟩,
      ⟨extendPacket6 0x30003000300f40001002d00190008, extendPacket6 0x630063006300520059007d00560004, extendPacket6 0x3300330033006180505108928500000⟩], [
      ⟨0, 1, extendPacket6 0x52805280528078018ac095b00000000⟩,
      ⟨0, 2, extendPacket6 0x111e111e111e0000038440d919801801⟩,
      ⟨0, 3, extendPacket6 0x5280528052800001c05480312731801⟩,
      ⟨0, 4, extendPacket6 0x8da180108da1801⟩,
      ⟨0, 5, extendPacket6 0x2a802a802a80780000050020a560000⟩,
      ⟨0, 6, extendPacket6 0x14361436143600000000000030030000⟩,
      ⟨1, 2, extendPacket6 0x391c391c391c02a800ad115a36020181⟩,
      ⟨1, 3, extendPacket6 0x2270040410db115a1980⟩,
      ⟨1, 4, extendPacket6 0x2a802a802a80a240000000008da0000⟩,
      ⟨1, 5, extendPacket6 0x101707800000⟩,
      ⟨1, 6, extendPacket6 0x389d389d389d26d900000000115a0000⟩,
      ⟨2, 3, extendPacket6 0xa360a360a360181072d01810000095b⟩,
      ⟨2, 4, extendPacket6 0x271c271c271c01d708da00cc030d01dd⟩,
      ⟨2, 5, extendPacket6 0x271c271c271c02a80000014d24550000⟩,
      ⟨2, 6, extendPacket6 0x3290329032900000000000028020000⟩,
      ⟨3, 4, extendPacket6 0x89e089e089e00000404000000000000⟩,
      ⟨3, 5, extendPacket6 0xa360a360a3602a80000000000000000⟩,
      ⟨3, 6, extendPacket6 0x20d80000000008da0000⟩,
      ⟨4, 5, extendPacket6 0x2a8000000000a560000⟩,
      ⟨4, 6, extendPacket6 0x89e089e089e08da0000000008da0000⟩,
      ⟨5, 6, extendPacket6 0xa360a360a3600000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x800080008000800e800f4008800f8, extendPacket6 0x40004000400040060001c0014002c, extendPacket6 0x198019801980198001e00618078001e0⟩,
      ⟨extendPacket6 0x15001500150011001a001d0027001e, extendPacket6 0x310031003100110062002500330055, extendPacket6 0x90909090909111108a202a803030198⟩,
      ⟨extendPacket6 0x1d001d001d00190002001b002f0014, extendPacket6 0x35003500350015006a003b00370078, extendPacket6 0x1089108910890891006604b004830078⟩,
      ⟨extendPacket6 0x8000800080008002500f4008800f8, extendPacket6 0x4000400040004007d001c0014002c, extendPacket6 0x924000000000000⟩], [
      ⟨0, 1, extendPacket6 0x6c2420d805281c8c0000⟩,
      ⟨0, 2, extendPacket6 0x1f811f811f8115a5038414be13d60181⟩,
      ⟨0, 3, extendPacket6 0x618009f608da00000000⟩,
      ⟨0, 4, extendPacket6 0x78007800780142418ac08160000185d⟩,
      ⟨0, 5, extendPacket6 0x12c161600001801⟩,
      ⟨0, 6, extendPacket6 0x18ac00000000185d⟩,
      ⟨1, 2, extendPacket6 0x1801180118012427000019801f810000⟩,
      ⟨1, 3, extendPacket6 0x60010877227000000000⟩,
      ⟨1, 4, extendPacket6 0x1801180118010c250000201400001106⟩,
      ⟨1, 5, extendPacket6 0x180118011801000000001a6500001106⟩,
      ⟨1, 6, extendPacket6 0x2075000000001106⟩,
      ⟨2, 3, extendPacket6 0x2159038402a800000181⟩,
      ⟨2, 4, extendPacket6 0x4a904a904a901d7018108da000002f4⟩,
      ⟨2, 5, extendPacket6 0x181018101810000087702a8078002a8⟩,
      ⟨2, 6, extendPacket6 0x2a8⟩,
      ⟨3, 4, extendPacket6 0xad0000000008da⟩,
      ⟨3, 5, extendPacket6 0x2a8000008da⟩,
      ⟨3, 6, extendPacket6 0x8da0000000008da⟩,
      ⟨4, 5, extendPacket6 0xad0a72000002f4⟩,
      ⟨5, 6, extendPacket6 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x170017001700280024008000130013, extendPacket6 0x1b001b001b001400240010001b003b, extendPacket6 0x4b004b004b07802828780000330033⟩,
      ⟨extendPacket6 0x1f001f001f00270005002a001b001b, extendPacket6 0x1f001f001f001b002d003a001f003f, extendPacket6 0x4b004b004b03030c0c180600330033⟩,
      ⟨extendPacket6 0x1700170017002f0022004200130013, extendPacket6 0x1b001b001b001f003a004a001b003b, extendPacket6 0x4832424600600000000⟩], [
      ⟨0, 1, extendPacket6 0x198019801980660020d8581419801980⟩,
      ⟨0, 2, extendPacket6 0x6010601060101812aaa0000095b0907⟩,
      ⟨0, 3, extendPacket6 0x19801980198061803d5c500200001801⟩,
      ⟨0, 4, extendPacket6 0x78007800780000030ae494e18010000⟩,
      ⟨0, 5, extendPacket6 0x384115a00000000⟩,
      ⟨0, 6, extendPacket6 0x500200000000⟩,
      ⟨1, 2, extendPacket6 0x91f091f091f23a70000000006010601⟩,
      ⟨1, 3, extendPacket6 0x18011801180166000404000007801980⟩,
      ⟨1, 4, extendPacket6 0x280219800000⟩,
      ⟨1, 5, extendPacket6 0xad081600000780⟩,
      ⟨1, 6, extendPacket6 0x101700000000⟩,
      ⟨2, 3, extendPacket6 0x95b095b095b208e06ac00000528095b⟩,
      ⟨2, 4, extendPacket6 0x52805280528000000000181095b005c⟩,
      ⟨2, 5, extendPacket6 0x877018100000528⟩,
      ⟨3, 4, extendPacket6 0x40428ce00000000⟩,
      ⟨3, 5, extendPacket6 0x2a800cc00000000⟩,
      ⟨3, 6, extendPacket6 0x201400000000⟩,
      ⟨4, 5, extendPacket6 0xad000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x100010001000700800028002a000a, extendPacket6 0x4900490049000b00100050001d002d, extendPacket6 0x5500550055004b7800198010a410c2⟩,
      ⟨extendPacket6 0x900090009000f001b0019000d000f, extendPacket6 0x4d004d004d000f003b0051002e0047, extendPacket6 0x5500550055004b4803089110a410c2⟩,
      ⟨extendPacket6 0x100010001000700230001002a000a, extendPacket6 0x4900490049000b00630059001d002d, extendPacket6 0x3003111100000000⟩], [
      ⟨0, 1, extendPacket6 0x7803874000019801106⟩,
      ⟨0, 2, extendPacket6 0x18011801180106010000000001812105⟩,
      ⟨0, 3, extendPacket6 0x40d9018100243003⟩,
      ⟨0, 4, extendPacket6 0x3003194c00000000⟩,
      ⟨0, 5, extendPacket6 0x20d8000000000886⟩,
      ⟨0, 6, extendPacket6 0x19801980198000003003000000000886⟩,
      ⟨1, 2, extendPacket6 0x180118011801052800000000028c0886⟩,
      ⟨1, 3, extendPacket6 0x48031801002408da⟩,
      ⟨1, 4, extendPacket6 0x3003180119800000⟩,
      ⟨1, 5, extendPacket6 0x1801000013d61106⟩,
      ⟨1, 6, extendPacket6 0x18011801180100003003000000001106⟩,
      ⟨2, 3, extendPacket6 0x4400440044005600000000000002a8⟩,
      ⟨2, 4, extendPacket6 0x18101810000⟩,
      ⟨2, 5, extendPacket6 0x1810181⟩,
      ⟨2, 6, extendPacket6 0x91f091f091f00000000000000000181⟩,
      ⟨3, 4, extendPacket6 0x8da00240000⟩,
      ⟨3, 5, extendPacket6 0x40d90000002408da⟩,
      ⟨3, 6, extendPacket6 0xa72⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x250025002500030007000700070005, extendPacket6 0x79007900790039004700470063006a, extendPacket6 0x2d002d002d0033004b004b004b002d⟩,
      ⟨extendPacket6 0x2d002d002d000b001f001f000f000d, extendPacket6 0x7d007d007d003d004f004f0067006e, extendPacket6 0x2d002d002d0033004b004b004b002d⟩], [
      ⟨0, 1, extendPacket6 0x18ac194c19800000⟩,
      ⟨0, 2, extendPacket6 0x1801180118010601038405e4095b0000⟩,
      ⟨0, 3, extendPacket6 0x19801980198000000181180100000000⟩,
      ⟨0, 4, extendPacket6 0x7800780078000000000000000000000⟩,
      ⟨0, 5, extendPacket6 0x7800780078007800000000000000000⟩,
      ⟨0, 6, extendPacket6 0x18ac119618010000⟩,
      ⟨1, 2, extendPacket6 0x18011801180106010000018106010601⟩,
      ⟨1, 3, extendPacket6 0x180118011801000008da10db00000000⟩,
      ⟨1, 5, extendPacket6 0x6010000000007800780⟩,
      ⟨1, 6, extendPacket6 0x180119800000⟩,
      ⟨2, 3, extendPacket6 0x91f091f091f005602a804a90000005c⟩,
      ⟨2, 4, extendPacket6 0x5280528052800560000000000000000⟩,
      ⟨2, 5, extendPacket6 0x52805280528032900000000050c0528⟩,
      ⟨2, 6, extendPacket6 0x181095b005c⟩,
      ⟨3, 6, extendPacket6 0x8da08da00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289
