import Levine.ChartWalshData.SignedPivot3_655Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 3 0

def packet4 : Section.Packet :=
  ⟨3, masks 7 3 [0x4e004e006f006b0062004200050063], 6, ![
    ⟨extendPacket4 0x110011001900190011001100420031, extendPacket4 0x554155412ac12ac15541554160025421⟩,
    ⟨extendPacket4 0x4200420042005c0074002400450074, extendPacket4 0x60026002600201887f6879182b497f68⟩,
    ⟨extendPacket4 0x540054005400420008000800080008, extendPacket4 0x7e087e087e0860027f807f807f807f80⟩,
    ⟨extendPacket4 0x680068006000600060001000600060, extendPacket4 0x78847884070407040704001407040704⟩,
    ⟨extendPacket4 0x200020002800280042002000200042, extendPacket4 0x16001607ee07ee06002016001606002⟩,
    ⟨extendPacket4 0x780078007000700070004200700070, extendPacket4 0x78907890071007100710600207100710⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1100110019001900110019000f0008, extendPacket4 0x10001000100010001000500070004, extendPacket4 0x144114410a410a4155000a41004b2a80⟩,
      ⟨extendPacket4 0x1600160016001e0008002c00020014, extendPacket4 0x6000600060006000400060019000a, extendPacket4 0x140a140a140a410a7f80061800662828⟩,
      ⟨extendPacket4 0x70007000f000700140004000d001c, extendPacket4 0x7000700070007000a0012001e000e, extendPacket4 0x30303030483030328282850002d02a8⟩,
      ⟨extendPacket4 0xa000a000a0014001c0015000f0008, extendPacket4 0x1a001a001a001a000e001300070004, extendPacket4 0x1e001e01860484802a8240900000000⟩,
      ⟨extendPacket4 0x1c001c001c001900110019000f0008, extendPacket4 0x1c001c001c00010001000500070004, extendPacket4 0x2a802a802a800000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x300330034a9f0ba10000240b20eb0000⟩,
      ⟨0, 2, extendPacket4 0x2f432f43421722bf564a0f4121360528⟩,
      ⟨0, 3, extendPacket4 0x1d481d480ee828ca0348000021360528⟩,
      ⟨0, 4, extendPacket4 0x14001400ad428ca0000054920e20000⟩,
      ⟨1, 2, extendPacket4 0xe1d0e1d023d00a929fe0f3c21362c9f⟩,
      ⟨1, 3, extendPacket4 0x8880888000000a923c2000029df26a2⟩,
      ⟨1, 4, extendPacket4 0x610061006100c80000095c20eb0000⟩,
      ⟨2, 3, extendPacket4 0x16881688102860010888000009340888⟩,
      ⟨2, 4, extendPacket4 0x2690269102860010000000000610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2c002c000900090019000800050013, extendPacket4 0x2400240029002900050004001a0019, extendPacket4 0x6180618005500552a800780002d3003⟩,
      ⟨extendPacket4 0x600060006000e00150001000a001b, extendPacket4 0x2e002e002e002e00230009001d001d, extendPacket4 0x1e001e00001e001e2828050500664803⟩,
      ⟨extendPacket4 0x1a001a00030004001d000900170004, extendPacket4 0x320032003300320027000d002b0022, extendPacket4 0x198019800033007802a80285004b7800⟩,
      ⟨extendPacket4 0xc000c000c00030019000800050013, extendPacket4 0x3400340034003500050004001a0019, extendPacket4 0x1980198007800330000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x5280528421723c200000da020eb5916⟩,
      ⟨0, 2, extendPacket4 0x192019206060202303480e8921364117⟩,
      ⟨0, 3, extendPacket4 0x1c081c08227721f70000052801b55002⟩,
      ⟨0, 4, extendPacket4 0x14141414227720eb0000000020e27088⟩,
      ⟨0, 5, extendPacket4 0x348000020835002⟩,
      ⟨1, 2, extendPacket4 0xa140a14202b213f29fe053421362802⟩,
      ⟨1, 3, extendPacket4 0x88808882216029c0000000009342802⟩,
      ⟨1, 4, extendPacket4 0x202b00a90000000020eb0914⟩,
      ⟨1, 5, extendPacket4 0x23c2000020eb2802⟩,
      ⟨2, 3, extendPacket4 0xa800a80023d213f0000029c09340000⟩,
      ⟨2, 4, extendPacket4 0x4090409023d20230000000000612116⟩,
      ⟨2, 5, extendPacket4 0x888000000000000⟩,
      ⟨3, 4, extendPacket4 0x8880888000000000000000000000000⟩,
      ⟨4, 5, extendPacket4 0x940094000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x100010013000d0005001800070007, extendPacket4 0x290029001b001b000b000c00030013, extendPacket4 0x14411441212110a4002d07804b00004b⟩,
      ⟨extendPacket4 0x1700170005000a000d000c0008000f, extendPacket4 0x2f002f001d001c000f001600040017, extendPacket4 0x4b004b212110a4002d07804b00004b⟩,
      ⟨extendPacket4 0xb000b0013000d0005001800070007, extendPacket4 0x330033001b001b000b000c00030013, extendPacket4 0x4830483000000000000000000000000⟩,
      ⟨extendPacket4 0x1d001d0013000d0005001800070007, extendPacket4 0x350035001b001b000b000c00030013, extendPacket4 0x10891089000000000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x4680468625d0380000004e06ba06500⟩,
      ⟨0, 2, extendPacket4 0x48624862666100000301000060010501⟩,
      ⟨0, 3, extendPacket4 0x4c0a4c0a0e28011c0348052800000000⟩,
      ⟨0, 4, extendPacket4 0x50025002000010200000140800006028⟩,
      ⟨1, 2, extendPacket4 0x401f401f000001b5002802802b22245f⟩,
      ⟨1, 3, extendPacket4 0x408b408b0329023508c1000000000000⟩,
      ⟨1, 4, extendPacket4 0x401f401f0061102000001141000061b4⟩,
      ⟨2, 3, extendPacket4 0x108910890b00011c0915028000000000⟩,
      ⟨2, 4, extendPacket4 0x4090409006110200000028000002116⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2a002a001f0013000400140018000c, extendPacket4 0xa000a002f001d0022001a002c0026, extendPacket4 0x18061806240903030078282834800780⟩,
      ⟨extendPacket4 0x1b001b00150017000c0005001f0018, extendPacket4 0x1b001b0035002f0026001b002f002c, extendPacket4 0x8a208a2240903030078282834800780⟩,
      ⟨extendPacket4 0xd000d001f0013000400140018000c, extendPacket4 0x1d001d002f001d0022001a002c0026, extendPacket4 0x10a410a4000000000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x30623062600121f7000029ca61b40000⟩,
      ⟨0, 2, extendPacket4 0x30623062427660600348000015a10528⟩,
      ⟨0, 3, extendPacket4 0x81c081c2e0300000000000000000528⟩,
      ⟨0, 4, extendPacket4 0x500250022417629d0000112000000000⟩,
      ⟨0, 5, extendPacket4 0x23a30348000000000000⟩,
      ⟨1, 2, extendPacket4 0x43c202300280000549604b4⟩,
      ⟨1, 3, extendPacket4 0x940094000000000000000000000ba1⟩,
      ⟨1, 4, extendPacket4 0x407e407e000001d40000114100000000⟩,
      ⟨1, 5, extendPacket4 0x38008c1000000000000⟩,
      ⟨2, 3, extendPacket4 0x9400940e2800000000000000000888⟩,
      ⟨2, 4, extendPacket4 0x610061045d20420000000000000000⟩,
      ⟨2, 5, extendPacket4 0x20230915000000000000⟩,
      ⟨3, 4, extendPacket4 0x81c081c000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 655 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 655 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 655 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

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

end Levine.ChartWalshPrice.SignedPivot3_655
