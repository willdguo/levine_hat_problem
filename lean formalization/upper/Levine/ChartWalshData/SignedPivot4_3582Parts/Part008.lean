import Levine.ChartWalshData.SignedPivot4_3582Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3582 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3582 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 3582 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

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

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x63006200ca002a0068004200a20043], 7, ![
    ⟨extendPacket3 0xb1007100b900b9007100b100b10071, extendPacket3 0x350154014a814a815401350135015401⟩,
    ⟨extendPacket3 0xf400f4003400fc00e2003400f40034, extendPacket3 0x19081908780866880702780819087808⟩,
    ⟨extendPacket3 0x8000800ea002200f4000800080008, extendPacket3 0x7f807f807882660219087f807f807f80⟩,
    ⟨extendPacket3 0x800080004800800080008000400080, extendPacket3 0x602460247ea460246024602401246024⟩,
    ⟨extendPacket3 0x220022005800900090009000220090, extendPacket3 0x660266027eb060306030603066026030⟩,
    ⟨extendPacket3 0x60006000680068006000e2005000e2, extendPacket3 0x14001407ec07ec00140070201300702⟩,
    ⟨extendPacket3 0x90009000c000c000c800a000a000a0, extendPacket3 0x60306030610061001e80604060406040⟩], [
    ⟨16, [
      ⟨extendPacket3 0x22002a00a200220016003400620034, extendPacket3 0x100014000c00040006000200180002, extendPacket3 0x66001980060666000a0a780022227800⟩,
      ⟨extendPacket3 0xd1001100ce00680067003c006a0008, extendPacket3 0x210021001e002000070006001c0004, extendPacket3 0x14414141001e52804803078008a22a80⟩,
      ⟨extendPacket3 0x4a006800d100d10062006200150061, extendPacket3 0x34002400210021000a002800230019, extendPacket3 0x10c2348014411441442222222d005005⟩,
      ⟨extendPacket3 0xf00140014004a0013006a00180069, extendPacket3 0x37002a002a0024000b002c002c001d, extendPacket3 0x30034848304810c2030308a207800285⟩,
      ⟨extendPacket3 0x6400650063000f0005001100620034, extendPacket3 0x42002b00350027000d004100180002, extendPacket3 0x50282409221130030528550000000000⟩,
      ⟨extendPacket3 0x6c002a00a200220016003400620034, extendPacket3 0x460014000c00040006000200180002, extendPacket3 0x2a80000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x2d55415f29d62d554614050024402854⟩,
      ⟨0, 2, extendPacket3 0x281f654a108947970c0b35540f141a83⟩,
      ⟨0, 3, extendPacket3 0x483028200004021110a216a34e2⟩,
      ⟨0, 4, extendPacket3 0x4830000025500000000000023dc5060⟩,
      ⟨0, 5, extendPacket3 0x355415c20e5e475e00003054216a0000⟩,
      ⟨0, 6, extendPacket3 0x11400000000000000000758800000000⟩,
      ⟨1, 2, extendPacket3 0x45dc2d55215e048303c81a8309151801⟩,
      ⟨1, 3, extendPacket3 0x94031d7000043e9180109216001⟩,
      ⟨1, 4, extendPacket3 0x2821801215e00000000000009150000⟩,
      ⟨1, 5, extendPacket3 0x940085f3d150000180109210000⟩,
      ⟨1, 6, extendPacket3 0x600100000000⟩,
      ⟨2, 3, extendPacket3 0x600104600000416b23e8052a26dd⟩,
      ⟨2, 4, extendPacket3 0x43dd01c800e300000000000002820282⟩,
      ⟨2, 5, extendPacket3 0x1c90483000000c90000028202820000⟩,
      ⟨2, 6, extendPacket3 0x43e90000000000000000000000000000⟩,
      ⟨3, 4, extendPacket3 0xd700000000000000000000⟩,
      ⟨3, 5, extendPacket3 0x1c8046000000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x1c90000003400000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa20019005c00d00061000d002a0062, extendPacket3 0x180025002200580019000f00140028, extendPacket3 0x6062a8004c841141414108919802424⟩,
      ⟨extendPacket3 0xb006d0004000e000600150011006a, extendPacket3 0x55002f0032005e001e00130041002c, extendPacket3 0x4b010896060001e001e0909414110a4⟩,
      ⟨extendPacket3 0xce006400050011001100180019001b, extendPacket3 0x5e0042004b00610021001c0045002d, extendPacket3 0x1e1818282841411441198020c10483⟩,
      ⟨extendPacket3 0xc00150062006d0007000d00140003, extendPacket3 0x660043004c006b0027000f004a0031, extendPacket3 0x2a824096600002d004b000078003003⟩,
      ⟨extendPacket3 0xa2006c0069000a0061000d002a0062, extendPacket3 0x1800460059006c0019000f00140028, extendPacket3 0x6182a8000660000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x24141c82105e4f1f11c3198235542854⟩,
      ⟨0, 2, extendPacket3 0x269606014900000005c9018310891983⟩,
      ⟨0, 3, extendPacket3 0x2420108951e2415f143e018324400483⟩,
      ⟨0, 4, extendPacket3 0x23dc00004b824320143e018311140483⟩,
      ⟨0, 5, extendPacket3 0x301e10894188475e140a000000001588⟩,
      ⟨0, 6, extendPacket3 0x24141089088841960000000070880000⟩,
      ⟨1, 2, extendPacket3 0x4833e962901024b154008884d540000⟩,
      ⟨1, 3, extendPacket3 0x215e01c8250a21a3017e088818013061⟩,
      ⟨1, 4, extendPacket3 0x34b00000000215e017e108909153061⟩,
      ⟨1, 5, extendPacket3 0x108908882189291f014a000000001801⟩,
      ⟨1, 6, extendPacket3 0x340888685e60010000000009150000⟩,
      ⟨2, 3, extendPacket3 0x215e01c806010000017e000044410535⟩,
      ⟨2, 4, extendPacket3 0x28200000000027f017e0183019d0501⟩,
      ⟨2, 5, extendPacket3 0x28222140000024b014a000000000c0b⟩,
      ⟨2, 6, extendPacket3 0x2214000000000000000020c30000⟩,
      ⟨3, 4, extendPacket3 0x2221000000e300000000000000000000⟩,
      ⟨3, 5, extendPacket3 0x20a30000048300c90000000000000182⟩,
      ⟨3, 6, extendPacket3 0x209700000460216a0000000000000000⟩,
      ⟨4, 5, extendPacket3 0xe300000000000000000182⟩,
      ⟨4, 6, extendPacket3 0x28200000000216a0000000000000000⟩,
      ⟨5, 6, extendPacket3 0x21970000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8004a002a00a20065001900a40045, extendPacket3 0x400340044000c002d004500220003, extendPacket3 0x780010c2198006060c212a8018182409⟩,
      ⟨extendPacket3 0x6700ce00d0001400120014001c00a4, extendPacket3 0x13005e0058002a0032004a004e0012, extendPacket3 0x4803001e411428282442282805281818⟩,
      ⟨extendPacket3 0x6f0004000e00050063001c0004000b, extendPacket3 0x170062005e004b0033004e00620035, extendPacket3 0x30031860001e2828300302a848304411⟩,
      ⟨extendPacket3 0x8000c006d00620004001900010014, extendPacket3 0x40066006b004c003400450069004a, extendPacket3 0x2a8502806061860000055007800⟩,
      ⟨extendPacket3 0x80009000a00a20065001900a40045, extendPacket3 0x4006d006c000c002d004500220003, extendPacket3 0xa1408a200000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x35541c8239880888048329d61c82740b⟩,
      ⟨0, 2, extendPacket3 0x4b55720a1a540000180102824d545555⟩,
      ⟨0, 3, extendPacket3 0x70bc18e241a26001110a1120140a⟩,
      ⟨0, 4, extendPacket3 0x329c00004188000040210000000054d7⟩,
      ⟨0, 5, extendPacket3 0x49000888140a0000052a5555⟩,
      ⟨0, 6, extendPacket3 0x3460d668400000000011140000⟩,
      ⟨1, 2, extendPacket3 0x4d540dc3395f000015400b89415f3055⟩,
      ⟨1, 3, extendPacket3 0x19fd3134600105c9180101a94861⟩,
      ⟨1, 4, extendPacket3 0x941120b215e000005c90000000008bc⟩,
      ⟨1, 5, extendPacket3 0x1c81089088805c9000001a93055⟩,
      ⟨1, 6, extendPacket3 0x11756001644b0000000008887800⟩,
      ⟨2, 3, extendPacket3 0x416b0034000009c223e8416b246b⟩,
      ⟨2, 4, extendPacket3 0x415f01c800d7000009c2000000000034⟩,
      ⟨2, 5, extendPacket3 0x34a0282000011c3000000000000⟩,
      ⟨2, 6, extendPacket3 0x2822189024b0000000000000000⟩,
      ⟨3, 4, extendPacket3 0x2b6000000004021000000000000⟩,
      ⟨3, 5, extendPacket3 0x34000021a30000000001a920e8⟩,
      ⟨3, 6, extendPacket3 0x216a00340000000001a90000⟩,
      ⟨4, 5, extendPacket3 0x34a000000000000000000000034⟩,
      ⟨4, 6, extendPacket3 0x2b6216a00000000000000000000⟩,
      ⟨5, 6, extendPacket3 0x1fc000000000000000000340000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2a000d003400040003000400ce003c, extendPacket3 0x14000f0002003200130052003e0006, extendPacket3 0x198050057800007821215028001e0780⟩,
      ⟨extendPacket3 0x130022005300630064000c000c001c, extendPacket3 0x19001000050035001400560066004e, extendPacket3 0x330066003003003328280528007804c8⟩,
      ⟨extendPacket3 0x680053001b001f0015000100090004, extendPacket3 0x240011000d003f00150059006d0052, extendPacket3 0x2a8030034803004b0909550000554848⟩,
      ⟨extendPacket3 0x2a00a2003400040003000400630007, extendPacket3 0x140018000200320013005200710063, extendPacket3 0x606000000000000000000334b00⟩], [
      ⟨0, 1, extendPacket3 0x55557800024b1089648224404cd6⟩,
      ⟨0, 2, extendPacket3 0x774077415bdc06c80c0b355444410300⟩,
      ⟨0, 3, extendPacket3 0x7088549d5989024b2020140a34fd20e8⟩,
      ⟨0, 4, extendPacket3 0x2414561f000000340000000004835060⟩,
      ⟨0, 5, extendPacket3 0x301e00000000044a0000000000005054⟩,
      ⟨0, 6, extendPacket3 0x40c26482⟩,
      ⟨1, 2, extendPacket3 0x24153100024b1540110a0601245f⟩,
      ⟨1, 3, extendPacket3 0x2096000000c92020600110bd20e8⟩,
      ⟨1, 4, extendPacket3 0x94100000000003400000000031f38e9⟩,
      ⟨1, 5, extendPacket3 0x18010000000000000000000000001801⟩,
      ⟨1, 6, extendPacket3 0x215e6001⟩,
      ⟨2, 3, extendPacket3 0x34b22140282024b2020216a06010483⟩,
      ⟨2, 4, extendPacket3 0x7c824150000003400000000051e0000⟩,
      ⟨2, 5, extendPacket3 0x2820000000000c90000000000340300⟩,
      ⟨2, 6, extendPacket3 0x31f23dc⟩,
      ⟨3, 4, extendPacket3 0x2096000000000000000002b60000⟩,
      ⟨3, 5, extendPacket3 0xc90000000000000000⟩,
      ⟨3, 6, extendPacket3 0x20f720e8⟩,
      ⟨4, 6, extendPacket3 0x28220e8⟩,
      ⟨5, 6, extendPacket3 0x340000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x45001d006700ce0001000800080018, extendPacket3 0x300470007001e003900040004001c, extendPacket3 0x240952804803001e00552d0078003300⟩,
      ⟨extendPacket3 0x1b00610068001e0066000500670013, extendPacket3 0x1d004900200046003e000b00130029, extendPacket3 0xc2150057800208a001e2d0048033300⟩,
      ⟨extendPacket3 0x140069000f006900170008006f0018, extendPacket3 0x2a004d00270059003f00040017001c, extendPacket3 0x2828028530032094004b000030030000⟩], [
      ⟨0, 1, extendPacket3 0x25dd51d67800279611c37d0035545054⟩,
      ⟨0, 2, extendPacket3 0x2d5511415bdc06c805c935544b550300⟩,
      ⟨0, 3, extendPacket3 0x25e90000140a02b60034758800007088⟩,
      ⟨0, 4, extendPacket3 0x25dd0000000002b60034000032c80000⟩,
      ⟨0, 5, extendPacket3 0x4d830000140a000000000000⟩,
      ⟨0, 6, extendPacket3 0x2820000000000000000⟩,
      ⟨1, 2, extendPacket3 0x941028231002315154018014d543055⟩,
      ⟨1, 3, extendPacket3 0x216a11410000215e0034180100005060⟩,
      ⟨1, 4, extendPacket3 0x94100000000215e0034000009153061⟩,
      ⟨1, 5, extendPacket3 0x88800000000000005c9000000003055⟩,
      ⟨1, 6, extendPacket3 0xc90000000000000000⟩,
      ⟨2, 3, extendPacket3 0x222143dd0000027f0034000000000000⟩,
      ⟨2, 4, extendPacket3 0x27f00340000415f0300⟩,
      ⟨2, 5, extendPacket3 0x282000011c3000000000300⟩,
      ⟨2, 6, extendPacket3 0x24b0000000000000000⟩,
      ⟨3, 4, extendPacket3 0x22210000000000000000000000000000⟩,
      ⟨3, 5, extendPacket3 0x20a30000000000000000000000000000⟩,
      ⟨3, 6, extendPacket3 0x340000000000000000⟩,
      ⟨4, 6, extendPacket3 0x340000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1c001c006c006700c8001d00450065, extendPacket3 0x2e002e00120007004000170003004b, extendPacket3 0x348078004b048031e0042092409002d⟩,
      ⟨extendPacket3 0x70018000b001b002a00670022006d, extendPacket3 0x33004c0015000d004200230010004f, extendPacket3 0x348528004b04803198042096600002d⟩,
      ⟨extendPacket3 0x1c0001006c0067003c001d001d0065, extendPacket3 0x2e006900120007004400170027004b, extendPacket3 0x5500000000000780000042090000⟩], [
      ⟨0, 1, extendPacket3 0x54a15c200006e410000618229d61c82⟩,
      ⟨0, 2, extendPacket3 0x54a441412dc06c8000003014b551801⟩,
      ⟨0, 3, extendPacket3 0x140a6a0b0000708811200000⟩,
      ⟨0, 4, extendPacket3 0x7c80000003400000000018324400000⟩,
      ⟨0, 5, extendPacket3 0x54a501e000000000000030101a90000⟩,
      ⟨0, 6, extendPacket3 0x140a000000000000000000000000⟩,
      ⟨1, 2, extendPacket3 0x54a13c3000002821540415f475e140a⟩,
      ⟨1, 3, extendPacket3 0x1c90000048300000000306011200000⟩,
      ⟨1, 4, extendPacket3 0x1c9000000340000000040e800000000⟩,
      ⟨1, 5, extendPacket3 0x40dc01a90000⟩,
      ⟨1, 6, extendPacket3 0x1141000000000888000000000000⟩,
      ⟨2, 3, extendPacket3 0x34b00000601024b0000000000000034⟩,
      ⟨2, 4, extendPacket3 0x6010000003400000000030142400000⟩,
      ⟨2, 5, extendPacket3 0x54a0282000000000000030142400000⟩,
      ⟨2, 6, extendPacket3 0x282000000000282000000000000⟩,
      ⟨3, 5, extendPacket3 0x1c90000000000000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x1c90000000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x180008001f006c000200530005000f, extendPacket3 0x4c0004003f0012002a0021000b0067, extendPacket3 0x33002d00208a04b060603003002d004b⟩,
      ⟨extendPacket3 0x30005001e000b0014006f000d0017, extendPacket3 0x51000b00460015002c0027000f007b, extendPacket3 0x33002d00208a04b060603003002d004b⟩], [
      ⟨0, 1, extendPacket3 0x94041880282509c31d70d966482⟩,
      ⟨0, 2, extendPacket3 0x77404414028206c84496335509150501⟩,
      ⟨0, 3, extendPacket3 0x70886482000000000000000000000483⟩,
      ⟨0, 4, extendPacket3 0x35540000000000340000000000000483⟩,
      ⟨0, 5, extendPacket3 0x140a138800001588⟩,
      ⟨0, 6, extendPacket3 0x685e00000000000000006482⟩,
      ⟨1, 2, extendPacket3 0x2d550000060115400000051e245f⟩,
      ⟨1, 3, extendPacket3 0x940216a000020200000000020e8⟩,
      ⟨1, 4, extendPacket3 0x216a003400000000000020e8⟩,
      ⟨1, 5, extendPacket3 0x2189000005c9198200001801⟩,
      ⟨1, 6, extendPacket3 0x685e00000000000000006001⟩,
      ⟨2, 3, extendPacket3 0x34b600100e300002020000000340501⟩,
      ⟨2, 4, extendPacket3 0x601000000e300340000000000000501⟩,
      ⟨2, 5, extendPacket3 0x282000011c3090b00000c0b⟩,
      ⟨2, 6, extendPacket3 0xd70000000000000000245f⟩,
      ⟨3, 5, extendPacket3 0x182⟩,
      ⟨3, 6, extendPacket3 0x20e8⟩,
      ⟨4, 5, extendPacket3 0x182⟩,
      ⟨4, 6, extendPacket3 0x20e8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 3582 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3582 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 3582 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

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

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 8 1 [0xcb00a3], 7, ![
    ⟨extendPacket4 0x710071, extendPacket4 0x54015401⟩,
    ⟨extendPacket4 0x3400f4, extendPacket4 0x78081908⟩,
    ⟨extendPacket4 0xea0008, extendPacket4 0x78827f80⟩,
    ⟨extendPacket4 0x480040, extendPacket4 0x7ea40124⟩,
    ⟨extendPacket4 0x580022, extendPacket4 0x7eb06602⟩,
    ⟨extendPacket4 0x680050, extendPacket4 0x7ec00130⟩,
    ⟨extendPacket4 0xc000a0, extendPacket4 0x61006040⟩], [
    ⟨16, [
      ⟨extendPacket4 0xa20008, extendPacket4 0xc0004, extendPacket4 0x6062d00⟩,
      ⟨extendPacket4 0xce0053, extendPacket4 0x1e0011, extendPacket4 0x1e3003⟩,
      ⟨extendPacket4 0x190062, extendPacket4 0x210018, extendPacket4 0x2a800606⟩,
      ⟨extendPacket4 0x5c0013, extendPacket4 0x220019, extendPacket4 0x4c80303⟩,
      ⟨extendPacket4 0x14006a, extendPacket4 0x2a001c, extendPacket4 0x28281806⟩,
      ⟨extendPacket4 0x40008, extendPacket4 0x320004, extendPacket4 0x780000⟩], [
      ⟨0, 1, extendPacket4 0x29000000⟩,
      ⟨0, 2, extendPacket4 0x3554⟩,
      ⟨0, 3, extendPacket4 0x16880483⟩,
      ⟨0, 4, extendPacket4 0x1688⟩,
      ⟨0, 5, extendPacket4 0x140a0000⟩,
      ⟨1, 2, extendPacket4 0x85e0000⟩,
      ⟨1, 3, extendPacket4 0x35541801⟩,
      ⟨1, 4, extendPacket4 0x1801⟩,
      ⟨1, 5, extendPacket4 0x10890000⟩,
      ⟨2, 3, extendPacket4 0xe89031e⟩,
      ⟨2, 4, extendPacket4 0xd6215e⟩,
      ⟨3, 4, extendPacket4 0x340282⟩,
      ⟨3, 5, extendPacket4 0x2820000⟩,
      ⟨4, 5, extendPacket4 0xd60000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x9002a, extendPacket4 0x390014, extendPacket4 0x2a801980⟩,
      ⟨extendPacket4 0x2a001b, extendPacket4 0x44001d, extendPacket4 0x19804803⟩,
      ⟨extendPacket4 0x1e0061, extendPacket4 0x460029, extendPacket4 0x61805005⟩,
      ⟨extendPacket4 0x6f0069, extendPacket4 0x47002d, extendPacket4 0x34800285⟩,
      ⟨extendPacket4 0x620003, extendPacket4 0x4c0031, extendPacket4 0x66000303⟩], [
      ⟨0, 1, extendPacket4 0x4d540914⟩,
      ⟨0, 2, extendPacket4 0x14dc52c8⟩,
      ⟨0, 3, extendPacket4 0x47881089⟩,
      ⟨0, 4, extendPacket4 0x52c8⟩,
      ⟨0, 5, extendPacket4 0x40c3⟩,
      ⟨1, 2, extendPacket4 0x31010000⟩,
      ⟨1, 3, extendPacket4 0x920⟩,
      ⟨1, 4, extendPacket4 0x29000000⟩,
      ⟨1, 5, extendPacket4 0x29001121⟩,
      ⟨1, 6, extendPacket4 0x29000000⟩,
      ⟨2, 3, extendPacket4 0xe89019c⟩,
      ⟨2, 4, extendPacket4 0x282⟩,
      ⟨2, 5, extendPacket4 0x282⟩,
      ⟨3, 4, extendPacket4 0x2820282⟩,
      ⟨3, 5, extendPacket4 0x2820000⟩,
      ⟨3, 6, extendPacket4 0x2820000⟩,
      ⟨4, 5, extendPacket4 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x340022, extendPacket4 0x20010, extendPacket4 0x78006600⟩,
      ⟨extendPacket4 0x4500d1, extendPacket4 0x30041, extendPacket4 0x24091441⟩,
      ⟨extendPacket4 0xd0004, extendPacket4 0xb0062, extendPacket4 0x10897800⟩,
      ⟨extendPacket4 0x680066, extendPacket4 0x20007a, extendPacket4 0x4c800a0a⟩,
      ⟨extendPacket4 0x340017, extendPacket4 0x2007b, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x645454c9⟩,
      ⟨0, 2, extendPacket4 0x2240⟩,
      ⟨0, 3, extendPacket4 0x10890483⟩,
      ⟨0, 4, extendPacket4 0x564b⟩,
      ⟨0, 5, extendPacket4 0x450a40c3⟩,
      ⟨0, 6, extendPacket4 0x6482⟩,
      ⟨1, 2, extendPacket4 0x601⟩,
      ⟨1, 3, extendPacket4 0x8880920⟩,
      ⟨1, 4, extendPacket4 0x1801⟩,
      ⟨1, 5, extendPacket4 0x1121⟩,
      ⟨1, 6, extendPacket4 0x20c2⟩,
      ⟨2, 3, extendPacket4 0x888276b⟩,
      ⟨2, 5, extendPacket4 0x888032a⟩,
      ⟨3, 6, extendPacket4 0x20c2⟩,
      ⟨4, 6, extendPacket4 0x2240⟩,
      ⟨5, 6, extendPacket4 0x20c2⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6c00a4, extendPacket4 0x120022, extendPacket4 0x4b01818⟩,
      ⟨extendPacket4 0x1d0018, extendPacket4 0x13002c, extendPacket4 0x10893480⟩,
      ⟨extendPacket4 0x61000b, extendPacket4 0x190035, extendPacket4 0x141404b0⟩,
      ⟨extendPacket4 0x650014, extendPacket4 0x2b004a, extendPacket4 0x2d2828⟩], [
      ⟨0, 1, extendPacket4 0x1596⟩,
      ⟨0, 2, extendPacket4 0x7396⟩,
      ⟨0, 3, extendPacket4 0x461140a⟩,
      ⟨0, 4, extendPacket4 0x105f1688⟩,
      ⟨0, 5, extendPacket4 0x10890034⟩,
      ⟨0, 6, extendPacket4 0x7088⟩,
      ⟨1, 2, extendPacket4 0x2441⟩,
      ⟨1, 3, extendPacket4 0x14dc0888⟩,
      ⟨1, 4, extendPacket4 0x105f1115⟩,
      ⟨1, 5, extendPacket4 0x108908bc⟩,
      ⟨1, 6, extendPacket4 0x199d⟩,
      ⟨2, 3, extendPacket4 0x1a8⟩,
      ⟨2, 4, extendPacket4 0x19c⟩,
      ⟨2, 5, extendPacket4 0x215e⟩,
      ⟨2, 6, extendPacket4 0x6001⟩,
      ⟨3, 4, extendPacket4 0x340000⟩,
      ⟨3, 5, extendPacket4 0x3401a8⟩,
      ⟨3, 6, extendPacket4 0x1a8⟩,
      ⟨4, 5, extendPacket4 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x130065, extendPacket4 0x4d004b, extendPacket4 0x303002d⟩,
      ⟨extendPacket4 0x7006d, extendPacket4 0x67004f, extendPacket4 0x303002d⟩], [
      ⟨0, 1, extendPacket4 0x60011596⟩,
      ⟨0, 2, extendPacket4 0x1115⟩,
      ⟨0, 3, extendPacket4 0x10890000⟩,
      ⟨0, 5, extendPacket4 0x10890000⟩,
      ⟨0, 6, extendPacket4 0x705e0000⟩,
      ⟨1, 2, extendPacket4 0xd6140a⟩,
      ⟨1, 3, extendPacket4 0x33830000⟩,
      ⟨1, 5, extendPacket4 0x31010000⟩,
      ⟨1, 6, extendPacket4 0x51000000⟩,
      ⟨2, 3, extendPacket4 0x2820034⟩,
      ⟨2, 5, extendPacket4 0x2820000⟩,
      ⟨3, 5, extendPacket4 0x2820000⟩,
      ⟨3, 6, extendPacket4 0x21880000⟩,
      ⟨5, 6, extendPacket4 0x21880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x30007, extendPacket4 0x550053, extendPacket4 0x33004b⟩,
      ⟨extendPacket4 0x6b000f, extendPacket4 0x750057, extendPacket4 0x33004b⟩], [
      ⟨0, 1, extendPacket4 0x1596⟩,
      ⟨0, 2, extendPacket4 0x14dc7715⟩,
      ⟨0, 4, extendPacket4 0x1688⟩,
      ⟨0, 5, extendPacket4 0x10890000⟩,
      ⟨0, 6, extendPacket4 0x7088⟩,
      ⟨1, 2, extendPacket4 0x1801140a⟩,
      ⟨1, 4, extendPacket4 0x1115⟩,
      ⟨1, 5, extendPacket4 0x18010000⟩,
      ⟨1, 6, extendPacket4 0x1115⟩,
      ⟨2, 3, extendPacket4 0x6010000⟩,
      ⟨2, 4, extendPacket4 0x51f⟩,
      ⟨2, 5, extendPacket4 0xa0a0000⟩,
      ⟨2, 6, extendPacket4 0x415f⟩,
      ⟨4, 5, extendPacket4 0x340000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xe00ce, extendPacket4 0x5e003e, extendPacket4 0x6180001e⟩,
      ⟨extendPacket4 0xa001c, extendPacket4 0x6c004e, extendPacket4 0x19800528⟩,
      ⟨extendPacket4 0xea000c, extendPacket4 0x40066, extendPacket4 0x78000078⟩,
      ⟨extendPacket4 0xe001f, extendPacket4 0x5e007f, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0xe0031, extendPacket4 0x5e0009, extendPacket4 0x505⟩], [
      ⟨0, 1, extendPacket4 0x6454051f⟩,
      ⟨0, 2, extendPacket4 0x415f⟩,
      ⟨0, 3, extendPacket4 0x5100019c⟩,
      ⟨0, 4, extendPacket4 0x51000483⟩,
      ⟨0, 5, extendPacket4 0x1089⟩,
      ⟨0, 6, extendPacket4 0x705e54c9⟩,
      ⟨1, 3, extendPacket4 0x2d83019c⟩,
      ⟨1, 4, extendPacket4 0x18010000⟩,
      ⟨1, 5, extendPacket4 0x31011089⟩,
      ⟨1, 6, extendPacket4 0x29001089⟩,
      ⟨2, 3, extendPacket4 0x215e⟩,
      ⟨2, 4, extendPacket4 0x8882441⟩,
      ⟨2, 5, extendPacket4 0x8880000⟩,
      ⟨2, 6, extendPacket4 0x6001⟩,
      ⟨3, 4, extendPacket4 0x34⟩,
      ⟨3, 5, extendPacket4 0x34⟩,
      ⟨3, 6, extendPacket4 0xe2216a⟩,
      ⟨4, 5, extendPacket4 0x34⟩,
      ⟨4, 6, extendPacket4 0x216a20c2⟩,
      ⟨5, 6, extendPacket4 0x21880034⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 3582 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3582 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582

namespace Levine.ChartWalshPrice.SignedPivot4_3582

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 3582 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3582
