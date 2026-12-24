import Levine.ChartWalshData.SignedPivot4_3051Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3051 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3051 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3051 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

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

end Levine.ChartWalshPrice.SignedPivot4_3051


namespace Levine.ChartWalshPrice.SignedPivot4_3051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 3 0

def packet2 : Section.Packet :=
  ⟨3, masks 8 3 [0x9b009b009b009b0092001c009c0043], 7, ![
    ⟨extendPacket2 0x7100710071007100b1007900790071, extendPacket2 0x56015601560156015005298129815601⟩,
    ⟨extendPacket2 0xf400f400f400f400f400e200ea0094, extendPacket2 0x7e087e087e087e087e0860021f827d48⟩,
    ⟨extendPacket2 0xe200e200e200e2000800f400fc0008, extendPacket2 0x60026002600260027f807e0801887f80⟩,
    ⟨extendPacket2 0xc800c800c800c800e200c000c800a0, extendPacket2 0x79847984798479846002060479840544⟩,
    ⟨extendPacket2 0x400040004000400040004000400020, extendPacket2 0x3200320032003200320032003200060⟩,
    ⟨extendPacket2 0x6000600060006000600060006000e2, extendPacket2 0x3400340034003400340034003406002⟩,
    ⟨extendPacket2 0xd000d000d000d000d000d800d000b0, extendPacket2 0x6100610061006100610799006100550⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2a002a002a002a001600d600220008, extendPacket2 0xc000c000c000c000a000e000a0004, extendPacket2 0x1806180618061806140a180606060780⟩,
      ⟨extendPacket2 0xd000d000d000d001e001900bc0027, extendPacket2 0x1b001b001b001b000e002100140033, extendPacket2 0x120c120c120c120c410a2a8002a80303⟩,
      ⟨extendPacket2 0x1c001c001c001c000d000f001b002f, extendPacket2 0x3a003a003a003a00170027001b0037, extendPacket2 0x2a802a802a802a85005300304830483⟩,
      ⟨extendPacket2 0xa000a000a000a0025002d000d0008, extendPacket2 0x3c003c003c003c0023002d001d0004, extendPacket2 0x8a208a208a208a205050285002d0000⟩], [
      ⟨0, 1, extendPacket2 0x80c080c080c080c5662201b157b6500⟩,
      ⟨0, 2, extendPacket2 0x1274127412741274031d3b96016f0281⟩,
      ⟨0, 3, extendPacket2 0x1b1c1b1c1b1c1b1c0000239711e60000⟩,
      ⟨0, 4, extendPacket2 0x13101310131013105007000001e0061c⟩,
      ⟨0, 5, extendPacket2 0x5280200006280⟩,
      ⟨1, 2, extendPacket2 0xa750a750a750a75331b0a7500002397⟩,
      ⟨1, 3, extendPacket2 0x13941394139413947410227702fd0000⟩,
      ⟨1, 4, extendPacket2 0x227722772277227700000000070f0000⟩,
      ⟨1, 5, extendPacket2 0x2b1f2b1f2b1f2b1f0780201b00006500⟩,
      ⟨2, 3, extendPacket2 0x9ec09ec09ec09ec216a1801008f0000⟩,
      ⟨2, 4, extendPacket2 0x216a216a216a216a000000000392019c⟩,
      ⟨2, 5, extendPacket2 0x200e200e200e200e031813050000208a⟩,
      ⟨3, 4, extendPacket2 0x80c080c080c080c00000000016f0000⟩,
      ⟨3, 5, extendPacket2 0x31d00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b001b001b001b00b1001600160028, extendPacket2 0x1d001d001d001d0001000600060014, extendPacket2 0x44224422442244225005140a140a0780⟩,
      ⟨extendPacket2 0x1100110011001100080022002f0013, extendPacket2 0x210021002100210004000a00170039, extendPacket2 0x144114411441144155000606140a0303⟩,
      ⟨extendPacket2 0xc200c200c200c20005000d0016001b, extendPacket2 0x340034003400340013001d0006003d, extendPacket2 0x60606060606060600505120c00000483⟩,
      ⟨extendPacket2 0x4300430043004300b1001600160028, extendPacket2 0x450045004500450001000600060014, extendPacket2 0x30033003300330030000000000000000⟩], [
      ⟨0, 1, extendPacket2 0x42764276427642760665681816666360⟩,
      ⟨0, 2, extendPacket2 0x7415741574157415531a716809680281⟩,
      ⟨0, 3, extendPacket2 0x457245724572457200002a6e00000660⟩,
      ⟨0, 4, extendPacket2 0x6600660066006600005000003920000⟩,
      ⟨0, 5, extendPacket2 0x557f557f557f557f0000000000006280⟩,
      ⟨0, 6, extendPacket2 0x100d100d100d100d0000000000000000⟩,
      ⟨1, 2, extendPacket2 0x60016001600160010660381a0a752277⟩,
      ⟨1, 3, extendPacket2 0x23132313231323130000227700000000⟩,
      ⟨1, 4, extendPacket2 0xb110b110b110b1107800000149b0000⟩,
      ⟨1, 5, extendPacket2 0x28022802280228020000000000006500⟩,
      ⟨2, 3, extendPacket2 0x216a216a216a216a00001c0d000001e0⟩,
      ⟨2, 4, extendPacket2 0x200e200e200e200e03181709031d0000⟩,
      ⟨2, 5, extendPacket2 0x164016401640164000000000000208a⟩,
      ⟨2, 6, extendPacket2 0x200e200e200e200e0000000000000000⟩,
      ⟨3, 4, extendPacket2 0x9680968096809680000040c00000000⟩,
      ⟨3, 5, extendPacket2 0xb110b110b110b110000000000000000⟩,
      ⟨4, 5, extendPacket2 0x1640164016401640000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x160016001600160013002f00190007, extendPacket2 0x60006000600060019001700210023, extendPacket2 0xa0a0a0a0a0a0a0a030304832a80004b⟩,
      ⟨extendPacket2 0x27002700270027001b001b0018000f, extendPacket2 0x17001700170017001d001b00480027, extendPacket2 0xa0a0a0a0a0a0a0a048304832a80004b⟩,
      ⟨extendPacket2 0x160016001600160028002f00190007, extendPacket2 0x60006000600060034001700210023, extendPacket2 0x780000000000000⟩], [
      ⟨0, 1, extendPacket2 0x327a327a327a327a7410681822f86500⟩,
      ⟨0, 2, extendPacket2 0x200e200e200e200e139161e100000501⟩,
      ⟨0, 3, extendPacket2 0x1a781a781a781a78708821fb28020000⟩,
      ⟨0, 4, extendPacket2 0x3920000⟩,
      ⟨0, 5, extendPacket2 0x2b90649c⟩,
      ⟨0, 6, extendPacket2 0x29e20000⟩,
      ⟨1, 2, extendPacket2 0x300328020000246b⟩,
      ⟨1, 3, extendPacket2 0x13101310131013107410201b22f80000⟩,
      ⟨1, 4, extendPacket2 0x2b1f2b1f2b1f2b1f0000000007800000⟩,
      ⟨1, 5, extendPacket2 0x31d6500⟩,
      ⟨2, 3, extendPacket2 0x2392066000000000⟩,
      ⟨2, 4, extendPacket2 0x200e200e200e200e0000071100000000⟩,
      ⟨2, 5, extendPacket2 0x780000000002116⟩,
      ⟨3, 4, extendPacket2 0x71100000000⟩,
      ⟨4, 6, extendPacket2 0x70f0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3051
