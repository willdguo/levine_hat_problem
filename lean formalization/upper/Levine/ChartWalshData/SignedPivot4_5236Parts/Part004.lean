import Levine.ChartWalshData.SignedPivot4_5236Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xae00ae00ae00ae00ae00ae00ae008c00ab004b003b00390019003100770076,
  0x4b002a]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x5100510051005100510051005100ea001900b4005100ea00a2008200190068, fill 0x41414141414141414141414141412a822ac15f0841412a82410240462ac16ac4⟩,
  ⟨fill 0x6800680068006800680068006800f400f4004800f400f4005100f400aa0038, fill 0x6ac46ac46ac46ac46ac46ac46ac44b084b086b804b084b0841414b083e827ed0⟩,
  ⟨fill 0x88008800880088008800880088008800880080006800510020005100fc00fc, fill 0x59a059a059a059a059a059a059a059a059a026206ac441410144414134883488⟩,
  ⟨fill 0x680078003000800080, fill 0x6ac46ad0015026202620⟩], [
  ⟨0, 1, fill 0x41aa41aa41aa41aa41aa41aa41aa09b509a02622427600004114414102a802a8⟩,
  ⟨0, 2, fill 0x40de40de40de40de40de40de40de0b1d0b082397433802a8414140d806820690⟩,
  ⟨0, 3, fill 0x4141414106820690⟩,
  ⟨1, 2, fill 0x41414141414141414141414141410a820a97071d414142760152411204a504a4⟩,
  ⟨1, 3, fill 0x414140464141060d060c⟩,
  ⟨2, 3, fill 0x4192414101ca06820690⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236
