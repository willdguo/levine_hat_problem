import Levine.RankEightRealization
import Levine.RankEightReorder
import Levine.RankEightScoreLaw
import Levine.ArchiveRankedPrices

/-! Every assignment and every common randomized decoder are covered in
the sole admissible rank-eight quotient orbit. All fifteen exterior
weights may be taken equal to one. -/

namespace Levine.Tetrahedron

open Anchor CutSpace FiniteGame QuotientBridge WeightedCuts RankEightIdentification Finset
open private changeLabel ones all_weights from Levine.TetrahedronScreen
open private paired weighted from Levine.WeightedCuts
open scoped BigOperators Classical

private theorem local_bound {n : ℕ} (i j : Point→Fin n)
    (placed : Placed simplex (fun v => (i (slot v),j (slot v)))) :
    ∃ s : Fin 3, ∀ (x : Word n) (a b : Four),
      hitsAt ones i j x a-hitsAt ones i j x b≤8*penalizedMax slot s (active i j x) := by
  have formal : ∀ t : Four, evenTriangles (fun v => member t (slot v)) := by unfold evenTriangles; decide
  obtain ⟨s,hs⟩ := loss_on_split _ placed
  refine ⟨s,fun x a b=>?_⟩
  let c := active i j x
  let loss (v : Point) := positiveHit (x (i v)) (x (j v)) (member a v)-
    positiveHit (x (i v)) (x (j v)) (member b v)
  let hit (v : Point) := indicator (c v && member (a+b) v)
  have z : ∀ p q u t : Bool, positiveHit p q u-positiveHit p q t ≤ indicator ((p != q) && (u != t)) := by decide
  have weak (v : Point) : loss v≤hit v := by
    simp only [loss,hit,c,active,←changeLabel]
    exact z _ _ _ _
  simp only [hitsAt,all_weights,←Finset.mul_sum,←mul_sub,←sum_sub_distrib]
  apply mul_le_mul_of_nonneg_left _ (by decide)
  change (∑ v, loss v)≤penalizedMax slot s c
  apply le_trans ?_ (le_sup' (penalized slot s c) (mem_univ (a+b)))
  unfold penalized
  split
  next matched =>
    obtain ⟨v,split,penalty⟩ := hs x (fun v => (matched v).1)
      (fun u => member a (slot u)) (fun u => member b (slot u)) (formal a)
      (fun v => (changeLabel a b (slot v)).trans (matched v).2)
    have eh : hit (slot v)=1 := by simp only [hit,(matched v).1,(matched v).2,split,indicator]; rfl
    have sharp (u : Point) : loss u≤hit u-(if u=slot v then 2 else 0) := by
      by_cases eq : u=slot v
      · subst u
        change loss (slot v)=-1 at penalty
        simp [eh,penalty]
      · simpa [eq] using weak u
    have bound := sum_le_sum (s:=univ) (fun u _ => sharp u)
    simpa only [sum_sub_distrib,Finset.sum_ite_eq',mem_univ,if_true,hit,hits] using bound
  next _ =>
    simpa only [sub_zero,hits,hit] using sum_le_sum (s:=univ) (fun u _ => weak u)

theorem uniform_total {n : ℕ} (i j : Point→Fin n) (placed : Placed simplex (fun v => (i (slot v),j (slot v))))
    (f : Word n→Four→ₗ[Bit] Bit) :
    ∃ s : Fin 3, (∑ x : Word n,∑ v,CutSpace.value i j f x v) ≤ ∑ x : Word n,penalizedMax slot s (active i j x) := by
  obtain ⟨s,h⟩ := local_bound i j placed
  refine ⟨s,?_⟩
  have per (x : Word n) :
      (∑ v,CutSpace.value i j f x v) + (∑ v,CutSpace.value i j f (flip x) v) ≤ 2*penalizedMax slot s (active i j x) := by
    obtain ⟨a,b,pair⟩ := paired ones i j f x
    simp only [weighted,all_weights,←Finset.mul_sum] at pair
    linarith only [pair,h x a b]
  have b := sum_le_sum (s:=univ) (fun x _=>per x)
  rw [sum_add_distrib,sum_flip (fun x => ∑ v,CutSpace.value i j f x v),←Finset.mul_sum] at b
  linarith

end Levine.Tetrahedron

namespace Levine.RankEight.Physical

open Anchor CutSpace FiniteGame QuotientBridge QuotientSymmetry RankEightIdentification SpaceCensus Finset
open scoped BigOperators Classical

private theorem packed_hat_mean {n : ℕ} (s : Shape) (i j : Point→Fin n) (p : Packing.Placed s i j)
    (im : LinearMap.range (projected i j)=decode (Archive.basis 8 0)) :
    (∑ x : Word n, score s (Quotient.encode (Packing.packedMap s i j ((Levine.physicalWord n).symm x))))≤6*(wordCount n:ℤ) := by
  have h := Packing.physical_mean s i j p im
  rw [Equiv.sum_comp (Levine.physicalWord n).symm (fun x=>score s (Quotient.encode (Packing.packedMap s i j x)))]
  simpa only [observation_count] using h

private theorem bits_write {n : ℕ} (s : Shape) (i j : Point→Fin n) (p : Packing.Placed s i j) (x : Word n) :
    bits (Packing.write s (Packing.packedMap s i j ((Levine.physicalWord n).symm x)))=active i j x := by
  let u := (Levine.physicalWord n).symm x
  change bits (Packing.write s (Packing.read s (cutMap i j u)))=_
  rw [Packing.write_read _ _ (Packing.cut_colorable _ _ _ p _ (LinearMap.mem_range_self _ u)),
    bits_cutMap,Equiv.apply_symm_apply]

theorem total {n : ℕ} (i j : Point→Fin n) (hd : ∀ v,i v≠j v)
    (im : LinearMap.range (projected i j)=decode (Archive.basis 8 0)) (f : Word n→Four→ₗ[Bit] Bit) :
    (∑ x : Word n,∑ v,CutSpace.value i j f x v)≤6*(wordCount n : ℤ) := by
  rcases physical_shapes i j hd im with genuine|doubled
  · obtain ⟨s,loss⟩ := Levine.Tetrahedron.uniform_total i j genuine f
    let I := i ∘ points (Reorder.change s)
    let J := j ∘ points (Reorder.change s)
    have p : Packing.Placed .tetrahedron I J := Reorder.placed s i j genuine
    apply loss.trans
    apply le_trans _ (packed_hat_mean .tetrahedron I J p (Reorder.projected_image _ _ _ im))
    apply sum_le_sum
    intro x _
    apply (Reorder.penalized s (active i j x)).trans
    have h := Packing.penalized_bound (Packing.packedMap .tetrahedron I J ((Levine.physicalWord n).symm x))
    rw [bits_write _ _ _ p] at h
    exact h
  · apply (total_le_hits i j f).trans
    apply le_trans _ (packed_hat_mean .doubled i j doubled im)
    apply sum_le_sum
    intro x _
    have h := Packing.unsigned_bound (Packing.packedMap .doubled i j ((Levine.physicalWord n).symm x))
    rwa [bits_write .doubled i j doubled] at h

open ArchivePhysical
open private weighted_word from Levine.ArchiveUniformPrice

/-- Literal integer exterior price, valid against the finite support
function and hence every randomization of the common decoder. -/
theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (im : LinearMap.range (projected d.first d.second)=decode (Archive.basis 8 0)) :
    VisibleCensus.priceCheck d (fun _=>1) := by
  let w := fun _ : Point => (1:ℕ)
  have choices (x : Word n) : ∃ t : Four, VisibleCensus.support d w x =
      (8*∑ v : Point,CutSpace.value d.first d.second (fun _=>linear t) x v : ℤ) := by
    obtain ⟨t,_,eq⟩ := exists_mem_eq_sup' univ_nonempty (fun r=>∑ q,(w q : ℚ)*Levine.Catalogue.row d q x r)
    exact ⟨t,eq.trans (weighted_word d x t)⟩
  choose label hlabel using choices
  let f := fun x : Word n => linear (label x)
  have hh := total d.first d.second d.distinct im f
  have cap : (∑ x : Word n,∑ v,(CutSpace.value d.first d.second f x v : ℚ))≤6*(wordCount n:ℚ) := by exact_mod_cast hh
  have eq (x : Word n) : VisibleCensus.support d w x=8*∑ v,(CutSpace.value d.first d.second f x v:ℚ) := by
    simpa only [Int.cast_mul,Int.cast_ofNat,Int.cast_sum,f] using hlabel x
  refine ⟨by simp,?_⟩
  change 5*(∑ x,VisibleCensus.support d w x)≤_
  simp only [eq,←Finset.mul_sum,Nat.cast_one,sum_const,card_univ,point_count,nsmul_eq_mul,mul_one,Nat.cast_ofNat]
  linarith

/-- The all-one price holds for every rank-eight physical graph,
whether or not its quotient passes the initial leader cutoff. -/
theorem price_of_rank {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (rank : Module.finrank Bit (LinearMap.range (projected d.first d.second))=8) :
    VisibleCensus.priceCheck d (fun _=>1) := by
  rcases ArchivePhysical.uniform_price_or_admissible d with paid|admissible
  · exact paid
  obtain ⟨k,hk,orb⟩ := Archive.representative (LinearMap.range (projected d.first d.second))
    (by rw [rank]; decide) (by rw [rank]) admissible
  rw [rank] at hk orb
  have k0 : k=0 := by have := RankEightIdentification.roster.1; omega
  subst k
  obtain ⟨s,hs,c,real,im⟩ := ArchivePhysical.normalize d.first d.second d.distinct (Archive.basis 8 0) orb
  exact ArchivePhysical.price_pullback c d (fun _=>1) (price (ArchivePhysical.changed c d) im)

/-- No actually high graph of any physical size or orientation can
have quotient rank eight. -/
theorem not_high {n : ℕ} (i j : Point→Fin n) (hd : ∀ v,i v≠j v) (f : Word n→Four→ₗ[Bit] Bit)
    (rank : Module.finrank Bit (LinearMap.range (projected i j))=8) : ¬GraphRelabel.High i j f := by
  intro high
  obtain ⟨s,hs,c,real,im,_⟩ := ArchivePhysical.rank_eight_core i j f hd high rank
  have h := GraphRelabel.high_change c i j f high
  have hh := total_gt_six_of_exteriors _ _ h
  rw [sum_comm] at hh
  have dist (v) : c.head i j v≠c.head j i v := by
    cases p : c.swap v <;> simp [GraphRelabel.Change.head,p,hd,Ne.symm (hd _)]
  exact (not_lt_of_ge (total _ _ dist im (c.selector f))) hh

open private admissible from Levine.CensusStars

theorem rank_le_seven {n : ℕ} (i j : Point→Fin n) (hd : ∀ v,i v≠j v) (f : Word n→Four→ₗ[Bit] Bit)
    (hh : GraphRelabel.High i j f) : Module.finrank Bit (LinearMap.range (projected i j))≤7 := by
  have h := admissible i j f hh
  unfold Admissible mass at h
  have hi := Quotient.rank_le_eight_of_enumeration (LinearMap.range (projected i j)) _ h
  exact Nat.le_of_lt_succ (lt_of_le_of_ne hi (fun e=>not_high i j hd f e hh))

end Levine.RankEight.Physical
