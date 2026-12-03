import Levine.RankSevenStars
import Levine.GraphScreen
import Levine.ArchiveUniformPrice

/-! An average-distance obstruction that also counts the zero cut and
the distinct physical vertex stars. All sums are over the actual cut
space, so an arbitrary number of unused observed hats is harmless. -/

namespace Levine.RankSeven

open Anchor CutSpace QuotientBridge FiniteGame SpaceCensus Finset
open scoped Classical BigOperators
set_option maxHeartbeats 2500000

def penalty (c : Point→Bool) := size c+8-2*maxHits c-leader c

private theorem zero_member : member (0:Four)=(fun _=>false) := by
  funext v; simp [member,dot]

theorem penalty_nonneg (c : Point→Bool) : 0≤penalty c := sub_nonneg.mpr (leader_le c)

theorem penalty_small (c : Point→Bool) : 8-2*size c≤penalty c := by
  have h := inf'_le (distance c) (mem_univ (0:Four))
  change leader c≤distance c 0 at h
  have d : distance c 0=size c := by simp [distance,size,zero_member]
  rw [d] at h
  unfold penalty
  linarith [GraphScreen.maxHits_le_size c]

private theorem zero_penalty : penalty (bits (0:Point→Bit))=8 := by
  let c := fun _ : Point=>false
  have b : bits (0:Point→Bit)=c := by funext v;rfl
  have hsize : size c=0 := by simp [size,c,indicator]
  have hhits : maxHits c=0 := by simp [maxHits,hits,c,indicator]
  have hleader : leader c=0 := by
    apply le_antisymm
    · exact (inf'_le (distance c) (mem_univ (0:Four))).trans_eq (by simp [c,distance,zero_member,indicator])
    · apply le_inf';intro t _;exact sum_nonneg (fun v _=>(by decide : ∀ b : Bool, 0 ≤ indicator b) _)
  simp only [b,penalty,hsize,hhits,hleader];decide

theorem star_penalty {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (odd : ¬∃ side : Fin n→Bool,∀ v,side (i v)≠side (j v)) :
    let S := LinearMap.range (cutMap i j)
    8+max 0 (8*((Module.finrank Bit S : ℤ)+1)-60) ≤ ∑ c:S,penalty (bits c.val) := by
  let S := LinearMap.range (cutMap i j)
  let T := stars i j
  let sg := fun c : Point→Bit => penalty (bits c)
  let all := univ.filter (fun c : Point→Bit=>c∈S)
  have low := sum_le_sum (s:=T) (fun c _=>penalty_small (bits c))
  simp only [sum_sub_distrib,sum_const,nsmul_eq_mul,←Finset.mul_sum] at low
  have hc : (Module.finrank Bit S : ℤ)+1≤T.card := by
    exact_mod_cast stars_card i j distinct odd
  have wt := stars_weight i j distinct
  change (∑ c∈T,size (bits c))≤30 at wt
  have pt : max 0 (8*((Module.finrank Bit S : ℤ)+1)-60) ≤ ∑ c∈T,sg c := by
    apply max_le
    · exact sum_nonneg (fun c _=>penalty_nonneg _)
    · change _≤∑ c∈T,penalty (bits c); linarith
  have sub : insert (0 : Point→Bit) T ⊆ all := by
    intro c hc
    apply mem_filter.mpr;refine ⟨mem_univ _,?_⟩
    rcases mem_insert.mp hc with rfl|inT
    · exact S.zero_mem
    · exact star_in_range i j inT
  have hh := sum_le_sum_of_subset_of_nonneg (f:=sg) sub (fun c _ _=>penalty_nonneg _)
  have z : (0 : Point→Bit)∉T := notMem_erase _ _
  rw [sum_insert z,show sg 0=8 from zero_penalty] at hh
  have cast : (∑ c∈all,sg c)=∑ c:S,sg c.val := sum_subtype all
    (fun x=>by change x∈univ.filter (fun c : Point→Bit=>c∈S) ↔ x∈S; simp only [mem_filter,mem_univ,true_and]) sg
  rw [cast] at hh
  exact (add_le_add_left pt 8).trans hh

private theorem power_card (S : Submodule Bit (Point→Bit)) :
    Nat.card S=2^Module.finrank Bit S := by
  rw [Nat.card_eq_fintype_card,Module.card_eq_pow_finrank (K:=Bit)]
  rfl

theorem ordinary_sum {n : ℕ} (i j : Point→Fin n) :
    let S := LinearMap.range (cutMap i j)
    let R := LinearMap.range (projected i j)
    (∑ c:S, leader (bits c.val))=
      ((2^(Module.finrank Bit S-Module.finrank Bit R) : ℕ) : ℤ)*mass R := by
  let S := LinearMap.range (cutMap i j)
  let R := LinearMap.range (projected i j)
  let F := coordinates.comp S.subtype
  have eq : LinearMap.range F=R := by
    ext q
    constructor
    · rintro ⟨⟨_,a,rfl⟩,rfl⟩;exact ⟨a,rfl⟩
    · rintro ⟨a,rfl⟩;exact ⟨⟨cutMap i j a,LinearMap.mem_range_self _ a⟩,rfl⟩
  have dim := F.finrank_range_add_finrank_ker
  rw [eq] at dim
  have hk : Nat.card (LinearMap.ker F)=2^(Module.finrank Bit S-Module.finrank Bit R) := by
    rw [Nat.card_eq_fintype_card,Module.card_eq_pow_finrank (K:=Bit)]
    rw [show Fintype.card Bit=2 by decide,show Module.finrank Bit (LinearMap.ker F)=
      Module.finrank Bit S-Module.finrank Bit R by omega]
  have rng : rangeSum F Quotient.leader=mass R := by
    have same (a b : Fintype (LinearMap.range F)) :
        (∑ c∈@univ (LinearMap.range F) a,Quotient.leader c.val)=
        (∑ c∈@univ (LinearMap.range F) b,Quotient.leader c.val) := by
      cases Subsingleton.elim a b; rfl
    exact (show rangeSum F Quotient.leader=mass (LinearMap.range F) from same _ _).trans (congrArg mass eq)
  have score (c:S) : Quotient.leader (F c)=leader (bits c.val) :=
    (section_leader_eq _).symm.trans (leader_coordinates _)
  have law := uniform_image_sum F Quotient.leader
  simpa only [score,hk,rng] using law

/-- The mean distance uses every physical cut, each with the same multiplicity. -/
theorem strict_cost {n : ℕ} (i j : Point→Fin n) (f : Word n→Four→ₗ[Bit] Bit)
    (high : 6*(wordCount n : ℤ)<∑ x,∑ v,value i j f x v) :
    let S := LinearMap.range (cutMap i j)
    let R := LinearMap.range (projected i j)
    let p := Module.finrank Bit S
    2*(((2^(p-Module.finrank Bit R) : ℕ) : ℤ)*mass R + ∑ c:S,penalty (bits c.val)) <
      7*((2^p : ℕ) : ℤ) := by
  let S := LinearMap.range (cutMap i j)
  let dist := fun c : Point→Bit=>leader (bits c)+penalty (bits c)
  have exactDist (c) : leader c+penalty c=size c+8-2*maxHits c := by unfold penalty;ring
  let v := fun x : Word n=>size (active i j x)+8-2*maxHits (active i j x)
  have physical : 2*(∑ x,v x)<7*(wordCount n : ℤ) := by
    simp only [v,sum_sub_distrib,sum_add_distrib,sum_const,card_univ,nsmul_eq_mul,←Finset.mul_sum]
    change 6*(Fintype.card (Word n) : ℤ)<_ at high
    change _<7*(Fintype.card (Word n) : ℤ)
    linarith [total_le_hits i j f,active_size_le i j]
  have obs : 2*(∑ x,dist (cutMap i j x))<7*(Fintype.card (Observations n) : ℤ) := by
    have term (x : Observations n) : dist (cutMap i j x)=v (physicalWord n x) := by
      dsimp only [dist,v];rw [bits_cutMap,exactDist]
    simp only [term,Equiv.sum_comp (physicalWord n) v,observation_count]
    exact physical
  have transfer (a b : Fintype S) (h : 2*(∑ c∈@univ S a,dist c.val)<7*(Nat.card S : ℤ)) :
      2*(∑ c∈@univ S b,dist c.val)<7*(Nat.card S : ℤ) := by cases Subsingleton.elim a b;exact h
  have sumCut : 2*(∑ c:S,(leader (bits c.val)+penalty (bits c.val)))<7*(Nat.card S : ℤ) :=
    transfer _ _ (uniform_image_strict (cutMap i j) dist obs)
  rw [sum_add_distrib,ordinary_sum i j,power_card S] at sumCut
  exact sumCut

theorem strict_distance {n : ℕ} (i j : Point→Fin n) (f : Word n→Four→ₗ[Bit] Bit)
    (distinct : ∀ v,i v≠j v) (odd : ¬∃ side : Fin n→Bool,∀ v,side (i v)≠side (j v))
    (high : 6*(wordCount n : ℤ)<∑ x,∑ v,value i j f x v) :
    let S := LinearMap.range (cutMap i j)
    let R := LinearMap.range (projected i j)
    let p := Module.finrank Bit S
    2*(((2^(p-Module.finrank Bit R) : ℕ) : ℤ)*mass R+8+max 0 (8*((p:ℤ)+1)-60)) <
      7*((2^p : ℕ) : ℤ) := by
  have sumCut := strict_cost i j f high
  have extra := star_penalty i j distinct odd
  dsimp only at extra sumCut ⊢
  linarith

end Levine.RankSeven
