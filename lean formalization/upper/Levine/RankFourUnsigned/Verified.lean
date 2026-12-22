import Levine.MiddleRankIndex
import Levine.RankFourUnsigned.Chart2369.Checked
import Levine.RankFourUnsigned.Chart2396.Checked
import Levine.RankFourUnsigned.Chart3521.Checked
import Levine.RankFourUnsigned.Chart5234.Checked

namespace Levine.RankFourUnsigned

open MiddleRankIndex (Verified)

def verified : Verified 4 := Verified.ofList [
  Verified.single Chart2369.checked,
  Verified.single Chart2396.checked,
  Verified.single Chart3521.checked,
  Verified.single Chart5234.checked]

theorem accepted : verified.bits.testBit 2369 = true ∧
    verified.bits.testBit 2396 = true ∧
    verified.bits.testBit 3521 = true ∧ verified.bits.testBit 5234 = true := by
  decide +kernel

end Levine.RankFourUnsigned
