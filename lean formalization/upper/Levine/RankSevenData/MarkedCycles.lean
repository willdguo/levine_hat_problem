import Levine.RankSevenCoreStars
import Levine.RankSevenFrozenTree
import Levine.RankSevenChartPrice
import Levine.RankSevenFrozen

/-! The parity of a cycle is zero on every vertex star and hence on every
physical cut. The cycle can force an eleven-bit Fourier frequency. A
verified Walsh tree then prices the entire physical chart with the
specified exterior weights. -/

namespace Levine.RankSeven.MarkedCycles

open Anchor CutSpace GraphReduction Quotient QuotientBridge GraphicMinor RankEight.Fourier SpaceCensus Finset
open scoped BigOperators Classical

/-- `t` selects marked slots. `g` is the bit mask of one vertex star. -/
def onStar (t g : ℕ) : Bit := ∑ j : Fin 15,if t.testBit j.val && g.testBit j.val then 1 else 0

def cycleMap (loc : Fin 15→Point) (t : ℕ) : (Point→Bit)→ₗ[Bit] Bit :=
  ∑ j : Fin 15,if t.testBit j.val then LinearMap.proj (loc j) else 0

theorem star_eval (loc : Fin 15→Point) (t : ℕ) (c : Point→Bit) :
    cycleMap loc t c=onStar t (Cores.tagAt loc c) := by
  simp only [onStar,Cores.tagAt,encode_testBit,cycleMap,LinearMap.sum_apply]
  apply sum_congr rfl
  intro j _
  cases h:t.testBit j.val <;> simp only [Bool.false_eq_true,if_false,if_true,Bool.false_and,Bool.true_and,
    LinearMap.zero_apply,LinearMap.proj_apply]
  rcases bit_cases (c (loc j)) with e|e <;> simp [e]

structure Witness where
  selected : ℕ
  frequency : Code
  deriving DecidableEq

def projection (k : Fin 37) (loc : Fin 15→Point) (w : Witness) :=
  ∀ j : Fin 11,pairing (vector w.frequency) (coordinate j)=
    cycleMap loc w.selected (Ambient.packed 7 k.val (coordinate j))

instance (k : Fin 37) (loc : Fin 15→Point) (w : Witness) : Decidable (projection k loc w) := by
  unfold projection;infer_instance

theorem present {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (loc : Fin 15→Point)
    (hats : List (Fin n)) (ends : ∀ s,d.first (loc s)∈hats ∧ d.second (loc s)∈hats)
    (w : Witness) (hw : projection k loc w)
    (even : ∀ g∈hats.map (fun i=>Cores.tagAt loc (cutMap d.first d.second (vertex i))),onStar w.selected g=0) :
    vector w.frequency∈orthogonal (Frozen.physical d k) := by
  let linear := cycleMap loc w.selected
  let M := linear.comp (Ambient.packed 7 k.val)
  have dual : pairing (vector w.frequency)=M := by
    apply LinearMap.ext
    intro z
    rw [←dual_ext (pairing (vector w.frequency)) z,←dual_ext M z]
    exact congrArg (fun v=>pairing v z) (funext hw)
  have star (i : Fin n) : linear (cutMap d.first d.second (vertex i))=0 := by
    by_cases hi:i∈hats
    · exact (star_eval loc _ _).trans (even _ (List.mem_map_of_mem hi))
    · change cycleMap loc _ _=0
      simp only [cycleMap,LinearMap.sum_apply]
      apply sum_eq_zero
      intro j _
      have h1 : i≠d.first (loc j) := fun e=>hi (e ▸ (ends j).1)
      have h2 : i≠d.second (loc j) := fun e=>hi (e ▸ (ends j).2)
      split <;> simp [star_value,h1,h2]
  have law (x : Observations n) : linear (cutMap d.first d.second x)=0 := by
    rw [←sum_vertices x,map_sum,map_sum]
    simp only [map_smul,star,smul_zero,sum_const_zero]
  rw [mem_orthogonal]
  intro z hz
  obtain ⟨x,hx⟩ := hz
  rw [dual]
  change linear (Ambient.packed 7 k.val z)=0
  rw [←hx];exact law x

theorem price_of_tree {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (m : Fin 16)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (zs : List Code) (forced : ∀ z∈zs,vector z∈orthogonal (Frozen.physical d k))
    (q : List ℕ) (offset limit : ℕ) (t : FrequencyTree.Tree)
    (values : ∀ x,FrequencyTree.score q offset x=coefficient (Frozen.price k m) x)
    (ok : FrequencyTree.checkPresent q offset FrequencyTree.startMask limit [0] t zs=true)
    (numerator : 5*(limit:ℤ)≤BitScores.threshold m*2048) :
    VisibleCensus.priceCheck d (BitScores.normals m) := by
  let T:=Frozen.physical d k
  let g:=Frozen.price k m
  have b:=FrequencyTree.with_present (Ambient.covers d.first d.second image (Ambient.seven_rank k)) zs forced t ok
  simp only [values] at b
  apply price_packed d k m image
  change 5*(∑ x:T,g x.val)≤BitScores.threshold m*Fintype.card T
  by_contra! high
  letI := CutSpectrum.dualFintype (V:=Q)
  let e : orthogonal T ≃ T.dualAnnihilator := dual.toEquiv.subtypeEquiv (fun _=>Iff.rfl)
  have needed := (CutSpectrum.mean_test T g (BitScores.threshold m) 5).mp high
  have eq := Equiv.sum_comp e (fun z:T.dualAnnihilator=>CutSpectrum.coefficient g z.val)
  have equal (x:orthogonal T) : CutSpectrum.coefficient g (e x).val=coefficient g x.val := rfl
  rw [←eq] at needed
  simp only [equal,show Fintype.card Q=2048 by simp [Q,Cube,show Fintype.card Bit=2 by decide]] at needed
  change (∑ x:orthogonal T,coefficient g x.val)≤limit at b
  have upper := (mul_le_mul_of_nonneg_left b (by decide : (0:ℤ)≤5)).trans numerator
  have incompatible (u v : Fintype (orthogonal T))
      (lo : BitScores.threshold m*2048<5*∑ x∈@univ (orthogonal T) u,coefficient g x.val)
      (hi : 5*(∑ x∈@univ (orthogonal T) v,coefficient g x.val)≤BitScores.threshold m*2048) : False := by
    cases Subsingleton.elim u v
    exact (not_lt_of_ge hi) lo
  exact incompatible _ _ needed upper

end Levine.RankSeven.MarkedCycles
