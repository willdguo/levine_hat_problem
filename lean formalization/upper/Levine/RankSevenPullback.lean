import Levine.RankEightFourier
import Levine.Quotient.Descent

/-! Restriction of a Walsh table to any linear image. For a frequency
on the domain, sum the old coefficients over every frequency that
pulls back to it. This identity applies whether or not the coordinate
map is injective. In particular the rank-eight tables can be reused
on their embedded rank-seven subspaces. -/

namespace Levine.RankSeven.Pullback

open Anchor Quotient RankEight.Fourier Finset
open private total_character dot_add_left from Levine.Quotient.Descent
open scoped BigOperators Classical

def transpose {d e : ℕ} (L : Cube d→ₗ[Bit] Cube e) (w : Cube e) : Cube d :=
  fun i=>pairing w (L (GraphicMinor.coordinate i))

theorem pull_character {d e : ℕ} (L : Cube d→ₗ[Bit] Cube e) (w : Cube e) (x : Cube d) :
    dot (transpose L w) x=dot w (L x) := dual_ext ((pairing w).comp L) x

private theorem orthogonal_characters {d : ℕ} (a b : Cube d) :
    (∑ x : Cube d,character (dot a x)*character (dot b x))=
      if a=b then (Fintype.card (Cube d):ℤ) else 0 := by
  have pair (x : Cube d) : character (dot a x)*character (dot b x)=character (dot x (a+b)) := by
    rw [←character_add,←dot_add_left]
    simp [dot,mul_comm]
  have isZero : a+b=0 ↔ a=b := by
    constructor
    · intro h
      funext i
      exact (by decide : ∀ c t : Bit,c+t=0→c=t) _ _ (congrFun h i)
    · rintro rfl
      funext i
      exact (by decide : ∀ c : Bit,c+c=0) _
  simp only [pair,total_character,isZero]

theorem inversion {d : ℕ} (f : Cube d→ℤ) (x : Cube d) :
    (∑ w : Cube d,character (dot w x)*coefficient f w)=(Fintype.card (Cube d):ℤ)*f x := by
  unfold coefficient
  simp only [Finset.mul_sum,←mul_assoc]
  rw [sum_comm]
  have swap (u v : Cube d) : dot u v=dot v u := by simp [dot,mul_comm]
  have eq (y : Cube d) : (∑ w : Cube d, character (dot w x)*character (dot w y)*f y)=
      (if x=y then (Fintype.card (Cube d):ℤ) else 0)*f y := by
    rw [←Finset.sum_mul]
    exact congrArg (·*f y) (by simpa only [swap _ x,swap _ y] using orthogonal_characters x y)
  simp [eq,ite_mul]

theorem spectrum {d e : ℕ} (L : Cube d→ₗ[Bit] Cube e) (f : Cube e→ℤ) (z : Cube d) :
    (Fintype.card (Cube e):ℤ)*coefficient (fun x=>f (L x)) z=
      (Fintype.card (Cube d):ℤ)*
        ∑ w∈univ.filter (fun w : Cube e=>transpose L w=z),coefficient f w := by
  have term (x : Cube d) : (Fintype.card (Cube e):ℤ)*(character (dot z x)*f (L x))=
      ∑ w : Cube e,(character (dot z x)*character (dot (transpose L w) x))*coefficient f w := by
    simp only [pull_character,mul_assoc,←Finset.mul_sum,inversion]
    ring
  calc
    _ = ∑ x : Cube d,(Fintype.card (Cube e):ℤ)*(character (dot z x)*f (L x)) := by
      rw [←Finset.mul_sum];rfl
    _ = ∑ w : Cube e,(if z=transpose L w then (Fintype.card (Cube d):ℤ) else 0)*coefficient f w := by
      simp only [term]
      rw [sum_comm]
      apply sum_congr rfl
      intro w _
      rw [←Finset.sum_mul,orthogonal_characters]
    _ = _ := by
      simp only [Finset.mul_sum,Finset.sum_filter,ite_mul,zero_mul]
      apply sum_congr rfl
      intro w _
      by_cases h:z=transpose L w <;> simp [h,eq_comm]

end Levine.RankSeven.Pullback
