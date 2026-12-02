import Levine.RankEightScores

namespace Levine.RankEight

open Quotient

private theorem count_xor (l : List ℕ) (u v : ℕ) :
    ((l.filter (fun i => (u ^^^ v).testBit i)).length)%2 =
      ((l.filter (fun i => u.testBit i)).length + (l.filter (fun i => v.testBit i)).length)%2 := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [Nat.testBit_xor] at ih
    cases hu : u.testBit i <;> cases hv : v.testBit i <;>
      simp [List.filter_cons,Nat.testBit_xor,hu,hv] <;> omega

theorem pairBit_add (u v m : ℕ) :
    pairBit (u ^^^ v) m=(pairBit u m+pairBit v m)%2 := by
  unfold pairBit pop15
  rw [Nat.and_xor_distrib_right,count_xor]
  omega

private def bit (z m : ℕ) : Fin 2 := ⟨pairBit z m,Nat.mod_lt _ (by decide)⟩

private theorem pack3 : ∀ a b c x y z : Fin 2,
    ((a.val+x.val)%2+2*((b.val+y.val)%2)+4*((c.val+z.val)%2)) =
      (a.val+2*b.val+4*c.val) ^^^ (x.val+2*y.val+4*z.val) := by decide

private theorem pack4 : ∀ a b c d x y z t : Fin 2,
    ((a.val+x.val)%2+2*((b.val+y.val)%2)+4*((c.val+z.val)%2)+8*((d.val+t.val)%2)) =
      (a.val+2*b.val+4*c.val+8*d.val) ^^^ (x.val+2*y.val+4*z.val+8*t.val) := by decide

theorem syndrome_add (s : Shape) (u v : ℕ) :
    syndrome s (u ^^^ v)=syndrome s u ^^^ syndrome s v := by
  cases s
  · simp only [syndrome,pairBit_add]
    exact pack4 (bit u 2729) (bit u 3274) (bit u 244) (bit u 3844)
      (bit v 2729) (bit v 3274) (bit v 244) (bit v 3844)
  · simp only [syndrome,pairBit_add]
    exact pack3 (bit u 817) (bit u 122) (bit u 1922) (bit v 817) (bit v 122) (bit v 1922)

theorem exterior_add (s : Shape) (u v : ℕ) :
    exterior s (u ^^^ v)=exterior s u ^^^ exterior s v := Nat.shiftRight_xor_distrib

theorem syndrome_lt (s : Shape) (w : ℕ) : syndrome s w<2^(width s+1) := by
  have h (m) : pairBit w m < 2 := Nat.mod_lt _ (by decide)
  cases s <;> simp only [syndrome,width]
  · have := h 2729; have := h 3274; have := h 244; have := h 3844; omega
  · have := h 817; have := h 122; have := h 1922; omega

/-- The masks used for the syndrome are precisely the physical simplex
generators in each of the two packed coordinate systems. -/
theorem generators :
    (physicalWord .tetrahedron 2729=simplexMask 1 ∧ physicalWord .tetrahedron 3274=simplexMask 2 ∧
     physicalWord .tetrahedron 244=simplexMask 4 ∧ physicalWord .tetrahedron 3844=simplexMask 8) ∧
    (physicalWord .doubled 817=simplexMask 3 ∧ physicalWord .doubled 122=simplexMask 4 ∧
     physicalWord .doubled 1922=simplexMask 8) := by decide +kernel

end Levine.RankEight
