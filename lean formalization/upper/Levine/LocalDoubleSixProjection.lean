import Levine.LocalDoubleContraction

/-! Contract a pair of edges of a graph of cut rank six. If their top
two coordinates are independent, every column can be reduced modulo
the pair to a unique four-coordinate column. The surviving columns
must be pairwise differences of at most five labels. -/

namespace Levine.LocalDoubleCut.Six

open Anchor CutSpace QuotientBridge RankEight.Fourier GraphicMinor
open Quotient (Cube)
open GraphicMinor.Codes (word)

set_option maxHeartbeats 700000

abbrev Pivot := Fin 15 × Fin 15

def det (a b : Cube 6) : Bit := a 4 * b 5 + a 5 * b 4

def reduce (a b u : Cube 6) : Cube 6 := u + det u b • a + det a u • b

def low (u : Cube 6) : Cube 4 := fun j => u j.castSucc.castSucc

def project (a b u : Cube 6) : Cube 4 := low (reduce a b u)

private theorem high_zero {a b : Cube 6} (ok : det a b = 1) (u : Cube 6) :
    reduce a b u 4 = 0 ∧ reduce a b u 5 = 0 := by
  have core : ∀ a b c d s t : Bit, a*d+b*c = 1 →
      s + (s*d+t*c)*a + (a*t+b*s)*c = 0 ∧
      t + (s*d+t*c)*b + (a*t+b*s)*d = 0 := by decide
  exact core (a 4) (a 5) (b 4) (b 5) (u 4) (u 5) ok

private theorem truncate (v y : Cube 6) (h₄ : v 4 = 0) (h₅ : v 5 = 0) :
    pairing v y = pairing (low v) (low y) := by
  change (∑ j, v j * y j) = ∑ j, low v j * low y j
  rw [Fin.sum_univ_castSucc,Fin.sum_univ_castSucc]
  change (∑ j, low v j * low y j) + v 4 * y 4 + v 5 * y 5 = _
  rw [h₄,h₅,zero_mul,zero_mul,add_zero,add_zero]

private theorem add (u v y : Cube 6) (r : Bit) :
    pairing (u + r • v) y = pairing u y + r * pairing v y := by
  simp [pairing, Quotient.dot, add_mul, Finset.sum_add_distrib, Finset.mul_sum, mul_assoc]

theorem reads {a b : Cube 6} (ok : det a b = 1) (u y : Cube 6)
    (ha : pairing a y = 0) (hb : pairing b y = 0) :
    pairing u y = pairing (project a b u) (low y) := by
  obtain ⟨h₄,h₅⟩ := high_zero ok u
  rw [project, ← truncate _ _ h₄ h₅, reduce, add, add, ha, hb]
  simp

theorem graphic {n : ℕ} {i j : Point → Fin n} {c : Fin 15 → Cube 6}
    (rank : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6)
    (fits : ∀ X, ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (c e) y)
    (p : Pivot) (ok : det (c p.1) (c p.2) = 1) :
    ∃ m ∈ Full.Roster.masks,
      ∀ e, m.testBit (word (project (c p.1) (c p.2) (c e))).val = true := by
  refine Contraction.graphic (q:=2) (c:=fun e => project (c p.1) (c p.2) (c e))
    ![numbered p.1, numbered p.2] rank ?_
  intro X same
  obtain ⟨y,eq⟩ := fits X
  refine ⟨low y,fun e => (eq e).trans (reads ok _ _ ?_ ?_)⟩
  · exact (eq p.1).symm.trans (same 0)
  · exact (eq p.2).symm.trans (same 1)

end Levine.LocalDoubleCut.Six
