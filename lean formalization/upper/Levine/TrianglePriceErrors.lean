import Levine.TrianglePricePhysical
import Levine.TrianglePrescription

namespace Levine.Triangle.Price

open Terminal FiniteGame Anchor CutSpace QuotientBridge Finset
open scoped BigOperators Classical

def wrong (h : Word 3) (r : Fin 16) : Prop := ¬mono h ∧ r ≠ Local.target h

def difference (h : Word 3) (r : Fin 16) := r.val ^^^ (Local.target h).val

noncomputable def mass {n : ℕ} (P : Word n → Prop) : ℝ :=
  (∑ x, if P x then (1 : ℝ) else 0) / wordCount n

theorem mass_nonneg {n : ℕ} (P : Word n → Prop) : 0 ≤ mass P := by
  unfold mass
  positivity

noncomputable def bitErrors {n : ℕ} (h : Word n → Word 3) (r : Word n → Fin 16) (a : Fin 16) :
    ℝ := mass (fun x => wrong (h x) (r x) ∧ difference (h x) (r x) = a.val)

noncomputable def groupErrors {n : ℕ} (h : Word n → Word 3) (r : Word n → Fin 16) (a : Fin 16) :
    ℝ := mass (fun x => wrong (h x) (r x) ∧ difference (h x) (r x) ≠ a.val)

private theorem avg_split {n : ℕ} (h : Word n → Word 3) (r : Word n → Fin 16) (a : Fin 16)
    (b : Bonus) (k l : ℝ)
    (he : ∀ v s, (b.charge v s : ℝ) =
      k*(if wrong v s ∧ difference v s = a.val then 1 else 0) +
      l*(if wrong v s ∧ difference v s ≠ a.val then 1 else 0)) :
    ((∑ x : Word n, b.charge (h x) (r x) : ℤ) : ℝ) / wordCount n =
      k * bitErrors h r a + l * groupErrors h r a := by
  simp only [Int.cast_sum, he, sum_add_distrib, ← Finset.mul_sum, bitErrors, groupErrors, mass]
  ring_nf

theorem primary_mean {n : ℕ} (h : Word n → Word 3) (r : Word n → Fin 16) (a : Fin 16) :
    ((∑ x : Word n, Bonus.primary.charge (h x) (r x) : ℤ) : ℝ) / wordCount n =
      16 * bitErrors h r a + 16 * groupErrors h r a := by
  apply avg_split
  intro v s
  by_cases hm : mono v <;> by_cases hs : s = Local.target v <;>
    by_cases hd : difference v s = a.val <;> simp [Bonus.charge,wrong,hm,hs,hd]

theorem secondary_mean {n : ℕ} (h : Word n → Word 3) (r : Word n → Fin 16) (a : Fin 16) (u : ℕ) :
    ((∑ x : Word n, (Bonus.secondary a u).charge (h x) (r x) : ℤ) : ℝ) / wordCount n =
      (4*(u : ℝ)) * bitErrors h r a + (u : ℝ) * groupErrors h r a := by
  apply avg_split
  intro v s
  by_cases hm : mono v <;> by_cases hs : s = Local.target v <;>
    by_cases hd : difference v s = a.val <;> simp_all [Bonus.charge,wrong,difference]

private theorem divide_slope {B C q η W u k : ℝ} (hu : 0 < u) (hgap : 0 ≤ C-B)
    (hbudget : W*B + (4*u*q + u*η) ≤ W*C) (hratio : 32*W ≤ k*(4*u)) :
    q+η/4 ≤ (k/32)*(C-B) := by
  have hr := mul_le_mul_of_nonneg_right hratio hgap
  apply le_of_mul_le_mul_left (a := 4*u) _ (by positivity)
  nlinarith only [hr, hbudget]

/-- The two local error prices hold for every physical realization and
every possible old-chart normal in the twelve admissible slots. -/
theorem Record.local_errors_of_rows (c : Record) {n : ℕ} (B : ℝ) (i j : Point → Fin n)
    (f : Word n → Four →ₗ[Bit] Bit) (hrows : GraphRelabel.Bounds B i j f)
    (e : Fin c.graph.n ↪ Fin n) (he : c.graph.placement e i j) (a : Fin 16) (ha : a ∈ shifts)
    (hhigh : 16/5 < B) :
    let h := hats (e ∘ c.graph.heads)
    let r := fun x => SevenPhysical.label (f x)
    let q := bitErrors h r a
    let η := groupErrors h r a
    q + η ≤ (3/4)*(13/4-B) ∧ q + η/4 ≤ (13/32)*(13/4-B) := by
  let h := hats (e ∘ c.graph.heads)
  let r := fun x => SevenPhysical.label (f x)
  let q := bitErrors h r a
  let η := groupErrors h r a
  change q + η ≤ (3/4)*(13/4-B) ∧ q + η/4 ≤ (13/32)*(13/4-B)
  have hη : 0 ≤ η := mass_nonneg _
  have hq : 0 ≤ q := mass_nonneg _
  have hb : 16/5 < B := hhigh
  let C := (c.kind.num : ℝ) / c.kind.den
  have hp := c.primary.of_rows B i j f hrows e he
  have w : c.primary.m.normalWeight = 12 := c.primary.ratio
  change _ * B + ((∑ x : Word n, Bonus.primary.charge (h x) (r x) : ℤ) : ℝ) / wordCount n ≤ _ * C at hp
  rw [w, primary_mean h r a] at hp
  change (12 : ℝ)*B + (16*q+16*η) ≤ 12*C at hp
  have hc : 0 ≤ C - B := by linarith
  have hC : C ≤ 13/4 := by rcases ck : c.kind with _|_|_ <;> norm_num [C,ck,Limit.num,Limit.den]
  refine ⟨by linarith, ?_⟩
  by_cases h₃ : c.kind = .third
  · have hv : C = 77/24 := by norm_num [C,h₃,Limit.num,Limit.den]
    linarith
  · obtain ⟨u, ⟨p⟩⟩ := c.secondary_exists h₃ a ha
    have hs := p.of_rows B i j f hrows e he
    change _ * B + ((∑ x : Word n, (Bonus.secondary a u).charge (h x) (r x) : ℤ) : ℝ) /
      wordCount n ≤ _ * C at hs
    rw [secondary_mean] at hs
    have H := p.ratio
    change 0 < u ∧ 32*p.m.normalWeight ≤ (if c.kind = .first then 13 else 15)*(4*u) at H
    have hu : (0 : ℝ) < u := by exact_mod_cast H.1
    let k : ℕ := if c.kind = .first then 13 else 15
    have hk : (32 : ℝ)*p.m.normalWeight ≤ (k : ℝ)*(4*u) := by exact_mod_cast H.2
    have hlocal : q+η/4 ≤ ((k : ℝ)/32)*(C-B) := divide_slope hu hc hs hk
    rcases ck : c.kind with _|_|_
    · simpa [C,k,ck,Limit.num,Limit.den] using hlocal
    · have hv : C = 155/48 := by norm_num [C,ck,Limit.num,Limit.den]
      have hk' : k = 15 := by simp [k,ck]
      rw [hv,hk'] at hlocal
      push_cast at hlocal
      linarith
    · exact (h₃ ck).elim

theorem Record.local_errors (c : Record) {n : ℕ} (hn : 0 < n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T) (y : Observations n)
    (i j : Point → Fin n) (f : Word n → Four →ₗ[Bit] Bit)
    (hr : ∀ w : Point, halfRange hn g ((extend T y) w.1) =
      (↑(∑ x, value i j f x w) : ℝ) / (wordCount n : ℝ))
    (e : Fin c.graph.n ↪ Fin n) (he : c.graph.placement e i j) (a : Fin 16) (ha : a ∈ shifts)
    (hhigh : 16/5 < exterior (halfRange hn g) T y) :
    let B := exterior (halfRange hn g) T y
    let h := hats (e ∘ c.graph.heads)
    let r := fun x => SevenPhysical.label (f x)
    let q := bitErrors h r a
    let η := groupErrors h r a
    q + η ≤ (3/4)*(13/4-B) ∧ q + η/4 ≤ (13/32)*(13/4-B) :=
  c.local_errors_of_rows _ i j f (GraphRelabel.physical_bounds hn g hT y i j f hr).1 e he a ha hhigh

end Levine.Triangle.Price
