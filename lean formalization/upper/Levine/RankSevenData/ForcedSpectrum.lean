import Levine.RankSevenData.CoreArithmetic
import Levine.RankSevenData.MarkedCycles

/-! A packed frequency table needs only the nonzero input planes. Padding
the primal table with zero planes leaves every coefficient unchanged. -/

namespace Levine.RankSeven.ForcedSpectrum

open Anchor Quotient SpaceCensus SpaceCensus.Packed
open private pad_value from Levine.GradientPacked

theorem coefficient_eq (k : Fin 37) (m : Fin 16) (primal : List ℕ) (width : ℕ)
    (input : GradientPacked.pad primal width = BitScores.planes k m)
    (q : List ℕ) (offset : ℕ) (freq : Walsh.Tables)
    (result : freq = Walsh.transform (GenuineSpectrum.start primal))
    (recenter : GradientPacked.plus freq.1 (Caps.constant 15 offset) = GradientPacked.plus freq.2 q)
    (small : offset < 2^15) (x : Q) :
    FrequencyTree.score q offset x = coefficient (Frozen.price k m) x := by
  rw [CoreProfile.transformed primal q offset freq result recenter small]
  apply congrArg (fun f : Q → ℤ => coefficient f x)
  funext z
  change (value primal (encoded z) : ℤ) = value (BitScores.planes k m) (encoded z)
  rw [←input, pad_value]

end Levine.RankSeven.ForcedSpectrum
