import Levine.RankSevenPullback

/-! When a rank-seven cube is a hyperplane in the twelve-bit
coordinate space, each Walsh coefficient is the average of two
entries from the tetrahedral Walsh table. -/

namespace Levine.RankSeven.Pullback

open Anchor Quotient RankEight.Fourier Finset GraphicMinor
open scoped BigOperators Classical

private theorem pair_comm {d : ℕ} (x y : Cube d) : pairing x y=pairing y x := by
  simp [pairing,dot,mul_comm]

def transposeMap {d e : ℕ} (L : Cube d→ₗ[Bit] Cube e) : Cube e→ₗ[Bit] Cube d :=
  LinearMap.pi (fun j=>pairing (L (coordinate j)))

theorem transpose_eq {d e : ℕ} (L : Cube d→ₗ[Bit] Cube e) (w : Cube e) :
    transpose L w=transposeMap L w := funext fun j=>pair_comm _ _

structure Hyperplane {d e : ℕ} (L : Cube d→ₗ[Bit] Cube e) where
  section_ : Cube d→ₗ[Bit] Cube e
  normal : Cube e
  nonzero : normal≠0
  right : (transposeMap L).comp section_=LinearMap.id
  vanish : transposeMap L normal=0
  split : ∀ w : Cube e,w=section_ (transposeMap L w) ∨ w=section_ (transposeMap L w)+normal

theorem pair_spectrum {d e : ℕ} (L : Cube d→ₗ[Bit] Cube e) (p : Hyperplane L)
    (f : Cube e→ℤ) (z : Cube d) :
    (Fintype.card (Cube e):ℤ)*coefficient (fun x=>f (L x)) z=(Fintype.card (Cube d):ℤ)*
      (coefficient f (p.section_ z)+coefficient f (p.section_ z+p.normal)) := by
  classical
  have right (y : Cube d) : transposeMap L (p.section_ y)=y := LinearMap.congr_fun p.right y
  have members : (univ.filter (fun w : Cube e=>transpose L w=z))={p.section_ z,p.section_ z+p.normal} := by
    ext w
    simp only [mem_filter,mem_univ,true_and,transpose_eq,mem_insert,mem_singleton]
    constructor
    · intro h
      simpa only [h] using p.split w
    · rintro (rfl|rfl)
      · exact right _
      · rw [map_add,right,p.vanish,add_zero]
  have diff : p.section_ z≠p.section_ z+p.normal := by
    intro eq
    exact p.nonzero (add_left_cancel ((add_zero (p.section_ z)).trans eq)).symm
  rw [spectrum,members,sum_pair diff]

end Levine.RankSeven.Pullback
