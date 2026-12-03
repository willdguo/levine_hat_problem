import Levine.BookPairClassNumbers.Part011
import Levine.BookPairClassNumbers.Part012
import Levine.BookPairClassNumbers.Part013
import Levine.BookPairClassNumbers.Part014
import Levine.BookPairClassNumbers.Part015
import Levine.BookPairClassNumbers.Part017
import Levine.BookPairClassNumbers.Part020
import Levine.BookPairClassNumbers.Part022
import Levine.BookPairClassNumbers.Part024
import Levine.BookPairProjectedModel
import Levine.BookPairCatalogue

namespace Levine.BookPair.ClassModels
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

theorem verified0027 : (catalogue 27).count=10 ∧ (catalogue 27).axis=0 ∧
    ClassNumbers.base0027=Projected.baseline 10 ClassNumbers.cap0027 ∧
    Projected.Bounded (catalogue 27) ClassNumbers.cap0027 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0027_0 ClassNumbers.raw0027_1 <;> decide +kernel

theorem verified0031 : (catalogue 31).count=10 ∧ (catalogue 31).axis=0 ∧
    ClassNumbers.base0031=Projected.baseline 10 ClassNumbers.cap0031 ∧
    Projected.Bounded (catalogue 31) ClassNumbers.cap0031 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0031_0 ClassNumbers.raw0031_1 <;> decide +kernel

theorem verified0032 : (catalogue 32).count=10 ∧ (catalogue 32).axis=0 ∧
    ClassNumbers.base0032=Projected.baseline 10 ClassNumbers.cap0032 ∧
    Projected.Bounded (catalogue 32) ClassNumbers.cap0032 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0032_0 ClassNumbers.raw0032_1 <;> decide +kernel

theorem verified0033 : (catalogue 33).count=11 ∧ (catalogue 33).axis=0 ∧
    ClassNumbers.base0033=Projected.baseline 11 ClassNumbers.cap0033 ∧
    Projected.Bounded (catalogue 33) ClassNumbers.cap0033 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0033_0 ClassNumbers.raw0033_1 <;> decide +kernel

theorem verified0035 : (catalogue 35).count=11 ∧ (catalogue 35).axis=0 ∧
    ClassNumbers.base0035=Projected.baseline 11 ClassNumbers.cap0035 ∧
    Projected.Bounded (catalogue 35) ClassNumbers.cap0035 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0035_0 ClassNumbers.raw0035_1 <;> decide +kernel

theorem verified0041 : (catalogue 41).count=11 ∧ (catalogue 41).axis=0 ∧
    ClassNumbers.base0041=Projected.baseline 11 ClassNumbers.cap0041 ∧
    Projected.Bounded (catalogue 41) ClassNumbers.cap0041 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0041_0 ClassNumbers.raw0041_1 <;> decide +kernel

theorem verified0066 : (catalogue 66).count=9 ∧ (catalogue 66).axis=0 ∧
    ClassNumbers.base0066=Projected.baseline 9 ClassNumbers.cap0066 ∧
    Projected.Bounded (catalogue 66) ClassNumbers.cap0066 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0066_0 ClassNumbers.raw0066_1 <;> decide +kernel

theorem verified0098 : (catalogue 98).count=9 ∧ (catalogue 98).axis=0 ∧
    ClassNumbers.base0098=Projected.baseline 9 ClassNumbers.cap0098 ∧
    Projected.Bounded (catalogue 98) ClassNumbers.cap0098 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0098_0 ClassNumbers.raw0098_1 <;> decide +kernel

theorem verified0130 : (catalogue 130).count=9 ∧ (catalogue 130).axis=0 ∧
    ClassNumbers.base0130=Projected.baseline 9 ClassNumbers.cap0130 ∧
    Projected.Bounded (catalogue 130) ClassNumbers.cap0130 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0130_0 ClassNumbers.raw0130_1 <;> decide +kernel

theorem verified0150 : (catalogue 150).count=9 ∧ (catalogue 150).axis=0 ∧
    ClassNumbers.base0150=Projected.baseline 9 ClassNumbers.cap0150 ∧
    Projected.Bounded (catalogue 150) ClassNumbers.cap0150 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0150_0 ClassNumbers.raw0150_1 <;> decide +kernel

end Levine.BookPair.ClassModels
