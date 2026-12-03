import Levine.BookPairClassNumbers.Part027
import Levine.BookPairClassNumbers.Part028
import Levine.BookPairClassNumbers.Part029
import Levine.BookPairClassNumbers.Part030
import Levine.BookPairClassNumbers.Part031
import Levine.BookPairClassNumbers.Part032
import Levine.BookPairClassNumbers.Part042
import Levine.BookPairClassNumbers.Part056
import Levine.BookPairClassNumbers.Part057
import Levine.BookPairClassNumbers.Part065
import Levine.BookPairProjectedModel
import Levine.BookPairCatalogue

namespace Levine.BookPair.ClassModels
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

theorem verified0199 : (catalogue 199).count=9 ∧ (catalogue 199).axis=0 ∧
    ClassNumbers.base0199=Projected.baseline 9 ClassNumbers.cap0199 ∧
    Projected.Bounded (catalogue 199) ClassNumbers.cap0199 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0199_0 ClassNumbers.raw0199_1 <;> decide +kernel

theorem verified0211 : (catalogue 211).count=9 ∧ (catalogue 211).axis=0 ∧
    ClassNumbers.base0211=Projected.baseline 9 ClassNumbers.cap0211 ∧
    Projected.Bounded (catalogue 211) ClassNumbers.cap0211 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0211_0 ClassNumbers.raw0211_1 <;> decide +kernel

theorem verified0218 : (catalogue 218).count=8 ∧ (catalogue 218).axis=0 ∧
    ClassNumbers.base0218=Projected.baseline 8 ClassNumbers.cap0218 ∧
    Projected.Bounded (catalogue 218) ClassNumbers.cap0218 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0218_0 ClassNumbers.raw0218_1 <;> decide +kernel

theorem verified0219 : (catalogue 219).count=9 ∧ (catalogue 219).axis=0 ∧
    ClassNumbers.base0219=Projected.baseline 9 ClassNumbers.cap0219 ∧
    Projected.Bounded (catalogue 219) ClassNumbers.cap0219 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0219_0 ClassNumbers.raw0219_1 <;> decide +kernel

theorem verified0233 : (catalogue 233).count=9 ∧ (catalogue 233).axis=0 ∧
    ClassNumbers.base0233=Projected.baseline 9 ClassNumbers.cap0233 ∧
    Projected.Bounded (catalogue 233) ClassNumbers.cap0233 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0233_0 ClassNumbers.raw0233_1 <;> decide +kernel

theorem verified0238 : (catalogue 238).count=8 ∧ (catalogue 238).axis=0 ∧
    ClassNumbers.base0238=Projected.baseline 8 ClassNumbers.cap0238 ∧
    Projected.Bounded (catalogue 238) ClassNumbers.cap0238 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0238_0 ClassNumbers.raw0238_1 <;> decide +kernel

theorem verified0988 : (catalogue 988).count=9 ∧ (catalogue 988).axis=0 ∧
    ClassNumbers.base0988=Projected.baseline 9 ClassNumbers.cap0988 ∧
    Projected.Bounded (catalogue 988) ClassNumbers.cap0988 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0988_0 ClassNumbers.raw0988_1 <;> decide +kernel

theorem verified2922 : (catalogue 2922).count=10 ∧ (catalogue 2922).axis=0 ∧
    ClassNumbers.base2922=Projected.baseline 10 ClassNumbers.cap2922 ∧
    Projected.Bounded (catalogue 2922) ClassNumbers.cap2922 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw2922_0 ClassNumbers.raw2922_1 <;> decide +kernel

theorem verified2923 : (catalogue 2923).count=11 ∧ (catalogue 2923).axis=0 ∧
    ClassNumbers.base2923=Projected.baseline 11 ClassNumbers.cap2923 ∧
    Projected.Bounded (catalogue 2923) ClassNumbers.cap2923 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw2923_0 ClassNumbers.raw2923_1 <;> decide +kernel

theorem verified8131 : (catalogue 8131).count=9 ∧ (catalogue 8131).axis=1 ∧
    ClassNumbers.base8131=Projected.baseline 9 ClassNumbers.cap8131 ∧
    Projected.Bounded (catalogue 8131) ClassNumbers.cap8131 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw8131_0 ClassNumbers.raw8131_1 <;> decide +kernel

end Levine.BookPair.ClassModels
