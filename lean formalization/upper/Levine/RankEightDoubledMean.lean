import Levine.RankEightDoubledSum
import Levine.RankEightDoubledBounds
import Levine.RankEightFibers

namespace Levine.RankEight.Doubled

open Quotient SpaceCensus Finset
open scoped BigOperators Classical

/-- The bound on the whole Fourier sum, for every annihilator on
which the exterior and formal restrictions distinguish its elements. -/
theorem fourier_sum (A : Submodule Anchor.Bit Q)
    (ri : Function.Injective (fun z : A => restriction z.val))
    (oi : Function.Injective (fun z : A => outside z.val)) :
    (∑ z : A, coefficient (fun x => score .doubled (encode x)) z.val) ≤ 12284 := by
  let a := fiber A (fun z => spectrum (encode z.val))
  let b := fiber A (fun z => outside z.val)
  have valA (z : A) : a (restriction z.val)=spectrum (encode z.val) := fiber_at ri _ _
  have valB (z : A) : b (restriction z.val)=outside z.val := fiber_at ri _ _
  have enc0 : encode (0 : Q)=0 := by simp [encode]
  have r0 : restriction (0:Q)=0 := by
    apply Fin.ext
    change syndrome .doubled (encode (0 : Q))=0
    rw [enc0]
    rfl
  have o0 : outside (0:Q)=0 := by rw [outside,enc0]; rfl
  have a0 : a 0=12201 := by
    have h := valA 0
    simpa only [ZeroMemClass.coe_zero,r0,enc0,constant] using h
  have present (s) (h : b s≠0) : ∃ z : A, restriction z.val=s := by
    by_contra no
    exact h (fiber_missing _ no)
  have inequality := sum_upper a b a0
  have total : (∑ s, a s) ≤ 12284 := by
    apply inequality
    · intro s ns
      by_cases existsZ : ∃ z : A, restriction z.val=s
      · obtain ⟨z,rfl⟩ := existsZ
        rw [valA,valB]
        have nz : outside z.val≠0 := by
          intro eq
          have same : z=0 := oi (show outside z.val=outside (0:A).val from eq.trans o0.symm)
          exact ns (same ▸ r0)
        rw [if_neg nz]
        apply bounds (encoded z.val) (Nat.pos_of_ne_zero nz)
        exact Nat.pos_of_ne_zero (fun h => ns (Fin.ext h))
      · rw [show a s=0 from fiber_missing _ existsZ,show b s=0 from fiber_missing _ existsZ]
        simp
    · intro i j hi hj diff
      obtain ⟨x,rfl⟩ := present i hi
      obtain ⟨y,rfl⟩ := present j hj
      rw [valB,valB]
      exact fun same => diff (congrArg (fun z : A => restriction z.val) (oi same))
    · intro i j hi hj
      obtain ⟨x,rfl⟩ := present i hi
      obtain ⟨y,rfl⟩ := present j hj
      rw [←restriction_add]
      change b (restriction (x+y : A).val)=_
      rw [valB (x+y),valB,valB]
      exact outside_add x.val y.val
  rw [show (∑ s,a s)=∑ z : A, spectrum (encode z.val) from sum_fibers _ _] at total
  simpa only [spectrum_eq] using total

end Levine.RankEight.Doubled
