import Levine.CorePrices
import Levine.SevenProductOverlap

/-! Joint integer prices for any two core graphs. Their vertex sets may
overlap, and both labels must be evaluated on the same physical input.
Multiplication by the opposite normal weight puts both scores over the
same denominator. -/

namespace Levine.CorePrices

open Anchor CutSpace FiniteGame GraphRelabel OldProfile SevenProduct Terminal
open scoped BigOperators Classical

structure Chart {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (k : Fin 10) where
  change : Change
  hats : Fin (coreScreen k).size ↪ Fin n
  placed : let i := OrderedChart.head hn g (extend T y)
           let j := OrderedChart.tail hn g (extend T y)
           ∀ v, change.head i j (QuotientBridge.numbered v)=hats ((coreScreen k).edge v).1 ∧
             change.head j i (QuotientBridge.numbered v)=hats ((coreScreen k).edge v).2

theorem Chart.of_occurs {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} {k : Fin 10} (h : OccursOnChart hn g T y (coreScreen k).row) :
    Nonempty (Chart hn g T y k) := by
  obtain ⟨c,hc⟩ := h
  obtain ⟨e,he⟩ := (coreScreen k).placement hc
  exact ⟨⟨c,e,he⟩⟩

def Dual.readScore {k : Fin 10} (d : Dual k) {m : ℕ} (q : Gauge)
    (a : Fin (coreScreen k).size → Fin m) (x : Word m) (s : Code) : ℤ :=
  d.score (fun t => if q.complement then !(x (a t)) else x (a t)) (q.read s)

theorem Chart.row {m n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} {k : Fin 10} (C : Chart hn g T y k) (d : Dual k)
    (hT : Maximizes (halfRange hn g) T) (e : Fin m ↪ Fin n)
    (a : Fin (coreScreen k).size → Fin m) (place : ∀ t, e (a t)=C.hats t) :
    (d.m.normalWeight:ℝ)*exterior (halfRange hn g) T y ≤ Product.mean (Word n)
      (fun x => (d.readScore (Gauge.ofChange C.change) a (restrict e x)
        (SevenPhysical.label (selectedLabel (extend T y) (g x))) : ℝ)) := by
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let f := fun x => selectedLabel S (g x)
  have he : d.m.realizes C.hats (C.change.head i j) (C.change.head j i) := by
    intro v
    rw [d.edge_eq]
    exact C.placed v
  let F := C.change.selector f
  let raw (x : Word n) : ℝ := d.score (fun t => x (C.hats t)) (SevenPhysical.label (F x))
  have h := d.actual _ _ _ _ (bounds_change C.change i j f
    (physical_bounds hn g hT y i j f (OrderedChart.range_eq hn g S)).1) C.hats he
  change _ ≤ (∑ x,raw x) / Fintype.card (Word n) at h
  rw [← Fintype.expect_eq_sum_div_card,← AnchorPrice.word_expect C.change raw] at h
  rw [mean_expect]
  apply h.trans_eq
  apply Finset.expect_congr rfl
  intro x _
  have inv : C.change.word (C.change.word x)=x := by
    cases b : C.change.reverseAll <;> simp [Change.word,b]
  have hats : (fun t => C.change.word x (C.hats t)) =
      fun t => if C.change.reverseAll then !(restrict e x (a t)) else restrict e x (a t) := by
    funext t
    cases b : C.change.reverseAll <;> simp [Change.word,b,FiniteGame.flip,restrict,place]
  simp only [raw,F,Change.selector,inv,Dual.readScore,Gauge.ofChange,hats,
    Triangle.decode_label,encode_eq,f,S]

theorem Chart.scaled_row {m n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} {k : Fin 10} (C : Chart hn g T y k) (d : Dual k)
    (hT : Maximizes (halfRange hn g) T) (e : Fin m ↪ Fin n)
    (a : Fin (coreScreen k).size → Fin m) (place : ∀ t, e (a t)=C.hats t) (q : ℕ) :
    ((q*d.m.normalWeight:ℕ):ℝ)*exterior (halfRange hn g) T y ≤ Product.mean (Word n)
      (fun x => ((q:ℤ)*d.readScore (Gauge.ofChange C.change) a (restrict e x)
        (SevenPhysical.label (selectedLabel (extend T y) (g x))) : ℝ)) := by
  have h := mul_le_mul_of_nonneg_left (C.row d hT e a place) (Nat.cast_nonneg (α:=ℝ) q)
  simpa only [Nat.cast_mul,Int.cast_natCast,←mul_assoc,mean_expect,Finset.mul_expect] using h

theorem mixed_exclusion {m n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {k l : Fin 10} (A : Chart hn g T y k) (B : Chart hn g T z l)
    (p : Dual k) (q : Dual l) (hT : Maximizes (halfRange hn g) T) (e : Fin m ↪ Fin n)
    (a : Fin (coreScreen k).size → Fin m) (b : Fin (coreScreen l).size → Fin m)
    (ha : ∀ t, e (a t)=A.hats t) (hb : ∀ t, e (b t)=B.hats t)
    (test : Incompatible (q.m.normalWeight*p.m.normalWeight)
      (fun x s => (q.m.normalWeight:ℤ)*p.readScore (Gauge.ofChange A.change) a x s)
      (fun x s => (p.m.normalWeight:ℤ)*q.readScore (Gauge.ofChange B.change) b x s)) :
    exterior (halfRange hn g) T y ≤ 16/5 ∨ exterior (halfRange hn g) T z ≤ 16/5 := by
  apply exclude e (Nat.mul_pos q.positive p.positive) test _ _
    (fun x => Product.actual_compatible T y z (g x))
  · simpa only [Int.cast_mul] using A.scaled_row p hT e a ha q.m.normalWeight
  · simpa only [Int.cast_mul,Nat.mul_comm q.m.normalWeight p.m.normalWeight] using
      B.scaled_row q hT e b hb p.m.normalWeight

end Levine.CorePrices
