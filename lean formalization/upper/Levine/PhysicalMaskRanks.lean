import Levine.PhysicalCutMaskPrice
import Levine.FullCutCharts

/-! The number of independent equations defining the physical cut space
is already determined by their restrictions to the four simplex coordinates.
The quotient mass can therefore eliminate a family of lifts before choosing
any of the tails of its equations. -/
namespace Levine.PhysicalMaskRanks

open Anchor CutSpace FiniteGame Quotient QuotientBridge SpaceCensus RankSeven
open RankSeven.Ambient RankEight.Fourier PhysicalCutMasks
open GraphicMinor.Codes (Code vector word)
open private functional_injective mem_space from Levine.FourSubspaces
open private intersection_mem from Levine.PhysicalCutMasks
open scoped Classical BigOperators

private theorem row_dimension (j : FourSubspaces.Index) :
    Module.finrank Bit (FourSubspaces.space j) = (FourSubspaces.basis j).length := by
  let A := {a : FourSubspaces.Code // FourSubspaces.has j a=true}
  let e : A ≃ FourSubspaces.space j := Equiv.ofBijective
    (fun a => ⟨FourSubspaces.functional a.val, (mem_space j a.val).mpr a.property⟩) ⟨by
      intro a b h
      exact Subtype.ext (functional_injective (congrArg Subtype.val h)), by
      rintro ⟨_,a,ha,rfl⟩
      exact ⟨⟨a,ha⟩,rfl⟩⟩
  letI : Fintype (FourSubspaces.space j) := Fintype.ofEquiv A e
  have card : ∀ t : FourSubspaces.Index,
      Fintype.card {a : FourSubspaces.Code // FourSubspaces.has t a=true} = 2^(FourSubspaces.basis t).length := by decide +kernel
  apply Nat.pow_right_injective (a:=2) (by decide)
  calc 2^Module.finrank Bit (FourSubspaces.space j) = Fintype.card (FourSubspaces.space j) := by
         rw [Module.card_eq_pow_finrank (K:=Bit), show Fintype.card Bit=2 by decide]
       _ = Fintype.card A := Fintype.card_congr e.symm
       _ = _ := card j

/-- Pick the equations and their tails together, retaining the dimension
of the actual graph rather than recomputing it for each possible tail. -/
theorem actual {r k n : ℕ} (i j : Point → Fin n) (mask : Normal → Code r → ℕ)
    (good : Columns r mask) (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) :
    ∃ a : FourSubspaces.Index,
      Module.finrank Bit (LinearMap.range (cutMap i j)) + (FourSubspaces.basis a).length = r+4 ∧
      ∃ m∈possible mask (FourSubspaces.basis a), Represents r k m i j := by
  let S := LinearMap.range (cutMap i j)
  let T := physicalSpace (r:=r) (k:=k) S
  have cover := covers i j image rank
  obtain ⟨a,L,im,restrict,kernels⟩ := FourSubspaces.physical_candidates_with_image T (formal r) cover
  have adim : Module.finrank Bit T.dualAnnihilator = (FourSubspaces.basis a).length := by
    rw [←row_dimension,im]
    exact (CutLifts.restrictionEquiv T (formal r) cover).finrank_eq
  have sizes := Subspace.finrank_add_finrank_dualAnnihilator_eq T
  have chart := (Spectrum.charts i j image rank).finrank_eq
  change Module.finrank Bit T = Module.finrank Bit S at chart
  rw [adim,chart] at sizes
  have size : Module.finrank Bit S + (FourSubspaces.basis a).length = r+4 := by
    simpa only [Quotient.Cube,Module.finrank_pi,Fintype.card_fin] using sizes
  let z (s) : Cube (r+4) := dual.symm (L s)
  have represents (s) : pairing (z s)=L s := dual.apply_symm_apply _
  let u (s) := word (tail (z s))
  let ss := FourSubspaces.basis a
  refine ⟨a,size,intersection mask u ss,intersection_mem mask u ss,fun x => ?_⟩
  rw [intersection_bit good]
  change (∀ s∈ss, column s (u s) x=0) ↔ vector x ∈ T
  rw [kernels]
  apply forall_congr';intro s
  apply forall_congr';intro hs
  have hl := low_of_restriction (z s) (w:=s) (by rw [represents];exact restrict s hs)
  have hz : join (pointOfNat s.val) (tail (z s))=z s := by rw [←hl,join_parts]
  simp only [PhysicalCutMasks.column,u,GraphicMinor.Codes.vector_word,hz,represents]

/-- A quotient of mass `mass` permits a physical rank `p` only when the
strict distance inequality survives after counting the vertex stars. -/
def allowed (r mass p : ℕ) : Bool :=
  decide (2*(2^(p-r)*mass + 8 + (8*(p+1)-60)) < 7*2^p)

private theorem high_allowed {r k n : ℕ} (i j : Point → Fin n) (distinct : ∀ v,i v≠j v)
    (odd : ¬∃ s : Fin n → Bool, ∀ v,s (i v)≠s (j v))
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) (lower : ℕ)
    (enough : (lower:ℤ)≤SpaceCensus.mass (decode (Archive.basis r k)))
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    allowed r lower (Module.finrank Bit (LinearMap.range (cutMap i j))) = true := by
  let p := Module.finrank Bit (LinearMap.range (cutMap i j))
  have h := strict_distance i j f distinct odd (FullCutCharts.high_total high)
  dsimp only at h
  rw [image,rank] at h
  change 2*(((2^(p-r):ℕ):ℤ)*SpaceCensus.mass (decode (Archive.basis r k)) + 8 + max 0 (8*((p:ℤ)+1)-60)) < 7*((2^p:ℕ):ℤ) at h
  rw [allowed,decide_eq_true_eq]
  change 2*(2^(p-r)*lower + 8 + (8*(p+1)-60)) < 7*2^p
  have subtraction : ((8*(p+1)-60 : ℕ):ℤ) = max 0 (8*((p:ℤ)+1)-60) := by omega
  have le := mul_le_mul_of_nonneg_left enough (by positivity : 0≤((2^(p-r):ℕ):ℤ))
  have hn : ((2*(2^(p-r)*lower+8+(8*(p+1)-60)):ℕ):ℤ) < (7*(2^p:ℕ):ℤ) := by
    push_cast [subtraction];push_cast at h le;linarith only [le,h]
  exact_mod_cast hn

theorem high_mask {r k n : ℕ} (i j : Point → Fin n) (distinct : ∀ v,i v≠j v)
    (odd : ¬∃ s : Fin n → Bool, ∀ v,s (i v)≠s (j v)) (mask : Normal → Code r → ℕ)
    (good : Columns r mask) (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) (lower : ℕ)
    (enough : (lower:ℤ)≤SpaceCensus.mass (decode (Archive.basis r k)))
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    ∃ a : FourSubspaces.Index, allowed r lower (r+4-(FourSubspaces.basis a).length)=true ∧
      ∃ m∈possible mask (FourSubspaces.basis a), Represents r k m i j := by
  obtain ⟨a,dim,rest⟩ := actual i j mask good image rank
  refine ⟨a,?_,rest⟩
  rw [show r+4-(FourSubspaces.basis a).length = Module.finrank Bit (LinearMap.range (cutMap i j)) by omega]
  exact high_allowed i j distinct odd image rank lower enough f high

end Levine.PhysicalMaskRanks
