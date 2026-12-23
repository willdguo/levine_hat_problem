import Levine.ChartWalshData.SignedPivot4_2912Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2912

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2912 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2912


namespace Levine.ChartWalshPrice.SignedPivot4_2912

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2912 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2912


namespace Levine.ChartWalshPrice.SignedPivot4_2912

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xbf00fe00eb000b00aa00d900a9007900e80038005600e300c200a2006200a6,
  0x58]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0xaa00aa00b400f900b400aa00b400aa00f900aa004200b4002400b40074006a, fill 0x6d826d820c085f810c086d820c086d825f816d8267420c0878180c08792818a2⟩,
  ⟨fill 0xb400b400aa00aa00aa00b400f900b400a200b4000800080008000800080048, fill 0xc080c086d826d826d820c085f810c0812020c087f807f807f807f807f807ea4⟩,
  ⟨fill 0x880088008800800088008800880080008800800080006000c0004000800074, fill 0xb840b840b8474040b840b840b8474040b847404740401447520012474047928⟩,
  ⟨fill 0x9000c000c0000000e000c000e000c800c000c000b4004200a2006200a200e8, fill 0x74107520752000007540752075400aa0752075200c0867421202672212020ac0⟩,
  ⟨fill 0xe0000000000000000000000000009800000098000000c0000000e000000000, fill 0x75400000000000000000000000000b9000000b90000075200000754000000000⟩,
  ⟨fill 0xe000000000000000000000000000000000, fill 0x754000000000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x2c810d940d94347c0d940d940d942c8113942c81180c00000362000006562249⟩,
  ⟨0, 2, fill 0x96809680ca2248a0cc209680cc11c3017681c50159801e0198201e015c22885⟩,
  ⟨0, 3, fill 0x1c240d940d4200000d220d940d210e44139411c40d940c741ae00c7413940a34⟩,
  ⟨0, 4, fill 0x11b0000000000000000000000000072c0000096800000d9400000d9400000000⟩,
  ⟨0, 5, fill 0x11a400000000000000000000000000000000⟩,
  ⟨1, 2, fill 0xcd20cb20968148909680cf209682c3312a12c53091a054a0a0a052a034a0000⟩,
  ⟨1, 3, fill 0x2c270d520d9400000d940d120d940cc61341000011160c7409680c74051c0000⟩,
  ⟨1, 4, fill 0xca600000f1600000f1600000000⟩,
  ⟨2, 3, fill 0x5da05ca000005aa059a05a9000005c900001c82000013880000168808b6⟩,
  ⟨2, 4, fill 0x5ba0000000000000000000000000000000000000000054a0000052a00000000⟩,
  ⟨3, 4, fill 0x5ce000002d4000002b400000000⟩,
  ⟨4, 5, fill 0x5ae00000000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2912


namespace Levine.ChartWalshPrice.SignedPivot4_2912

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2912 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2912
