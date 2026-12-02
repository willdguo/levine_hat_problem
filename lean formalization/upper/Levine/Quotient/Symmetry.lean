import Levine.QuotientCoding

/-! The action of a formal change of basis on the quotient. A coordinate
permutation carries simplex words to simplex words, so it preserves the
ordinary Hamming distance to that code. -/

namespace Levine.QuotientSymmetry

open Anchor CutSpace QuotientBridge Finset
open scoped BigOperators

def points (e : Four ≃ₗ[Bit] Four) : Point ≃ Point where
  toFun v := ⟨e v.1, fun h ↦ v.2 (e.injective (h.trans e.map_zero.symm))⟩
  invFun v := ⟨e.symm v.1, fun h ↦ v.2 (e.symm.injective (h.trans e.symm.map_zero.symm))⟩
  left_inv v := Subtype.ext (e.symm_apply_apply v.1)
  right_inv v := Subtype.ext (e.apply_symm_apply v.1)

def reorder (e : Four ≃ₗ[Bit] Four) : (Point → Bit) →ₗ[Bit] (Point → Bit) :=
  LinearMap.pi (fun v ↦ LinearMap.proj (points e v))

def simplex (t : Four) : Point → Bit := fun v ↦ dot t v.1

theorem simplex_reorder (e : Four ≃ₗ[Bit] Four) (t : Four) :
    ∃ u : Four, reorder e (simplex t) = simplex u := by
  obtain ⟨u, hu⟩ := represent ((linear t).comp e.toLinearMap)
  exact ⟨u, funext (fun v ↦ (hu v.1).symm)⟩

theorem leader_reorder (e : Four ≃ₗ[Bit] Four) (m : Point → Bool) :
    leader (m ∘ points e) = leader m := by
  have one (E : Four ≃ₗ[Bit] Four) (c : Point → Bool) : leader (c ∘ points E) ≤ leader c := by
    obtain ⟨t,_,ht⟩ := Finset.exists_mem_eq_inf' univ_nonempty (distance c)
    obtain ⟨u,hu⟩ := simplex_reorder E t
    have hm (v : Point) : member u v = member t (points E v) :=
      congrArg (fun b : Bit ↦ decide (b ≠ 0)) (congrFun hu v).symm
    apply (Finset.inf'_le (distance (c ∘ points E)) (mem_univ u)).trans_eq
    change distance (c ∘ points E) u = univ.inf' univ_nonempty (distance c)
    rw [ht]
    unfold distance
    simp only [Function.comp_apply, hm]
    exact (points E).sum_comp (fun v ↦ indicator (c v != member t v))
  apply le_antisymm (one e m)
  have h : (m ∘ points e) ∘ points e.symm = m := by
    funext v
    exact congrArg m ((points e).apply_symm_apply v)
  simpa only [h] using one e.symm (m ∘ points e)

def sectionLinear : Coordinates →ₗ[Bit] (Point → Bit) where
  toFun := zeroSection
  map_add' a b := by funext v; cases h : freeIndex v <;> simp [zeroSection, h]
  map_smul' k a := by funext v; cases h : freeIndex v <;> simp [zeroSection, h]

theorem coordinates_section (q : Coordinates) : coordinates (zeroSection q) = q := by
  have ha : axisValues (zeroSection q) = 0 := by
    apply Prod.ext
    · funext i
      change zeroSection q (basisPoint i.castSucc) = 0
      simp [zeroSection]
    · change zeroSection q (basisPoint 3) = 0
      simp [zeroSection]
  funext j
  change zeroSection q (free j) + dot (axisValues (zeroSection q)) (free j).1 = q j
  simp [ha, zeroSection, dot]

theorem coordinates_simplex : ∀ t : Four, coordinates (simplex t) = 0 := by decide

def action (e : Four ≃ₗ[Bit] Four) : Coordinates →ₗ[Bit] Coordinates :=
  coordinates.comp ((reorder e).comp sectionLinear)

theorem action_coordinates (e : Four ≃ₗ[Bit] Four) (z : Point → Bit) :
    action e (coordinates z) = coordinates (reorder e z) := by
  have hz : zeroSection (coordinates z) = z + simplex (axisValues z) :=
    funext (zeroSection_coordinates z)
  obtain ⟨t, ht⟩ := simplex_reorder e (axisValues z)
  change coordinates (reorder e (zeroSection (coordinates z))) = _
  rw [hz, map_add, ht, map_add, coordinates_simplex, add_zero]

theorem action_inverse (e : Four ≃ₗ[Bit] Four) (q : Coordinates) :
    action e.symm (action e q) = q := by
  change action e.symm (coordinates (reorder e (zeroSection q))) = q
  rw [action_coordinates]
  have he : reorder e.symm (reorder e (zeroSection q)) = zeroSection q :=
    funext fun v ↦ congrArg (zeroSection q) ((points e).apply_symm_apply v)
  rw [he, coordinates_section]

theorem action_refl (q : Coordinates) : action (LinearEquiv.refl Bit Four) q = q :=
  coordinates_section q

theorem action_comp (e f : Four ≃ₗ[Bit] Four) (q : Coordinates) :
    action f (action e q) = action (f.trans e) q := by
  change action f (coordinates (reorder e (zeroSection q))) = _
  rw [action_coordinates]
  rfl

def actionEquiv (e : Four ≃ₗ[Bit] Four) : Coordinates ≃ₗ[Bit] Coordinates where
  toLinearMap := action e
  invFun := action e.symm
  left_inv := action_inverse e
  right_inv := action_inverse e.symm

theorem leader_action (e : Four ≃ₗ[Bit] Four) (q : Coordinates) :
    Quotient.leader (action e q) = Quotient.leader q := by
  rw [← section_leader_eq, ← section_leader_eq q]
  change leader (bits (zeroSection (coordinates (reorder e (zeroSection q))))) = _
  rw [leader_coordinates]
  exact leader_reorder e (bits (zeroSection q))

theorem projected_relabel {n : ℕ} (e : Four ≃ₗ[Bit] Four) (i j : Point → Fin n)
    (x : Observations n) :
    projected (i ∘ points e) (j ∘ points e) x = action e (projected i j x) :=
  (action_coordinates e (cutMap i j x)).symm

private noncomputable def dual (e : Four ≃ₗ[Bit] Four) (t : Four) := (simplex_reorder e t).choose

private theorem dual_spec (e : Four ≃ₗ[Bit] Four) (t : Four) :
    reorder e (simplex t) = simplex (dual e t) := (simplex_reorder e t).choose_spec

private theorem dual_inverse (e : Four ≃ₗ[Bit] Four) (t : Four) : dual e.symm (dual e t) = t := by
  have hinj : ∀ a b : Four, simplex a = simplex b → a=b := by decide
  apply hinj
  rw [← dual_spec, ← dual_spec]
  exact funext fun v ↦ congrArg (simplex t) ((points e).apply_symm_apply v)

private noncomputable def normalPerm (e : Four ≃ₗ[Bit] Four) : Four ≃ Four where
  toFun := dual e
  invFun := dual e.symm
  left_inv := dual_inverse e
  right_inv := dual_inverse e.symm

/-- An integer encoding of the multiplicities of the sixteen distances.
The base exceeds the number of simplex words. -/
def distanceMoment (m : Point → Bool) : ℕ := ∑ t : Four, 17 ^ (distance m t).toNat

theorem moment_shift (m : Point → Bool) (t : Four) : distanceMoment (shift m t) = distanceMoment m := by
  unfold distanceMoment
  simp only [distance_shift]
  exact Equiv.sum_comp (Equiv.addLeft t) (fun u ↦ (17:ℕ) ^ (distance m u).toNat)

theorem moment_reorder (e : Four ≃ₗ[Bit] Four) (m : Point → Bool) :
    distanceMoment (m ∘ points e) = distanceMoment m := by
  unfold distanceMoment
  rw [← (normalPerm e).sum_comp (fun u ↦ 17 ^ (distance (m ∘ points e) u).toNat)]
  apply sum_congr rfl
  intro t _
  have hm (v : Point) : member (normalPerm e t) v = member t (points e v) :=
    congrArg (fun b : Bit ↦ decide (b ≠ 0)) (congrFun (dual_spec e t) v).symm
  have hd : distance (m ∘ points e) (normalPerm e t) = distance m t := by
    simp only [distance, hm, Function.comp_apply]
    exact (points e).sum_comp (fun v ↦ indicator (m v != member t v))
  rw [hd]

def fingerprint (q : Coordinates) : ℕ := distanceMoment (bits (zeroSection q))

theorem fingerprint_action (e : Four ≃ₗ[Bit] Four) (q : Coordinates) :
    fingerprint (action e q) = fingerprint q := by
  let z := reorder e (zeroSection q)
  have hm : bits (zeroSection (coordinates z)) = shift (bits z) (axisValues z) := by
    have h : ∀ a b : Bit, decide (a+b ≠ 0) = (decide (a ≠ 0) != decide (b ≠ 0)) := by decide
    funext v
    simp only [bits, shift, member, zeroSection_coordinates, h]
  change distanceMoment (bits (zeroSection (coordinates z))) = _
  rw [hm, moment_shift]
  exact moment_reorder e (bits (zeroSection q))

end Levine.QuotientSymmetry
