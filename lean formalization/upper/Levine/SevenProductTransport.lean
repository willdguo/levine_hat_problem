import Levine.SevenProductAligned
import Levine.SevenProductSurvivors

/-! Physical words, read tables, and product endpoints in the common
seven-hat placement. The two strategy values are taken on the complete
physical word before any coordinates are restricted. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

def canonicalRight (v : Layout) (i : Fin 7) : Fin 7 := Fin.ofNat 7 (nibble v.secondHats i.val).val

theorem common_hats {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (A : Chart hn g T y) (B : Chart hn g T z) (k : Fin 30)
    (L : (survivor k).Matches A B) :
    ∀ i,A.hats (canonicalRight (survivor k) i)=B.hats i := by
  obtain ⟨e,hA,hB,_,_⟩ := L
  intro i
  have eq : (survivor k).a (canonicalRight (survivor k) i) = (survivor k).b i := by
    apply Fin.ext
    change (nibble (survivor k).secondHats i.val).val%7 =
      (nibble (survivor k).secondHats i.val).val%(survivor k).width
    rw [Layout.width,survivor_zero,Nat.add_zero]
  rw [← hA,eq,hB]

theorem read_scores {n : ℕ} (a b : GraphRelabel.Change) (v : Layout)
    (rev : v.reverse=(b.reverseAll != a.reverseAll)) (core : Fin 7 ↪ Fin n)
    (i j : State) (A : (Gauge.ofChange a).read (first i)=v.P.read (first j))
    (B : (Gauge.ofChange b).read (second i)=v.Q.read (second j)) (x : Word n) :
    (Gauge.ofChange a).score id (restrict core x) (first i)+
      (Gauge.ofChange b).score (canonicalRight v) (restrict core x) (second i) =
    v.P.score id (restrict core (a.word x)) (first j)+
      v.Q.score (canonicalRight v) (restrict core (a.word x)) (second j) := by
  simp only [Gauge.score,A,B]
  cases ha : a.reverseAll <;> cases hb : b.reverseAll <;>
    simp [Gauge.ofChange,Layout.P,Layout.Q,GraphRelabel.Change.word,restrict,rev,ha,hb,FiniteGame.flip]

def reorder {I : Type*} (s : ℤ) (negate : Bool) (p : I×I) : I×I :=
  if decide (s=-1) != negate then p.swap else p

theorem aligned_arrow {n : ℕ} (a : GraphRelabel.Change) (x : Word n) (p : Fin n × Fin n)
    (s f g : ℤ) (h : |s|=1) (phase : g=s*f) :
    (indicator ((a.word x) (reorder s a.reverseAll p).1)-
      indicator ((a.word x) (reorder s a.reverseAll p).2))*g =
      (indicator (x p.1)-indicator (x p.2))*f := by
  have e : s=1 ∨ s=-1 := abs_eq (by norm_num) |>.mp h
  rcases e with rfl|rfl <;> cases b : a.reverseAll <;>
    cases i : x p.1 <;> cases j : x p.2 <;>
    simp [GraphRelabel.Change.word,FiniteGame.flip,reorder,phase,indicator,b,i,j]

noncomputable def originalEdges {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y z : Observations n) (u : Square) : Fin n × Fin n :=
  (head hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u)),
   tail hn g (extend T (y+z)) (Product.outerPoint (AnchorPrice.threeEquiv u)))

theorem original_slot {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y z : Observations n) (x : Word n) (u : Square) (i : State) :
    Product.slotScore hn g T y z (AnchorPrice.threeEquiv u) x (Triangle.decode (first i)) (Triangle.decode (second i)) =
    ((indicator (x (originalEdges hn g T y z u).1)-indicator (x (originalEdges hn g T y z u).2))*phase u i:ℤ) := by
  simp only [Product.slotScore,originalEdges,phase_eq,Int.cast_mul,Int.cast_sub]

end Levine.SevenProduct
