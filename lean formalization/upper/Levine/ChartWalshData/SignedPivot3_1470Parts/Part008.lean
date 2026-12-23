import Levine.ChartWalshData.SignedPivot3_1470Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 3 0

def packet4 : Section.Packet :=
  ⟨3, masks 7 3 [0x1200120012005e001c001e0052005c], 6, ![
    ⟨extendPacket4 0x210021002100710019001900710071, extendPacket4 0x50515051505148012a812a8148014801⟩,
    ⟨extendPacket4 0x40004000400420042002a00540022, extendPacket4 0x7878787878787e627e621ce260286362⟩,
    ⟨extendPacket4 0x680068006800340054005400080034, extendPacket4 0x6280628062807d28602860287f807d28⟩,
    ⟨extendPacket4 0x120012001200200040004000420020, extendPacket4 0x6632663266320504180418047e620504⟩,
    ⟨extendPacket4 0x400040004000500038003800200050, extendPacket4 0x18041804180418507ad07ad005041850⟩,
    ⟨extendPacket4 0x600060006000680060006000500068, extendPacket4 0x1d001d001d0062801d001d0018506280⟩], [
    ⟨16, [
      ⟨extendPacket4 0x21002100210021000d000d00250002, extendPacket4 0x1000100010011000d000d0003000a, extendPacket4 0x50505050505050504209002d28280066⟩,
      ⟨extendPacket4 0x2500250025000a0021000b00080003, extendPacket4 0x300030003002a0011001300040013, extendPacket4 0x2828282828280066505000332d000033⟩,
      ⟨extendPacket4 0x800080008000d0076000600050001, extendPacket4 0x2400240024002d0026001e00130019, extendPacket4 0x78007800780050050348001e05280055⟩,
      ⟨extendPacket4 0x100010001000b0003000d00250002, extendPacket4 0x310031003100330033000d0003000a, extendPacket4 0x550055005500331111000000000000⟩,
      ⟨extendPacket4 0x5000500050021000d000d00250002, extendPacket4 0x33003300330011000d000d0003000a, extendPacket4 0x2d002d002d00000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x7117711771170ab3093d182b6892096f⟩,
      ⟨0, 2, extendPacket4 0x1116111611164187023900b94d1a0000⟩,
      ⟨0, 3, extendPacket4 0x5500550055041870213118500004185⟩,
      ⟨0, 4, extendPacket4 0x18481848184808490241091700000000⟩,
      ⟨0, 5, extendPacket4 0x54d654d654d64a120917000000000000⟩,
      ⟨1, 2, extendPacket4 0x6916691669161414475900eb65030c15⟩,
      ⟨1, 3, extendPacket4 0x550055005501446403009ae000044ff⟩,
      ⟨1, 4, extendPacket4 0x113c113c113c58f247590000002a0176⟩,
      ⟨1, 5, extendPacket4 0x2cae2cae2cae18011a38000000000000⟩,
      ⟨2, 3, extendPacket4 0x424002a000000000000⟩,
      ⟨2, 4, extendPacket4 0x7805020000⟩,
      ⟨2, 5, extendPacket4 0x528000000000000⟩,
      ⟨3, 4, extendPacket4 0x9170000015c⟩,
      ⟨4, 5, extendPacket4 0x520550000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x4000400040007000f004a000d000f, extendPacket4 0x20002000200070007002200170027, extendPacket4 0x7800780078004b244201e050281089⟩,
      ⟨extendPacket4 0x9000900090001000200070004000d, extendPacket4 0x15001500150019000a00270022002d, extendPacket4 0x550055005500552442094250281089⟩,
      ⟨extendPacket4 0xd000d000d0006000f000a000d000f, extendPacket4 0x1700170017001e0007002a00170027, extendPacket4 0x2d002d002d001e000008a200000000⟩], [
      ⟨0, 1, extendPacket4 0x1879187918790863057a1446208a4209⟩,
      ⟨0, 2, extendPacket4 0x5200520052093d2222098478000000⟩,
      ⟨0, 3, extendPacket4 0x917220818920078408b⟩,
      ⟨0, 4, extendPacket4 0x18481848184840d90000000048180000⟩,
      ⟨0, 5, extendPacket4 0x502484a4a10⟩,
      ⟨1, 2, extendPacket4 0x2a002a002a0c15074305c3002a1018⟩,
      ⟨1, 3, extendPacket4 0xc470743002a00004209⟩,
      ⟨1, 4, extendPacket4 0x113c113c113c40f300000000002a0000⟩,
      ⟨1, 5, extendPacket4 0x2a40a1⟩,
      ⟨2, 3, extendPacket4 0x40e0000000000001018⟩,
      ⟨2, 4, extendPacket4 0x780000000018010000⟩,
      ⟨2, 5, extendPacket4 0x50218010833⟩,
      ⟨3, 5, extendPacket4 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x6c006c006c0063007a0021004a0019, extendPacket4 0x600060006001300120011000c0021, extendPacket4 0x7800780078003304b0505001e02a80⟩,
      ⟨extendPacket4 0x4d004d004d0064000c00460021004a, extendPacket4 0x70007000700140034001600210022, extendPacket4 0x40a140a140a1007807800618505001e0⟩,
      ⟨extendPacket4 0x5f005f005f007000010001000c0067, extendPacket4 0xf000f000f00180039003900260007, extendPacket4 0x483048304831414411414410660004b⟩,
      ⟨extendPacket4 0x44004400440077000e007300010072, extendPacket4 0x1200120012001f003e000b00310012, extendPacket4 0x601860186018001e6006222211442222⟩,
      ⟨extendPacket4 0x5200520052002a0042001400090015, extendPacket4 0x180018001800220002000c00350015, extendPacket4 0x6060606060610c22222282820940909⟩,
      ⟨extendPacket4 0x7300730073005b007a002700420019, extendPacket4 0x190019001900230012000f00080021, extendPacket4 0x22442244224404830000480366000000⟩], [
      ⟨0, 1, extendPacket4 0x49e449e449e406a66240160520a02b1f⟩,
      ⟨0, 2, extendPacket4 0x225a225a225a010c098622b101844892⟩,
      ⟨0, 3, extendPacket4 0x54b054b054b010c290c1a1048600000⟩,
      ⟨0, 4, extendPacket4 0x49ce49ce49ce408b225a02114818084b⟩,
      ⟨0, 5, extendPacket4 0xa992b8e0093484a4892⟩,
      ⟨1, 2, extendPacket4 0x601a601a601a057a621265ba242649ce⟩,
      ⟨1, 3, extendPacket4 0x5020502050211160c471d5122700000⟩,
      ⟨1, 4, extendPacket4 0x1b001b001b54cd00bb021160012306⟩,
      ⟨1, 5, extendPacket4 0x1c5d0c4714d520a063f5⟩,
      ⟨2, 3, extendPacket4 0x259325932593040e0917401807f80000⟩,
      ⟨2, 4, extendPacket4 0x40181985002a⟩,
      ⟨2, 5, extendPacket4 0x502000007d20000⟩,
      ⟨3, 4, extendPacket4 0x5020502050200000052000000000000⟩,
      ⟨3, 5, extendPacket4 0x502000008c10000⟩,
      ⟨4, 5, extendPacket4 0x52000000520000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x7600760076007a0019006700790045, extendPacket4 0x2a002a002a00320001000700050005, extendPacket4 0x3480348034804b02a80004b07802121⟩,
      ⟨extendPacket4 0x2c002c002c000c00590012002d0016, extendPacket4 0x160016001600340009001200070006, extendPacket4 0x2d002d002d001980285222252800a0a⟩,
      ⟨extendPacket4 0x770077007700420014007500160014, extendPacket4 0x1b001b001b0002000c0015000a000c, extendPacket4 0x140a140a140a222228280078140a2828⟩,
      ⟨extendPacket4 0x450045004500450075005f001e0047, extendPacket4 0x2300230023000500150017000e000f, extendPacket4 0x240924092409240900780483410a0303⟩,
      ⟨extendPacket4 0x2d002d002d00130061007800790045, extendPacket4 0x2700270027000b0019001800050005, extendPacket4 0x10891089108903030055209400000000⟩,
      ⟨extendPacket4 0x7200720072007a0019005200790045, extendPacket4 0x280028002800320001001a00050005, extendPacket4 0x21122112211200000000060600000000⟩], [
      ⟨0, 1, extendPacket4 0x693c693c693c647700783d3068922a3b⟩,
      ⟨0, 2, extendPacket4 0x51cf51cf51cf093d290c00007d020000⟩,
      ⟨0, 3, extendPacket4 0x143e143e143e081b208a3a9a48180819⟩,
      ⟨0, 4, extendPacket4 0x18481848184848c20945009300000000⟩,
      ⟨0, 5, extendPacket4 0x1446144614464a120000000000000000⟩,
      ⟨1, 2, extendPacket4 0x601a601a601a2a41000005e94f98040c⟩,
      ⟨1, 3, extendPacket4 0xc470c470c470f9b02410c470000270a⟩,
      ⟨1, 4, extendPacket4 0x1b001b001b4cb4000000eb00000000⟩,
      ⟨1, 5, extendPacket4 0x519051905194cb40000000000000000⟩,
      ⟨2, 3, extendPacket4 0x2208220822080502002a00001d03002a⟩,
      ⟨2, 4, extendPacket4 0x28202820282015e0078007800000000⟩,
      ⟨2, 5, extendPacket4 0x28202820282038e0000000000000000⟩,
      ⟨3, 4, extendPacket4 0x5020502050200000917005200000000⟩,
      ⟨3, 5, extendPacket4 0xc0e0c0e0c0e00000000000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x7a007a007a0076005b001900740046, extendPacket4 0xc000c000c00060003000100120016, extendPacket4 0x4b004b004b0034804832a80210c0618⟩,
      ⟨extendPacket4 0x490049004900510056000c007c0065, extendPacket4 0x5000500050009000e00340016000d, extendPacket4 0x2211221122110505060602a8120c002d⟩,
      ⟨extendPacket4 0x120012001200620078002a00130052, extendPacket4 0x800080008000a001800020019001a, extendPacket4 0x2222222222220066209408a233000606⟩,
      ⟨extendPacket4 0x5b005b005b00650023007e00740023, extendPacket4 0xd000d000d000d001b00060012001b, extendPacket4 0x48304830483002d2211208a00000033⟩,
      ⟨extendPacket4 0x7a007a007a0056005b001900740046, extendPacket4 0xc000c000c000e0003000100120016, extendPacket4 0x6060000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x20a020a020a0045c2c0e2924000041d7⟩,
      ⟨0, 2, extendPacket4 0x28202820282093d0b0422227b06408b⟩,
      ⟨0, 3, extendPacket4 0x533053305330000009100004818010e⟩,
      ⟨0, 4, extendPacket4 0x48c20b950282481840d9⟩,
      ⟨0, 5, extendPacket4 0x28200000000⟩,
      ⟨1, 2, extendPacket4 0x3100310031002a0502002a531f467d⟩,
      ⟨1, 3, extendPacket4 0x7f80c470000600106dc⟩,
      ⟨1, 4, extendPacket4 0x40a10091000040a14185⟩,
      ⟨2, 3, extendPacket4 0x2213221322130528091700001e05040c⟩,
      ⟨2, 4, extendPacket4 0x8630000002a0c150078⟩,
      ⟨2, 5, extendPacket4 0x2a00000000⟩,
      ⟨3, 4, extendPacket4 0x94500000528015c⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xc000c000c0043004d004d005c0021, extendPacket4 0x2600260026001b0005000500060011, extendPacket4 0x78007800780033420902a807805050⟩,
      ⟨extendPacket4 0x610061006100440016005900470070, extendPacket4 0x1100110011001c00060009001b0018, extendPacket4 0x550055005560180a0a028503031144⟩,
      ⟨extendPacket4 0x6500650065002d001b006c001b0066, extendPacket4 0x13001300130025000b0014001d001e, extendPacket4 0x2d002d002d40a1480300780483001e⟩,
      ⟨extendPacket4 0xc000c000c001e004d0061005c0017, extendPacket4 0x26002600260026000500190006001f, extendPacket4 0x208a000000550000410a⟩], [
      ⟨0, 1, extendPacket4 0x1879187918790863132f11446001010e⟩,
      ⟨0, 2, extendPacket4 0x52005200520831093d02a867811018⟩,
      ⟨0, 3, extendPacket4 0x408b18011a1000000000⟩,
      ⟨0, 4, extendPacket4 0x18481848184840d90000091700000052⟩,
      ⟨0, 5, extendPacket4 0x5200520052408b0000000000000000⟩,
      ⟨1, 2, extendPacket4 0x2a002a002a002a401a000046a548c0⟩,
      ⟨1, 3, extendPacket4 0x208a401a00c102824185⟩,
      ⟨1, 4, extendPacket4 0x113c113c113c28bb0000000000000819⟩,
      ⟨1, 5, extendPacket4 0x2a002a002a208a0000000000000000⟩,
      ⟨2, 3, extendPacket4 0x2a0000000007aa1116⟩,
      ⟨2, 4, extendPacket4 0x81b0000007807800052⟩,
      ⟨2, 5, extendPacket4 0x2a0000000000000000⟩,
      ⟨3, 4, extendPacket4 0x91700000052⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x16001600160014004f002c0067000c, extendPacket4 0xa000a000a000c000f001c000b0034, extendPacket4 0xa0a0a0a0a0a2828004b02a8004b02a8⟩,
      ⟨extendPacket4 0x7e007e007e002700630053006f000e, extendPacket4 0xe000e000e000f00130023000f003e, extendPacket4 0x208a208a208a0a0a00330303004b208a⟩,
      ⟨extendPacket4 0x28002800280012006c001e00670022, extendPacket4 0x1400140014001200140026000b0002, extendPacket4 0x2a802a802a8022220078208a00002222⟩,
      ⟨extendPacket4 0x16001600160014004f00130067000c, extendPacket4 0xa000a000a000c000f002b000b0034, extendPacket4 0x212100000000⟩], [
      ⟨0, 1, extendPacket4 0x18301830183002fa02d0028268924a10⟩,
      ⟨0, 2, extendPacket4 0x2a0239222260010000⟩,
      ⟨0, 3, extendPacket4 0x780078007800000213229b00000000⟩,
      ⟨0, 4, extendPacket4 0x181a181a181a48c20213028200000000⟩,
      ⟨0, 5, extendPacket4 0x28200004a10⟩,
      ⟨1, 2, extendPacket4 0xb8e0b8e0b8e2a6b026b002a48182a3b⟩,
      ⟨1, 3, extendPacket4 0x29d429d429d42222026b052800002222⟩,
      ⟨1, 4, extendPacket4 0x389038903890628302fa000000002222⟩,
      ⟨1, 5, extendPacket4 0x6283⟩,
      ⟨2, 3, extendPacket4 0x282028202820000002a002a0052002a⟩,
      ⟨2, 4, extendPacket4 0x2820282028208630078002a00000000⟩,
      ⟨2, 5, extendPacket4 0x2a00000833⟩,
      ⟨3, 5, extendPacket4 0x50200000282⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1b001b001b0015002e004b00620053, extendPacket4 0x1d001d001d00150016001b00180003, extendPacket4 0x483048304830909208a048300660303⟩,
      ⟨extendPacket4 0x1f001f001f00260077001f006a0051, extendPacket4 0x1f001f001f0016001f001f001c0009, extendPacket4 0x483048304830a0a140a300300660505⟩,
      ⟨extendPacket4 0x1b001b001b00570079007900620073, extendPacket4 0x1d001d001d0017002100210018000b, extendPacket4 0x3033480348000000606⟩], [
      ⟨0, 1, extendPacket4 0x6001600160010ab3381a3ab000000819⟩,
      ⟨0, 2, extendPacket4 0x601a601a601a002a208a203300000000⟩,
      ⟨0, 3, extendPacket4 0x1a1238180000408b⟩,
      ⟨0, 4, extendPacket4 0x208a208a48180000⟩,
      ⟨0, 5, extendPacket4 0x208a208a00000000⟩,
      ⟨1, 2, extendPacket4 0x409040904090010c1414111600000c15⟩,
      ⟨1, 3, extendPacket4 0x5020502050200001f3a1d9000004307⟩,
      ⟨1, 4, extendPacket4 0x1485160540a10000⟩,
      ⟨1, 5, extendPacket4 0x1414141400000000⟩,
      ⟨2, 3, extendPacket4 0x2a0000057a0000⟩,
      ⟨2, 4, extendPacket4 0xc150000⟩,
      ⟨3, 4, extendPacket4 0x5280000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 1470 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1470 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 1470 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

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

end Levine.ChartWalshPrice.SignedPivot3_1470
