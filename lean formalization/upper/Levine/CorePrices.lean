import Levine.Atlas
import Levine.GraphBounds
import Levine.ProfileData
import Levine.Terminal.Physical

/-! A dual solution assigns a nonnegative weight to each of the fifteen
exterior rows. Its weighted score uses one label on all fifteen rows.
The same formula works after conditioning on any additional hats. -/

namespace Levine.CorePrices

open Anchor CutSpace FiniteGame Certificate Finset QuotientBridge Terminal GraphRelabel OldProfile
open scoped BigOperators Classical

structure Dual (k : Fin 10) where
  m : Model (coreScreen k).size
  edge_eq : m.edge=(coreScreen k).edge
  positive : 0<m.normalWeight
  normals : m.weightsCorrect
  coefficients : m.coefficientsCorrect
  num : ℕ
  den : ℕ
  den_pos : 0<den
  total : (den:ℤ)*supportSum (List.ofFn m.coeff) zeros =
    (num:ℤ)*2^(coreScreen k).size*m.normalWeight

def Dual.score {k : Fin 10} (d : Dual k) (w : Word (coreScreen k).size) (r : Label) : ℤ :=
  ∑ t, (d.m.normal t:ℤ)*d.m.exterior t w r

theorem Dual.wordwise {k : Fin 10} (d : Dual k) (w : Word (coreScreen k).size) (r : Label) :
    d.score w r ≤ maximum 4 (tableAt _ d.m.coeff zeros w) :=
  (score_eq d.m d.normals d.coefficients w r).le.trans (lookup_le_maximum _ _ _)

theorem Dual.actual {k : Fin 10} (d : Dual k) {n : ℕ} (B : ℝ) (i j : Point → Fin n)
    (f : Word n → Four →ₗ[Bit] Bit) (rows : Bounds B i j f) (e : Fin (coreScreen k).size ↪ Fin n)
    (he : d.m.realizes e i j) :
    (d.m.normalWeight:ℝ)*B ≤ (∑ x : Word n, (d.score (fun a => x (e a)) (SevenPhysical.label (f x)) : ℝ)) /
      wordCount n := by
  let nu := fun _ : Word (coreScreen k).size => (wordCount (coreScreen k).size:ℚ)⁻¹
  let p := ObservedHats.law e (fun x => SevenPhysical.label (f x))
  let v (t : Slot) := expectation nu p (fun x r => ((d.m.exterior t x r:ℤ):ℚ))
  have bound (t : Slot) : B ≤ (v t:ℝ) := by
    apply (rows (numbered t)).trans_eq
    rw [show v t=_ from row_on_physical d.m e i j he f t]
    simp only [rowMean,rowSum,Rat.cast_div,Rat.cast_intCast,Rat.cast_natCast]
  have priced : ∑ t, (d.m.normal t : ℚ)*v t =
      (∑ x : Word n, (d.score (fun a => x (e a)) (SevenPhysical.label (f x)) : ℚ)) / wordCount n := by
    calc ∑ t, (d.m.normal t : ℚ)*v t =
        expectation nu p (fun x r => (d.score x r:ℚ)) := by
          simp only [Dual.score,Int.cast_sum,Int.cast_mul,Int.cast_natCast,
            expectation_sum,expectation_scale,v]
       _ = _ := by rw [ObservedHats.expectation_law,div_eq_inv_mul]
  have realPrice := congrArg (fun q : ℚ => (q:ℝ)) priced
  push_cast at realPrice
  rw [←realPrice,Model.normalWeight,Nat.cast_sum,Finset.sum_mul]
  exact sum_le_sum fun t _ => mul_le_mul_of_nonneg_left (bound t) (Nat.cast_nonneg _)

theorem Dual.support_mean {k : Fin 10} (d : Dual k) {n : ℕ} (f : Word n → Four →ₗ[Bit] Bit)
    (e : Fin (coreScreen k).size ↪ Fin n) :
    (∑ x : Word n, (d.score (fun a => x (e a)) (SevenPhysical.label (f x)):ℝ)) / wordCount n ≤
      d.m.normalWeight*((d.num:ℝ)/d.den) := by
  let cap (x : Word (coreScreen k).size) := maximum 4 (tableAt _ d.m.coeff zeros x)
  let p := ObservedHats.law e (fun x => SevenPhysical.label (f x))
  let nu := fun _ : Word (coreScreen k).size => (wordCount (coreScreen k).size:ℚ)⁻¹
  have h := expectation_mono nu (by intro x; positivity) p
    (f:=fun x r => (d.score x r:ℚ)) (g:=fun x _ => (cap x:ℚ))
    (fun x r => by
      change (d.score x r:ℚ) ≤ (maximum 4 (tableAt _ d.m.coeff zeros x):ℚ)
      exact_mod_cast d.wordwise x r)
  have right : expectation nu p (fun x _ => (cap x:ℚ)) =
      (supportSum (List.ofFn d.m.coeff) zeros:ℚ) / wordCount (coreScreen k).size := by
    simp only [expectation,←Finset.sum_mul,p.total,one_mul,nu,←Finset.mul_sum,div_eq_inv_mul]
    rw [←Int.cast_sum,show (∑ x, cap x) = _ from (supportSum_ofFn _ _).symm]
  rw [right,ObservedHats.expectation_law,←div_eq_inv_mul] at h
  have N : wordCount (coreScreen k).size = 2^(coreScreen k).size := by simp [wordCount,Word]
  have abs : (d.den:ℚ)*(supportSum (List.ofFn d.m.coeff) zeros:ℚ) =
      (d.num:ℚ)*(wordCount (coreScreen k).size:ℚ)*d.m.normalWeight := by
    rw [N]
    exact_mod_cast d.total
  have C : (supportSum (List.ofFn d.m.coeff) zeros:ℚ) / wordCount (coreScreen k).size =
      d.m.normalWeight*((d.num:ℚ)/d.den) := by
    field_simp [ne_of_gt d.den_pos,show wordCount (coreScreen k).size≠0 from ne_of_gt Fintype.card_pos]
    linarith only [abs]
  rw [C] at h
  have hr := (Rat.cast_le (K:=ℝ)).mpr h
  push_cast at hr
  exact hr

theorem Dual.physical_upper {k : Fin 10} (d : Dual k) {n : ℕ} (hn : 0<n) (g : Strategy n)
    {T : Three →ₗ[Bit] Observations n} (hT : Maximizes (halfRange hn g) T) (y : Observations n)
    (occ : OccursOnChart hn g T y (coreScreen k).row) :
    exterior (halfRange hn g) T y ≤ (d.num:ℝ)/d.den := by
  obtain ⟨c,hc⟩ := occ
  obtain ⟨e,he⟩ := (coreScreen k).placement hc
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let f := fun x => selectedLabel S (g x)
  have placed : d.m.realizes e (c.head i j) (c.head j i) := by
    intro v
    rw [d.edge_eq]
    exact he v
  have rows := bounds_change c i j f (physical_bounds hn g hT y i j f (OrderedChart.range_eq hn g S)).1
  have main := d.actual _ _ _ _ rows e placed
  exact le_of_mul_le_mul_left (main.trans (d.support_mean _ e)) (Nat.cast_pos.mpr d.positive)

end Levine.CorePrices
