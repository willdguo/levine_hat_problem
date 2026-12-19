import Levine.ChartWalshSymmetry

/-! The syndrome image depends on the intersection of the cut space
with the simplex code. Reordering the fifteen edges permutes its
nonzero labels by the same permutation. -/
namespace Levine.GraphCutSpan.Fixed.Symmetry

open Anchor CutSpace QuotientBridge QuotientSymmetry GraphRankOne GraphRelabel
open RankSeven RankSeven.Ambient RankEight.Fourier PhysicalFourierBounds
open GraphicMinor.Codes (vector word vector_word)
open SpaceCensus (decode)
open private functional_injective from Levine.FourSubspaces
open private cuts reorder_inj from Levine.ChartWalshRelabel
open private map_all from Levine.ChartWalshSymmetry
open private word_bit from Levine.LowUnsignedTransport

variable {r k n : ℕ} {p q : FourSubspaces.Index} {i j : Point → Fin n}

def key (p : FourSubspaces.Index) :=
  ((FourSubspaces.masks[p.val]?.getD 0) >>> 1) % 32768

private def label (u : Fin 15) : FourSubspaces.Code := ⟨u.val+1,by omega⟩

private theorem key_bit (p : FourSubspaces.Index) (u : Fin 15) :
    (key p).testBit u.val = FourSubspaces.has p (label u) := by
  rw [key,show (32768:ℕ) = 2^15 by decide,Nat.testBit_mod_two_pow,decide_eq_true u.isLt,
    Bool.true_and,Nat.testBit_shiftRight,Nat.add_comm]
  rfl

private theorem eval_label : ∀ u : Fin 15, ∀ t : Four,
    FourSubspaces.functional (label u) t = simplex t (numbered u) := by decide +kernel

private theorem has_iff {S : Submodule Bit (Point → Bit)}
    (hp : Image (physicalSpace (r:=r) (k:=k) S) p) (u : Fin 15) :
    (key p).testBit u.val = true ↔ ∀ t, simplex t ∈ S → simplex t (numbered u) = 0 := by
  let T := physicalSpace (r:=r) (k:=k) S
  let W := CutLifts.projected T (formal r)
  have criterion (z : FourSubspaces.Code) : FourSubspaces.has p z = true ↔
      ∃ v : orthogonal T, syndrome (r:=r) v.val = z := by
    have eq := Finset.ext_iff.mp hp z
    simpa only [Spectrum.syndromes,Finset.mem_image,Finset.mem_univ,Finset.mem_filter,
      true_and] using eq.symm
  have restricted : FourSubspaces.has p (label u) = true ↔
      FourSubspaces.functional (label u) ∈ W := by
    rw [criterion]
    constructor
    · rintro ⟨v,hv⟩
      exact ⟨⟨pairing v.val,v.property⟩,(syndrome_restriction v.val).trans
        (congrArg FourSubspaces.functional hv)⟩
    · rintro ⟨l,h⟩
      let v := dual.symm l.val
      have e : pairing v = l.val := dual.apply_symm_apply _
      have mem : v ∈ orthogonal T := by
        change pairing v ∈ T.dualAnnihilator
        rw [e]
        exact l.property
      refine ⟨⟨v,mem⟩,functional_injective ?_⟩
      change FourSubspaces.functional (syndrome (r:=r) v) = _
      rw [←syndrome_restriction,e]
      exact h
  have co (t : Four) : t ∈ W.dualCoannihilator ↔ simplex t ∈ S := by
    have physical : formal r t ∈ T ↔ simplex t ∈ S := by
      change packed r k (formal r t) ∈ S ↔ _
      rw [packed_formal]
      rfl
    rw [← physical,Submodule.mem_dualCoannihilator,
      ← Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff T]
    constructor
    · exact fun all f hf => all _ ⟨⟨f,hf⟩,rfl⟩
    · rintro all _ ⟨f,rfl⟩
      exact all _ f.property
  rw [key_bit,restricted,← Subspace.dualCoannihilator_dualAnnihilator_eq (W:=W),
    Submodule.mem_dualAnnihilator]
  simp only [co,eval_label]

def Action.change (a : Action r) : Change := ⟨basisWord a.labels,0,false⟩

/-- It suffices to know that the reordered cuts stay in the chart.
The induced map on that finite chart is injective, hence surjective. -/
theorem Action.chart (a : Action r) (ok : a.valid k = true)
    (image : LinearMap.range (projected i j) = decode (SpaceCensus.Archive.basis r k)) :
    LinearMap.range (projected (a.change.head i j) (a.change.head j i)) =
      decode (SpaceCensus.Archive.basis r k) := by
  let c := a.change
  let W := decode (SpaceCensus.Archive.basis r k)
  have stays : LinearMap.range (projected (c.head i j) (c.head j i)) ≤ W := by
    rintro _ ⟨y,rfl⟩
    have read : coordinates (cutMap i j y) ∈ decode (SpaceCensus.Archive.basis r k) := by
      rw [←image]
      exact LinearMap.mem_range_self _ y
    obtain ⟨z,hz⟩ := (packed_range _).mpr read
    apply (packed_range (cutMap (c.head i j) (c.head j i) y)).mp
    refine ⟨vector (LocalDoubleCut.Grid.perm a.moves (word z)), ?_⟩
    rw [map_all a ok,vector_word,hz]
    exact (cuts c i j y).symm
  have preserves (x : W) : action c.basis x.val ∈ W := by
    have old : x.val ∈ LinearMap.range (projected i j) := by
      rw [image]
      exact x.property
    obtain ⟨y,hy⟩ := old
    exact stays ⟨y,by rw [ArchivePhysical.change_projected,hy]⟩
  let T : W → W := fun x => ⟨action c.basis x.val, preserves x⟩
  have onto : Function.Surjective T := Finite.surjective_of_injective
    (fun _ _ eq => Subtype.ext ((actionEquiv c.basis).injective (congrArg Subtype.val eq)))
  refine le_antisymm stays ?_
  intro x hx
  obtain ⟨z,hz⟩ := onto ⟨x,hx⟩
  have old : z.val ∈ LinearMap.range (projected i j) := by
    rw [image]
    exact z.property
  obtain ⟨y,hy⟩ := old
  exact ⟨y,by rw [ArchivePhysical.change_projected,hy]; exact congrArg Subtype.val hz⟩

theorem key_after (a : Action r)
    (hp : Image (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) p)
    (hq : Image (physicalSpace (r:=r) (k:=k) (LinearMap.range
      (cutMap (a.change.head i j) (a.change.head j i)))) q) :
    key q = LowUnsigned.maskWord a.labels (key p) % 32768 := by
  apply Nat.eq_of_testBit_eq
  intro x
  by_cases small : x < 15
  · let u : Fin 15 := ⟨x,small⟩
    change (key q).testBit u.val = (_ % 32768).testBit u.val
    rw [show (32768:ℕ)=2^15 by decide,Nat.testBit_mod_two_pow,decide_eq_true u.isLt,
      Bool.true_and,word_bit,Bool.eq_iff_iff,has_iff hq,has_iff hp,slot_word]
    let c := a.change
    constructor
    · rintro h t ⟨y,hy⟩
      obtain ⟨s,hs⟩ := simplex_reorder c.basis t
      have mem : simplex s ∈ LinearMap.range (cutMap (c.head i j) (c.head j i)) :=
        ⟨y, by rw [cuts,hy,hs]⟩
      exact (congrFun hs (numbered u)).trans (h s mem)
    · rintro h t ⟨y,hy⟩
      obtain ⟨s,hs⟩ := simplex_reorder c.basis.symm t
      have inv : reorder c.basis (simplex s) = simplex t := by
        rw [← hs]
        funext v
        exact congrArg (simplex t) ((points c.basis).symm_apply_apply v)
      have mem : simplex s ∈ LinearMap.range (cutMap i j) :=
        ⟨y,reorder_inj c ((cuts c i j y).symm.trans (hy.trans inv.symm))⟩
      exact (congrFun inv (numbered u)).symm.trans (h s mem)
  · simp only [key,show (32768:ℕ) = 2^15 by decide,Nat.testBit_mod_two_pow,
      decide_eq_false small,Bool.false_and]

end Levine.GraphCutSpan.Fixed.Symmetry
