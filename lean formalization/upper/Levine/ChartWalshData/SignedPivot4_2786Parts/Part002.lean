import Levine.ChartWalshData.SignedPivot4_2786Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2786 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2786 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xcd006d008c006c000b00ca008a004a00790069008800780086002300c2003200910042,
  0x4a0099]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x62006200620062006200620062006200620062006200620062006200e200620011006200190011001100fc0062006200110019001100a10011007400fc00b4, fill 0x6a026a026a026a026a026a026a026a026a026a026a026a026a026a023b026a0255416a022ac1554155415a886a026a0255412ac155410411554174085a882928⟩,
  ⟨fill 0x74007400740074007400740074007400740074007400740074007400740019006200fc007400f40074006200fc00740062006200e2004400f4008800620011, fill 0x7408740874087408740874087408740874087408740874087408740874082ac16a025a887408250874086a025a8874086a026a023b02745825082e806a025541⟩,
  ⟨fill 0x88008800880088008800880088008800880088008800880088008800c000fc00f400a800ea006200e200c800a80019007400fc00f400880008006200110062, fill 0x2e802e802e802e802e802e802e802e802e802e802e802e802e802e805d205a8825082ec444826a023b0222a02ec42ac174085a8825082e807f806a0255416a02⟩,
  ⟨fill 0x4000000040008800000000000000a800880000000000620062000000480088, fill 0xc2000000c202e800000000000002ec42e80000000006a026a02000073a02e80⟩], [
  ⟨0, 1, fill 0x26a126a126a126a126a126a126a126a126a126a126a126a126a126a115a14388282822b408a26400318222a022a426144620438825a800003182630270200000⟩,
  ⟨0, 2, fill 0x65296529652965296529652965296529652965296529652965296529340922b5642043882828220834282a024388616044a2630231820000630226a143200b11⟩,
  ⟨0, 3, fill 0xd020000208a0702000000000000044946200000000004b44388000021130b11⟩,
  ⟨1, 2, fill 0x630263026302630263026302630263026302630263026302630263023182630248a1630224a042a115a10a8863026302608122a515a163023300652952280598⟩,
  ⟨1, 3, fill 0x2c0207020000000000000000642800000000221523a100000000410a⟩,
  ⟨2, 3, fill 0xd0200000c880000000000000000000024230000000065296029000000004c18⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786


namespace Levine.ChartWalshPrice.SignedPivot4_2786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2786 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2786
