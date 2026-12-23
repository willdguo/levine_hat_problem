import Levine.ChartWalshData.SignedPivot4_2874Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 2874 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2874 ledger0.rates packet4 = true)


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
def block4 : Section.Block 4 2874 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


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
theorem paid4 : Section.Scores.paid block4 = true :=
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
def extendPacket5 := widen 8 3 0

def packet5 : Section.Packet :=
  ⟨3, masks 8 3 [0xe400e400e4002800e80024002d00ec], 7, ![
    ⟨extendPacket5 0xd100d100d100d100d100d1008200d1, extendPacket5 0x10411041104110411041104122421041⟩,
    ⟨extendPacket5 0xa200a200a20082004a00820019004a, extendPacket5 0x222222222222224218c222422ac118c2⟩,
    ⟨extendPacket5 0xc800c800c80094005c00c8005c0094, extendPacket5 0x3a803a803a803c4806c83a8006c83c48⟩,
    ⟨extendPacket5 0xa000a000a0006800a00080006800a0, extendPacket5 0x4444444444447ec4444444247ec44444⟩,
    ⟨extendPacket5 0x940094009400e800e800b400e800e8, extendPacket5 0x3c483c483c483ae03ae03c283ae03ae0⟩,
    ⟨extendPacket5 0xb000b000b0007800b00090007800b0, extendPacket5 0x4450445044507ed0445044307ed04450⟩,
    ⟨extendPacket5 0xc000c000c000c000c000c000c000c0, extendPacket5 0x45004500450045004500450045004500⟩], [
    ⟨16, [
      ⟨extendPacket5 0xa200a200a2005300a200fc0061004a, extendPacket5 0x20002000200030012001c00220002, extendPacket5 0x22222222222230032222408c441110c2⟩,
      ⟨extendPacket5 0xc800c800c80016006100c1002400a0, extendPacket5 0x40004000400060021002900240008, extendPacket5 0x2a802a802a800a0a4411005518184444⟩,
      ⟨extendPacket5 0x190019001900fc00c1002400260071, extendPacket5 0x500050005000c00290030003d0009, extendPacket5 0x20c120c120c1408c005560181e005005⟩,
      ⟨extendPacket5 0x7100710071002d00040011001e0061, extendPacket5 0x900090009000d0034004100450021, extendPacket5 0x500550055005500560601441410a4411⟩,
      ⟨extendPacket5 0x200020002006a001300080007002b, extendPacket5 0xa000a000a0012005b004400470023, extendPacket5 0x660066006608a20303078003034092⟩,
      ⟨extendPacket5 0x45004500450002000500130061004a, extendPacket5 0x1100110011001a005d004b00220002, extendPacket5 0x24092409240922220505330000000000⟩,
      ⟨extendPacket5 0x6100610061005300a200fc0061004a, extendPacket5 0x210021002100030012001c00220002, extendPacket5 0x44114411441100000000000000000000⟩,
      ⟨extendPacket5 0x2400240024005300a200fc0061004a, extendPacket5 0x300030003000030012001c00220002, extendPacket5 0x18181818181800000000000000000000⟩], [
      ⟨0, 1, extendPacket5 0x120b007f22080ab710f6⟩,
      ⟨0, 2, extendPacket5 0x8d508d508d530030257184225e90000⟩,
      ⟨0, 3, extendPacket5 0x159515951595531f416b10b55360513f⟩,
      ⟨0, 4, extendPacket5 0x1d1d1d1d1d1d00000000184202400000⟩,
      ⟨0, 5, extendPacket5 0x5d005d005d00000000007f02400563⟩,
      ⟨0, 6, extendPacket5 0x55f02400000⟩,
      ⟨1, 2, extendPacket5 0x220822082208007f0d4112482d610000⟩,
      ⟨1, 3, extendPacket5 0x7f007f007f22c300aa25e94c424408⟩,
      ⟨1, 4, extendPacket5 0x2208202020f5084a0000⟩,
      ⟨1, 5, extendPacket5 0x2208007f05be⟩,
      ⟨1, 6, extendPacket5 0x563271405630000⟩,
      ⟨2, 3, extendPacket5 0x24946f5439600000563⟩,
      ⟨2, 4, extendPacket5 0x2802280228020d942d6110890d560000⟩,
      ⟨2, 5, extendPacket5 0x180118011801000005630a0a007f0563⟩,
      ⟨2, 6, extendPacket5 0x734079e44080000⟩,
      ⟨3, 4, extendPacket5 0x5410541054105a84114051c104b0000⟩,
      ⟨3, 5, extendPacket5 0x4408440844080000007f4114416b0000⟩,
      ⟨3, 6, extendPacket5 0x7f052044080000⟩,
      ⟨4, 5, extendPacket5 0x5d005d005d00002020499c00000000⟩,
      ⟨4, 6, extendPacket5 0x443400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xa000a000a000c1004a007c00190002, extendPacket5 0x8000800080029000200140002001a, extendPacket5 0x444444444444005510c202a820c16060⟩,
      ⟨extendPacket5 0x1b001b001b002900a00025005c000d, extendPacket5 0xf000f000f0039000800590004001d, extendPacket5 0x4803480348030a144444090904c8002d⟩,
      ⟨extendPacket5 0x5c005c005c00110071000300de0024, extendPacket5 0x140014001400410009006300050024, extendPacket5 0x4c804c804c8414150050303208a6018⟩,
      ⟨extendPacket5 0x2f002f002f0007002f001a002f00c1, extendPacket5 0x170017001700470017006600170029, extendPacket5 0x1089108910894b00048308a204830055⟩,
      ⟨extendPacket5 0x2d002d002d00c1004a007c00190002, extendPacket5 0x1d001d001d0029000200140002001a, extendPacket5 0x2850285028500000000000000000000⟩,
      ⟨extendPacket5 0x90009000900c1004a007c00190002, extendPacket5 0x2d002d002d0029000200140002001a, extendPacket5 0x2850285028500000000000000000000⟩,
      ⟨extendPacket5 0x260026002600c1004a007c00190002, extendPacket5 0x3a003a003a0029000200140002001a, extendPacket5 0x18061806180600000000000000000000⟩], [
      ⟨0, 1, extendPacket5 0x2820282028200001023120b20370000⟩,
      ⟨0, 2, extendPacket5 0x1ade1ade1ade00000563000025e9007f⟩,
      ⟨0, 3, extendPacket5 0x54815481548100cb5137004300000000⟩,
      ⟨0, 4, extendPacket5 0x51c051c051c000000d508cb00c2007f⟩,
      ⟨0, 5, extendPacket5 0x10891089108900cb000000430000007f⟩,
      ⟨0, 6, extendPacket5 0x7f0000000000000000⟩,
      ⟨1, 2, extendPacket5 0x208a208a208a0a750fc31a8308f70000⟩,
      ⟨1, 3, extendPacket5 0x4114411441144641000007e115284408⟩,
      ⟨1, 4, extendPacket5 0x208a208a208a0249028202c110892028⟩,
      ⟨1, 5, extendPacket5 0x282028202820249000002c100000d49⟩,
      ⟨1, 6, extendPacket5 0x7550000051c00000000⟩,
      ⟨2, 3, extendPacket5 0x440844084408084305630a0a0000613c⟩,
      ⟨2, 4, extendPacket5 0x2a802a802a8008430d4108880d562028⟩,
      ⟨2, 5, extendPacket5 0x888088808880843000008880000287d⟩,
      ⟨2, 6, extendPacket5 0x49570000028200000000⟩,
      ⟨3, 4, extendPacket5 0x54105410541051c0000412800004114⟩,
      ⟨3, 5, extendPacket5 0x52000004114⟩,
      ⟨3, 6, extendPacket5 0x52000000000⟩,
      ⟨4, 5, extendPacket5 0x51c0000000000000000⟩,
      ⟨4, 6, extendPacket5 0x412800000000⟩,
      ⟨5, 6, extendPacket5 0x52000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x6a006a006a004500160053004500a2, extendPacket5 0x60006000600050006000300060012, extendPacket5 0x8a208a208a22409140a300324092222⟩,
      ⟨extendPacket5 0x1200120012007c00fc00190071007c, extendPacket5 0x22002200220014000c0005000a0014, extendPacket5 0x44224422442202a8408c20c1500502a8⟩,
      ⟨extendPacket5 0x11001100110013002d004a002d0029, extendPacket5 0x4100410041005b000d0006000e0039, extendPacket5 0x5500550055002121528010c2120c2a80⟩,
      ⟨extendPacket5 0x800080008002c0002005300020026, extendPacket5 0x44004400440064001a00030019003e, extendPacket5 0x19801980198007800606000066000a0a⟩], [
      ⟨0, 1, extendPacket5 0x249105c004322080000⟩,
      ⟨0, 2, extendPacket5 0x185c185c185c007f0282108907e12802⟩,
      ⟨0, 3, extendPacket5 0x44084408440802495148000061e10000⟩,
      ⟨0, 4, extendPacket5 0xd940d940d94007f0000000022080282⟩,
      ⟨0, 6, extendPacket5 0x51c051c051c05630000000000000000⟩,
      ⟨1, 2, extendPacket5 0x8aa08aa08aa20410d3e208a2d61082a⟩,
      ⟨1, 3, extendPacket5 0x44084408440825e905b60000416b00a2⟩,
      ⟨1, 4, extendPacket5 0x22bc0257000000002028⟩,
      ⟨1, 5, extendPacket5 0x2200220022024900000000000000a2⟩,
      ⟨1, 6, extendPacket5 0x27140000000000000000⟩,
      ⟨2, 3, extendPacket5 0x541054105410563051c00001d1d2028⟩,
      ⟨2, 4, extendPacket5 0x7f0f160000000000a2⟩,
      ⟨2, 5, extendPacket5 0x2028⟩,
      ⟨2, 6, extendPacket5 0xd940d940d9405630000000000000000⟩,
      ⟨3, 4, extendPacket5 0x5a800d5000044080000⟩,
      ⟨3, 5, extendPacket5 0x44084408440800cb0000000000000000⟩,
      ⟨3, 6, extendPacket5 0x44084408440805a80000000000000000⟩,
      ⟨4, 6, extendPacket5 0x5630000000000000000⟩,
      ⟨5, 6, extendPacket5 0x5630000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xb000b000b0005005c00c800050012, extendPacket5 0x2700270027005d00040004005e0032, extendPacket5 0x8a208a208a2090904c82a80210c4422⟩,
      ⟨extendPacket5 0x130013001300d00014001200a1001d, extendPacket5 0x4b004b004b0068001c002200620035, extendPacket5 0x112211221122411448482222111140a1⟩,
      ⟨extendPacket5 0xa000a000a0001002b000b0023002a, extendPacket5 0x4e004e004e0069002300270063004a, extendPacket5 0x19801980198000554c8008a230030186⟩,
      ⟨extendPacket5 0xb000b000b0017005c00c8000e0025, extendPacket5 0x2700270027006f00040004006d004d, extendPacket5 0x484800000000001e0505⟩], [
      ⟨0, 1, extendPacket5 0x127408880282007f0888⟩,
      ⟨0, 2, extendPacket5 0x10d410d410d4056300001ac0007f0d36⟩,
      ⟨0, 3, extendPacket5 0x43964408000030be513f⟩,
      ⟨0, 4, extendPacket5 0xd940d940d9400cb000010f62048007f⟩,
      ⟨0, 5, extendPacket5 0x7f0000000020f50563⟩,
      ⟨0, 6, extendPacket5 0x51c051c051c051c0000000000000563⟩,
      ⟨1, 2, extendPacket5 0x22002200221d1d00d52ac3204805c1⟩,
      ⟨1, 3, extendPacket5 0x220022002244084c800000051c54fe⟩,
      ⟨1, 4, extendPacket5 0x85d02c1000000a2⟩,
      ⟨1, 5, extendPacket5 0x2200220022000008882208051c00a2⟩,
      ⟨1, 6, extendPacket5 0x2200220022000000000000000005be⟩,
      ⟨2, 3, extendPacket5 0xdc90dc90dc941a0416b00004c424477⟩,
      ⟨2, 4, extendPacket5 0xd5f085d1237084a0563⟩,
      ⟨2, 5, extendPacket5 0x888088808880deb05630888051c0563⟩,
      ⟨2, 6, extendPacket5 0xd940d940d9405630000000041140563⟩,
      ⟨3, 4, extendPacket5 0x41c10000051c0000⟩,
      ⟨3, 5, extendPacket5 0x416b0000007f0000⟩,
      ⟨3, 6, extendPacket5 0x5630000⟩,
      ⟨4, 6, extendPacket5 0x51c00000000051c0000⟩,
      ⟨5, 6, extendPacket5 0x5630000000005630000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xa100a100a1002f0012002f00090045, extendPacket5 0x6100610061001700320017002a0005, extendPacket5 0x11111111111130034242208a20c12409⟩,
      ⟨extendPacket5 0x300030003001400110009001200de, extendPacket5 0x6300630063001c0041002d00310006, extendPacket5 0x3300330033780041412a802442208a⟩,
      ⟨extendPacket5 0x1a001a001a002b00070026000b000f, extendPacket5 0x660066006600230047003a00330007, extendPacket5 0x112211221122480303030a0a04830483⟩], [
      ⟨0, 1, extendPacket5 0x10ab10ab10ab2208007f0282203708f7⟩,
      ⟨0, 2, extendPacket5 0x185c185c185c08431717000020f52d1e⟩,
      ⟨0, 3, extendPacket5 0x53604408000020481548⟩,
      ⟨0, 4, extendPacket5 0xd940d940d9400cb0000088820480000⟩,
      ⟨0, 5, extendPacket5 0xcb0000000000000000⟩,
      ⟨0, 6, extendPacket5 0x51c051c051c00000000000000000000⟩,
      ⟨1, 2, extendPacket5 0x22002200221d621717028225542028⟩,
      ⟨1, 3, extendPacket5 0x54105410541644941c1208a10891548⟩,
      ⟨1, 4, extendPacket5 0xcb02572a8010890000⟩,
      ⟨1, 5, extendPacket5 0x5d005d005d00cb00aa208a00000000⟩,
      ⟨1, 6, extendPacket5 0x51c051c051c00000563000000000000⟩,
      ⟨2, 3, extendPacket5 0x5410541054149e30563088800000000⟩,
      ⟨2, 4, extendPacket5 0xd940257088800000000⟩,
      ⟨2, 5, extendPacket5 0x8430282088800000000⟩,
      ⟨2, 6, extendPacket5 0x51c051c051c00000734000000000000⟩,
      ⟨3, 4, extendPacket5 0x440841c1088800000000⟩,
      ⟨3, 5, extendPacket5 0x416b416b000000000000⟩,
      ⟨3, 6, extendPacket5 0x4408000000000000⟩,
      ⟨4, 5, extendPacket5 0x88800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x270027002700060006002d006a001f, extendPacket5 0x5300530053002e002e001d0011002f, extendPacket5 0x909090909090a0a0a14028508a21441⟩,
      ⟨extendPacket5 0x250025002500120029000a001b0011, extendPacket5 0x590059005900320039004e001b0041, extendPacket5 0x9090909090922220a14018608a21441⟩,
      ⟨extendPacket5 0x2700270027000400060027006a001f, extendPacket5 0x53005300530034002e00530011002f, extendPacket5 0x28280000030300000000⟩], [
      ⟨0, 1, extendPacket5 0x10891089108900000888120b00c21801⟩,
      ⟨0, 2, extendPacket5 0x2821a8300001801⟩,
      ⟨0, 3, extendPacket5 0x1089108910890000051c055f00c2102b⟩,
      ⟨0, 4, extendPacket5 0x184200000000⟩,
      ⟨0, 5, extendPacket5 0x51c00000000102b⟩,
      ⟨0, 6, extendPacket5 0x55f0000102b⟩,
      ⟨1, 2, extendPacket5 0x1801180118012d1e0a751a830d560000⟩,
      ⟨1, 3, extendPacket5 0x54105410541072a051c007f1da00d49⟩,
      ⟨1, 4, extendPacket5 0x5d005d005d0236085d08f710340000⟩,
      ⟨1, 5, extendPacket5 0x51c000000000000⟩,
      ⟨1, 6, extendPacket5 0x51c051c051c0000000002c100000000⟩,
      ⟨2, 3, extendPacket5 0x1801180118010a0a00d50f2a00004c22⟩,
      ⟨2, 4, extendPacket5 0x83c025710b50d560000⟩,
      ⟨2, 5, extendPacket5 0xd5000000000563⟩,
      ⟨2, 6, extendPacket5 0xd9400004477⟩,
      ⟨3, 4, extendPacket5 0x440844084408000000d50d9405630000⟩,
      ⟨3, 6, extendPacket5 0x5410541054100000000051c00000000⟩,
      ⟨4, 5, extendPacket5 0xd5000000000000⟩,
      ⟨4, 6, extendPacket5 0x445544554455000000000d9400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x100010001002a002a0002002a001e, extendPacket5 0x6900690069004a004a000a00490046, extendPacket5 0x55005500550019801980442219806180⟩,
      ⟨extendPacket5 0x180018001800280028001b00280028, extendPacket5 0x6c006c006c00500050000f00500050, extendPacket5 0x55005500550019801980442219806180⟩], [
      ⟨0, 1, extendPacket5 0x105c028208880000⟩,
      ⟨0, 2, extendPacket5 0x185c185c185c00001540124805a10000⟩,
      ⟨0, 3, extendPacket5 0x44084408440810421540440810890000⟩,
      ⟨0, 4, extendPacket5 0xd940d940d941042105c10f600000000⟩,
      ⟨0, 6, extendPacket5 0x51c051c051c000000000000051c0000⟩,
      ⟨1, 2, extendPacket5 0x18011801004300002534⟩,
      ⟨1, 3, extendPacket5 0x5a80d410000088841c9⟩,
      ⟨1, 4, extendPacket5 0x88802c1088800dd⟩,
      ⟨1, 6, extendPacket5 0x51c051c00000000051c⟩,
      ⟨2, 3, extendPacket5 0x4149414941494c8044a244084c420000⟩,
      ⟨2, 4, extendPacket5 0xd940d4112370d562596⟩,
      ⟨2, 6, extendPacket5 0x51c051c051c44774477000044774114⟩,
      ⟨3, 4, extendPacket5 0xcb00000000104b41c9⟩,
      ⟨3, 6, extendPacket5 0x5630563000005630000⟩,
      ⟨4, 6, extendPacket5 0x51c051c0000051c051c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874
