import Levine.ChartWalshData.SignedPivot4_2886Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2886

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2886 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2886


namespace Levine.ChartWalshPrice.SignedPivot4_2886

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2886 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x19007f00710038001f0036003e0077], 7, ![
    ⟨extendPacket0 0xa200f1006200f100f100f100f100f1, extendPacket0 0x38020a0167220a010a010a010a010a01⟩,
    ⟨extendPacket0 0xbc00a200b400aa00aa00a200a200a2, extendPacket0 0x59883802260847824782380238023802⟩,
    ⟨extendPacket0 0xf100bc000800b400b4000800bc0008, extendPacket0 0xa0159887f80260826087f8059887f80⟩,
    ⟨extendPacket0 0x80008000f100800080008000800080, extendPacket0 0x5e045e040a015e045e045e045e045e04⟩,
    ⟨extendPacket0 0xc000c8008000c000c0005400c00074, extendPacket0 0x5f2020a05e045f205f2079485f207928⟩,
    ⟨extendPacket0 0x980098005000980098007000980050, extendPacket0 0x21902190013021902190015021900130⟩,
    ⟨extendPacket0 0xe000e000e000e800e000c000e800e0, extendPacket0 0x5f405f405f4020c05f405f2020c05f40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e0053004500450045005c00530053, extendPacket0 0x30003000a00050005001400030003, extendPacket0 0x6180300324092409240904c830033003⟩,
      ⟨extendPacket0 0x71001e002f001e001e00c0007c0008, extendPacket0 0xc0006000f00060006004000140004, extendPacket0 0x500561803003208a208a1e0002a86600⟩,
      ⟨extendPacket0 0x7c0071007100710071006a000d0071, extendPacket0 0x1200090018000900090046001d0009, extendPacket0 0x2a8500550055005500508a240a15005⟩,
      ⟨extendPacket0 0x2f00cd001b002a002a001300cb0022, extendPacket0 0x17000d001d000a000a004b0023000a, extendPacket0 0x34800909480301860186122112120606⟩,
      ⟨extendPacket0 0xd006a00cd00c000c000c700240053, extendPacket0 0x1e0012001e00100010005300240003, extendPacket0 0x2d08a20c0c55005500004b60180000⟩,
      ⟨extendPacket0 0x180005004500450045005c00530053, extendPacket0 0x28001d000a00050005001400030003, extendPacket0 0x780002d000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1801383301d2440844080a0a3259388b⟩,
      ⟨0, 2, extendPacket0 0x307c4ba67e4c26592619140a48035a08⟩,
      ⟨0, 3, extendPacket0 0x5c0918010000162516650601180102c5⟩,
      ⟨0, 4, extendPacket0 0x310402fd07d300000000094f02250000⟩,
      ⟨0, 5, extendPacket0 0xad20000⟩,
      ⟨0, 6, extendPacket0 0x1b800000000⟩,
      ⟨1, 2, extendPacket0 0x489b69d11b1c268b268b0bb200002e44⟩,
      ⟨1, 3, extendPacket0 0x478d1801000041c641863281000010ce⟩,
      ⟨1, 4, extendPacket0 0x8f702cf47154715094f00000000⟩,
      ⟨1, 5, extendPacket0 0x1e00000000000000000000038530000⟩,
      ⟨2, 3, extendPacket0 0x1e004ba6000000000000213249e34408⟩,
      ⟨2, 4, extendPacket0 0x26500b811160000000004fc42090000⟩,
      ⟨2, 5, extendPacket0 0x607e0000⟩,
      ⟨2, 6, extendPacket0 0x4a400000000⟩,
      ⟨3, 4, extendPacket0 0x46402fd0000120b120b000001380000⟩,
      ⟨3, 5, extendPacket0 0x6010000000000000000000000000000⟩,
      ⟨3, 6, extendPacket0 0x1b800000000⟩,
      ⟨4, 6, extendPacket0 0x5800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x53000f006a00c500c50053001e0029, extendPacket0 0x500470005000d000d00030006002d, extendPacket0 0x3003304808a250055005300361802805⟩,
      ⟨extendPacket0 0x2200c200c3006a006a000800220019, extendPacket0 0x9004a0029001200120004000a0045, extendPacket0 0x600618060c1208a208a26600660020c1⟩,
      ⟨extendPacket0 0xcd000a0015002f002f0071002f004a, extendPacket0 0xe005a002a00170017000900170046, extendPacket0 0x50500660528108910895005048310c2⟩,
      ⟨extendPacket0 0xc0001400cb001b001b0022001300c2, extendPacket0 0x10005c002d001b001b000a001b004a, extendPacket0 0x55002828111148034803060603031806⟩,
      ⟨extendPacket0 0x53000f001d000500050053001e0029, extendPacket0 0x50047002e001d001d00030006002d, extendPacket0 0x1089002d002d000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2a3807e10ef60ef6388b00001ac4⟩,
      ⟨0, 2, extendPacket0 0x38131b1c10f6082508655a0803c51ac4⟩,
      ⟨0, 3, extendPacket0 0x607e0000032f0c0b0c0b02a5060108cf⟩,
      ⟨0, 4, extendPacket0 0x18010a0a0000022f026f000000000000⟩,
      ⟨0, 5, extendPacket0 0x32f000000000000000002c5⟩,
      ⟨0, 6, extendPacket0 0x1580000000000000000000002c5⟩,
      ⟨1, 2, extendPacket0 0x1373307c1ace43e943e92e24205210ce⟩,
      ⟨1, 3, extendPacket0 0x4715323908c5120b120b10ae20523a4e⟩,
      ⟨1, 4, extendPacket0 0x4114203200004a2c4a6c000000000000⟩,
      ⟨1, 5, extendPacket0 0x2845⟩,
      ⟨1, 6, extendPacket0 0x2845⟩,
      ⟨2, 3, extendPacket0 0x166f01580bd80a0a0a0a44084530031d⟩,
      ⟨2, 4, extendPacket0 0xa0a216a000001320172000003c50000⟩,
      ⟨2, 5, extendPacket0 0xbd800000000000000000000⟩,
      ⟨2, 6, extendPacket0 0x245000000000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x6010245000010241064000006010000⟩,
      ⟨3, 5, extendPacket0 0x2c5⟩,
      ⟨3, 6, extendPacket0 0x15800000000000000000000031d⟩,
      ⟨4, 6, extendPacket0 0x158000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x24002200c5001d00c300250071002a, extendPacket0 0x22000a001a0035002300190009000e, extendPacket0 0x60186600120c42090c120c0c50050186⟩,
      ⟨extendPacket0 0x15002400290029002c002b00cd002f, extendPacket0 0x360024003c003900240027000d0017, extendPacket0 0x909780002852a800618089105050483⟩,
      ⟨extendPacket0 0xc60018005c00190006000900c00005, extendPacket0 0x3b002800460041002e002d00100019, extendPacket0 0x41141e0004c820c10a0a028555000505⟩,
      ⟨extendPacket0 0x2900220011000700c3002c0071002a, extendPacket0 0x3c000a00480047002300340009000e, extendPacket0 0x28050000144148480000061800000000⟩], [
      ⟨0, 1, extendPacket0 0x28e5000006010b380ef602a50000120b⟩,
      ⟨0, 2, extendPacket0 0x2a1800000601082500000000433119d9⟩,
      ⟨0, 3, extendPacket0 0x6a74000000000a0a0a0a06011e0008cf⟩,
      ⟨0, 4, extendPacket0 0x2905000000000917000000580a0a0000⟩,
      ⟨0, 5, extendPacket0 0x9800000000082500920a5200000000⟩,
      ⟨0, 6, extendPacket0 0x8250000000000000000⟩,
      ⟨1, 2, extendPacket0 0x31d30c41ace60ac268b01b800000601⟩,
      ⟨1, 3, extendPacket0 0x4b8676310a0a0ad80a0a2a80180108cf⟩,
      ⟨1, 4, extendPacket0 0x489b000002cf48d1000001e018010917⟩,
      ⟨1, 5, extendPacket0 0x28c5000060ac2018005800000000⟩,
      ⟨1, 6, extendPacket0 0x2cf40f40000000000000000⟩,
      ⟨2, 3, extendPacket0 0x86f480302cf62510a0a2596471504c4⟩,
      ⟨2, 4, extendPacket0 0x10c420580000094f41140bd2⟩,
      ⟨2, 5, extendPacket0 0x480302cf208a0092054400000000⟩,
      ⟨2, 6, extendPacket0 0x10c420580000000000000000⟩,
      ⟨3, 4, extendPacket0 0x60100000000031d060102c5⟩,
      ⟨3, 5, extendPacket0 0x98060102cf0000000002a500000000⟩,
      ⟨3, 6, extendPacket0 0x2cf00000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x98000002cf0000000001b800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5c001b002100c300c6002a0006007c, extendPacket0 0x42001b00380023003e000e002e0014, extendPacket0 0x4c80c2155000c12410a01860c0c02a8⟩,
      ⟨extendPacket0 0xf000600c7002c0011002d0015000b, extendPacket0 0x47002e004b00240041001d00350027, extendPacket0 0x4b0c121441061841410285240904b0⟩,
      ⟨extendPacket0 0x2d000300190006000f00230029002c, extendPacket0 0x4e0033004c002e0047002300390034, extendPacket0 0x28500330a410a0a004b030328050618⟩,
      ⟨extendPacket0 0x2001b00cf00c300c6002a0006007c, extendPacket0 0x59001b004f0023003e000e002e0014, extendPacket0 0x60600004b0000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x86f0a0a47150ef64d1f08af1a240000⟩,
      ⟨0, 2, extendPacket0 0x86f0ab2503000000c0b02a5082f04c4⟩,
      ⟨0, 3, extendPacket0 0xe6e0c0b031d0a0a000002a51c250000⟩,
      ⟨0, 4, extendPacket0 0x9170a0a4fd000000000091700000000⟩,
      ⟨0, 5, extendPacket0 0x2fd440800d2000008af00000038⟩,
      ⟨0, 6, extendPacket0 0x1780000655000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0xbea20321116268b621108af287d04c4⟩,
      ⟨1, 3, extendPacket0 0x5840a0a08c50a0a437b222f2e7c0000⟩,
      ⟨1, 4, extendPacket0 0x84f000000004b1e000000000000⟩,
      ⟨1, 5, extendPacket0 0x2058636308af00000038⟩,
      ⟨1, 6, extendPacket0 0x1d20000437b000000000000⟩,
      ⟨2, 3, extendPacket0 0x86f0601031d0a0a0a0a2132031d0000⟩,
      ⟨2, 4, extendPacket0 0xa0a28c5120b0000031d08f70a0a04c4⟩,
      ⟨2, 5, extendPacket0 0x8f7112400d2026f0345000002c5⟩,
      ⟨2, 6, extendPacket0 0x1780000304e0000026f000000000000⟩,
      ⟨3, 4, extendPacket0 0x51c06b900000000000002a5051c0000⟩,
      ⟨3, 5, extendPacket0 0x6b9000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0xb8000000000000000000000038⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xcf001d00080018001d00010018000d, extendPacket0 0x57003500040028003500290028001d, extendPacket0 0x909420933003300528014144c80120c⟩,
      ⟨extendPacket0 0x1c002100270003004a0024000b0021, extendPacket0 0x5a0039000b00330042003000330029, extendPacket0 0x78044110303330010c218184c801414⟩,
      ⟨extendPacket0 0xc400ce0013001800ca000600180006, extendPacket0 0x62003e00190028004a003a0028003a, extendPacket0 0x61806183003000042420c0c00000618⟩,
      ⟨extendPacket0 0x2b001d00080018001d00010018000d, extendPacket0 0x65003500040028003500290028001d, extendPacket0 0x8910000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1781a4401d2051c4e901aa41a241ac4⟩,
      ⟨0, 2, extendPacket0 0x18b939592a520000000040f4140a⟩,
      ⟨0, 3, extendPacket0 0x6012a80140a140a04a41e000a0a⟩,
      ⟨0, 4, extendPacket0 0x208a000000000a520a0a0038⟩,
      ⟨0, 5, extendPacket0 0x9800b80000000000000a5200000a32⟩,
      ⟨1, 2, extendPacket0 0x86f68890000234522e5051c40f41e00⟩,
      ⟨1, 3, extendPacket0 0x1e04408060113395b7a1aa406012a80⟩,
      ⟨1, 4, extendPacket0 0x9800000000031d489119b900001839⟩,
      ⟨1, 5, extendPacket0 0x9800b80000000060ec000000001839⟩,
      ⟨1, 6, extendPacket0 0x4891000000000000⟩,
      ⟨2, 3, extendPacket0 0x440811162a525002000042d1224f⟩,
      ⟨2, 4, extendPacket0 0x9170000120b23450000054442d10f2e⟩,
      ⟨2, 5, extendPacket0 0x8f72032000000000000034500000325⟩,
      ⟨3, 4, extendPacket0 0x60100000601120b120b02fd060102c5⟩,
      ⟨3, 5, extendPacket0 0x601000000000000120b0058000002c5⟩,
      ⟨3, 6, extendPacket0 0x1379000000000000⟩,
      ⟨4, 5, extendPacket0 0x917000001d8⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x13005c000200c60018000700c60027, extendPacket0 0x1d00440051003e00280013003e0013, extendPacket0 0x30304c80066410a3300004b410a0303⟩,
      ⟨extendPacket0 0xcb00c7000a00f60003000f00f60003, extendPacket0 0x250057005500460033001700460023, extendPacket0 0x303004b1806410a3300004b410a0303⟩,
      ⟨extendPacket0 0x13002b000400c60018000700c60027, extendPacket0 0x1d00630062003e00280013003e0013, extendPacket0 0x483186000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2905000001e00e24051c1aa41a241ac4⟩,
      ⟨0, 2, extendPacket0 0x1a6413eb120b0e242a1218011a241116⟩,
      ⟨0, 3, extendPacket0 0xa0a140a00000000140a000000000000⟩,
      ⟨0, 4, extendPacket0 0x917084f0a3800000000000000000917⟩,
      ⟨0, 5, extendPacket0 0x86f024501e0000000000000000008cf⟩,
      ⟨0, 6, extendPacket0 0x15801e000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0xb72619e1801234523050a0a2945031d⟩,
      ⟨1, 3, extendPacket0 0xb7244080000433b137900000a0a0000⟩,
      ⟨1, 4, extendPacket0 0x917084f00004b1e031d000009170917⟩,
      ⟨1, 5, extendPacket0 0x2905084f0000636300000000082f08cf⟩,
      ⟨1, 6, extendPacket0 0x15801d2433b00000000082f0000⟩,
      ⟨2, 3, extendPacket0 0x120b060100000a0a2a120000493b0000⟩,
      ⟨2, 4, extendPacket0 0x31d01581b1c031d230500584b1e0325⟩,
      ⟨2, 5, extendPacket0 0x26528c51801022f0000000069690325⟩,
      ⟨2, 6, extendPacket0 0x22f00000000493b0000⟩,
      ⟨3, 4, extendPacket0 0x120b000000000000⟩,
      ⟨3, 5, extendPacket0 0x601000000000000000000000000⟩,
      ⟨4, 6, extendPacket0 0x15801d200000000000000000000⟩,
      ⟨5, 6, extendPacket0 0x1e000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x600270006002d002900f800190024, extendPacket0 0x2b00170033004d0039002c00410030, extendPacket0 0xc120303001e5280280520940a416018⟩,
      ⟨extendPacket0 0xb00cb000e00280025000e0007000e, extendPacket0 0x35002300370050004d003e0047003e, extendPacket0 0xc120303001e5280280520940a416018⟩], [
      ⟨0, 1, extendPacket0 0x61060000000040f400001aa402250000⟩,
      ⟨0, 2, extendPacket0 0x106e024500320e240865111602250a0a⟩,
      ⟨0, 3, extendPacket0 0x480300000ec4140a0000000000000a0a⟩,
      ⟨0, 4, extendPacket0 0x91702450bd8000009170bb200000000⟩,
      ⟨0, 5, extendPacket0 0x2450000000008650a0a00000000⟩,
      ⟨0, 6, extendPacket0 0x917000000000000⟩,
      ⟨1, 2, extendPacket0 0xa9220320a0a40f440f401b828a56a4c⟩,
      ⟨1, 3, extendPacket0 0xc9300000ec448d1000002a500002a80⟩,
      ⟨1, 4, extendPacket0 0xa92084f000048d1000029c500000038⟩,
      ⟨1, 5, extendPacket0 0x2012084f000000000000005800000038⟩,
      ⟨1, 6, extendPacket0 0xd80000⟩,
      ⟨2, 3, extendPacket0 0x1e000000000018014066000000004209⟩,
      ⟨2, 4, extendPacket0 0xa0a0917031d0000230501e000000038⟩,
      ⟨2, 5, extendPacket0 0x9829250032000022e5034500000038⟩,
      ⟨2, 6, extendPacket0 0x2305000020520000⟩,
      ⟨3, 4, extendPacket0 0x60100000000120b031d02a500000038⟩,
      ⟨3, 5, extendPacket0 0x98000000000000026f000000000038⟩,
      ⟨3, 6, extendPacket0 0x31d000000000000⟩,
      ⟨4, 5, extendPacket0 0x980000000000000000091700000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2886


namespace Levine.ChartWalshPrice.SignedPivot4_2886

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2886 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2886 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2886


namespace Levine.ChartWalshPrice.SignedPivot4_2886

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2886 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2886
