import Levine.ChartWalshData.SignedPivot4_1289Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1289 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1289 ledger0.rates packet4 = true)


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
def block4 : Section.Block 4 1289 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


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
theorem paid4 : Section.Scores.paid block4 = true :=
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
def extendPacket5 := widen 8 3 0

def packet5 : Section.Packet :=
  ⟨3, masks 8 3 [0x1e001e001e001e009c001200250023], 7, ![
    ⟨extendPacket5 0x390039003900390039002100520031, extendPacket5 0x2a812a812a812a812a81550560425501⟩,
    ⟨extendPacket5 0xf200f200f200f200f20064003100c4, extendPacket5 0x180218021802180218027e0855010648⟩,
    ⟨extendPacket5 0x6c006c006c006c006c000800080008, extendPacket5 0x18801880188018801887f807f807f80⟩,
    ⟨extendPacket5 0x18001800180018001800f200100010, extendPacket5 0x7f847f847f847f847f84180200040004⟩,
    ⟨extendPacket5 0x8000800080008000880080006400f2, extendPacket5 0x7810781078107810079078107e081802⟩,
    ⟨extendPacket5 0x400040004000400040004000400040, extendPacket5 0x6200620062006200620062006200620⟩,
    ⟨extendPacket5 0xa000a000a000a000a800a000800080, extendPacket5 0x784078407840784007c0784078107810⟩], [
    ⟨16, [
      ⟨extendPacket5 0x390039003900390021002100210021, extendPacket5 0x100010001000100090001000a0009, extendPacket5 0x2a802a802a802a800505050505050505⟩,
      ⟨extendPacket5 0x180018001800180088002900290029, extendPacket5 0x800080008000800100005000e000d, extendPacket5 0x19801980198019800780280502850285⟩,
      ⟨extendPacket5 0x1e001e001e001e000e00e400260026, extendPacket5 0x16001600160016001e00120019001a, extendPacket5 0x208a208a208a208a001e061806060606⟩,
      ⟨extendPacket5 0x27002700270027002c0024002e002e, extendPacket5 0x1700170017001700240022001d001e, extendPacket5 0x30303030303030302a8282801860186⟩,
      ⟨extendPacket5 0xd000d000d000d0003001300210021, extendPacket5 0x2d002d002d002d00330039000a0009, extendPacket5 0x10891089108910890033033000000000⟩], [
      ⟨0, 1, extendPacket5 0x32ab32ab32ab32ab0aaf3c7064a80000⟩,
      ⟨0, 2, extendPacket5 0x290e290e290e290e0986000543b21f81⟩,
      ⟨0, 3, extendPacket5 0x18011801180118010807052800000000⟩,
      ⟨0, 4, extendPacket5 0x32ab32ab32ab32ab00dd115a00001980⟩,
      ⟨0, 5, extendPacket5 0x8570857085708570c7313f200000000⟩,
      ⟨1, 2, extendPacket5 0x190d190d190d190d08da280267810780⟩,
      ⟨1, 3, extendPacket5 0x807247100000000⟩,
      ⟨1, 4, extendPacket5 0x16da00000601⟩,
      ⟨1, 5, extendPacket5 0x18011801180118010a7232ab00000000⟩,
      ⟨2, 3, extendPacket5 0x329032903290329015c000000000000⟩,
      ⟨2, 4, extendPacket5 0x10c010c010c010c015c000007801093⟩,
      ⟨2, 5, extendPacket5 0x8d008d008d008d02a8000000000000⟩,
      ⟨3, 4, extendPacket5 0x47420d800000000⟩,
      ⟨3, 5, extendPacket5 0x2a800000000⟩,
      ⟨4, 5, extendPacket5 0x2750a7200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2a002a002a002a0018008000020008, extendPacket5 0x3a003a003a003a0008001000290004, extendPacket5 0x1860186018601860780780000661980⟩,
      ⟨extendPacket5 0x260026002600260016001e000a0025, extendPacket5 0x4e004e004e004e0016001e002d006b, extendPacket5 0xa0a0a0a0a0a0a0a0a0a618000660909⟩,
      ⟨extendPacket5 0x19001900190019002f00010005002d, extendPacket5 0x5100510051005100170051003a006f, extendPacket5 0xa410a410a410a4104831111002d1089⟩,
      ⟨extendPacket5 0x4c004c004c004c00150009000d0008, extendPacket5 0x5400540054005400250055003e0004, extendPacket5 0x19801980198019809090891002d0000⟩,
      ⟨extendPacket5 0x10001000100010018008000020008, extendPacket5 0x590059005900590008001000290004, extendPacket5 0x550055005500550000000000000000⟩], [
      ⟨0, 1, extendPacket5 0x1a241a241a241a240aaf447000001692⟩,
      ⟨0, 2, extendPacket5 0x9d609d609d609d602a845f100421f81⟩,
      ⟨0, 3, extendPacket5 0x1ba51ba51ba51ba50780447000001112⟩,
      ⟨0, 4, extendPacket5 0xa720a720a720a720aaf198000000000⟩,
      ⟨0, 5, extendPacket5 0x8da08da08da08da0807000000001112⟩,
      ⟨1, 2, extendPacket5 0x95b095b095b095b00dd25f006010dba⟩,
      ⟨1, 3, extendPacket5 0x8d008d008d008d04a9247100000000⟩,
      ⟨1, 4, extendPacket5 0x28022802280228020000180107800000⟩,
      ⟨1, 5, extendPacket5 0x8570857085708570000000000000000⟩,
      ⟨1, 6, extendPacket5 0x28022802280228020000180100000000⟩,
      ⟨2, 3, extendPacket5 0x3290329032903290780018100000892⟩,
      ⟨2, 4, extendPacket5 0x8da08da08da08da02a8095b05280000⟩,
      ⟨2, 5, extendPacket5 0x181018101810181015c000000000892⟩,
      ⟨2, 6, extendPacket5 0x1810181018101810000018100001980⟩,
      ⟨3, 4, extendPacket5 0x8da08da08da08da04a9000000000000⟩,
      ⟨3, 5, extendPacket5 0x8d008d008d008d0000000000000000⟩,
      ⟨3, 6, extendPacket5 0x8570857085708570000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x800080008000800062000800080007, extendPacket5 0x10001000100010001a000400040013, extendPacket5 0x7800780078007800600619800780004b⟩,
      ⟨extendPacket5 0x12001200120012002e00050023000f, extendPacket5 0x62006200620062004e002300230017, extendPacket5 0x2222222222222222208a09090303004b⟩,
      ⟨extendPacket5 0x2b002b002b002b004c000d002b0007, extendPacket5 0x630063006300630054002700270013, extendPacket5 0x48034803480348030198108904830000⟩,
      ⟨extendPacket5 0xc000c000c000c0001000800080007, extendPacket5 0x740074007400740059000400040013, extendPacket5 0x2a802a802a802a84114000000000000⟩,
      ⟨extendPacket5 0x2d002d002d002d0062000800080007, extendPacket5 0x7d007d007d007d001a000400040013, extendPacket5 0x10891089108910890000000000000000⟩], [
      ⟨0, 1, extendPacket5 0x288f288f288f288f0000198064a80000⟩,
      ⟨0, 2, extendPacket5 0xaff0aff0aff0aff2bf6018143b21801⟩,
      ⟨0, 3, extendPacket5 0x48034803480348034004000000000000⟩,
      ⟨0, 4, extendPacket5 0x300330033003300320d8000000001980⟩,
      ⟨0, 5, extendPacket5 0x20d820d820d820d80000000000000000⟩,
      ⟨0, 6, extendPacket5 0x28022802280228022802000000000000⟩,
      ⟨1, 2, extendPacket5 0x180118011801180108da08da67810048⟩,
      ⟨1, 3, extendPacket5 0x58d858d858d858d84004000000000000⟩,
      ⟨1, 4, extendPacket5 0x807000000000000⟩,
      ⟨1, 5, extendPacket5 0x1a241a241a241a240000180100000000⟩,
      ⟨1, 6, extendPacket5 0x18011801180118010807000000000000⟩,
      ⟨2, 3, extendPacket5 0x2a802a802a802a80329000000000000⟩,
      ⟨2, 4, extendPacket5 0xdd000000001112⟩,
      ⟨2, 5, extendPacket5 0x2250225022502250000018107800000⟩,
      ⟨3, 4, extendPacket5 0x480348034803480308da000000000000⟩,
      ⟨3, 5, extendPacket5 0x40d940d940d940d90000000000000000⟩,
      ⟨3, 6, extendPacket5 0x48034803480348034004000000000000⟩,
      ⟨4, 5, extendPacket5 0x2250225022502250000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2100210021002100e4001600180017, extendPacket5 0x90009000900090014001a000c001b, extendPacket5 0x505050505050505061806181980004b⟩,
      ⟨extendPacket5 0x600060006000600a8002c0015001f, extendPacket5 0x1e001e001e001e004000260032001f, extendPacket5 0x1e001e001e001e078002a80909004b⟩,
      ⟨extendPacket5 0x2c002c002c002c00e8001b001d0017, extendPacket5 0x240024002400240060003d0036001b, extendPacket5 0x52805280528052801e004b010890000⟩,
      ⟨extendPacket5 0xb000b000b000b000c001600180017, extendPacket5 0x330033003300330074001a000c001b, extendPacket5 0x330033003300330078000000000000⟩], [
      ⟨0, 1, extendPacket5 0xaff0aff0aff0aff00000a7200000000⟩,
      ⟨0, 2, extendPacket5 0x3f402a800001801⟩,
      ⟨0, 3, extendPacket5 0x70d070d070d070d0528052800000000⟩,
      ⟨0, 4, extendPacket5 0xaff0aff0aff0aff000008da00001980⟩,
      ⟨0, 5, extendPacket5 0x22502250225022506dc147200000000⟩,
      ⟨0, 6, extendPacket5 0x2a8000000000000⟩,
      ⟨1, 2, extendPacket5 0x8da08da08da08da00000edb0bb10048⟩,
      ⟨1, 3, extendPacket5 0x857085708570857000004a911180000⟩,
      ⟨1, 4, extendPacket5 0x8da13b00000⟩,
      ⟨1, 5, extendPacket5 0xa720a720a720a7200001aa911180000⟩,
      ⟨2, 3, extendPacket5 0x70d070d070d070d0601018108980000⟩,
      ⟨2, 4, extendPacket5 0x8da08da08da08da000008da08981112⟩,
      ⟨2, 5, extendPacket5 0x3290329032903290329000008980000⟩,
      ⟨2, 6, extendPacket5 0xdd000000000000⟩,
      ⟨3, 4, extendPacket5 0x85708570857085704a9000000000000⟩,
      ⟨3, 5, extendPacket5 0x601060106010601000002a800000000⟩,
      ⟨3, 6, extendPacket5 0x4a9000000000000⟩,
      ⟨4, 5, extendPacket5 0xa720a720a720a7202750a7200000000⟩,
      ⟨4, 6, extendPacket5 0xdd000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xf400f400f400f4000d002800070003, extendPacket5 0x1c001c001c001c002d005400130071, extendPacket5 0x61806180618061802851980004b0033⟩,
      ⟨extendPacket5 0x1500150015001500220025000f000b, extendPacket5 0x25002500250025003a007300170075, extendPacket5 0x52805280528052806060909004b0033⟩,
      ⟨extendPacket5 0x13001300130013001b002d00070003, extendPacket5 0x3b003b003b003b003b007700130071, extendPacket5 0x3300330033003300483108900000000⟩], [
      ⟨0, 1, extendPacket5 0x20d820d820d820d81273198000000000⟩,
      ⟨0, 2, extendPacket5 0xb7e0b7e0b7e0b7e0181018100420601⟩,
      ⟨0, 3, extendPacket5 0x115a115a115a115a152e000000000000⟩,
      ⟨0, 4, extendPacket5 0x12fe12fe12fe12fe0aaf000000001980⟩,
      ⟨0, 5, extendPacket5 0xe560e560e560e560000000000000780⟩,
      ⟨0, 6, extendPacket5 0x1980⟩,
      ⟨1, 2, extendPacket5 0x181018101810181000008da06010601⟩,
      ⟨1, 3, extendPacket5 0xdd000000000000⟩,
      ⟨1, 4, extendPacket5 0x20552055205520550000000007800000⟩,
      ⟨1, 5, extendPacket5 0x2250225022502250000180100000601⟩,
      ⟨2, 3, extendPacket5 0x3290329032903290275000000000000⟩,
      ⟨2, 4, extendPacket5 0x95b095b095b095b0000000005281112⟩,
      ⟨2, 5, extendPacket5 0x2a802a802a802a80000018100000329⟩,
      ⟨2, 6, extendPacket5 0x1112⟩,
      ⟨3, 4, extendPacket5 0x4a904a904a904a90807000000000000⟩,
      ⟨3, 5, extendPacket5 0x4a904a904a904a90000000000000000⟩,
      ⟨4, 5, extendPacket5 0xa720a720a720a720000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x7000700070007000f001700170013, extendPacket5 0x470047004700470047004b001b0079, extendPacket5 0x4b004b004b004b004b004b004b0033⟩,
      ⟨extendPacket5 0x1f001f001f001f0017001f001f001b, extendPacket5 0x4f004f004f004f004f004f001f007d, extendPacket5 0x4b004b004b004b004b004b004b0033⟩], [
      ⟨0, 1, extendPacket5 0x188c188c188c188c18dc078000000000⟩,
      ⟨0, 2, extendPacket5 0x3a403a403a403a403f4060100420601⟩,
      ⟨0, 3, extendPacket5 0x1810181018101811801198000000000⟩,
      ⟨0, 4, extendPacket5 0x1980⟩,
      ⟨0, 5, extendPacket5 0x780⟩,
      ⟨0, 6, extendPacket5 0x188c188c188c188c0986198000001980⟩,
      ⟨1, 2, extendPacket5 0x52806010601⟩,
      ⟨1, 3, extendPacket5 0x8da08da08da08da08da180100000000⟩,
      ⟨1, 4, extendPacket5 0x7800000⟩,
      ⟨1, 5, extendPacket5 0x601⟩,
      ⟨1, 6, extendPacket5 0x180100000000⟩,
      ⟨2, 3, extendPacket5 0x2a802a802a802a802a8095b00000000⟩,
      ⟨2, 4, extendPacket5 0x5281112⟩,
      ⟨2, 5, extendPacket5 0x329⟩,
      ⟨2, 6, extendPacket5 0x95b00001112⟩,
      ⟨3, 6, extendPacket5 0x8da08da08da08da08da000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xf800f800f800f80039008800120039, extendPacket5 0x680068006800680001001400210005, extendPacket5 0x1e001e001e001e02a80078024422a80⟩,
      ⟨extendPacket5 0xa000a000a000a001900a000630018, extendPacket5 0x6a006a006a006a005100400003000c, extendPacket5 0x10c210c210c210c22850780024421980⟩,
      ⟨extendPacket5 0x14001400140014001a001200120004, extendPacket5 0x7c007c007c007c0062006800210062, extendPacket5 0x282828282828282808a2660000003048⟩,
      ⟨extendPacket5 0xcb00cb00cb00cb00230045001200f5, extendPacket5 0x30003000300030063000300210003, extendPacket5 0x30033003300330030303090900000348⟩,
      ⟨extendPacket5 0x550055005500550014004d00120039, extendPacket5 0x5000500050005007c000700210005, extendPacket5 0x9090909090909090078108900000000⟩,
      ⟨extendPacket5 0xf800f800f800f80055008800120039, extendPacket5 0x680068006800680005001400210005, extendPacket5 0x909000000000000⟩], [
      ⟨0, 1, extendPacket5 0x300330033003300308070df2004216da⟩,
      ⟨0, 2, extendPacket5 0x2159215921592159095b15f300002f82⟩,
      ⟨0, 3, extendPacket5 0x28022802280228020780447000001112⟩,
      ⟨0, 4, extendPacket5 0x2aaa2aaa2aaa2aaa2270000000000000⟩,
      ⟨0, 5, extendPacket5 0x28022802280228020edb500260431112⟩,
      ⟨0, 6, extendPacket5 0x28022802280228022a77000000000000⟩,
      ⟨1, 2, extendPacket5 0x18102a822322710⟩,
      ⟨1, 3, extendPacket5 0x10db10db10db10db0000227000000000⟩,
      ⟨1, 4, extendPacket5 0x60100000000⟩,
      ⟨1, 5, extendPacket5 0x105610561056105602753602469a0048⟩,
      ⟨1, 6, extendPacket5 0x105610561056105600001e0000000048⟩,
      ⟨2, 3, extendPacket5 0x32903290329032902a8000000000892⟩,
      ⟨2, 4, extendPacket5 0x8d008d008d008d00dd018100000000⟩,
      ⟨2, 5, extendPacket5 0x3290329032903290329000000002111⟩,
      ⟨2, 6, extendPacket5 0x10c010c010c010c015c000000003003⟩,
      ⟨3, 4, extendPacket5 0x8da000000000000⟩,
      ⟨3, 5, extendPacket5 0x2a8000000000000⟩,
      ⟨3, 6, extendPacket5 0x8da000000000000⟩,
      ⟨4, 5, extendPacket5 0x2250225022502250275000000000000⟩,
      ⟨5, 6, extendPacket5 0xdd000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289
