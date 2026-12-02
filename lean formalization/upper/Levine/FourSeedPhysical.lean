import Levine.FourSeedNames
import Levine.FourSeedIncidence

/-! Four distinguished slots have at most eight physical endpoint hats. If evaluation at a
further slot agrees on the whole row space with a combination of the distinguished
columns, observing one hat at a time forces both of its endpoints into those eight
positions. Testing arbitrary colorings then recovers its exact incidence vector. -/
namespace Levine.FourSeed
open Anchor CutSpace QuotientBridge

/-- Bit `u` of `J` records the coefficient mask `u+1`. -/
def ColumnRelations (E : Submodule Bit (Point → Bit)) (seed : Seed → Point)
    (slot : Nonzero → Point) (J : ℕ) : Prop := ∀ u,J.testBit u.val=true →
  ∀ x∈E,x (slot u)=mixBit (u.val+1) (fun a => x (seed a))

/-- An incidence dependency is an identity on every coloring of all physical hats. -/
def Circuit {n : ℕ} (i j : Point → Fin n) (seed : Seed → Point) (h : ℕ) : Prop :=
  ∀ x : Observations n,mixBit h (fun a => cutMap i j x (seed a))=0

noncomputable def physicalCode {n : ℕ} (i j : Point → Fin n) (seed : Seed → Point) :=
  normalized (hats i j seed)

theorem value_on_hats {n : ℕ} (i j : Point → Fin n) (seed : Seed → Point)
    (h : ℕ) (x : Observations n) : value (word (physicalCode i j seed) h) (x ∘ hats i j seed)=
      mixBit h (fun a => cutMap i j x (seed a)) := by
  rw [value_word]
  apply congrArg (mixBit h)
  funext a
  simp only [physicalCode,normalized_name,Function.comp_apply,back]
  rw [hats_left,hats_right]
  rfl

theorem value_on_names {n : ℕ} (i j : Point → Fin n) (seed : Seed → Point)
    (h : ℕ) (z : Name → Bit) : value (word (physicalCode i j seed) h) z=
      mixBit h (fun a => cutMap i j (z ∘ index (hats i j seed)) (seed a)) := by
  rw [value_word]
  apply congrArg (mixBit h)
  funext a
  simp only [physicalCode,normalized_name,hats_left,hats_right]
  rfl

theorem circuit_iff {n : ℕ} (i j : Point → Fin n) (seed : Seed → Point) (h : ℕ) :
    word (physicalCode i j seed) h=0 ↔ Circuit i j seed h := by
  constructor
  · intro eq x
    rw [←value_on_hats,eq,value_zero]
  · intro hc
    apply value_ext (word_bound _ _) (by decide)
    intro z
    rw [value_zero,value_on_names]
    exact hc _

/-- This identity tests a column relation on every ambient physical coloring. -/
theorem physical_column {n : ℕ} {i j : Point → Fin n} {E : Submodule Bit (Point → Bit)}
    (cut : LinearMap.range (cutMap i j)≤E) {seed : Seed → Point} {slot : Nonzero → Point} {J : ℕ}
    (cols : ColumnRelations E seed slot J) (u : Nonzero) (inJ : J.testBit u.val=true)
    (x : Observations n) : cutMap i j x (slot u)=mixBit (u.val+1) (fun a => cutMap i j x (seed a)) :=
  cols u inJ _ (cut ⟨x,rfl⟩)

theorem endpoints_in_seed {n : ℕ} {i j : Point → Fin n} (nonloop : ∀ v,i v≠j v)
    {E : Submodule Bit (Point → Bit)} (cut : LinearMap.range (cutMap i j)≤E)
    {seed : Seed → Point} {slot : Nonzero → Point} {J : ℕ} (cols : ColumnRelations E seed slot J)
    (u : Nonzero) (inJ : J.testBit u.val=true) :
    i (slot u)∈Set.range (hats i j seed) ∧ j (slot u)∈Set.range (hats i j seed) := by
  have outside (k : Fin n) (off : k∉Set.range (hats i j seed)) :
      cutMap i j (GraphReduction.vertex k) (slot u)=0 := by
    rw [physical_column cut cols u inJ]
    have zero (a : Seed) : cutMap i j (GraphReduction.vertex k) (seed a)=0 := by
      have hi : k≠i (seed a) := fun h => off ⟨left a,(hats_left _ _ _ _).trans h.symm⟩
      have hj : k≠j (seed a) := fun h => off ⟨right a,(hats_right _ _ _ _).trans h.symm⟩
      simp [GraphReduction.star_value,hi,hj]
    simp only [zero,mixBit_zero]
  constructor
  · by_contra off
    have h := outside _ off
    simp [GraphReduction.star_value,nonloop] at h
  · by_contra off
    have h := outside _ off
    simp [GraphReduction.star_value,Ne.symm (nonloop (slot u))] at h

theorem incidence_eq_pair {n : ℕ} {i j : Point → Fin n}
    {E : Submodule Bit (Point → Bit)} (cut : LinearMap.range (cutMap i j)≤E)
    {seed : Seed → Point} {slot : Nonzero → Point} {J : ℕ} (cols : ColumnRelations E seed slot J)
    (u : Nonzero) (inJ : J.testBit u.val=true) :
    word (physicalCode i j seed) (u.val+1)=
      pair (index (hats i j seed) (i (slot u))) (index (hats i j seed) (j (slot u))) := by
  apply value_ext (word_bound _ _) (pair_bound _ _)
  intro z
  rw [value_on_names,←physical_column cut cols u inJ,value_pair]
  rfl

theorem two_of_column {n : ℕ} {i j : Point → Fin n} (nonloop : ∀ v,i v≠j v)
    {E : Submodule Bit (Point → Bit)} (cut : LinearMap.range (cutMap i j)≤E)
    {seed : Seed → Point} {slot : Nonzero → Point} {J : ℕ} (cols : ColumnRelations E seed slot J)
    (u : Nonzero) (inJ : J.testBit u.val=true) : two (word (physicalCode i j seed) (u.val+1))=true := by
  obtain ⟨hi,hj⟩ := endpoints_in_seed nonloop cut cols u inJ
  rw [incidence_eq_pair cut cols u inJ]
  apply two_pair
  intro eq
  exact nonloop _ ((back_of_mem _ hi).symm.trans ((congrArg (hats i j seed) eq).trans (back_of_mem _ hj)))

theorem kernel_exact {n : ℕ} (i j : Point → Fin n) (seed : Seed → Point) (h : Fin 16) :
    (kernel (physicalCode i j seed)).testBit h.val=true ↔ Circuit i j seed h.val := by
  rw [kernel_read,beq_iff_eq,circuit_iff]

end Levine.FourSeed
