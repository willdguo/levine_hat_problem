import Levine.ChartWalshData.SignedPivot5_3542Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 3542 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3542 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 3542 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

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

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 9 2 [0xf5012400fc00a8], 8, ![
    ⟨extendPacket4 0x1620131013100b1, extendPacket4 0x2302110111017701⟩,
    ⟨extendPacket4 0xb10162016200e2, extendPacket4 0x7701230223024502⟩,
    ⟨extendPacket4 0x80008017400f4, extendPacket4 0x7f807f803d085b08⟩,
    ⟨extendPacket4 0x100008001000100, extendPacket4 0x4404220444044404⟩,
    ⟨extendPacket4 0x9000f400900110, extendPacket4 0x22105b0822104410⟩,
    ⟨extendPacket4 0xc0009000c00140, extendPacket4 0x2320221023204520⟩,
    ⟨extendPacket4 0xa000c000a000a0, extendPacket4 0x2240232022402240⟩,
    ⟨extendPacket4 0x174012001880188, extendPacket4 0x3d08444019801980⟩], [
    ⟨16, [
      ⟨extendPacket4 0xa2006c00450053, extendPacket4 0x29003400050003, extendPacket4 0x4422061824093003⟩,
      ⟨extendPacket4 0x13201f100320045, extendPacket4 0x310041003a0005, extendPacket4 0x2222122106062409⟩,
      ⟨extendPacket4 0x1a0012200170016, extendPacket4 0x48004a005f0006, extendPacket4 0x224422224b000a0a⟩,
      ⟨extendPacket4 0x1110013003301a7, extendPacket4 0x4a004b0063000f, extendPacket4 0x1144300330032d00⟩,
      ⟨extendPacket4 0x38001b018801a1, extendPacket4 0x54004f00800011, extendPacket4 0x780048319803300⟩,
      ⟨extendPacket4 0x1c5003c01fc0053, extendPacket4 0x820054008c0003, extendPacket4 0x420902a8408c0000⟩,
      ⟨extendPacket4 0x1e000300450053, extendPacket4 0x85006300050003, extendPacket4 0x208a003300000000⟩,
      ⟨extendPacket4 0x3f006c00450053, extendPacket4 0x97003400050003, extendPacket4 0x3003000000000000⟩], [
      ⟨0, 1, extendPacket4 0x70f723a323a316f7⟩,
      ⟨0, 2, extendPacket4 0x7d507d529594ec9⟩,
      ⟨0, 3, extendPacket4 0x23a31122440865e2⟩,
      ⟨0, 4, extendPacket4 0x332a⟩,
      ⟨0, 5, extendPacket4 0x2208031510890000⟩,
      ⟨0, 6, extendPacket4 0x2208000010890000⟩,
      ⟨0, 7, extendPacket4 0x358000011220000⟩,
      ⟨1, 2, extendPacket4 0x1d2716f73e0501ab⟩,
      ⟨1, 3, extendPacket4 0x500c01ab41af0000⟩,
      ⟨1, 4, extendPacket4 0x15af031501ab0000⟩,
      ⟨1, 5, extendPacket4 0x440802be22080000⟩,
      ⟨1, 6, extendPacket4 0x175c000023a30000⟩,
      ⟨1, 7, extendPacket4 0x1c8c000000000000⟩,
      ⟨2, 3, extendPacket4 0x4c00d2f4c80⟩,
      ⟨2, 4, extendPacket4 0x1ab04c00c840000⟩,
      ⟨2, 5, extendPacket4 0x67e00000000⟩,
      ⟨2, 6, extendPacket4 0x1ab056b0c840000⟩,
      ⟨2, 7, extendPacket4 0x1ab000008880000⟩,
      ⟨3, 4, extendPacket4 0x23a340040000⟩,
      ⟨3, 5, extendPacket4 0x1ab0000040c0000⟩,
      ⟨3, 6, extendPacket4 0x1ab44080000⟩,
      ⟨3, 7, extendPacket4 0x45a3000041af0000⟩,
      ⟨4, 5, extendPacket4 0x1ab211d00000000⟩,
      ⟨4, 6, extendPacket4 0x1ab00000000⟩,
      ⟨5, 6, extendPacket4 0x2be00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x801c500310006, extendPacket4 0x400110009001e, extendPacket4 0x1980420955000a0a⟩,
      ⟨extendPacket4 0x21002f00a20013, extendPacket4 0x12001f002a002b, extendPacket4 0x1111240944222222⟩,
      ⟨extendPacket4 0x1301a100030005, extendPacket4 0x2b00210033002d, extendPacket4 0x303221133332828⟩,
      ⟨extendPacket4 0x3201a901a00006, extendPacket4 0x3900250048001e, extendPacket4 0x606441122440000⟩,
      ⟨extendPacket4 0x1101c500010006, extendPacket4 0x4200110059001e, extendPacket4 0x4141000000550000⟩,
      ⟨extendPacket4 0x8901c500310006, extendPacket4 0x5600110009001e, extendPacket4 0x891000000000000⟩,
      ⟨extendPacket4 0x13001c500310006, extendPacket4 0x5800110009001e, extendPacket4 0x4444000000000000⟩], [
      ⟨0, 1, extendPacket4 0x1ab108912fb21ea⟩,
      ⟨0, 2, extendPacket4 0x358000024762f1c⟩,
      ⟨0, 3, extendPacket4 0x7d501ab508d0000⟩,
      ⟨0, 4, extendPacket4 0x23a30000112203e2⟩,
      ⟨0, 5, extendPacket4 0x12fb0000⟩,
      ⟨0, 6, extendPacket4 0x3d90000⟩,
      ⟨0, 7, extendPacket4 0x2150000000000000⟩,
      ⟨1, 2, extendPacket4 0x1089364100000cbf⟩,
      ⟨1, 3, extendPacket4 0x45a3220864720000⟩,
      ⟨1, 4, extendPacket4 0x500c2208027201ab⟩,
      ⟨1, 5, extendPacket4 0x48d220821d101ab⟩,
      ⟨1, 6, extendPacket4 0x358000000000000⟩,
      ⟨1, 7, extendPacket4 0x4c80000000000000⟩,
      ⟨2, 3, extendPacket4 0x56b00000000⟩,
      ⟨2, 4, extendPacket4 0xbd0440826040888⟩,
      ⟨2, 5, extendPacket4 0x471d00000b6a⟩,
      ⟨2, 6, extendPacket4 0x888000023a30000⟩,
      ⟨3, 4, extendPacket4 0x2208067e0000⟩,
      ⟨3, 5, extendPacket4 0x48d000045a30000⟩,
      ⟨3, 6, extendPacket4 0x67e000000000000⟩,
      ⟨3, 7, extendPacket4 0x45a3000000000000⟩,
      ⟨4, 5, extendPacket4 0x23a302720000⟩,
      ⟨4, 6, extendPacket4 0x2f3000002720000⟩,
      ⟨4, 7, extendPacket4 0x23a3000000000000⟩,
      ⟨5, 7, extendPacket4 0x7d5000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x19003f002501f1, extendPacket4 0x46003700650021, extendPacket4 0x20c1208a21211221⟩,
      ⟨extendPacket4 0x1a8009300020003, extendPacket4 0x4c0043006a0033, extendPacket4 0x8c4112266003300⟩,
      ⟨extendPacket4 0x10201aa00140015, extendPacket4 0x610046006c0035, extendPacket4 0x2222198050282121⟩,
      ⟨extendPacket4 0x1a7003401a301f1, extendPacket4 0x8b0050007b0021, extendPacket4 0x909282805050000⟩,
      ⟨extendPacket4 0x37003f01af01f1, extendPacket4 0x930037008f0021, extendPacket4 0x3030000120c0000⟩,
      ⟨extendPacket4 0xd003f002501f1, extendPacket4 0xae003700650021, extendPacket4 0x2d000000000000⟩], [
      ⟨0, 1, extendPacket4 0x2476319403d930c8⟩,
      ⟨0, 2, extendPacket4 0x2d55139c25dd2041⟩,
      ⟨0, 3, extendPacket4 0x358000001ab0000⟩,
      ⟨0, 4, extendPacket4 0x23a302be01ab136b⟩,
      ⟨0, 5, extendPacket4 0x23a3000011220000⟩,
      ⟨0, 6, extendPacket4 0x1ab112211220000⟩,
      ⟨0, 7, extendPacket4 0x20fb000011220000⟩,
      ⟨1, 2, extendPacket4 0x888303f1c0d07d5⟩,
      ⟨1, 3, extendPacket4 0x526000065d90000⟩,
      ⟨1, 4, extendPacket4 0x1ab2b2b00000000⟩,
      ⟨1, 5, extendPacket4 0x1ab23a303d90000⟩,
      ⟨1, 6, extendPacket4 0x7d520b622080000⟩,
      ⟨1, 7, extendPacket4 0x7d500000b510000⟩,
      ⟨2, 3, extendPacket4 0x1ab000040040000⟩,
      ⟨2, 4, extendPacket4 0x88800000000⟩,
      ⟨2, 5, extendPacket4 0x52601ab040c0437⟩,
      ⟨2, 6, extendPacket4 0x923108927af0000⟩,
      ⟨2, 7, extendPacket4 0xa7b0000040c0000⟩,
      ⟨3, 4, extendPacket4 0x40c0000⟩,
      ⟨3, 5, extendPacket4 0x526000005a70000⟩,
      ⟨3, 6, extendPacket4 0x67e0000040c0000⟩,
      ⟨3, 7, extendPacket4 0x5260000040c0000⟩,
      ⟨4, 5, extendPacket4 0x2208000001ab⟩,
      ⟨4, 6, extendPacket4 0x1ab00000000⟩,
      ⟨4, 7, extendPacket4 0x23a3000000000000⟩,
      ⟨5, 6, extendPacket4 0x1ab000000000000⟩,
      ⟨5, 7, extendPacket4 0x1ab000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x290132002901a4, extendPacket4 0x1600620091003c, extendPacket4 0x89122222a801e00⟩,
      ⟨extendPacket4 0x121000b006c0011, extendPacket4 0x1a006700940041, extendPacket4 0x1111442206185500⟩,
      ⟨extendPacket4 0x1aa0024003f0007, extendPacket4 0x25007800970047, extendPacket4 0x780601834804b00⟩,
      ⟨extendPacket4 0x16002c001801a4, extendPacket4 0x81007c0098003c, extendPacket4 0x1e00061819800000⟩,
      ⟨extendPacket4 0x290132000e01a4, extendPacket4 0x160062009e003c, extendPacket4 0x1980000⟩], [
      ⟨0, 1, extendPacket4 0x1404112213504194⟩,
      ⟨0, 2, extendPacket4 0x88844081da67a36⟩,
      ⟨0, 3, extendPacket4 0x3580000112256c8⟩,
      ⟨0, 4, extendPacket4 0x22080000000056c8⟩,
      ⟨0, 5, extendPacket4 0x35800000000175c⟩,
      ⟨0, 6, extendPacket4 0x1122000014be⟩,
      ⟨0, 7, extendPacket4 0x2685000000000000⟩,
      ⟨1, 2, extendPacket4 0x48d552a040c0ac1⟩,
      ⟨1, 3, extendPacket4 0x1089220803d90000⟩,
      ⟨1, 4, extendPacket4 0x1122000021d10000⟩,
      ⟨1, 7, extendPacket4 0x1fd4000000000000⟩,
      ⟨2, 3, extendPacket4 0x440808884c80⟩,
      ⟨2, 4, extendPacket4 0xbd0440823a34c80⟩,
      ⟨2, 5, extendPacket4 0x48d031500000d14⟩,
      ⟨2, 6, extendPacket4 0x112200002a80⟩,
      ⟨2, 7, extendPacket4 0x923000000000000⟩,
      ⟨3, 4, extendPacket4 0x2f3000002720000⟩,
      ⟨4, 5, extendPacket4 0x23a300000000⟩,
      ⟨4, 7, extendPacket4 0x23a3000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2001900530111, extendPacket4 0x69008500030049, extendPacket4 0x60062a8030031144⟩,
      ⟨extendPacket4 0xa004a00160101, extendPacket4 0x6d008600060051, extendPacket4 0x180610c20a0a1111⟩,
      ⟨extendPacket4 0x1ec01a001a10001, extendPacket4 0x94008800110059, extendPacket4 0x6018224422110055⟩,
      ⟨extendPacket4 0x24003600240111, extendPacket4 0xb8009a003c0049, extendPacket4 0x1818180618180000⟩], [
      ⟨0, 1, extendPacket4 0x500c220812fb0000⟩,
      ⟨0, 2, extendPacket4 0x2b2b19aa11220000⟩,
      ⟨0, 3, extendPacket4 0x2208112211225481⟩,
      ⟨0, 4, extendPacket4 0x112212fb56c8⟩,
      ⟨0, 5, extendPacket4 0x2208000013500000⟩,
      ⟨0, 7, extendPacket4 0x2150000000000000⟩,
      ⟨1, 2, extendPacket4 0x552a2feb2b2b0000⟩,
      ⟨1, 3, extendPacket4 0x440820b603d90000⟩,
      ⟨1, 4, extendPacket4 0x500c23a300000000⟩,
      ⟨1, 5, extendPacket4 0x4408000003d90000⟩,
      ⟨1, 6, extendPacket4 0x500c000000000000⟩,
      ⟨1, 7, extendPacket4 0x535404c000000000⟩,
      ⟨2, 3, extendPacket4 0x5260c48088845a3⟩,
      ⟨2, 4, extendPacket4 0xa7b6c36295945a3⟩,
      ⟨2, 5, extendPacket4 0x8880000⟩,
      ⟨2, 6, extendPacket4 0x923000000000000⟩,
      ⟨2, 7, extendPacket4 0xa7b416300000000⟩,
      ⟨3, 4, extendPacket4 0x2f3031502720437⟩,
      ⟨3, 7, extendPacket4 0x1ab04c000000000⟩,
      ⟨4, 5, extendPacket4 0x358000003d90000⟩,
      ⟨4, 6, extendPacket4 0x249⟩,
      ⟨4, 7, extendPacket4 0x23a345a300000000⟩,
      ⟨5, 7, extendPacket4 0x48d000000000000⟩,
      ⟨6, 7, extendPacket4 0x23a3000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6a0053013201a6, extendPacket4 0xd000300320056, extendPacket4 0x1806300322224848⟩,
      ⟨extendPacket4 0x11b000800150017, extendPacket4 0x2700040035005f, extendPacket4 0x8a2330021214848⟩,
      ⟨extendPacket4 0x1c80027010101a6, extendPacket4 0x2c001b00510056, extendPacket4 0x10a4030311110000⟩,
      ⟨extendPacket4 0x6a0053002601a6, extendPacket4 0xd000300560056, extendPacket4 0x12120000⟩], [
      ⟨0, 1, extendPacket4 0x1122319413500000⟩,
      ⟨0, 2, extendPacket4 0x48d112230f36e88⟩,
      ⟨0, 3, extendPacket4 0x52601ab000003e2⟩,
      ⟨0, 4, extendPacket4 0x31502720000⟩,
      ⟨0, 5, extendPacket4 0x1ab000001ab0000⟩,
      ⟨0, 6, extendPacket4 0x1ab03e2⟩,
      ⟨1, 2, extendPacket4 0x888220823a30000⟩,
      ⟨1, 3, extendPacket4 0x1ab00000000⟩,
      ⟨1, 4, extendPacket4 0x20b621d10000⟩,
      ⟨1, 5, extendPacket4 0x1122000002720000⟩,
      ⟨1, 6, extendPacket4 0x23a30000⟩,
      ⟨2, 3, extendPacket4 0x888000000004d2b⟩,
      ⟨2, 4, extendPacket4 0x21d10000⟩,
      ⟨2, 5, extendPacket4 0xc05000002720000⟩,
      ⟨2, 6, extendPacket4 0x23a323a3⟩,
      ⟨3, 4, extendPacket4 0x23a300000000⟩,
      ⟨3, 5, extendPacket4 0x526000000000000⟩,
      ⟨3, 6, extendPacket4 0x249⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1b0018002701a5, extendPacket4 0x2f002c000f0065, extendPacket4 0x48034b0003034848⟩,
      ⟨extendPacket4 0x3a003701f10014, extendPacket4 0x3d00330021006c, extendPacket4 0x18064b0012214848⟩,
      ⟨extendPacket4 0x1af0018009301a5, extendPacket4 0x8f002c00230065, extendPacket4 0x5005000011220000⟩], [
      ⟨0, 1, extendPacket4 0x526139c32810000⟩,
      ⟨0, 2, extendPacket4 0x484021d16e88⟩,
      ⟨0, 3, extendPacket4 0x1ab03e2⟩,
      ⟨0, 4, extendPacket4 0x1ab000000000000⟩,
      ⟨0, 5, extendPacket4 0x3d90000⟩,
      ⟨0, 6, extendPacket4 0x3e2⟩,
      ⟨0, 7, extendPacket4 0x7d5000000000000⟩,
      ⟨1, 2, extendPacket4 0x535402720000⟩,
      ⟨1, 3, extendPacket4 0x526000002720000⟩,
      ⟨1, 4, extendPacket4 0x1404299500000000⟩,
      ⟨1, 5, extendPacket4 0x5481000002720000⟩,
      ⟨1, 7, extendPacket4 0x5f51000000000000⟩,
      ⟨2, 3, extendPacket4 0x484000004d2b⟩,
      ⟨2, 4, extendPacket4 0x923484000000000⟩,
      ⟨2, 6, extendPacket4 0x23a3⟩,
      ⟨3, 4, extendPacket4 0x48d23a300000000⟩,
      ⟨3, 5, extendPacket4 0x48d000000000000⟩,
      ⟨3, 6, extendPacket4 0x249⟩,
      ⟨3, 7, extendPacket4 0x526000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542
