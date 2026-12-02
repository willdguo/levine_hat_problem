import Levine.SevenProductOverlap
import Levine.SevenProductTable

/-! Sparse certificates for incompatible seven-hat alignments.  A few distinct
visible sign words can force enough loss by themselves. Every other word has
nonnegative loss because its two individual scores are bounded by their maxima. -/

namespace Levine.SevenProduct

open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1000000

structure Layout where
  extra : ℕ
  firstRead : ℕ
  secondRead : ℕ
  secondHats : ℕ
  reverse : Bool
  deriving DecidableEq

def Layout.width (v : Layout) := 7+v.extra

def nibble (n k : ℕ) : Code := Fin.ofNat 16 (n >>> (4*k))

def Layout.a (v : Layout) (i : Fin 7) : Fin v.width := ⟨i.val,by dsimp [width]; omega⟩

def Layout.b (v : Layout) (i : Fin 7) : Fin v.width :=
  ⟨(nibble v.secondHats i.val).val % v.width, Nat.mod_lt _ (by dsimp [width]; omega)⟩

def Layout.P (v : Layout) : Gauge := ⟨false,fun r => nibble v.firstRead r.val⟩
def Layout.Q (v : Layout) : Gauge := ⟨v.reverse,fun r => nibble v.secondRead r.val⟩

def Gauge.word {m : ℕ} (v : Gauge) (a : Fin 7 → Fin m) (w : Word m) : SevenHat.Word :=
  SevenPhysical.visible fun j => if v.complement then !(w (a j)) else w (a j)

def Gauge.top {m : ℕ} (v : Gauge) (a : Fin 7 → Fin m) (w : Word m) : ℤ := rawCap (v.word a w)

theorem Gauge.le_top {m : ℕ} (v : Gauge) (a : Fin 7 → Fin m) (w : Word m) (r : Code) :
    v.score a w r ≤ v.top a w := (fastScore_eq _ _).symm.le.trans (fastScore_le _ _)

theorem Gauge.top_mean {m : ℕ} (v : Gauge) (a : Fin 7 → Fin m) (ha : Function.Injective a) :
    Product.mean (Word m) (fun w => (v.top a w:ℝ)) = 205/8 := by
  let e : Fin 7 ↪ Fin m := ⟨a,ha⟩
  let base (w : Word 7) := (rawCap (SevenPhysical.visible w) : ℝ)
  have H := mean_visible e (fun w => if v.complement then base (FiniteGame.flip w) else base w)
  have K : Product.mean (Word 7) base = 205/8 := by
    rw [mean_expect,Fintype.expect_eq_sum_div_card,← SevenPhysical.visible.symm.sum_comp base]
    simp only [base,Equiv.apply_symm_apply,← Int.cast_sum,rawCap_total]
    norm_num [Word]
  cases h : v.complement
  · simpa [h,Gauge.top,Gauge.word,base,e,restrict] using H.trans (by simpa only [h,Bool.false_eq_true,if_false] using K)
  · have flipID : (𝔼 w : Word 7, base (FiniteGame.flip w)) = 𝔼 w : Word 7, base w :=
      Fintype.expect_equiv (flipEquiv 7) _ _ (fun _ => rfl)
    rw [← mean_expect,← mean_expect] at flipID
    have h0 := flipID.trans K
    simpa [h,Gauge.top,Gauge.word,base,e,restrict,FiniteGame.flip] using H.trans (by simpa only [h,if_true] using h0)

def Layout.gap (v : Layout) (w : Word v.width) : ℤ :=
  v.P.top v.a w + v.Q.top v.b w - jointTop (v.P.score v.a) (v.Q.score v.b) w

theorem Layout.gap_nonneg (v : Layout) (w : Word v.width) : 0 ≤ v.gap w := by
  apply sub_nonneg.mpr
  exact Finset.sup'_le _ _ (fun i _ => add_le_add (Gauge.le_top ..) (Gauge.le_top ..))

abbrev Samples := List (ℕ × ℕ)

def sampleWord (m k : ℕ) : Word m := fun i => k.testBit i.val

def Layout.Check (v : Layout) (s : Samples) : Prop :=
  Function.Injective v.b ∧
  Function.Injective (fun i : Fin s.length => sampleWord v.width s[i].1) ∧
  inputCount v.width ≤ 20*(∑ i : Fin s.length, s[i].2) ∧
  ∀ (j : Fin s.length) (i : State),
    let w := sampleWord v.width s[j].1
    let x := v.P.word v.a w
    let y := v.Q.word v.b w
    (s[j].2:ℤ) ≤ rawCap x + rawCap y -
      fastScore x (v.P.read (first i)) - fastScore y (v.Q.read (second i))

instance (v : Layout) (s : Samples) : Decidable (v.Check s) := by
  unfold Layout.Check
  infer_instance

theorem Layout.incompatible (v : Layout) (s : Samples) (proof : v.Check s) :
    Incompatible 8 (v.P.score v.a) (v.Q.score v.b) := by
  obtain ⟨inj,distinct,budget,checks⟩ := proof
  let w (j : Fin s.length) := sampleWord v.width s[j].1
  have each (j : Fin s.length) : (s[j].2:ℤ) ≤ v.gap (w j) := by
    apply le_sub_iff_add_le.mpr
    have mx : jointTop (v.P.score v.a) (v.Q.score v.b) (w j) ≤
        v.P.top v.a (w j) + v.Q.top v.b (w j) - (s[j].2:ℤ) := by
      apply Finset.sup'_le
      intro i _
      have hi := checks j i
      simp only [fastScore_eq] at hi
      change (s[j].2:ℤ) ≤ v.P.top v.a (w j) + v.Q.top v.b (w j) -
        v.P.score v.a (w j) (first i) - v.Q.score v.b (w j) (second i) at hi
      omega
    omega
  let S := univ.image w
  have reindex : (∑ u ∈ S,v.gap u) = ∑ i : Fin s.length, v.gap (w i) :=
    Finset.sum_image (fun _ _ _ _ h => distinct h)
  have pos : (∑ u ∈ S,v.gap u) ≤ ∑ u,v.gap u :=
    Finset.sum_le_sum_of_subset_of_nonneg (subset_univ S) (fun u _ _ => v.gap_nonneg u)
  rw [reindex] at pos
  have lower := (Finset.sum_le_sum (s:=univ) (fun j _ => each j)).trans pos
  have budgetZ : (inputCount v.width:ℤ) ≤ 20*(∑ j : Fin s.length, (s[j].2:ℤ)) := by exact_mod_cast budget
  have total : (inputCount v.width:ℤ) ≤ 20*(∑ u,v.gap u) := by omega
  have N : 0<(inputCount v.width:ℝ) := by dsimp [inputCount]; positivity
  have cast : (inputCount v.width:ℝ) ≤ 20*(∑ u,(v.gap u:ℝ)) := by exact_mod_cast total
  have gapMean : 1/20 ≤ Product.mean (Word v.width) (fun u => (v.gap u:ℝ)) := by
    rw [Product.mean_apply,card_words,← div_eq_inv_mul,le_div_iff₀ N]
    linarith
  have capA := v.P.top_mean v.a (fun x y h => Fin.ext (congrArg (fun k : Fin v.width => k.val) h))
  have capB := v.Q.top_mean v.b inj
  let mx := jointTop (v.P.score v.a) (v.Q.score v.b)
  have id : (fun u => (v.gap u:ℝ)) = ((fun u => (v.P.top v.a u:ℝ)) +
    (fun u => (v.Q.top v.b u:ℝ)) - (fun u => (mx u:ℝ))) := by
    funext u
    simp [gap,mx]
  rw [id,map_sub,map_add,capA,capB,Product.mean_apply (fun u => (mx u:ℝ)),
    card_words,← div_eq_inv_mul] at gapMean
  have hg : (∑ u,(mx u:ℝ))/(inputCount v.width:ℝ) ≤ 256/5 := by linarith
  rw [div_le_iff₀ N] at hg
  have bound : 5*(∑ u,(mx u:ℝ)) ≤ 32*(8:ℝ)*inputCount v.width := by linarith
  exact_mod_cast bound

end Levine.SevenProduct
