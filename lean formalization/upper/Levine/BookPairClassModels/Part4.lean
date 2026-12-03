import Levine.BookPairClassNumbers.Part078
import Levine.BookPairClassNumbers.Part080
import Levine.BookPairProjectedModel
import Levine.BookPairCatalogue

namespace Levine.BookPair.ClassModels
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

theorem verified8231 : (catalogue 8231).count=9 ∧ (catalogue 8231).axis=2 ∧
    ClassNumbers.base8231=Projected.baseline 9 ClassNumbers.cap8231 ∧
    Projected.Bounded (catalogue 8231) ClassNumbers.cap8231 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8231_0 ClassNumbers.raw8231_1 <;> decide +kernel

theorem verified8243 : (catalogue 8243).count=10 ∧ (catalogue 8243).axis=2 ∧
    ClassNumbers.base8243=Projected.baseline 10 ClassNumbers.cap8243 ∧
    Projected.Bounded (catalogue 8243) ClassNumbers.cap8243 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8243_0 ClassNumbers.raw8243_1 <;> decide +kernel

end Levine.BookPair.ClassModels
