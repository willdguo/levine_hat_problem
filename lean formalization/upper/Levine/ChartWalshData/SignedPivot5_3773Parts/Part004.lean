import Levine.ChartWalshData.SignedPivot5_3773Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3773

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0xaf00af00af009d008c007c00a30091]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0xf900f900f901aa00f900b101710102, fill 0x3e813e813e812a823e81440172214442⟩,
  ⟨fill 0x1aa01aa01aa00f901f401e201f401f4, fill 0x2a822a822a823e814e0850024e084e08⟩,
  ⟨fill 0x1bc01bc01bc01bc018801f400480048, fill 0x34883488348834884ca04e087a807a80⟩,
  ⟨fill 0x880088008800880000008000220051, fill 0x6e846e846e846e840000110466225041⟩,
  ⟨fill 0x188018801880188000000d000000000, fill 0x4ca04ca04ca04ca00000141000000000⟩,
  ⟨fill 0x18000000000, fill 0x332000000000⟩], [
  ⟨0, 1, fill 0x45f654241ad64244⟩,
  ⟨0, 2, fill 0x7d5475e44d20a204739⟩,
  ⟨0, 3, fill 0x50c250c250c20000000044d200000000⟩,
  ⟨0, 4, fill 0x429c429c429c07d50000542400000000⟩,
  ⟨1, 2, fill 0x7d507d507d5000007d552d517145500⟩,
  ⟨1, 3, fill 0x509200005159000010f6⟩,
  ⟨1, 4, fill 0x7d507d507d542cc0000542400000000⟩,
  ⟨1, 5, fill 0x38c00000000⟩,
  ⟨2, 3, fill 0x12e112e112e112b100000000057d0000⟩,
  ⟨2, 4, fill 0x160700000000⟩,
  ⟨3, 4, fill 0x158b00000000⟩,
  ⟨4, 5, fill 0x38c00000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3773
