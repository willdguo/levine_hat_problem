import Levine.BookPairClassNumbers.Part000
import Levine.BookPairClassNumbers.Part001
import Levine.BookPairClassNumbers.Part002
import Levine.BookPairClassNumbers.Part003
import Levine.BookPairClassNumbers.Part004
import Levine.BookPairClassNumbers.Part005
import Levine.BookPairClassNumbers.Part007
import Levine.BookPairClassNumbers.Part008
import Levine.BookPairClassNumbers.Part010
import Levine.BookPairProjectedModel
import Levine.BookPairCatalogue

namespace Levine.BookPair.ClassModels
set_option maxRecDepth 65536
set_option maxHeartbeats 80000000

theorem verified0000 : (catalogue 0).count=9 ∧ (catalogue 0).axis=0 ∧
    ClassNumbers.base0000=Projected.baseline 9 ClassNumbers.cap0000 ∧
    Projected.Bounded (catalogue 0) ClassNumbers.cap0000 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0000_0 ClassNumbers.raw0000_1 <;> decide +kernel

theorem verified0001 : (catalogue 1).count=10 ∧ (catalogue 1).axis=0 ∧
    ClassNumbers.base0001=Projected.baseline 10 ClassNumbers.cap0001 ∧
    Projected.Bounded (catalogue 1) ClassNumbers.cap0001 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0001_0 ClassNumbers.raw0001_1 <;> decide +kernel

theorem verified0003 : (catalogue 3).count=10 ∧ (catalogue 3).axis=0 ∧
    ClassNumbers.base0003=Projected.baseline 10 ClassNumbers.cap0003 ∧
    Projected.Bounded (catalogue 3) ClassNumbers.cap0003 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0003_0 ClassNumbers.raw0003_1 <;> decide +kernel

theorem verified0004 : (catalogue 4).count=11 ∧ (catalogue 4).axis=0 ∧
    ClassNumbers.base0004=Projected.baseline 11 ClassNumbers.cap0004 ∧
    Projected.Bounded (catalogue 4) ClassNumbers.cap0004 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0004_0 ClassNumbers.raw0004_1 <;> decide +kernel

theorem verified0006 : (catalogue 6).count=10 ∧ (catalogue 6).axis=0 ∧
    ClassNumbers.base0006=Projected.baseline 10 ClassNumbers.cap0006 ∧
    Projected.Bounded (catalogue 6) ClassNumbers.cap0006 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0006_0 ClassNumbers.raw0006_1 <;> decide +kernel

theorem verified0008 : (catalogue 8).count=12 ∧ (catalogue 8).axis=0 ∧
    ClassNumbers.base0008=Projected.baseline 12 ClassNumbers.cap0008 ∧
    Projected.Bounded (catalogue 8) ClassNumbers.cap0008 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0008_0 ClassNumbers.raw0008_1 <;> decide +kernel

theorem verified0015 : (catalogue 15).count=9 ∧ (catalogue 15).axis=0 ∧
    ClassNumbers.base0015=Projected.baseline 9 ClassNumbers.cap0015 ∧
    Projected.Bounded (catalogue 15) ClassNumbers.cap0015 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0015_0 ClassNumbers.raw0015_1 <;> decide +kernel

theorem verified0016 : (catalogue 16).count=10 ∧ (catalogue 16).axis=0 ∧
    ClassNumbers.base0016=Projected.baseline 10 ClassNumbers.cap0016 ∧
    Projected.Bounded (catalogue 16) ClassNumbers.cap0016 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0016_0 ClassNumbers.raw0016_1 <;> decide +kernel

theorem verified0018 : (catalogue 18).count=10 ∧ (catalogue 18).axis=0 ∧
    ClassNumbers.base0018=Projected.baseline 10 ClassNumbers.cap0018 ∧
    Projected.Bounded (catalogue 18) ClassNumbers.cap0018 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0018_0 ClassNumbers.raw0018_1 <;> decide +kernel

theorem verified0024 : (catalogue 24).count=9 ∧ (catalogue 24).axis=0 ∧
    ClassNumbers.base0024=Projected.baseline 9 ClassNumbers.cap0024 ∧
    Projected.Bounded (catalogue 24) ClassNumbers.cap0024 := by
  refine ⟨by decide +kernel,by decide +kernel,by decide +kernel,?_⟩
  apply Projected.bounded_of_checked _ _ ClassNumbers.raw0024_0 ClassNumbers.raw0024_1 <;> decide +kernel

end Levine.BookPair.ClassModels
