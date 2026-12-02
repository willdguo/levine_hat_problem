import Levine.FourSeedPhysical
import Levine.FourCutLifts
import Levine.QuotientCoding

/-! The four-column check can be performed on the simplex rows and on any spanning
list for the quotient image of the physical cut map. This gives the relation on the
entire lifted row space, regardless of its rank. -/
namespace Levine.FourSeed
open Anchor CutSpace QuotientBridge

private def atSlot (v : Point) : (Point → Bit) →ₗ[Bit] Bit := LinearMap.proj v

private def combination (h : ℕ) (seed : Seed → Point) : (Point → Bit) →ₗ[Bit] Bit :=
  (if h.testBit 0 then atSlot (seed 0) else 0)+
  (if h.testBit 1 then atSlot (seed 1) else 0)+
  (if h.testBit 2 then atSlot (seed 2) else 0)+
  (if h.testBit 3 then atSlot (seed 3) else 0)

private theorem combination_apply (h : ℕ) (seed : Seed → Point) (x : Point → Bit) :
    combination h seed x=mixBit h (fun a => x (seed a)) := by
  simp only [combination,LinearMap.add_apply,mixBit]
  split_ifs <;> rfl

private def obeys (h : ℕ) (seed : Seed → Point) (v : Point) : Submodule Bit (Point → Bit) :=
  LinearMap.ker (LinearMap.proj v-combination h seed)

private theorem mem_obeys {h : ℕ} {seed : Seed → Point} {v : Point} {x : Point → Bit} :
    x∈obeys h seed v ↔ x v=mixBit h (fun a => x (seed a)) := by
  simp [obeys,combination_apply,sub_eq_zero]

def mixBool (h : ℕ) (f : Seed → Bool) : Bool :=
  ((h.testBit 0 && f 0) ^^ (h.testBit 1 && f 1) ^^ (h.testBit 2 && f 2) ^^ (h.testBit 3 && f 3))

def readsRow (r h : ℕ) (seed : Seed → Fin 15) (target : Fin 15) :=
  r.testBit target.val == mixBool h (fun a => r.testBit (seed a).val)

private theorem flag_mix (h : ℕ) (f : Seed → Bit) : decide (mixBit h f≠0)=
    mixBool h (fun a => decide (f a≠0)) := by
  have add : ∀ a b : Bit,decide (a+b≠0)=(decide (a≠0) ^^ decide (b≠0)) := by decide
  have gate (b : Bool) (a : Bit) : decide ((if b then a else 0)≠0)=(b && decide (a≠0)) := by
    cases b <;> simp
  simp only [mixBit,mixBool,add,gate]

private theorem row_sound {r h : ℕ} {seed : Seed → Fin 15} {v : Fin 15} {x : Point → Bit}
    (eq : ∀ t : Fin 15,r.testBit t.val=decide (x (numbered t)≠0)) (read : readsRow r h seed v=true) :
    x∈obeys h (numbered ∘ seed) (numbered v) := by
  apply mem_obeys.mpr
  have inj : ∀ a b : Bit,decide (a≠0)=decide (b≠0) → a=b := by decide
  apply inj
  rw [flag_mix]
  have hr := beq_iff_eq.mp read
  simpa only [eq,Function.comp_apply] using hr

private def sectionLinear : Coordinates →ₗ[Bit] (Point → Bit) where
  toFun := zeroSection
  map_add' x y := by funext v; cases e : freeIndex v <;> simp [zeroSection,e]
  map_smul' c x := by funext v; cases e : freeIndex v <;> simp [zeroSection,e]

/-- The numerical inputs are the fifteen column bits of each of the sixteen formal
simplex rows and the zero sections of the supplied quotient basis. -/
theorem column_relations_of_rows {n k : ℕ} (i j : Point → Fin n) (q : Fin k → Coordinates)
    (spans : LinearMap.range (coordinates.comp (cutMap i j)) ≤ Submodule.span Bit (Set.range q))
    (seed : Seed → Fin 15) (slot : Nonzero → Fin 15) (J : ℕ)
    (formal : ∀ u : Nonzero,J.testBit u.val=true → ∀ t : Fin 16,
      readsRow (Quotient.simplexMask t.val) (u.val+1) seed (slot u)=true)
    (rows : ∀ u : Nonzero,J.testBit u.val=true → ∀ t : Fin k,
      readsRow (Quotient.sectionMask (Quotient.encode (q t))) (u.val+1) seed (slot u)=true) :
    ColumnRelations (LinearMap.range (cutMap i j) ⊔ LinearMap.range FourSubspaces.simplex)
      (numbered ∘ seed) (numbered ∘ slot) J := by
  intro u inJ x hx
  let R := obeys (u.val+1) (numbered ∘ seed) (numbered (slot u))
  have simplex : LinearMap.range FourSubspaces.simplex≤R := by
    rintro _ ⟨t,rfl⟩
    obtain ⟨a,rfl⟩ := (by decide : ∀ t : Four,∃ a : Fin 16,pointOfNat a.val=t) t
    exact row_sound (simplex_bit a) (formal u inJ a)
  have sections : Submodule.span Bit (Set.range q)≤R.comap sectionLinear := by
    apply Submodule.span_le.mpr
    rintro _ ⟨t,rfl⟩
    exact row_sound (section_bit (q t)) (rows u inJ t)
  have cut : LinearMap.range (cutMap i j)≤R := by
    rintro _ ⟨z,rfl⟩
    let w := cutMap i j z
    have a : zeroSection (coordinates w)∈R := sections (spans ⟨z,rfl⟩)
    have b : FourSubspaces.simplex (axisValues w)∈R := simplex ⟨_,rfl⟩
    have sum : zeroSection (coordinates w)+FourSubspaces.simplex (axisValues w)=w := by
      funext v
      change zeroSection (coordinates w) v + dot (axisValues w) v=w v
      rw [zeroSection_coordinates]
      exact (by decide : ∀ a b : Bit,a+b+b=a) _ _
    change w∈R
    rw [←sum]
    exact R.add_mem a b
  exact mem_obeys.mp (sup_le cut simplex hx)

end Levine.FourSeed
