import Levine.ChartWalshData.SignedPivot4_1269Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1269 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1269 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1269 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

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

end Levine.ChartWalshPrice.SignedPivot4_1269


namespace Levine.ChartWalshPrice.SignedPivot4_1269

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x61006100610061006c00a7002800e3], 7, ![
    ⟨extendPacket3 0xf200f200f200f20039003100390031, extendPacket3 0x42024202420242022a8155012a815501⟩,
    ⟨extendPacket3 0x6400640064006400f2007200fa0064, extendPacket3 0x7e087e087e087e08420260123d827e08⟩,
    ⟨extendPacket3 0x8000800080008006c0008006c0008, extendPacket3 0x7f807f807f807f8001887f8001887f80⟩,
    ⟨extendPacket3 0x100010001000100010001000100010, extendPacket3 0x40004000400040004000400040004⟩,
    ⟨extendPacket3 0x3100310031003100800064008000f2, extendPacket3 0x550155015501550122107e0822104202⟩,
    ⟨extendPacket3 0x8000800080008000480040004000c0, extendPacket3 0x221022102210221079a0062006202430⟩,
    ⟨extendPacket3 0xe000e000e000e000a800a000a800a0, extendPacket3 0x24602460246024605dc022405dc02240⟩], [
    ⟨16, [
      ⟨extendPacket3 0x310031003100310039002100b90021, extendPacket3 0x100010001000100001000900110009, extendPacket3 0x55005500550055002a80050508910505⟩,
      ⟨extendPacket3 0x3900390039003900a9001800160029, extendPacket3 0x140014001400140019000c0016000d, extendPacket3 0x2a802a802a802a800891078012120285⟩,
      ⟨extendPacket3 0x21002100210021000e002900830022, extendPacket3 0x18001800180018001e000d00230038, extendPacket3 0x5050505050505052112028511220606⟩,
      ⟨extendPacket3 0x29002900290029002a0006002c002a, extendPacket3 0x1c001c001c001c003a001a0024003c, extendPacket3 0x2850285028502851980001e02a80186⟩,
      ⟨extendPacket3 0x60006000600060026000e00150021, extendPacket3 0x2b002b002b002b004e001e00250009, extendPacket3 0x1e1e1e1e1e1e1e1e1e00001e09090000⟩,
      ⟨extendPacket3 0xe000e000e000e001f002100b90021, extendPacket3 0x2f002f002f002f004f000900110009, extendPacket3 0x1e001e001e001e0483000000000000⟩,
      ⟨extendPacket3 0x120012001200120039002100b90021, extendPacket3 0x410041004100410001000900110009, extendPacket3 0x66006600660066000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x7e017e017e017e016053000013f22212⟩,
      ⟨0, 2, extendPacket3 0x6330633063306332031018109090181⟩,
      ⟨0, 3, extendPacket3 0x2aaa000000000000⟩,
      ⟨0, 4, extendPacket3 0x21307c00ab90518⟩,
      ⟨0, 5, extendPacket3 0x6ac800000ab934c8⟩,
      ⟨0, 6, extendPacket3 0x42114211421142110c21000000000000⟩,
      ⟨1, 2, extendPacket3 0x2d182d182d182d180000001211c30000⟩,
      ⟨1, 3, extendPacket3 0x18011801180118010000000000000000⟩,
      ⟨1, 4, extendPacket3 0x7f807f807f807f800213000012730000⟩,
      ⟨1, 5, extendPacket3 0x18011801180118010000000012731243⟩,
      ⟨1, 6, extendPacket3 0x24112411241124110213000000000000⟩,
      ⟨2, 3, extendPacket3 0x1810181018101810000000000000000⟩,
      ⟨2, 4, extendPacket3 0x63306330633063302130528023102ca⟩,
      ⟨2, 5, extendPacket3 0x6330633063306331980000002310181⟩,
      ⟨4, 5, extendPacket3 0x3242000000000000⟩,
      ⟨5, 6, extendPacket3 0x1089000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x200020002000200b9003100a90031, extendPacket3 0x490049004900490011000100190001, extendPacket3 0x6600660066006600891550008915500⟩,
      ⟨extendPacket3 0xa000a000a000a001e003900060008, extendPacket3 0x4d004d004d004d00160005001e0004, extendPacket3 0x1e001e001e001e021122a8012121e00⟩,
      ⟨extendPacket3 0x2300230023002300830022002a0007, extendPacket3 0x510051005100510023002a003a0053, extendPacket3 0x3030303030303031122660019804b00⟩,
      ⟨extendPacket3 0x2b002b002b002b0024001500170031, extendPacket3 0x5500550055005500240031004f0001, extendPacket3 0x4830483048304832828090903030000⟩,
      ⟨extendPacket3 0x2000200020002001d001d00a90031, extendPacket3 0x490049004900490025003500190001, extendPacket3 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket3 0x4211421142114211222205280bf34982⟩,
      ⟨0, 2, extendPacket3 0x31b031b031b031b090974610bf31410⟩,
      ⟨0, 3, extendPacket3 0x52800000000⟩,
      ⟨0, 4, extendPacket3 0x43904390439043900a9b13e0023143c0⟩,
      ⟨0, 5, extendPacket3 0x861110808880000⟩,
      ⟨0, 6, extendPacket3 0x23a30518⟩,
      ⟨1, 2, extendPacket3 0x6330633063306330213632819800a42⟩,
      ⟨1, 3, extendPacket3 0x6330633063306330000604100000000⟩,
      ⟨1, 4, extendPacket3 0x442244224422442202130000037b2850⟩,
      ⟨1, 5, extendPacket3 0x1273604111080000⟩,
      ⟨1, 6, extendPacket3 0x21920c11⟩,
      ⟨2, 3, extendPacket3 0x1810181018101810000036900000000⟩,
      ⟨2, 4, extendPacket3 0x1810181018101810392088802310000⟩,
      ⟨2, 5, extendPacket3 0x11e10ec900000000⟩,
      ⟨2, 6, extendPacket3 0x600060006000600000000000000000⟩,
      ⟨4, 5, extendPacket3 0x22cb000000000000⟩,
      ⟨4, 6, extendPacket3 0x6299⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2700270027002700130008002e0039, extendPacket3 0x33003300330033003b0004004e0005, extendPacket3 0x90909090909090903030780410a2a80⟩,
      ⟨extendPacket3 0x2f002f002f002f0028002700110018, extendPacket3 0x37003700370037005000130051000c, extendPacket3 0x10891089108910890780030305501e00⟩,
      ⟨extendPacket3 0x1a001a001a001a002b002f0012000f, extendPacket3 0x450045004500450063001700620057, extendPacket3 0x19801980198019800483048344223480⟩,
      ⟨extendPacket3 0x270027002700270013000800040039, extendPacket3 0x33003300330033003b000400740005, extendPacket3 0x780000⟩], [
      ⟨0, 1, extendPacket3 0x20d864e800005d92⟩,
      ⟨0, 2, extendPacket3 0x678100000000⟩,
      ⟨0, 3, extendPacket3 0xe9000000001410⟩,
      ⟨0, 4, extendPacket3 0x22cb000002fa57d0⟩,
      ⟨0, 5, extendPacket3 0x20d8000006980000⟩,
      ⟨0, 6, extendPacket3 0x25190000014a551a⟩,
      ⟨1, 2, extendPacket3 0x888088808880888018143e2014a0181⟩,
      ⟨1, 3, extendPacket3 0x2130000014a0a42⟩,
      ⟨1, 4, extendPacket3 0x19801980198019802222000005284241⟩,
      ⟨1, 5, extendPacket3 0x18011801180118010000000004620000⟩,
      ⟨1, 6, extendPacket3 0x180118011801180106ba000000002212⟩,
      ⟨2, 3, extendPacket3 0x181000000cb0000⟩,
      ⟨2, 4, extendPacket3 0x181018101810181000007c002fa0181⟩,
      ⟨2, 5, extendPacket3 0x1810181018101810181000002fa0000⟩,
      ⟨2, 6, extendPacket3 0x1810181018101810181000040400181⟩,
      ⟨3, 6, extendPacket3 0x408b0000⟩,
      ⟨4, 5, extendPacket3 0x22cb000002310000⟩,
      ⟨4, 6, extendPacket3 0x4a9000000006299⟩,
      ⟨5, 6, extendPacket3 0x2498000040400000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x80008000800080027002a00130026, extendPacket3 0x40004000400040017002e003b005a, extendPacket3 0x1e001e001e001e004209198003031e00⟩,
      ⟨extendPacket3 0x16001600160016000d000500280060, extendPacket3 0x23002300230023002d003900500060, extendPacket3 0x1e001e001e001e004209090907800660⟩,
      ⟨extendPacket3 0x80008000800080027000d002b0004, extendPacket3 0x40004000400040017003d00630062, extendPacket3 0x108904831860⟩], [
      ⟨0, 1, extendPacket3 0x3c103c103c103c102031110800000000⟩,
      ⟨0, 2, extendPacket3 0x9e00be100000000⟩,
      ⟨0, 3, extendPacket3 0xe9000002311410⟩,
      ⟨0, 4, extendPacket3 0xe913e000cb1410⟩,
      ⟨0, 5, extendPacket3 0x62a962a962a962a90181000006980000⟩,
      ⟨0, 6, extendPacket3 0x23a34412⟩,
      ⟨1, 2, extendPacket3 0x1e321e321e321e3200e9088800000000⟩,
      ⟨1, 3, extendPacket3 0x42710000014a0a42⟩,
      ⟨1, 4, extendPacket3 0x6240000004622850⟩,
      ⟨1, 5, extendPacket3 0x5c235c235c235c234298000007191e62⟩,
      ⟨1, 6, extendPacket3 0x21920653⟩,
      ⟨2, 3, extendPacket3 0xe9000000000000⟩,
      ⟨2, 4, extendPacket3 0xe9088800000000⟩,
      ⟨2, 5, extendPacket3 0x888000000000000⟩,
      ⟨4, 6, extendPacket3 0x6299⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1800180018001800030016002f0017, extendPacket3 0xc000c000c000c003300120017005b, extendPacket3 0x61806180618061803003121224090303⟩,
      ⟨extendPacket3 0x1e001e001e001e000f00030005001f, extendPacket3 0x2700270027002700470023002d005f, extendPacket3 0x61806180618061803003121224090483⟩,
      ⟨extendPacket3 0x1800180018001800030016002f000c, extendPacket3 0xc000c000c000c0033001200170066, extendPacket3 0x780⟩], [
      ⟨0, 1, extendPacket3 0x42114211421142116240001201812212⟩,
      ⟨0, 2, extendPacket3 0x1810181018101812a43000009c20181⟩,
      ⟨0, 3, extendPacket3 0x42114211421142110000000020130000⟩,
      ⟨0, 4, extendPacket3 0x22cb142000cb0518⟩,
      ⟨0, 5, extendPacket3 0x62a962a962a962a963c116c8201334c8⟩,
      ⟨0, 6, extendPacket3 0x23a3000000000000⟩,
      ⟨1, 2, extendPacket3 0x1810181018101810213000008880000⟩,
      ⟨1, 3, extendPacket3 0x22222222222222220000000004a90653⟩,
      ⟨1, 4, extendPacket3 0x2222001226400000⟩,
      ⟨1, 5, extendPacket3 0x22222222222222220213001206981243⟩,
      ⟨1, 6, extendPacket3 0x213000000000000⟩,
      ⟨2, 3, extendPacket3 0x1810181018101810000000000cb0181⟩,
      ⟨2, 4, extendPacket3 0x64100cb02ca⟩,
      ⟨2, 5, extendPacket3 0x1810181018101811801064100cb0181⟩,
      ⟨4, 5, extendPacket3 0x1089000000000000⟩,
      ⟨5, 6, extendPacket3 0x1089000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x40004000400040012001e00030003, extendPacket3 0x620062006200620062001600330031, extendPacket3 0x780078007800780660409203030033⟩,
      ⟨extendPacket3 0xc000c000c000c0060000b0007000b, extendPacket3 0x660066006600660070002700470035, extendPacket3 0x780078007800780660409203030033⟩], [
      ⟨0, 1, extendPacket3 0x66006600660066004298001226404412⟩,
      ⟨0, 2, extendPacket3 0x528052805280528000002e80bf30653⟩,
      ⟨0, 4, extendPacket3 0x4390439043904390222243e222e943c0⟩,
      ⟨0, 5, extendPacket3 0x62a962a962a962a96240410a06530000⟩,
      ⟨0, 6, extendPacket3 0x23a30000⟩,
      ⟨1, 2, extendPacket3 0x31b031b031b031b0000000009c20653⟩,
      ⟨1, 4, extendPacket3 0x43904390439043900000001223a34241⟩,
      ⟨1, 5, extendPacket3 0x442244224422442200e90012014a0000⟩,
      ⟨1, 6, extendPacket3 0x440000021920000⟩,
      ⟨2, 4, extendPacket3 0x1810000034b⟩,
      ⟨2, 5, extendPacket3 0x6330633063306330000018100000030⟩,
      ⟨2, 6, extendPacket3 0x600060006000600000000000000000⟩,
      ⟨4, 5, extendPacket3 0x2222000000000000⟩,
      ⟨4, 6, extendPacket3 0x440000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x140014001400140002001300020013, extendPacket3 0x6a006a006a006a006a002b006a0039, extendPacket3 0x780078007800780660003360600033⟩,
      ⟨extendPacket3 0x1c001c001c001c000c001b0014001b, extendPacket3 0x6e006e006e006e0074002f007c003d, extendPacket3 0x780078007800780660003360600033⟩], [
      ⟨0, 1, extendPacket3 0x66006600660066004298000000004412⟩,
      ⟨0, 2, extendPacket3 0x5280528052805280a72064122220653⟩,
      ⟨0, 3, extendPacket3 0x2fa000000000000⟩,
      ⟨0, 4, extendPacket3 0x439043904390439022220000000043c0⟩,
      ⟨0, 5, extendPacket3 0x62a962a962a962a9624007c000000000⟩,
      ⟨1, 2, extendPacket3 0x31b031b031b031b0000001200000653⟩,
      ⟨1, 4, extendPacket3 0x43904390439043900000000026404241⟩,
      ⟨1, 5, extendPacket3 0x442244224422442200e9000002310000⟩,
      ⟨1, 6, extendPacket3 0x440000040400000⟩,
      ⟨2, 4, extendPacket3 0x34b⟩,
      ⟨2, 5, extendPacket3 0x6330633063306330861052802310030⟩,
      ⟨2, 6, extendPacket3 0x600060006000600440000040400000⟩,
      ⟨3, 5, extendPacket3 0xe9000000000000⟩,
      ⟨3, 6, extendPacket3 0x440000000000000⟩,
      ⟨4, 5, extendPacket3 0x2222000004620000⟩,
      ⟨4, 6, extendPacket3 0x440000040400000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1269
