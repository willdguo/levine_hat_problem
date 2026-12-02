import Levine.CensusPruning
import Levine.RankedCensus
import Levine.FourCutLifts
import Levine.Quotient.Archive.Bases

/-! Physical lifts of a fixed quotient representative. All coordinates
used in the finite check are endpoints of the fifteen observed edges.
The signed record retains its catalogue orientation through the return
to the original ambient hat space. -/

namespace Levine.ArchivePhysical

open Anchor CutSpace FiniteGame FourSubspaces GraphRelabel QuotientBridge QuotientSymmetry SpaceCensus
open private admissible from Levine.CensusStars
open private compose from Levine.CensusPruning
open scoped Classical

abbrev Cuts := Submodule Bit (Point → Bit)

def IsOdd {n : ℕ} (i j : Point → Fin n) : Prop := ¬∃ side : Fin n → Bool, ∀ v,side (i v)≠side (j v)

def expanded (S : Cuts) : Cuts := S ⊔ LinearMap.range FourSubspaces.simplex

/-- The 67 possible images on the four-dimensional simplex have already
been classified. A lift supplies linear equations on the preimage of
the chosen quotient row and recovers the physical cut space exactly. -/
def Lift (S : Cuts) (R : Space) : Prop :=
  expanded S = R.comap coordinates ∧
  let E := expanded S
  let inc := FourSubspaces.simplex.codRestrict E (fun t =>
    (show LinearMap.range FourSubspaces.simplex ≤ E from le_sup_right) (LinearMap.mem_range_self _ t))
  ∃ (k : FourSubspaces.Index) (L : FourSubspaces.Code → Module.Dual Bit E),
    (∀ w∈FourSubspaces.basis k, (L w).comp inc=FourSubspaces.functional w) ∧
    ∀ x : E, x.val∈S ↔ ∀ w∈FourSubspaces.basis k,L w x=0

private theorem zero_section : zeroSection 0 = 0 := by
  funext v; cases he : freeIndex v <;> simp [zeroSection,he]

private theorem double (x : Bit) : x+x=0 := (by decide : ∀ a : Bit, a+a=0) x

theorem expanded_eq_preimage (S : Cuts) (R : Space) (im : S.map coordinates=R) :
    expanded S = R.comap coordinates := by
  apply le_antisymm
  · apply sup_le
    · intro x hx
      change coordinates x∈R
      rw [← im]; exact ⟨x,hx,rfl⟩
    · rintro _ ⟨t,rfl⟩
      change coordinates (QuotientSymmetry.simplex t)∈R
      rw [coordinates_simplex]; exact R.zero_mem
  · intro x hx
    change coordinates x∈R at hx
    rw [← im] at hx
    obtain ⟨y,hy,eq⟩ := hx
    have hz : coordinates (x+y)=0 := by
      rw [map_add,eq]; exact funext fun v => double _
    have char : FourSubspaces.simplex (axisValues (x+y))=x+y := by
      funext v
      have h := zeroSection_coordinates (x+y) v
      rw [hz,zero_section] at h
      exact (by decide : ∀ a b : Bit, 0=a+b → b=a) _ _ h
    exact Submodule.mem_sup.mpr ⟨y,hy,x+y,⟨_,char⟩,funext fun v =>
      (by decide : ∀ a b : Bit, b+(a+b)=a) (x v) (y v)⟩

theorem physical_lift {m : ℕ} (i j : Point → Fin m) (R : Space)
    (im : LinearMap.range (projected i j)=R) : Lift (LinearMap.range (cutMap i j)) R := by
  refine ⟨expanded_eq_preimage _ _ ?_,FourSubspaces.every_physical_cut_space i j⟩
  rw [← LinearMap.range_comp]; exact im

theorem change_projected {n : ℕ} (c : Change) (i j : Point → Fin n) (x : Observations n) :
    projected (c.head i j) (c.head j i) x = action c.basis (projected i j x) := by
  rw [← projected_relabel]
  apply congrArg coordinates
  funext v
  change x (c.head i j v) + x (c.head j i v) = x (i (points c.basis v)) + x (j (points c.basis v))
  cases h : c.swap v <;> simp [Change.head,h,add_comm]

private theorem odd_change {n : ℕ} (c : Change) (i j : Point → Fin n) (odd : IsOdd i j) :
    IsOdd (c.head i j) (c.head j i) := by
  rintro ⟨s,hs⟩
  apply odd; refine ⟨s,fun v => ?_⟩
  have ok := hs ((points c.basis).symm v)
  cases h : c.swap ((points c.basis).symm v) <;> simp only [Change.head,h,Bool.false_eq_true,if_false,if_true,
    Equiv.apply_symm_apply] at ok
  · exact ok
  · exact Ne.symm ok

private theorem distinct_change {n : ℕ} (c : Change) (i j : Point → Fin n) (hd : ∀ v,i v≠j v) :
    ∀ v,c.head i j v≠c.head j i v := by
  intro v; cases h : c.swap v <;> simp [Change.head,h,hd,Ne.symm (hd _)]

theorem normalize {m : ℕ} (i j : Point → Fin m) (hd : ∀ v,i v≠j v) (b : SpaceCensus.Basis)
    (orb : Orbit (decode b) (LinearMap.range (projected i j))) :
    ∃ s∈CensusStars.signedLeaves b, ∃ c : Change, s.Realizes (c.head i j) (c.head j i) ∧
      LinearMap.range (projected (c.head i j) (c.head j i)) = decode b := by
  obtain ⟨E,im⟩ := orb
  have inside (x : Observations m) : action E.symm (projected i j x) ∈ decode b := by
    apply (move_mem E _ _).mp
    have inv : action E (action E.symm (projected i j x))=projected i j x := action_inverse E.symm _
    rw [im,inv]
    exact LinearMap.mem_range_self _ _
  obtain ⟨hats,tag,nd,inc,tags,all⟩ := CensusStars.physical_stars b (i ∘ points E.symm) (j ∘ points E.symm)
    (fun v => hd _) (fun k => by rw [projected_relabel]; exact inside _)
  obtain ⟨z,c,fixed,realizes⟩ := CensusOrientation.signed_record i j E.symm hd hats nd tag tags all
  refine ⟨⟨z.val,hats.map tag⟩,List.mem_flatMap.mpr ⟨_,inc,List.mem_map_of_mem (List.mem_finRange z)⟩,
    c,realizes,?_⟩
  ext q
  constructor
  · rintro ⟨x,rfl⟩
    rw [change_projected,fixed]; exact inside _
  · intro hq
    have mem := (move_mem E (decode b) q).mpr hq
    rw [im] at mem
    obtain ⟨x,hx⟩ := mem
    exact ⟨x,by rw [change_projected,fixed,hx,action_inverse]⟩

private theorem embed_record {m n : ℕ} (e : Fin m ↪ Fin n) {i j : Point → Fin m} {s : Terminal.Signature}
    (record : s.Realizes i j) : s.Realizes (e ∘ i) (e ∘ j) := by
  obtain ⟨place,inj,terms⟩ := record
  exact ⟨e ∘ place,fun _ ha _ hb h => inj ha hb (e.injective h),fun v => by
    rw [←List.map_map,terms]; rfl⟩

def NoHighDecoder {m : ℕ} (d : Levine.Catalogue.Diagram m) : Prop :=
  ∀ p : Certificate.Decoder (Word m) Four ℚ,
    ¬∀ t, (16/5 : ℚ) < Certificate.expectation (fun _ => (wordCount m : ℚ)⁻¹) p (Levine.Catalogue.row d t)

theorem noHighDecoder_of_price {m : ℕ} (d : Levine.Catalogue.Diagram m) (w : Point → ℕ)
    (check : VisibleCensus.priceCheck d w) : NoHighDecoder d :=
  VisibleCensus.price_excludes d w check

/-- Conditioning on all the visible vertices retains one common rational
decoder. The normals may therefore be tested simultaneously even when
the original player reads more hats. -/
theorem exists_high_decoder {m n : ℕ} (d : Levine.Catalogue.Diagram m) (e : Fin m ↪ Fin n)
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High (e∘d.first) (e∘d.second) f) :
    ∃ p : Certificate.Decoder (Word m) Four ℚ, ∀ t,
      (16/5 : ℚ) < Certificate.expectation (fun _ => (wordCount m : ℚ)⁻¹) p (Levine.Catalogue.row d t) := by
  let p := ObservedHats.law e (fun x => Levine.Catalogue.frequency (f x))
  refine ⟨p,fun t => ?_⟩
  let a : ℤ := ∑ v, if member t.val v then ∑ x, CutSpace.value (e∘d.first) (e∘d.second) f x v else 0
  have h : Certificate.expectation (fun _ => (wordCount m : ℚ)⁻¹) p (Levine.Catalogue.row d t) =
      (a : ℚ) / wordCount n := by
    rw [ObservedHats.expectation_law,div_eq_inv_mul]
    congr 1
    dsimp only [a]
    push_cast
    unfold Levine.Catalogue.row
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro v _
    by_cases hv : member t.val v <;> simp [hv,Levine.Catalogue.frequency_spec,CutSpace.value]
  rw [h]
  apply (lt_div_iff₀ (show (0 : ℚ)<wordCount n from Nat.cast_pos.mpr Fintype.card_pos)).mpr
  have hh : (16 : ℚ)*(wordCount n : ℚ) < 5*(a : ℚ) := by exact_mod_cast high t
  linarith

/-- Only realized loopless nonbipartite lifts of a specific archived
row enter this test. Each input has at most thirty visible vertices and
one of the 1,024 orientations. A verified rejection or a reindexing to
a published terminal graph suffices. -/
def PhysicalLiftChecks : Prop :=
  ∀ r, 2≤r → r≤8 → ∀ k : Fin (Archive.count r), ∀ m, m≤30 → ∀ d : Levine.Catalogue.Diagram m,
    IsOdd d.first d.second →
    LinearMap.range (projected d.first d.second)=decode (Archive.basis r k.val) →
    Lift (LinearMap.range (cutMap d.first d.second)) (decode (Archive.basis r k.val)) →
    ∀ s∈CensusStars.signedLeaves (Archive.basis r k.val), s.Realizes d.first d.second → CensusStars.leafChecked s ∨ NoHighDecoder d

theorem terminal_of_physical (reps : ∀ W : Space, 2≤Module.finrank Bit W → Module.finrank Bit W≤8 → Admissible W →
      ∃ k : Fin (Archive.count (Module.finrank Bit W)), Orbit (decode (Archive.basis (Module.finrank Bit W) k.val)) W)
    (checked : PhysicalLiftChecks) : Classification.TerminalCoverage := by
  intro n i j f hd odd
  dsimp only
  intro lo hi hh
  let W := LinearMap.range (projected i j)
  obtain ⟨k,orb⟩ := reps W lo hi (admissible i j f hh)
  obtain ⟨m,D,e,_,size,ends,_⟩ := Levine.Catalogue.finite_model i j hd f
  have ei : e ∘ D.first=i := funext (fun v => (ends v).1)
  have ej : e ∘ D.second=j := funext (fun v => (ends v).2)
  have rangeEq := VisibleCensus.range_embed e D.first D.second
  rw [ei,ej] at rangeEq
  have orbit : Orbit (decode (Archive.basis (Module.finrank Bit W) k.val)) (LinearMap.range (projected D.first D.second)) :=
    rangeEq ▸ orb
  obtain ⟨s,inLeaf,c,record,im⟩ := normalize _ _ D.distinct _ orbit
  let d : Levine.Catalogue.Diagram m := ⟨c.head D.first D.second,c.head D.second D.first,distinct_change _ _ _ D.distinct⟩
  have visibleOdd : IsOdd D.first D.second := by
    rintro ⟨side,colors⟩
    apply odd; refine ⟨Function.extend e side (fun _ => false),fun v => ?_⟩
    rw [←(ends v).1,←(ends v).2,e.injective.extend_apply,e.injective.extend_apply]
    exact colors v
  have passed := checked (Module.finrank Bit W) lo hi k m size d (odd_change _ _ _ visibleOdd) im
    (physical_lift _ _ _ im) s inLeaf record
  have embed_head (a b : Point → Fin m) : e ∘ c.head a b=c.head (e∘a) (e∘b) := by
    funext v; cases h : c.swap v <;> simp [Change.head,h]
  have realizes : s.Realizes (c.head i j) (c.head j i) := by
    have h := embed_record e record
    rwa [embed_head,embed_head,ei,ej] at h
  have checkedLeaf : CensusStars.leafChecked s := by
    rcases passed with hit | excluded
    · exact hit
    · have h := high_change c i j f hh
      have ambient : GraphRelabel.High (e∘d.first) (e∘d.second) (c.selector f) := by
        change GraphRelabel.High (e∘c.head D.first D.second) (e∘c.head D.second D.first) _
        rwa [embed_head,embed_head,ei,ej]
      obtain ⟨p,hp⟩ := exists_high_decoder d e _ ambient
      exact (excluded p hp).elim
  rcases checkedLeaf with ⟨t,ht,⟨rel⟩⟩ | ⟨price,⟨rel⟩⟩
  · obtain ⟨change,he⟩ := compose c rel.change
    exact ⟨t,ht,change,by rw [he,he]; exact rel.realizes _ _ realizes⟩
  · have low := price.not_high_after_change _ _ (c.selector f) rel.change (rel.realizes _ _ realizes)
    exact (low (high_change c i j f hh)).elim

end Levine.ArchivePhysical
