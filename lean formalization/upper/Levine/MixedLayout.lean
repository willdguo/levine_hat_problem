import Levine.CoreSparse
import Levine.CorePriceData
import Levine.SevenProductFrames

/-! A normalized placement of the exceptional graph against another
core. The sixteen labels are read in a common coordinate system, and
the old three bits must agree on every physical input. -/

namespace Levine.Mixed

open Anchor CutSpace FiniteGame Terminal GraphRelabel OldProfile CorePrices Finset
open SevenProduct (Code State Gauge first second inputCount jointTop Incompatible)
open scoped BigOperators Classical

set_option maxHeartbeats 1600000
set_option maxRecDepth 8192

structure Layout where
  other : Fin 10
  extra : ℕ
  hats : ℕ
  leftRead : ℕ
  rightRead : ℕ
  reverse : Bool
  deriving DecidableEq

def Layout.width (v : Layout) := 7+v.extra

def Layout.a (v : Layout) (i : Fin (coreScreen 0).size) : Fin v.width :=
  ⟨i.val,lt_of_lt_of_le (show i.val<7 from i.isLt) (Nat.le_add_right ..)⟩

def Layout.b (v : Layout) (i : Fin (coreScreen v.other).size) : Fin v.width :=
  ⟨((v.hats >>> (5*i.val)) % 32) % v.width,Nat.mod_lt _ (by dsimp [Layout.width]; omega)⟩

def Layout.P (v : Layout) : Gauge := ⟨false,fun r => SevenProduct.nibble v.leftRead r.val⟩
def Layout.Q (v : Layout) : Gauge := ⟨v.reverse,fun r => SevenProduct.nibble v.rightRead r.val⟩

def Layout.Matches {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (v : Layout) (A : Chart hn g T y 0) (B : Chart hn g T z v.other) : Prop :=
  ∃ e : Fin v.width ↪ Fin n, (∀ i,e (v.a i)=A.hats i) ∧ (∀ i,e (v.b i)=B.hats i) ∧
    v.reverse=(B.change.reverseAll != A.change.reverseAll) ∧
    ∀ i : State, ∃ j : State,
      (Gauge.ofChange A.change).read (first i)=v.P.read (first j) ∧
      (Gauge.ofChange B.change).read (second i)=v.Q.read (second j)

def Layout.failsJoint (v : Layout) : Prop :=
  let p := corePrice 0
  let q := corePrice v.other
  Incompatible (q.m.normalWeight*p.m.normalWeight)
    (fun x r => (q.m.normalWeight:ℤ)*p.readScore v.P v.a x r)
    (fun x r => (p.m.normalWeight:ℤ)*q.readScore v.Q v.b x r)

theorem Layout.excludes {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} (v : Layout) (failed : v.failsJoint)
    (A : Chart hn g T y 0) (B : Chart hn g T z v.other) (hT : Maximizes (halfRange hn g) T)
    (placed : v.Matches A B) :
    exterior (halfRange hn g) T y ≤ 16/5 ∨ exterior (halfRange hn g) T z ≤ 16/5 := by
  obtain ⟨e,ha,hb,rev,read⟩ := placed
  let p := corePrice 0
  let q := corePrice v.other
  apply mixed_exclusion A B p q hT e v.a v.b ha hb
  let F (c : Gauge) (w : Word v.width) (i : Code) := (q.m.normalWeight:ℤ)*p.readScore c v.a w i
  let G (c : Gauge) (w : Word v.width) (i : Code) := (p.m.normalWeight:ℤ)*q.readScore c v.b w i
  let mx := jointTop (F v.P) (G v.Q)
  let act := jointTop (F (Gauge.ofChange A.change)) (G (Gauge.ofChange B.change))
  have point (w : Word v.width) : act w≤mx (A.change.word w) := by
    apply Finset.sup'_le
    intro i _
    obtain ⟨j,h1,h2⟩ := read i
    have l : F (Gauge.ofChange A.change) w (first i)=F v.P (A.change.word w) (first j) := by
      dsimp only [F,Dual.readScore]
      rw [h1]
      cases eq : A.change.reverseAll <;> simp [Gauge.ofChange,Layout.P,Change.word,eq,FiniteGame.flip]
    have r : G (Gauge.ofChange B.change) w (second i)=G v.Q (A.change.word w) (second j) := by
      dsimp only [G,Dual.readScore]
      rw [h2]
      cases h : A.change.reverseAll <;> cases h' : B.change.reverseAll <;>
        simp [Gauge.ofChange,Layout.Q,Change.word,rev,h,h',FiniteGame.flip]
    rw [l,r]
    exact Finset.le_sup' (fun j : State => F v.P (A.change.word w) (first j)+
      G v.Q (A.change.word w) (second j)) (mem_univ j)
  have h := Finset.sum_le_sum (s:=univ) fun w _ => point w
  have reindex : (∑ w,mx (A.change.word w))=∑ w,mx w := by
    cases b : A.change.reverseAll <;> simp [Change.word,b,FiniteGame.sum_flip]
  rw [reindex] at h
  change 5*(∑ w,mx w)≤_ at failed
  change 5*(∑ w,act w)≤_
  exact (mul_le_mul_of_nonneg_left h (by decide : (0:ℤ)≤5)).trans failed

end Levine.Mixed
