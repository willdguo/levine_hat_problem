import Levine.ChartWalshData.SignedPivot3_778Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 7 3 [0x38003800380038003e004200430023], 6, ![
    ⟨extendPacket2 0x710071007100710071001100710071, extendPacket2 0xa410a410a410a410a4155410a410a41⟩,
    ⟨extendPacket2 0x420042004200420022003400340054, extendPacket2 0x38023802380238026702790879082608⟩,
    ⟨extendPacket2 0x340034003400340054000800080008, extendPacket2 0x790879087908790826087f807f807f80⟩,
    ⟨extendPacket2 0x400040004000400040002000200040, extendPacket2 0x5e645e645e645e645e64016401645e64⟩,
    ⟨extendPacket2 0x300030003000300030003000300022, extendPacket2 0x1700170017001700170017001706702⟩,
    ⟨extendPacket2 0x680068006800680068004200420050, extendPacket2 0x20802080208020802080380238025e70⟩], [
    ⟨16, [
      ⟨extendPacket2 0x10001000100010071001100080008, extendPacket2 0x190019001900190001000100040004, extendPacket2 0x44444444444444440a4114412a807800⟩,
      ⟨extendPacket2 0x190019001900190062001900140014, extendPacket2 0x21002100210021000a0005000a000a, extendPacket2 0x20c120c120c120c1186020c128287800⟩,
      ⟨extendPacket2 0x1e001e001e001e0013000d001c0008, extendPacket2 0x26002600260026000b000f000e0004, extendPacket2 0x208a208a208a208a3003108902a80000⟩,
      ⟨extendPacket2 0x1b001b001b001b0012001500080008, extendPacket2 0x2b002b002b002b0012001300040004, extendPacket2 0x44224422442244222222240900000000⟩,
      ⟨extendPacket2 0x6d006d006d006d0071001100080008, extendPacket2 0x2d002d002d002d0001000100040004, extendPacket2 0x2d002d002d002d0000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x100e100e100e100e2edb15c202d408c0⟩,
      ⟨0, 2, extendPacket2 0x105b105b105b105b0000111600000a0a⟩,
      ⟨0, 3, extendPacket2 0x610061006100611c3b108b0a0a0a0a⟩,
      ⟨0, 4, extendPacket2 0x86e086e086e086e026e048100000000⟩,
      ⟨0, 5, extendPacket2 0x28d028d028d028d00000000000000000⟩,
      ⟨1, 2, extendPacket2 0x80f080f080f080f0000208a299d7217⟩,
      ⟨1, 3, extendPacket2 0x4c334c334c334c33208a01c821432240⟩,
      ⟨1, 4, extendPacket2 0x208a208a00000000⟩,
      ⟨1, 5, extendPacket2 0x28852885288528850000000000000000⟩,
      ⟨2, 3, extendPacket2 0x86e086e086e086e000001c801a85002⟩,
      ⟨2, 4, extendPacket2 0x48034803480348030000000000000000⟩,
      ⟨2, 5, extendPacket2 0x60866086608660860000000000000000⟩,
      ⟨3, 4, extendPacket2 0x4040404040404040061000000000000⟩,
      ⟨3, 5, extendPacket2 0x4040404040404040000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x760076007600760007001400180065, extendPacket2 0x60006000600060007000a001c000b, extendPacket2 0x410a410a410a410a480328280780002d⟩,
      ⟨extendPacket2 0x7000700070007001400050007006d, extendPacket2 0x7000700070007000c000b0023000f, extendPacket2 0x4b004b004b004b282828280303002d⟩,
      ⟨extendPacket2 0x200020002000200630014001b0065, extendPacket2 0xa000a000a000a0013000a002d000b, extendPacket2 0x60606060606060604422000004830000⟩,
      ⟨extendPacket2 0x30003000300030015001400180065, extendPacket2 0x130013001300130015000a001c000b, extendPacket2 0x21212121212121212409000000000000⟩], [
      ⟨0, 1, extendPacket2 0x38de38de38de38de2c8129c802810e94⟩,
      ⟨0, 2, extendPacket2 0x1919191919191919040e0000079d0601⟩,
      ⟨0, 3, extendPacket2 0x850112202810000⟩,
      ⟨0, 4, extendPacket2 0x61006100610061006100000a0a0000⟩,
      ⟨1, 2, extendPacket2 0x4607000009170a0a⟩,
      ⟨1, 3, extendPacket2 0x28d028d028d028d022b1114309230000⟩,
      ⟨1, 4, extendPacket2 0x28852885288528856283000009230000⟩,
      ⟨1, 5, extendPacket2 0x9170000⟩,
      ⟨2, 3, extendPacket2 0x4862486248624862023b000000000034⟩,
      ⟨2, 4, extendPacket2 0x923092309230923020f000004800000⟩,
      ⟨2, 5, extendPacket2 0xe8a0000⟩,
      ⟨3, 4, extendPacket2 0x610061006100610061000000000000⟩,
      ⟨3, 5, extendPacket2 0x88b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x71007100710071000600080065000f, extendPacket2 0x1000100010001001e0004000b0017, extendPacket2 0xa410a410a410a410a140780002d3003⟩,
      ⟨extendPacket2 0x6f006f006f006f0019001c006d0013, extendPacket2 0x270027002700270021000e000f0019, extendPacket2 0x4b004b004b004b0a410780002d3003⟩,
      ⟨extendPacket2 0x1c001c001c001c000a00080065000f, extendPacket2 0x2c002c002c002c002a0004000b0017, extendPacket2 0x2a802a802a802a80066000000000000⟩,
      ⟨extendPacket2 0x1a001a001a001a000b00080065000f, extendPacket2 0x3200320032003200330004000b0017, extendPacket2 0x8a208a208a208a20033000000000000⟩], [
      ⟨0, 1, extendPacket2 0x105b105b105b105b0c0b04d40b960055⟩,
      ⟨0, 2, extendPacket2 0xa5f0a5f0a5f0a5f0e04000009170549⟩,
      ⟨0, 3, extendPacket2 0x126a126a126a126a0850140a00000601⟩,
      ⟨0, 4, extendPacket2 0x86e086e086e086e0831000000000b88⟩,
      ⟨0, 5, extendPacket2 0xa5f0a5f0a5f0a5f0a0a000000000000⟩,
      ⟨1, 2, extendPacket2 0x208a208a208a208a000002800a0a3303⟩,
      ⟨1, 3, extendPacket2 0x28b128b128b128b1025a114300002240⟩,
      ⟨1, 4, extendPacket2 0x208a208a208a208a020f000000000182⟩,
      ⟨1, 5, extendPacket2 0x28852885288528850000000000000000⟩,
      ⟨2, 3, extendPacket2 0x83b083b083b083b0034028000341143⟩,
      ⟨2, 4, extendPacket2 0x34000000000a0a⟩,
      ⟨2, 5, extendPacket2 0x28852885288528850000000000000000⟩,
      ⟨3, 4, extendPacket2 0x610061006100610034000000000182⟩,
      ⟨3, 5, extendPacket2 0x208a208a208a208a0034000000000000⟩,
      ⟨4, 5, extendPacket2 0x208a208a208a208a0034000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x50005000500050065000400040062, extendPacket2 0xd000d000d000d000d001200120018, extendPacket2 0x2828282828282828002d007800780066⟩,
      ⟨extendPacket2 0x40004000400040064000c000c006a, extendPacket2 0x14001400140014001400160016001c, extendPacket2 0x28282828282828280078007800780066⟩,
      ⟨extendPacket2 0x50005000500050001000400040062, extendPacket2 0xd000d000d000d0019001200120018, extendPacket2 0x55000000000000⟩], [
      ⟨0, 1, extendPacket2 0x28d028d028d028d000000d960b960000⟩,
      ⟨0, 2, extendPacket2 0x85a085a085a085a020f094209420348⟩,
      ⟨0, 3, extendPacket2 0x85a085a085a085a025a000000000000⟩,
      ⟨0, 4, extendPacket2 0x86e086e086e086e023b000000000b88⟩,
      ⟨1, 2, extendPacket2 0x51c0a0a0000⟩,
      ⟨1, 3, extendPacket2 0x28d028d028d028d00000000000000000⟩,
      ⟨1, 4, extendPacket2 0x28852885288528850000000000000000⟩,
      ⟨2, 3, extendPacket2 0x85a085a085a085a026e000000000034⟩,
      ⟨2, 4, extendPacket2 0x80f080f080f080f023b003400340a0a⟩,
      ⟨3, 4, extendPacket2 0x610061006100610034000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x6000600060006006f006200620004, extendPacket2 0x1e001e001e001e0027002800280022, extendPacket2 0x6060606060606060348006600660078⟩,
      ⟨extendPacket2 0x6a006a006a006a000d006a006a000c, extendPacket2 0x2a002a002a002a002d002c002c0026, extendPacket2 0x60606060606060602a8006600660078⟩,
      ⟨extendPacket2 0x6000600060006000c006200620004, extendPacket2 0x1e001e001e001e0034002800280022, extendPacket2 0x1e0000000000000⟩], [
      ⟨0, 1, extendPacket2 0x185418541854185427cc111611160e94⟩,
      ⟨0, 2, extendPacket2 0x1a041a041a041a040000094209420654⟩,
      ⟨0, 3, extendPacket2 0x660000000000000⟩,
      ⟨0, 4, extendPacket2 0xa0a0a0a0a0a0a0a0000000000000000⟩,
      ⟨0, 5, extendPacket2 0xa0a0a0a0a0a0a0a208a199c1a800000⟩,
      ⟨1, 2, extendPacket2 0x48034803480348034209091700000a0a⟩,
      ⟨1, 3, extendPacket2 0x405940594059405922b1000000000000⟩,
      ⟨1, 4, extendPacket2 0x80f080f080f080f21ac000000000000⟩,
      ⟨1, 5, extendPacket2 0x80f080f080f080f0000180100000000⟩,
      ⟨2, 3, extendPacket2 0x4040404040404044209003400340000⟩,
      ⟨2, 5, extendPacket2 0x9170a0a0034⟩,
      ⟨3, 4, extendPacket2 0x4040404040404040061000000000000⟩,
      ⟨3, 5, extendPacket2 0x404040404040404208a000000000000⟩,
      ⟨4, 5, extendPacket2 0x208a000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 778 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 778 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 778 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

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

end Levine.ChartWalshPrice.SignedPivot3_778
