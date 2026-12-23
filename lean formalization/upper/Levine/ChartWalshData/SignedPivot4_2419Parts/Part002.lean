import Levine.ChartWalshData.SignedPivot4_2419Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2419

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2419 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2419


namespace Levine.ChartWalshPrice.SignedPivot4_2419

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2419 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2419


namespace Levine.ChartWalshPrice.SignedPivot4_2419

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xcd00cd00cd00cd00cd00cd004d000d004c00c90019004400c3003300c20041,
  0xba]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x710071007100710071007100a200a2007900bc00a2001100710011001100bc, fill 0x5601560156015601560156017e027e0229811f887e0255415601554155411f88⟩,
  ⟨fill 0x480048004800480048004800bc007900a2007100bc00a200d4000800d40028, fill 0x7c847c847c847c847c847c841f8829817e0256011f887e0263487f8063487fc4⟩,
  ⟨fill 0x8800880088008800880088004800bc00bc0048005800d4000800a200080071, fill 0x67a067a067a067a067a067a07c841f881f887c847c9063487f807e027f805601⟩,
  ⟨fill 0xe0004000000088, fill 0x1b600304000067a0⟩], [
  ⟨0, 1, fill 0x6a206a206a206a206a206a224d50afc0aa844f62491425c0654050607806001⟩,
  ⟨0, 2, fill 0x14d614d614d614d614d614d6068828a12a22462106cc468200000780037e42a6⟩,
  ⟨0, 3, fill 0x425c078000003204⟩,
  ⟨1, 2, fill 0x16011601160116011601160126022a7628f506aa264644550c21060505570000⟩,
  ⟨1, 3, fill 0x4a82030300000000⟩,
  ⟨2, 3, fill 0x7800000128e⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2419


namespace Levine.ChartWalshPrice.SignedPivot4_2419

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2419 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2419
