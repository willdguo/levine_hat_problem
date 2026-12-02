import Levine.ArchiveUniformPrice

/-! An integer exterior price on a normalized visible diagram gives an
integer price on the original diagram. Pull the normal weights through
the dual coordinate change. Reversing all arrows permutes the physical
words, and the change of decoding label is available on each word. -/

namespace Levine.ArchivePhysical

open Anchor CutSpace FiniteGame QuotientBridge QuotientSymmetry GraphRelabel SpaceCensus Finset
open private normalPerm dual dual_spec from Levine.Quotient.Symmetry
open private compose from Levine.CensusPruning
open private distinct_change odd_change from Levine.ArchivePhysicalBase
open scoped BigOperators Classical

private theorem dual_zero (E : BasisChange) : normalPerm E 0=0 := by
  have inj : Function.Injective QuotientSymmetry.simplex := by decide
  apply inj
  change QuotientSymmetry.simplex (dual E 0) = _
  rw [← dual_spec]
  funext v
  simp [reorder,QuotientSymmetry.simplex,dot]

noncomputable def normals (E : BasisChange) : Point ≃ Point :=
  (normalPerm E).subtypeEquiv fun x => by
    change x≠0 ↔ normalPerm E x≠0
    calc
      x≠0 ↔ normalPerm E x≠normalPerm E 0 := (normalPerm E).injective.ne_iff.symm
      _ ↔ _ := by rw [dual_zero]

private theorem normal_member (E : BasisChange) (t v : Point) :
    member (normals E t).val v = member t.val (points E v) :=
  congrArg (fun b : Bit => decide (b≠0)) (congrFun (dual_spec E t.val).symm v)

def changed {n : ℕ} (c : Change) (d : Levine.Catalogue.Diagram n) : Levine.Catalogue.Diagram n :=
  ⟨c.head d.first d.second,c.head d.second d.first,distinct_change _ _ _ d.distinct⟩

private theorem changed_row {n : ℕ} (c : Change) (d : Levine.Catalogue.Diagram n) (r : Four) :
    ∃ r' : Four, ∀ t x, Levine.Catalogue.row (changed c d) (normals c.basis t) x r' =
      Levine.Catalogue.row d t (c.word x) r := by
  let f : Word n → Four →ₗ[Bit] Bit := fun _ => linear r
  let h := (linear r).comp c.basis.toLinearMap + linear c.offset
  let r' := Levine.Catalogue.frequency h
  refine ⟨r',fun t x => ?_⟩
  let score (v : Point) : ℚ := if member t.val v then (CutSpace.value d.first d.second f (c.word x) v : ℚ) else 0
  have pull := Equiv.sum_comp (points c.basis) score
  change _ = ∑ v,score v
  rw [←pull]
  apply sum_congr rfl
  intro v _
  rw [normal_member]
  by_cases hv : member t.val (points c.basis v)
  · have law := value_change c d.first d.second f x v
    have hz : (c.selector f x) v.val = dot r' v.val := (Levine.Catalogue.frequency_spec h v.val).symm
    simpa only [score,hv,if_true,changed,CutSpace.value,hz,f,linear_apply] using congrArg (fun a : ℤ => (a : ℚ)) law
  · simp [score,hv]

private theorem word_twice {n : ℕ} (c : Change) (x : Word n) : c.word (c.word x)=x := by
  cases h : c.reverseAll <;> simp [Change.word,h]

theorem price_pullback {n : ℕ} (c : Change) (d : Levine.Catalogue.Diagram n) (w : Point → ℕ)
    (ok : VisibleCensus.priceCheck (changed c d) w) :
    VisibleCensus.priceCheck d (w ∘ normals c.basis) := by
  have bound (x : Word n) : VisibleCensus.support d (w ∘ normals c.basis) x ≤
      VisibleCensus.support (changed c d) w (c.word x) := by
    apply sup'_le
    intro r _
    obtain ⟨t,at_t⟩ := changed_row c d r
    apply le_trans _ (le_sup' (fun p => ∑ a, (w a : ℚ) * Levine.Catalogue.row (changed c d) a (c.word x) p) (mem_univ t))
    apply le_of_eq
    rw [← Equiv.sum_comp (normals c.basis) (fun a => (w a : ℚ) * Levine.Catalogue.row (changed c d) a (c.word x) t)]
    simp only [at_t,word_twice,Function.comp_apply]
  have weights := Equiv.sum_comp (normals c.basis) w
  have weightsQ := Equiv.sum_comp (normals c.basis) (fun a => (w a : ℚ))
  have words : (∑ x : Word n,VisibleCensus.support (changed c d) w (c.word x)) =
      ∑ x : Word n,VisibleCensus.support (changed c d) w x := by
    cases h : c.reverseAll
    · simp [Change.word,h]
    · exact Equiv.sum_comp (FiniteGame.flipEquiv n) (VisibleCensus.support (changed c d) w) |>
        fun eq => by simpa [Change.word,h] using eq
  refine ⟨?_,?_⟩
  · exact weights.symm ▸ ok.1
  · have compare := sum_le_sum (s:=univ) (fun x _ => bound x)
    rw [words] at compare
    change _≤16*(wordCount n : ℚ)*(∑ a, (w (normals c.basis a) : ℚ))
    rw [weightsQ]
    exact (mul_le_mul_of_nonneg_left compare (by decide)).trans ok.2

/-- For this version of the public finite graph assumption, normalized
diagrams receive either a published record or literal normal weights.
The remaining diagrams are covered by a kernel-proved uniform price. -/
def NormalizedPrices : Prop :=
  ∀ r,2≤r → r≤8 → ∀ k : Fin (Archive.count r), ∀ m,m≤30 → ∀ d : Levine.Catalogue.Diagram m,
    IsOdd d.first d.second →
    LinearMap.range (projected d.first d.second)=decode (Archive.basis r k.val) →
    Lift (LinearMap.range (cutMap d.first d.second)) (decode (Archive.basis r k.val)) →
    ∀ s∈CensusStars.signedLeaves (Archive.basis r k.val), s.Realizes d.first d.second →
      VisibleCensus.Listed d.first d.second ∨ ∃ w : Point → ℕ, VisibleCensus.priceCheck d w

theorem ranked_of_prices (reps : ∀ W : Space, 2≤Module.finrank Bit W → Module.finrank Bit W≤8 → Admissible W →
    ∃ k : Fin (Archive.count (Module.finrank Bit W)), Orbit (decode (Archive.basis (Module.finrank Bit W) k.val)) W)
    (closed : NormalizedPrices) : VisibleCensus.RankedGraphCheck := by
  intro m size d odd
  dsimp only
  intro lo hi
  rcases uniform_price_or_admissible d with uniform | admissible
  · exact Or.inr ⟨fun _ => 1,uniform⟩
  let W := LinearMap.range (projected d.first d.second)
  obtain ⟨k,hk⟩ := reps W lo hi admissible
  obtain ⟨s,hs,c,realizes,im⟩ := normalize d.first d.second d.distinct _ hk
  rcases closed _ lo hi k m size (changed c d) (odd_change _ _ _ odd) im (physical_lift _ _ _ im) s hs realizes with
    listed | ⟨w,price⟩
  · obtain ⟨model,listed,d',real⟩ := listed
    obtain ⟨e,he⟩ := compose c d'
    exact Or.inl ⟨model,listed,e,by rw [he,he]; exact real⟩
  · exact Or.inr ⟨_,price_pullback _ _ _ price⟩

end Levine.ArchivePhysical
