import Levine.RankSevenData.PriceProfile
import Levine.RankSevenPacked

/-! An invertible linear permutation of the fifteen observations permutes the
normals and the decoder choices. It preserves every weighted support bound
and carries a physical diagram to another one in the same quotient chart
whenever it fixes the corresponding subspace. -/

namespace Levine.RankSeven.OrbitPrice

open Anchor CutSpace FiniteGame Quotient QuotientBridge QuotientSymmetry SpaceCensus Finset
open scoped BigOperators

def onFour (f : Fin 16 → Fin 16) (x : Four) := pointOfNat (f (Ambient.fourCode x)).val

def linear (f g : Fin 16 → Fin 16)
    (left : Function.LeftInverse (onFour g) (onFour f))
    (right : Function.RightInverse (onFour g) (onFour f))
    (add : ∀ u v, onFour f (u+v) = onFour f u + onFour f v)
    (scale : ∀ (a : Bit) v, onFour f (a • v) = a • onFour f v) : Four ≃ₗ[Bit] Four where
  toFun := onFour f
  invFun := onFour g
  left_inv := left
  right_inv := right
  map_add' := add
  map_smul' := scale

def diagram {n : ℕ} (d : Levine.Catalogue.Diagram n) (E : Four ≃ₗ[Bit] Four) : Levine.Catalogue.Diagram n :=
  ⟨d.first ∘ points E, d.second ∘ points E, fun v => d.distinct (points E v)⟩

private theorem row {n : ℕ} (d : Levine.Catalogue.Diagram n) (E D : Four ≃ₗ[Bit] Four)
    (pair : ∀ r v, dot (D r) (E v) = dot r v) (t : Point) (x : Word n) (r : Four) :
    Levine.Catalogue.row (diagram d E) t x r = Levine.Catalogue.row d (points D t) x (D r) := by
  calc
    _ = ∑ v : Point, if member (points D t).val (points E v) then
        (((indicator (x (d.first (points E v))) - indicator (x (d.second (points E v)))) *
          hatCharacter (dot (D r) (points E v).val) : ℤ) : ℚ) else 0 := by
      unfold Levine.Catalogue.row
      apply sum_congr rfl
      intro v _
      change (if decide (dot t.val v.val ≠ 0) then _ else 0) =
        if decide (dot (D t.val) (E v.val) ≠ 0) then _ else 0
      simp only [show ∀ v : Point, (points E v).val = E v.val from fun _ => rfl, pair]
      rfl
    _ = _ := (points E).sum_comp (fun v : Point => if member (points D t).val v then
        (((indicator (x (d.first v)) - indicator (x (d.second v))) * hatCharacter (dot (D r) v.val) : ℤ) : ℚ)
        else 0)

theorem pull {n : ℕ} (d : Levine.Catalogue.Diagram n) (E D : Four ≃ₗ[Bit] Four)
    (pair : ∀ r v, dot (D r) (E v) = dot r v)
    (w : Point → ℕ) (ok : VisibleCensus.priceCheck (diagram d E) w) :
    VisibleCensus.priceCheck d (w ∘ (points D).symm) := by
  let normal := points D
  have pos : (∑ t : Point, (w ∘ normal.symm) t) = ∑ t, w t := normal.symm.sum_comp w
  have mass : (∑ t : Point, ((w (normal.symm t):ℕ):ℚ)) = ∑ t, ((w t:ℕ):ℚ) :=
    normal.symm.sum_comp (fun t : Point => (w t : ℚ))
  have cap (x : Word n) : VisibleCensus.support d (w ∘ normal.symm) x ≤
      VisibleCensus.support (diagram d E) w x := by
    apply Finset.sup'_le _ _ _
    intro r _
    calc
      _ = ∑ t : Point, (w t : ℚ) * Levine.Catalogue.row (diagram d E) t x (D.symm r) := by
        rw [←normal.sum_comp (fun t => ((w ∘ normal.symm) t : ℚ) * Levine.Catalogue.row d t x r)]
        apply sum_congr rfl
        intro t _
        simp only [Function.comp_apply, Equiv.symm_apply_apply, row d E D pair, LinearEquiv.apply_symm_apply]
        rfl
      _ ≤ _ := Finset.le_sup' (fun a : Four => ∑ t, (w t : ℚ) * Levine.Catalogue.row (diagram d E) t x a)
        (mem_univ (D.symm r))
  exact ⟨pos ▸ ok.1, by
    change 5 * ∑ x, VisibleCensus.support d (w ∘ normal.symm) x ≤ 16 * (wordCount n : ℚ) * ∑ t, ((w (normal.symm t):ℕ):ℚ)
    rw [mass]
    exact (mul_le_mul_of_nonneg_left (sum_le_sum fun x _ => cap x) (by decide)).trans ok.2⟩

private theorem maps_basis (E : Four ≃ₗ[Bit] Four) (b : Basis) (U : Space)
    (gens : ∀ w ∈ b, action E (vector w) ∈ U) : ∀ x ∈ decode b, action E x ∈ U := by
  induction b with
  | nil =>
    intro x hx
    have z : x = 0 := by simpa only [decode,Submodule.mem_bot] using hx
    simp [z]
  | cons a l ih =>
    intro x hx
    have tail := ih (fun w hw => gens w (List.mem_cons_of_mem _ hw))
    rcases (mem_extend (decode l) (vector a) x).mp hx with member | ⟨v,hv,rfl⟩
    · exact tail x member
    · rw [map_add]
      exact U.add_mem (tail v hv) (gens a (List.mem_cons_self ..))

theorem chart {n : ℕ} (d : Levine.Catalogue.Diagram n) (E : Four ≃ₗ[Bit] Four) (b : Basis)
    (image : LinearMap.range (projected d.first d.second) = decode b)
    (forward : ∀ w ∈ b, encoded (action E (vector w)) ∈ items b)
    (inverse : ∀ w ∈ b, encoded (action E.symm (vector w)) ∈ items b) :
    LinearMap.range (projected (diagram d E).first (diagram d E).second) = decode b := by
  have preserves (F : Four ≃ₗ[Bit] Four) (h : ∀ w ∈ b, encoded (action F (vector w)) ∈ items b) :
      ∀ x ∈ decode b, action F x ∈ decode b := maps_basis F b _ (fun w hw => by
        simpa only [vector_encoded] using (decode_mem b _).mpr (h w hw))
  ext x
  constructor
  · rintro ⟨y,rfl⟩
    exact (projected_relabel E d.first d.second y).symm ▸ preserves E forward _
      (image ▸ LinearMap.mem_range_self _ y)
  · intro hx
    have pre := preserves E.symm inverse _ hx
    rw [←image] at pre
    obtain ⟨y,hy⟩ := pre
    exact ⟨y, (projected_relabel E d.first d.second y).trans
      ((congrArg (action E) hy).trans (action_inverse E.symm x))⟩

end Levine.RankSeven.OrbitPrice
