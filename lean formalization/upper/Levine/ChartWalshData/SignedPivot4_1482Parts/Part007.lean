import Levine.ChartWalshData.SignedPivot4_1482Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1482 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1482 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1482 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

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

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x570057007600120078001800da0072], 7, ![
    ⟨extendPacket3 0xb100b100b100a100b1003900b100b1, extendPacket3 0x240124012401240524012a8124012401⟩,
    ⟨extendPacket3 0x12001200f20024007a007a002400e4, extendPacket3 0x666266621e22782810a210a278280038⟩,
    ⟨extendPacket3 0x8800880088008800ac002400f20088, extendPacket3 0xe800e800e800e8076a878281e220e80⟩,
    ⟨extendPacket3 0xf000f000d000f200980098009000f2, extendPacket3 0x7844784478141e220e840e8471041e22⟩,
    ⟨extendPacket3 0x200020002400c0004800c000c000d0, extendPacket3 0x500050782878107690781078107814⟩,
    ⟨extendPacket3 0xc400c400e000e000e000e000e000e0, extendPacket3 0x680068784078407840784078407840⟩,
    ⟨extendPacket3 0x800080008000800080008000880080, extendPacket3 0x7100710071007100710071000e807100⟩], [
    ⟨16, [
      ⟨extendPacket3 0x39003900670024001d002400b40027, extendPacket3 0x500050013000200050004000a004b, extendPacket3 0x2a802a8042092828528050280924410a⟩,
      ⟨extendPacket3 0x410041001d00290029001d0046004b, extendPacket3 0x900090015000500090005000e004d, extendPacket3 0x5005500540a12a8002851089120c40a1⟩,
      ⟨extendPacket3 0x6a006a0045000d004e00be00e0001e, extendPacket3 0xe000e00190007000e00260020004e, extendPacket3 0x10a410a424091089600610c27800208a⟩,
      ⟨extendPacket3 0x1900190012001600480041001700b4, extendPacket3 0x1500150022001a00100029002f0052, extendPacket3 0x2850285022221212348050054b000924⟩,
      ⟨extendPacket3 0xb000b002b001b002f000200040005, extendPacket3 0x1700170027001d0017002a00320053, extendPacket3 0x4b004b0048300330483006628282805⟩,
      ⟨extendPacket3 0x67006700670024001d002400b40027, extendPacket3 0x2300230013000200050004000a004b, extendPacket3 0x42094209000000000000000000000000⟩,
      ⟨extendPacket3 0x4c004c00670024001d002400b40027, extendPacket3 0x2400240013000200050004000a004b, extendPacket3 0x4c804c8000000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x4dd04dd02821d29300313d8407604a9⟩,
      ⟨0, 2, extendPacket3 0x2758600141df02a82983⟩,
      ⟨0, 3, extendPacket3 0x1587158729830483041d085d25da3003⟩,
      ⟨0, 4, extendPacket3 0x258425842167215921c7000000002145⟩,
      ⟨0, 5, extendPacket3 0x4a904a929830000000019072c040000⟩,
      ⟨0, 6, extendPacket3 0x1146⟩,
      ⟨1, 2, extendPacket3 0xa2c0a2c15e715d9548111f758d80edb⟩,
      ⟨1, 3, extendPacket3 0x5ead5ead64a813f20236135f68db02b4⟩,
      ⟨1, 4, extendPacket3 0x74007404a938f31346000028ad4982⟩,
      ⟨1, 5, extendPacket3 0x4158415804a900000000000028ad0000⟩,
      ⟨1, 6, extendPacket3 0x36⟩,
      ⟨2, 3, extendPacket3 0x138613865002062b66b4417205ad002a⟩,
      ⟨2, 4, extendPacket3 0x884088402820a580000000000004158⟩,
      ⟨2, 5, extendPacket3 0x2a802a8028200000000417206010000⟩,
      ⟨3, 4, extendPacket3 0x2a00000000000000001170⟩,
      ⟨3, 5, extendPacket3 0x8da19800000⟩,
      ⟨3, 6, extendPacket3 0x116c⟩,
      ⟨4, 6, extendPacket3 0x115a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4a004a0009004500e0003900430039, extendPacket3 0x1e001e002d00130020000100050005, extendPacket3 0x10a410a40285242478002a8030032a80⟩,
      ⟨extendPacket3 0x260026004a00480004006700670043, extendPacket3 0x2a002a002e00140034000700070009, extendPacket3 0x140a140a10a452802828420942093003⟩,
      ⟨extendPacket3 0xd000d004c0041002d00c000c00016, extendPacket3 0x2d002d00340021003d00100010000a, extendPacket3 0x2d002d02a8444402a8780078000a0a⟩,
      ⟨extendPacket3 0x1f001f00be0012003100260016002f, extendPacket3 0x2f002f003600280041002e0016000f, extendPacket3 0x483048310c222225500140a0a0a1089⟩,
      ⟨extendPacket3 0x4a004a000f00be0018001f00430039, extendPacket3 0x1e001e0037002e0048002f00050005, extendPacket3 0x4b10c20780048300000000⟩], [
      ⟨0, 1, extendPacket3 0x65f065f216745f4000013f25c5b04a9⟩,
      ⟨0, 2, extendPacket3 0x282028202820000662a4b2a02820c45⟩,
      ⟨0, 3, extendPacket3 0x5e005e0c4d000025da04830000276e⟩,
      ⟨0, 4, extendPacket3 0x4a92986254430842c040000⟩,
      ⟨0, 5, extendPacket3 0x2a002a08ce0c5c0000008700000000⟩,
      ⟨0, 6, extendPacket3 0x115a000000000000⟩,
      ⟨1, 2, extendPacket3 0xc730c730000498211c450857c060edb⟩,
      ⟨1, 3, extendPacket3 0x8840884176538f308f0117000001146⟩,
      ⟨1, 4, extendPacket3 0x2a802a8362850020000198050280000⟩,
      ⟨1, 5, extendPacket3 0x2a802a8000071711980192d00000000⟩,
      ⟨1, 6, extendPacket3 0xb4000000000000⟩,
      ⟨2, 3, extendPacket3 0x115a115a000002822159002a00001f81⟩,
      ⟨2, 4, extendPacket3 0x28202820000048306014905062b2159⟩,
      ⟨2, 5, extendPacket3 0x2a802a8000008da4b00002a00000000⟩,
      ⟨2, 6, extendPacket3 0x5234000000000000⟩,
      ⟨3, 4, extendPacket3 0x11041104000002a81980000000000000⟩,
      ⟨3, 5, extendPacket3 0x1104110400000a580000000000000000⟩,
      ⟨3, 6, extendPacket3 0x115a000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x47004700e000090067001b0048001b, extendPacket3 0x330033002000350007001b0050001d, extendPacket3 0x4242424278002a804209003334804092⟩,
      ⟨extendPacket3 0x1400140014002c001b0045000b004e, extendPacket3 0x38003800380046001b001d0055001e, extendPacket3 0x48484848282802a84803002d0483208a⟩,
      ⟨extendPacket3 0x60006002d004d00060006002f00e0, extendPacket3 0x3a003a003d0057001e001e00570020, extendPacket3 0xa0a0a0a02a810890a0a001e10897800⟩,
      ⟨extendPacket3 0x470047003100490067001b000e0004, extendPacket3 0x330033004100650007001b005e0022, extendPacket3 0x550020c100000000208a1818⟩,
      ⟨extendPacket3 0x4700470008001a0067001b0048001b, extendPacket3 0x3300330044006c0007001b0050001d, extendPacket3 0x78018600000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x43da43da25e40c59002a0087205d25f0⟩,
      ⟨0, 2, extendPacket3 0x2820282062b085d02822f82⟩,
      ⟨0, 3, extendPacket3 0x64820000298321de3480276e⟩,
      ⟨0, 4, extendPacket3 0x25ce2983048308da00006482⟩,
      ⟨0, 5, extendPacket3 0xc590000000000002d00⟩,
      ⟨0, 6, extendPacket3 0x114e348000000000265c0000⟩,
      ⟨1, 2, extendPacket3 0xc4d06010282002a300304a9⟩,
      ⟨1, 3, extendPacket3 0x4b2a4b2a1f811170000000ad002a115a⟩,
      ⟨1, 4, extendPacket3 0x2d0019aa02a800ad000008da⟩,
      ⟨1, 5, extendPacket3 0x2dc02dc19801980000000000000001c⟩,
      ⟨1, 6, extendPacket3 0x20770000⟩,
      ⟨2, 3, extendPacket3 0x198000006a592173062b1d29⟩,
      ⟨2, 4, extendPacket3 0x2a8000047ed087700004759⟩,
      ⟨2, 5, extendPacket3 0xa060a06028206010000000000001d03⟩,
      ⟨2, 6, extendPacket3 0x13cc0edb0000000004a90000⟩,
      ⟨3, 4, extendPacket3 0x2a80000000000004b00⟩,
      ⟨3, 5, extendPacket3 0x8f008f0498208f00000000000000000⟩,
      ⟨3, 6, extendPacket3 0x500200000000000002820000⟩,
      ⟨4, 5, extendPacket3 0x4982⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2d002d0039004c002b001900240047, extendPacket3 0x3d003d00050026002300310002002b, extendPacket3 0x528052802a800660442220c15028004b⟩,
      ⟨extendPacket3 0x310031001b001f004c004700210009, extendPacket3 0x410041000f002f0024003700090035, extendPacket3 0x5500550008a230480660004b50050a41⟩,
      ⟨extendPacket3 0x80008002400040002001e00050026, extendPacket3 0x44004400100032002a0056000b003a, extendPacket3 0x7800780282828284242208a002d0a0a⟩,
      ⟨extendPacket3 0x2d002d00060008002b001900240047, extendPacket3 0x3d003d001a0044002300310002002b, extendPacket3 0xa0a1e000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x2dc02dc25ce25da009e38f3602b04a9⟩,
      ⟨0, 2, extendPacket3 0x25842584274c0000417229a900000c45⟩,
      ⟨0, 3, extendPacket3 0x25da25da0000000025da00003480062b⟩,
      ⟨0, 4, extendPacket3 0x25e400000000000000000483⟩,
      ⟨0, 5, extendPacket3 0x25da0000290400000000⟩,
      ⟨0, 6, extendPacket3 0x25842584000034800000308400000000⟩,
      ⟨1, 2, extendPacket3 0x600160011fab2b2b06b5000000000637⟩,
      ⟨1, 3, extendPacket3 0x548154812b0138d919aa0000705f0000⟩,
      ⟨1, 4, extendPacket3 0x43844384062b29a9000000000000002a⟩,
      ⟨1, 5, extendPacket3 0x4384438400003003084408da000008f0⟩,
      ⟨1, 6, extendPacket3 0x54815481000030030000002a00000000⟩,
      ⟨2, 3, extendPacket3 0x2820282198000006ef0000004a9176d⟩,
      ⟨2, 4, extendPacket3 0x8840884000000000000000000000c59⟩,
      ⟨2, 5, extendPacket3 0x8840884000000000844085d00001146⟩,
      ⟨2, 6, extendPacket3 0x1386138600000a580000002a00000000⟩,
      ⟨3, 4, extendPacket3 0x19801980002a0000000000000000002a⟩,
      ⟨3, 5, extendPacket3 0x1980198000000a58115a0000000008ec⟩,
      ⟨3, 6, extendPacket3 0x30033003000000000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x8da⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x230023004b002d004b00430047001f, extendPacket3 0x43004300470037004300030037003f, extendPacket3 0x300330034422108940a12222004b3480⟩,
      ⟨extendPacket3 0x1a001a002a00130003002200250031, extendPacket3 0x460046004e00590053001a003b0041, extendPacket3 0x10c210c20186300300332222002d5500⟩,
      ⟨extendPacket3 0x490049002c001e001e004300420008, extendPacket3 0x4d004d0054005e00560003003c0044, extendPacket3 0x20c120c10528208a4092000000666180⟩,
      ⟨extendPacket3 0x230023000e002d004b00430047001f, extendPacket3 0x430043005e0037004300030037003f, extendPacket3 0x408c00000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x23db23db2d2a38d9002a13f2348025c6⟩,
      ⟨0, 2, extendPacket3 0x238523850000048341720000207708c6⟩,
      ⟨0, 3, extendPacket3 0x300330034982048325da028214dd0000⟩,
      ⟨0, 4, extendPacket3 0x41d320600006482⟩,
      ⟨0, 5, extendPacket3 0x29830000000024de2d00⟩,
      ⟨0, 6, extendPacket3 0x300300000000000025c6⟩,
      ⟨1, 2, extendPacket3 0x8da08da000030030282000034aa0282⟩,
      ⟨1, 3, extendPacket3 0xa580a583003115a02a8028218ae13c4⟩,
      ⟨1, 4, extendPacket3 0x362800000000002a00000000⟩,
      ⟨1, 5, extendPacket3 0x30290000000020770000⟩,
      ⟨1, 6, extendPacket3 0x29a938d90000000000000000⟩,
      ⟨2, 3, extendPacket3 0x13d813d80000048325f0217314f715c5⟩,
      ⟨2, 4, extendPacket3 0x282000045f1000000004982⟩,
      ⟨2, 5, extendPacket3 0x2820000000004a91980⟩,
      ⟨2, 6, extendPacket3 0x8da00000000000013c4⟩,
      ⟨3, 4, extendPacket3 0x414c00000000000000001980⟩,
      ⟨3, 5, extendPacket3 0x2a80000000008da1980⟩,
      ⟨3, 6, extendPacket3 0x198000000000000000003281⟩,
      ⟨4, 6, extendPacket3 0x116400000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x120012004300c0001f00e00001000d, extendPacket3 0x2000200030010002f002000390017, extendPacket3 0x442244222222780020c1780055004224⟩,
      ⟨extendPacket3 0x2b002b0022004400190018001d0022, extendPacket3 0x70007000a00620031004800430018, extendPacket3 0x442244222222304820c1780052804224⟩,
      ⟨extendPacket3 0x12001200430017001f00e00018000d, extendPacket3 0x200020003006b002f002000480017, extendPacket3 0x48480000000007800000⟩], [
      ⟨0, 1, extendPacket3 0x43ae43ae0a6658d821ed02a810740000⟩,
      ⟨0, 2, extendPacket3 0x2706270600000000217308f002a80000⟩,
      ⟨0, 3, extendPacket3 0x2d000000215908da115a02a8⟩,
      ⟨0, 4, extendPacket3 0x21c700002c044144⟩,
      ⟨0, 5, extendPacket3 0x25da000030842c040000⟩,
      ⟨0, 6, extendPacket3 0x34800000385e24de0000⟩,
      ⟨1, 2, extendPacket3 0x602b602b000000000000198000000036⟩,
      ⟨1, 3, extendPacket3 0x62b415808f013d8500202b4⟩,
      ⟨1, 4, extendPacket3 0x79810000000060014144⟩,
      ⟨1, 5, extendPacket3 0x50020844198060010000⟩,
      ⟨1, 6, extendPacket3 0x50020000000062830000⟩,
      ⟨2, 3, extendPacket3 0x8f0600100000a44⟩,
      ⟨2, 4, extendPacket3 0x4b1c⟩,
      ⟨2, 5, extendPacket3 0x6010844490500000000⟩,
      ⟨2, 6, extendPacket3 0xc590000500200000000⟩,
      ⟨3, 4, extendPacket3 0x1980000019804b1c⟩,
      ⟨3, 5, extendPacket3 0xa58115a000019800000⟩,
      ⟨3, 6, extendPacket3 0x13d80000⟩,
      ⟨4, 5, extendPacket3 0x844000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3000300130021002c002100130012, extendPacket3 0x530053004b004100440049001d0028, extendPacket3 0x33003300212105050528050522224422⟩,
      ⟨extendPacket3 0x28002800150005000500050012002b, extendPacket3 0x54005400510043004d004d0024002d, extendPacket3 0x33003300212105050528050522224422⟩], [
      ⟨0, 1, extendPacket3 0x2584258429a9348511c4290410740036⟩,
      ⟨0, 2, extendPacket3 0x2706270600000000002a008702822744⟩,
      ⟨0, 3, extendPacket3 0x2983000025da000034800282⟩,
      ⟨0, 4, extendPacket3 0x21670000000000002c044158⟩,
      ⟨0, 5, extendPacket3 0x2c040000⟩,
      ⟨0, 6, extendPacket3 0x1104110400003480115a000000000000⟩,
      ⟨1, 2, extendPacket3 0x6010601000000000000198000000000⟩,
      ⟨1, 3, extendPacket3 0x302900001170000000000000⟩,
      ⟨1, 4, extendPacket3 0x116400000000000000000000⟩,
      ⟨1, 6, extendPacket3 0x1104110429a929830000302900000000⟩,
      ⟨2, 3, extendPacket3 0x21590404062b002a⟩,
      ⟨2, 4, extendPacket3 0x62b6001⟩,
      ⟨2, 5, extendPacket3 0x62b0000⟩,
      ⟨2, 6, extendPacket3 0x1104110400000c590000117000000000⟩,
      ⟨3, 6, extendPacket3 0x19800000115a000000000000⟩,
      ⟨4, 6, extendPacket3 0x116400000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482
