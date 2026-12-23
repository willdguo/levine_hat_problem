import Levine.ChartWalshData.SignedPivot3_807Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x56005600560056003b003c00650063], 6, ![
    ⟨extendPacket2 0x510051005100510051001900620051, extendPacket2 0x414141414141414141412ac171624141⟩,
    ⟨extendPacket2 0x620062006200620034002a00510074, extendPacket2 0x71627162716271627b681ae241416f68⟩,
    ⟨extendPacket2 0x80008000800080062007c00080008, extendPacket2 0x7f807f807f807f80716210e87f807f80⟩,
    ⟨extendPacket2 0x200020002000200068006800600060, extendPacket2 0x3040304030403046884688417041704⟩,
    ⟨extendPacket2 0x340034003400340030003000340022, extendPacket2 0x7b687b687b687b68031003107b686562⟩,
    ⟨extendPacket2 0x700070007000700040004000700070, extendPacket2 0x17101710171017101400140017101710⟩], [
    ⟨16, [
      ⟨extendPacket2 0x510051005100510033003300080051, extendPacket2 0x10001000100010005000300040001, extendPacket2 0x41414141414141413003300366004141⟩,
      ⟨extendPacket2 0x28002800280028000900410012001c, extendPacket2 0xc000c000c000c001900190021000e, extendPacket2 0x34803480348034802ad5411422220528⟩,
      ⟨extendPacket2 0x7000700070007000e002400210022, extendPacket2 0x13001300130013001e001c00220010, extendPacket2 0x348034803480348001e181844114422⟩,
      ⟨extendPacket2 0x2f002f002f002f0011000e00430007, extendPacket2 0x1f001f001f001f0021001e00230013, extendPacket2 0x1089108910891089144160060033004b⟩,
      ⟨extendPacket2 0x210021002100210025001700080051, extendPacket2 0x210021002100210023001f00040001, extendPacket2 0x44114411441144110c21090900000000⟩,
      ⟨extendPacket2 0x12001200120012001c003300080051, extendPacket2 0x22002200220022002a000300040001, extendPacket2 0x222222222222222202a8000000000000⟩,
      ⟨extendPacket2 0x430043004300430033003300080051, extendPacket2 0x230023002300230005000300040001, extendPacket2 0x330033003300330000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x109a109a109a109a4a313ebe503f019f⟩,
      ⟨0, 2, extendPacket2 0x4db04db04db04db011b202f60010000⟩,
      ⟨0, 3, extendPacket2 0x4b004b004b004b488760c500000000⟩,
      ⟨0, 4, extendPacket2 0x1b501b501b501b5011b225d0000408b⟩,
      ⟨0, 5, extendPacket2 0x438843884388438800000000629d0000⟩,
      ⟨1, 2, extendPacket2 0x20c120c120c120c1140a140a140a052b⟩,
      ⟨1, 3, extendPacket2 0x307130713071307148e674cf0000052b⟩,
      ⟨1, 4, extendPacket2 0x10d110d110d110d1225d1742000004ff⟩,
      ⟨1, 5, extendPacket2 0x21152115211521151659000000000000⟩,
      ⟨2, 3, extendPacket2 0x140a140a140a140a200e400400000000⟩,
      ⟨2, 4, extendPacket2 0x29c029c029c029c011b011000000000⟩,
      ⟨2, 5, extendPacket2 0x60c060c060c060c0000000006080000⟩,
      ⟨3, 4, extendPacket2 0x2a002a002a002a0888000000000000⟩,
      ⟨3, 5, extendPacket2 0x888000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x3300330033003300510056001a0025, extendPacket2 0x30003000300030001000600250003, extendPacket2 0x300330033003300341410a0a08a22828⟩,
      ⟨extendPacket2 0x560056005600560056004f00290008, extendPacket2 0x120012001200120006000700260004, extendPacket2 0xa0a0a0a0a0a0a0a0a0a208a08917800⟩,
      ⟨extendPacket2 0xf000f000f000f00070014004b0014, extendPacket2 0x170017001700170007000c0027000a, extendPacket2 0x10891089108910890303282800335028⟩,
      ⟨extendPacket2 0x14001400140014000d000d001a0025, extendPacket2 0x18001800180018000b000d00250003, extendPacket2 0x2828282828282828502802a800000000⟩,
      ⟨extendPacket2 0x1c001c001c001c00040056001a0025, extendPacket2 0x1c001c001c001c0012000600250003, extendPacket2 0x2a802a802a802a81860000000000000⟩], [
      ⟨0, 1, extendPacket2 0x215e215e215e215e5f6b0a3e112b693c⟩,
      ⟨0, 2, extendPacket2 0x2d702d702d702d7011b00000bc0425c⟩,
      ⟨0, 3, extendPacket2 0x34803480348034848482a5a00004388⟩,
      ⟨0, 4, extendPacket2 0x4b004b004b004b0000000000000000⟩,
      ⟨0, 5, extendPacket2 0x29c0000⟩,
      ⟨1, 2, extendPacket2 0x19ec19ec19ec19ec080c000019c23942⟩,
      ⟨1, 3, extendPacket2 0x20c120c120c120c1146b20c10000002a⟩,
      ⟨1, 4, extendPacket2 0x32c732c732c732c71c67000000000000⟩,
      ⟨2, 3, extendPacket2 0xb8b0b8b0b8b0b8b000000000000110b⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x80008000800080022002700020045, extendPacket2 0x40004000400040024000f0009000b, extendPacket2 0x6180618061806180606048480066002d⟩,
      ⟨extendPacket2 0x130013001300130016003c000a004d, extendPacket2 0xb000b000b000b00260024000d000f, extendPacket2 0x21212121212121211e0004c80066002d⟩,
      ⟨extendPacket2 0x1b001b001b001b0047002500020045, extendPacket2 0xf000f000f000f002700250009000b, extendPacket2 0x40a140a140a140a148480c2100000000⟩,
      ⟨extendPacket2 0x80008000800080028001b00020045, extendPacket2 0x40004000400040028002b0009000b, extendPacket2 0x348040a100000000⟩,
      ⟨extendPacket2 0x8000800080008004d002700020045, extendPacket2 0x4000400040004002b000f0009000b, extendPacket2 0x2a8000000000000⟩], [
      ⟨0, 1, extendPacket2 0x710471047104710442763c6900000000⟩,
      ⟨0, 2, extendPacket2 0x13991399139913990000023903620303⟩,
      ⟨0, 3, extendPacket2 0x4388438843884388088808c323890348⟩,
      ⟨0, 5, extendPacket2 0x1c8200000000⟩,
      ⟨1, 2, extendPacket2 0x20a020a020a020a0223c02390000002a⟩,
      ⟨1, 3, extendPacket2 0x301030103010301022b820a0000008c3⟩,
      ⟨1, 5, extendPacket2 0x1420006100000000⟩,
      ⟨2, 3, extendPacket2 0x109a109a109a109a0000408b21150917⟩,
      ⟨2, 5, extendPacket2 0x1420002a00000000⟩,
      ⟨3, 5, extendPacket2 0x140a408b00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x42004200420042002f00190005002d, extendPacket2 0xa000a000a000a002f0001001a0007, extendPacket2 0x6600660066006624092a80002d1089⟩,
      ⟨extendPacket2 0x4a004a004a004a0021002a000d000f, extendPacket2 0xe000e000e000e00310002001e0017, extendPacket2 0x66006600660066441108a2002d1089⟩,
      ⟨extendPacket2 0x42004200420042004400420005002d, extendPacket2 0xa000a000a000a0032000a001a0007, extendPacket2 0x6018222200000000⟩], [
      ⟨0, 1, extendPacket2 0x617b0a14000002b6⟩,
      ⟨0, 2, extendPacket2 0x3480348034803480061000003480348⟩,
      ⟨0, 3, extendPacket2 0x348034803480348004b22d223890000⟩,
      ⟨0, 4, extendPacket2 0x11b0000000001b5⟩,
      ⟨1, 2, extendPacket2 0x2a002a002a002a1c4d0000004b0061⟩,
      ⟨1, 3, extendPacket2 0x10d110d110d110d1146b20eb00000000⟩,
      ⟨1, 4, extendPacket2 0x351f00000000029c⟩,
      ⟨1, 5, extendPacket2 0x1420000000000000⟩,
      ⟨2, 3, extendPacket2 0x11051105110511052828000021150000⟩,
      ⟨2, 4, extendPacket2 0x2a13bd⟩,
      ⟨2, 5, extendPacket2 0x1420000000000000⟩,
      ⟨3, 5, extendPacket2 0x140a000000000000⟩,
      ⟨4, 5, extendPacket2 0x140a000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x45004500450045000a002900230042, extendPacket2 0x19001900190019000c0011002b0018, extendPacket2 0x2d002d002d002d1122089100330066⟩,
      ⟨extendPacket2 0x4d004d004d004d0003001a002b004a, extendPacket2 0x1d001d001d001d00150012002f001c, extendPacket2 0x2d002d002d002d1122198000330066⟩,
      ⟨extendPacket2 0x45004500450045000a000300230042, extendPacket2 0x19001900190019000c0013002b0018, extendPacket2 0x111100000000⟩], [
      ⟨0, 1, extendPacket2 0x16121e9100000000⟩,
      ⟨0, 2, extendPacket2 0x303030303030303002a000003620348⟩,
      ⟨0, 3, extendPacket2 0x3480348034803480150000000000348⟩,
      ⟨0, 4, extendPacket2 0x348034800000000⟩,
      ⟨0, 5, extendPacket2 0x23890000⟩,
      ⟨1, 2, extendPacket2 0x4b0000⟩,
      ⟨1, 3, extendPacket2 0x10d110d110d110d114410000000008c3⟩,
      ⟨1, 4, extendPacket2 0x1441025800000000⟩,
      ⟨2, 3, extendPacket2 0x1105110511051105002a000000000917⟩,
      ⟨2, 4, extendPacket2 0x2a002a002a002a002a00000000002a⟩,
      ⟨2, 5, extendPacket2 0x21150000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 807 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 807 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 807 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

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

end Levine.ChartWalshPrice.SignedPivot3_807
