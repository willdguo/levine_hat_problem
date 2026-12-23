import Levine.ChartWalshData.SignedPivot3_533Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot3_533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 5 0

def blocks := masks 7 5 [
  0x610061006100610061006100610061006100610061006100610024002600060022006200240014007600170014006200420032004100410011004200410041,
  0x2e002e002e002e002e002e002e002e002e002e002e002e002e006b00690019006c002c006a004a0038000b0048006900690078002800360006001400340032]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x6200620062006200620062006200620062006200620062006200190062001e00110011001100620059001900210019003c007c002a00220026002100160034, fill 0x6b026b026b026b026b026b026b026b026b026b026b026b026b022ac16b02618a5541554155416b0226e12ac154112ac106a80a8818a267221f5a54111e0a7928⟩,
  ⟨fill 0x74007400740074007400740074007400740074007400740074005200190011004400740052007c0068005a006a006000190062003c00080008000800080008, fill 0x75087508750875087508750875087508750875087508750875086a522ac15541745875086a520a8872e415d214820d642ac16b0206a87f807f807f807f807f80⟩,
  ⟨fill 0x680068006800680068006800680068006800680068006800680074007400380062006800740048003000740048002a00280048002800140011003400140022, fill 0x72e472e472e472e472e472e472e472e472e472e472e472e472e4750875087ed06b0272e4750873a00150750873a018a27ec473a07ec4786c55417928786c6722⟩,
  ⟨fill 0x48004800000000000000000000007400400000000000620000000000000000006200000000, fill 0x73a073a00000000000000000000075080c20000000006b0200000000000000006b0200000000⟩], [
  ⟨0, 1, fill 0x321532153215321532153215321532153215321532153215321560a021a040d461223056612803a41452282850a808a20e1403b00a95282541415002280c0333⟩,
  ⟨0, 2, fill 0x31083108310831083108310831083108310831083108310831086042322041416048310a60420a88016a0866148a087400000b1202a92991438415862a810b91⟩,
  ⟨0, 3, fill 0x10890000000000000000000011160000000000000a950000000000000000518c00000000⟩,
  ⟨1, 2, fill 0x23032303230323032303230323032303230323032303230323032140232241864141114341410b06016a2464540108c1440a0a8808a22133034217040a0b0938⟩,
  ⟨1, 3, fill 0x18900000000000000000000000005110d050000000042940000000000000000410500000000⟩,
  ⟨2, 3, fill 0xd050000000000000000000000000000138500000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_533


namespace Levine.ChartWalshPrice.SignedPivot3_533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 3 533 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_533


namespace Levine.ChartWalshPrice.SignedPivot3_533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 7 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_533


namespace Levine.ChartWalshPrice.SignedPivot3_533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 3 533 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns3 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot3_533
