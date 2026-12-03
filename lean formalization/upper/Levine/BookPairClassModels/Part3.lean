import Levine.BookPairClassNumbers.Part066
import Levine.BookPairClassNumbers.Part067
import Levine.BookPairClassNumbers.Part068
import Levine.BookPairClassNumbers.Part069
import Levine.BookPairClassNumbers.Part072
import Levine.BookPairClassNumbers.Part073
import Levine.BookPairClassNumbers.Part074
import Levine.BookPairClassNumbers.Part075
import Levine.BookPairClassNumbers.Part076
import Levine.BookPairClassNumbers.Part077
import Levine.BookPairProjectedModel
import Levine.BookPairCatalogue

namespace Levine.BookPair.ClassModels
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

theorem verified8132 : (catalogue 8132).count=10 ∧ (catalogue 8132).axis=1 ∧
    ClassNumbers.base8132=Projected.baseline 10 ClassNumbers.cap8132 ∧
    Projected.Bounded (catalogue 8132) ClassNumbers.cap8132 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8132_0 ClassNumbers.raw8132_1 <;> decide +kernel

theorem verified8133 : (catalogue 8133).count=10 ∧ (catalogue 8133).axis=1 ∧
    ClassNumbers.base8133=Projected.baseline 10 ClassNumbers.cap8133 ∧
    Projected.Bounded (catalogue 8133) ClassNumbers.cap8133 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8133_0 ClassNumbers.raw8133_1 <;> decide +kernel

theorem verified8136 : (catalogue 8136).count=9 ∧ (catalogue 8136).axis=1 ∧
    ClassNumbers.base8136=Projected.baseline 9 ClassNumbers.cap8136 ∧
    Projected.Bounded (catalogue 8136) ClassNumbers.cap8136 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8136_0 ClassNumbers.raw8136_1 <;> decide +kernel

theorem verified8145 : (catalogue 8145).count=10 ∧ (catalogue 8145).axis=1 ∧
    ClassNumbers.base8145=Projected.baseline 10 ClassNumbers.cap8145 ∧
    Projected.Bounded (catalogue 8145) ClassNumbers.cap8145 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8145_0 ClassNumbers.raw8145_1 <;> decide +kernel

theorem verified8225 : (catalogue 8225).count=9 ∧ (catalogue 8225).axis=2 ∧
    ClassNumbers.base8225=Projected.baseline 9 ClassNumbers.cap8225 ∧
    Projected.Bounded (catalogue 8225) ClassNumbers.cap8225 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8225_0 ClassNumbers.raw8225_1 <;> decide +kernel

theorem verified8226 : (catalogue 8226).count=10 ∧ (catalogue 8226).axis=2 ∧
    ClassNumbers.base8226=Projected.baseline 10 ClassNumbers.cap8226 ∧
    Projected.Bounded (catalogue 8226) ClassNumbers.cap8226 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8226_0 ClassNumbers.raw8226_1 <;> decide +kernel

theorem verified8227 : (catalogue 8227).count=10 ∧ (catalogue 8227).axis=2 ∧
    ClassNumbers.base8227=Projected.baseline 10 ClassNumbers.cap8227 ∧
    Projected.Bounded (catalogue 8227) ClassNumbers.cap8227 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8227_0 ClassNumbers.raw8227_1 <;> decide +kernel

theorem verified8228 : (catalogue 8228).count=9 ∧ (catalogue 8228).axis=2 ∧
    ClassNumbers.base8228=Projected.baseline 9 ClassNumbers.cap8228 ∧
    Projected.Bounded (catalogue 8228) ClassNumbers.cap8228 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8228_0 ClassNumbers.raw8228_1 <;> decide +kernel

theorem verified8229 : (catalogue 8229).count=9 ∧ (catalogue 8229).axis=2 ∧
    ClassNumbers.base8229=Projected.baseline 9 ClassNumbers.cap8229 ∧
    Projected.Bounded (catalogue 8229) ClassNumbers.cap8229 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8229_0 ClassNumbers.raw8229_1 <;> decide +kernel

theorem verified8230 : (catalogue 8230).count=9 ∧ (catalogue 8230).axis=2 ∧
    ClassNumbers.base8230=Projected.baseline 9 ClassNumbers.cap8230 ∧
    Projected.Bounded (catalogue 8230) ClassNumbers.cap8230 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8230_0 ClassNumbers.raw8230_1 <;> decide +kernel

end Levine.BookPair.ClassModels
