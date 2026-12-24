import Levine.ChartWalshData.SignedPivot4_4152Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4152 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4152 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4152 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x670067005300720052006600610073], 7, ![
    ⟨extendPacket2 0xd100d1009100d100d1009100620091, extendPacket2 0xc410c4112410c410c41124178021241⟩,
    ⟨extendPacket2 0x220022007400340074002200740034, extendPacket2 0x66026602660878086608660266087808⟩,
    ⟨extendPacket2 0x880088008800880088008800880088, extendPacket2 0x38803880388038803880388038803880⟩,
    ⟨extendPacket2 0x600060006200220062006000600022, extendPacket2 0x1e641e647802660278021e641e646602⟩,
    ⟨extendPacket2 0x340034002000300020003400d10030, extendPacket2 0x7808780800640070006478080c410070⟩,
    ⟨extendPacket2 0x700070007000600070007000700060, extendPacket2 0x1e701e701e701e641e701e701e701e64⟩,
    ⟨extendPacket2 0x800080008000800080008000800080, extendPacket2 0x47004700470047004700470047004700⟩], [
    ⟨16, [
      ⟨extendPacket2 0x22002200b100220059002200590034, extendPacket2 0x20002001100080005000200140002, extendPacket2 0x660066001221660020c1660020c17800⟩,
      ⟨extendPacket2 0x5900590054001600f100f1005b00a1, extendPacket2 0x500050012000a00110009001d0011, extendPacket2 0x1441144124240a0a0c210c2102851221⟩,
      ⟨extendPacket2 0x340034005b00e10054005400120004, extendPacket2 0x100010001d00110012001800210012, extendPacket2 0x7800780002850c212424224422222828⟩,
      ⟨extendPacket2 0x16001600e10012000d00520004001d, extendPacket2 0x120012002100180017002200220017, extendPacket2 0xa0a0a0a0c212222002d483000784209⟩,
      ⟨extendPacket2 0x60006000400540004000900060034, extendPacket2 0x3a003a002200220022002d002b0002, extendPacket2 0x1e001e2828422400780055001e0000⟩,
      ⟨extendPacket2 0x5f005f001d000d005d002200590034, extendPacket2 0x3f003f002700270027000200140002, extendPacket2 0x5500551089002d0891000000000000⟩], [
      ⟨0, 1, extendPacket2 0x2d552d553019088d284c259c208a725f⟩,
      ⟨0, 2, extendPacket2 0x2d002d003300050700552843499d0307⟩,
      ⟨0, 3, extendPacket2 0xddf0ddf1b4d08d8000013be08c2258c⟩,
      ⟨0, 4, extendPacket2 0x1d431d430034050708c6000000550000⟩,
      ⟨0, 5, extendPacket2 0xddf0ddf052c0507051913df00340532⟩,
      ⟨1, 2, extendPacket2 0x4998410a208a00006917410a⟩,
      ⟨1, 3, extendPacket2 0x52305230000410a000025a80bde0000⟩,
      ⟨1, 4, extendPacket2 0x6781678125a62807208a2b01239679e0⟩,
      ⟨1, 5, extendPacket2 0x523052325a6410a052d421d23a20000⟩,
      ⟨2, 3, extendPacket2 0x3400345199440d000018350bde0000⟩,
      ⟨2, 4, extendPacket2 0x1801180110a700000034000000000000⟩,
      ⟨2, 5, extendPacket2 0x34003410a700340893183500000000⟩,
      ⟨3, 4, extendPacket2 0x8a908a9005503670000005500550000⟩,
      ⟨3, 5, extendPacket2 0x6010000003400550000⟩,
      ⟨4, 5, extendPacket2 0x8a908a9000000000061000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x54005400120059001b003400b10019, extendPacket2 0x18001800280005001d001000180005, extendPacket2 0x44444444424220c14422780012210a41⟩,
      ⟨extendPacket2 0xd000d000b00040012001f000a0016, extendPacket2 0x1d001d002d00120028003f004d000a, extendPacket2 0x285028548032850442220c110a40a0a⟩,
      ⟨extendPacket2 0x5100510050005d001b0011001c000f, extendPacket2 0x41004100300017001d0041004e000f, extendPacket2 0x414141410a140891000041410780004b⟩,
      ⟨extendPacket2 0x80008005f0059001b000800530019, extendPacket2 0x440044003f0005001d004400590005, extendPacket2 0x7800780005500000000198005050000⟩], [
      ⟨0, 1, extendPacket2 0x4ad44ad444473053444652d5060113df⟩,
      ⟨0, 2, extendPacket2 0x158b158b18541d06054c3bc9519c1b06⟩,
      ⟨0, 3, extendPacket2 0xddf0ddf138a000008c613eb006113df⟩,
      ⟨0, 4, extendPacket2 0x1d431d4313df005508f21b4330490000⟩,
      ⟨0, 5, extendPacket2 0x518000008c613eb00000000⟩,
      ⟨0, 6, extendPacket2 0xddf0ddf00000000000013df33000000⟩,
      ⟨1, 2, extendPacket2 0x421c421c00006180000079814c80590b⟩,
      ⟨1, 3, extendPacket2 0x4249424900000000000023a908c21801⟩,
      ⟨1, 4, extendPacket2 0x4a814a810034280744724a8125c20000⟩,
      ⟨1, 5, extendPacket2 0x340000442723a900000000⟩,
      ⟨1, 6, extendPacket2 0x421c421c000000000000421d23960000⟩,
      ⟨2, 3, extendPacket2 0x89d089d590b440d410a10a90034410a⟩,
      ⟨2, 4, extendPacket2 0x49974997183508d80061499600000000⟩,
      ⟨2, 5, extendPacket2 0x340000000010a900000000⟩,
      ⟨2, 6, extendPacket2 0xb8b0b8b0000000000000b8b031c0000⟩,
      ⟨3, 4, extendPacket2 0x34000008f2000000340000⟩,
      ⟨3, 5, extendPacket2 0x34000008a7000000000000⟩,
      ⟨3, 6, extendPacket2 0x610000⟩,
      ⟨4, 5, extendPacket2 0x61000000000000⟩,
      ⟨4, 6, extendPacket2 0x3490000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb100b100190050005000190016000b, extendPacket2 0x9000900050030003000050003001d, extendPacket2 0x122112210a410a140a140a410a0a4830⟩,
      ⟨extendPacket2 0x1d001d001600090009001600020054, extendPacket2 0x350035000a00350035001200090022, extendPacket2 0x108910890a0a0a140a140a0a22224224⟩,
      ⟨extendPacket2 0x3c003c000f00500050000f00140050, extendPacket2 0x540054000f003000300017000a0030, extendPacket2 0x7800780004b00000000004b28280a14⟩,
      ⟨extendPacket2 0x5000500190050005000190016000b, extendPacket2 0x59005900050030003000050003001d, extendPacket2 0x5280528000000000000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x13df3006239213df208a51d2⟩,
      ⟨0, 2, extendPacket2 0x10c910c91b181d062d001b1600001b06⟩,
      ⟨0, 3, extendPacket2 0x523052313df238c0000000008a30000⟩,
      ⟨0, 4, extendPacket2 0x1d431d4300000034003413df000013be⟩,
      ⟨0, 5, extendPacket2 0x8a908a9000000340034000000000000⟩,
      ⟨0, 6, extendPacket2 0x3160316000000000000000000000000⟩,
      ⟨1, 2, extendPacket2 0x441d441d590b00000601590b00001801⟩,
      ⟨1, 3, extendPacket2 0x3284a81⟩,
      ⟨1, 4, extendPacket2 0x60106010000000000000000000051e6⟩,
      ⟨1, 5, extendPacket2 0x4986⟩,
      ⟨2, 3, extendPacket2 0x18601860590b0601000000000000420d⟩,
      ⟨2, 4, extendPacket2 0x590b590b000000340034590b00000034⟩,
      ⟨2, 5, extendPacket2 0x10a810a8000000340034000000000000⟩,
      ⟨2, 6, extendPacket2 0xb8b0b8b000000000000000000000000⟩,
      ⟨3, 4, extendPacket2 0x8c808c8000000000000000000000034⟩,
      ⟨3, 6, extendPacket2 0x3220322000000000000000000000000⟩,
      ⟨4, 5, extendPacket2 0x8a908a9000000000000000000000034⟩,
      ⟨4, 6, extendPacket2 0x89d089d000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b001b0011001b0016005b005d005b, extendPacket2 0xf000f0041002d000a000f0036002d, extendPacket2 0x4803480355000483140a02854c800285⟩,
      ⟨extendPacket2 0x5200520008001f001f005d005f005f, extendPacket2 0x2200220044003f003f0035003f003f, extendPacket2 0x4830483055000483140a08912a800285⟩,
      ⟨extendPacket2 0xb000b0011001b001600060008005b, extendPacket2 0x2700270041002d000a003a0044002d, extendPacket2 0x3300330000000000000a1466000000⟩], [
      ⟨0, 1, extendPacket2 0x6180618061801801054c005561801b53⟩,
      ⟨0, 2, extendPacket2 0x2d002d0033001d061d180000499d1b06⟩,
      ⟨0, 3, extendPacket2 0x8a908a90000000008c6005500000000⟩,
      ⟨0, 4, extendPacket2 0x88d00001b436180108d⟩,
      ⟨0, 5, extendPacket2 0x89d089d00000000000013df61800000⟩,
      ⟨0, 6, extendPacket2 0x518000000000000629c0000⟩,
      ⟨1, 2, extendPacket2 0x441d441d44124987410a4a8142165187⟩,
      ⟨1, 3, extendPacket2 0x410a410a000005070000006123c30000⟩,
      ⟨1, 4, extendPacket2 0x578000006541860⟩,
      ⟨1, 5, extendPacket2 0x410a410a00000000052d003406010034⟩,
      ⟨1, 6, extendPacket2 0x6010000⟩,
      ⟨2, 3, extendPacket2 0x440d410a089c0b8b420d⟩,
      ⟨2, 4, extendPacket2 0x88d180151970000088c⟩,
      ⟨2, 5, extendPacket2 0x340034000000001801109d00000000⟩,
      ⟨2, 6, extendPacket2 0x31900000000000000000000⟩,
      ⟨3, 4, extendPacket2 0x50708f2005500000000⟩,
      ⟨3, 5, extendPacket2 0x8a7005500000000⟩,
      ⟨4, 5, extendPacket2 0x307⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152
