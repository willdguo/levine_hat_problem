import Levine.SevenProductSamples

/-! Transport of a checked normalized alignment to the original two
seven-hat charts, including the common reversal of all visible signs. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 8192

/-- A placement identifies physical hats and covers the thirty-two possible
common frequencies with the states of the normalized alignment. -/
def Layout.Matches {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (v : Layout) (A : Chart hn g T y) (B : Chart hn g T z) : Prop :=
  ∃ e : Fin v.width ↪ Fin n,
    (∀ k, e (v.a k)=A.hats k) ∧ (∀ k, e (v.b k)=B.hats k) ∧
    v.reverse=(B.change.reverseAll != A.change.reverseAll) ∧
    ∀ i : State, ∃ j : State,
      (Gauge.ofChange A.change).read (first i)=v.P.read (first j) ∧
      (Gauge.ofChange B.change).read (second i)=v.Q.read (second j)

theorem Layout.physical_excludes {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (v : Layout) (s : Samples) (test : v.Check s)
    (A : Chart hn g T y) (B : Chart hn g T z) (hT : Maximizes (halfRange hn g) T)
    (occurs : v.Matches A B) :
    exterior (halfRange hn g) T y ≤ 16/5 ∨ exterior (halfRange hn g) T z ≤ 16/5 := by
  obtain ⟨e,ha,hb,rev,read⟩ := occurs
  apply exclude_seven_pair A B hT e v.a v.b ha hb
  let p := (Gauge.ofChange A.change).score v.a
  let q := (Gauge.ofChange B.change).score v.b
  let mx := jointTop (v.P.score v.a) (v.Q.score v.b)
  have point (w : Word v.width) : jointTop p q w ≤ mx (A.change.word w) := by
    apply Finset.sup'_le
    intro i _
    obtain ⟨j,h1,h2⟩ := read i
    have l : p w (first i)=v.P.score v.a (A.change.word w) (first j) := by
      dsimp only [p,Gauge.score]
      rw [h1]
      cases eq : A.change.reverseAll <;>
        simp [Gauge.ofChange,Layout.P,GraphRelabel.Change.word,eq,FiniteGame.flip]
    have r : q w (second i)=v.Q.score v.b (A.change.word w) (second j) := by
      dsimp only [q,Gauge.score]
      rw [h2]
      cases eq : A.change.reverseAll <;> cases eq' : B.change.reverseAll <;>
        simp [Gauge.ofChange,Layout.Q,GraphRelabel.Change.word,rev,eq,eq',FiniteGame.flip]
    rw [l,r]
    exact Finset.le_sup' (f:=fun j : State => v.P.score v.a (A.change.word w) (first j) +
      v.Q.score v.b (A.change.word w) (second j)) (mem_univ j)
  have sum0 := Finset.sum_le_sum (s:=univ) fun w _ => point w
  have reindex : (∑ w, mx (A.change.word w))=∑ w,mx w := by
    cases e : A.change.reverseAll <;> simp [GraphRelabel.Change.word,e,FiniteGame.sum_flip]
  rw [reindex] at sum0
  have ht := v.incompatible s test
  change 5*(∑ w, mx w) ≤ _ at ht
  change 5*(∑ w,jointTop p q w) ≤ _
  omega

end Levine.SevenProduct
