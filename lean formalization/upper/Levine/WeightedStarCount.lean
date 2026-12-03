import Levine.FullCutMass
import Levine.LowStarChart
import Levine.GradientMask

/-! A nonnegative weight can be assigned to each of the fifteen edge
positions. Summing the weighted degrees of the distinct vertex stars
costs at most twice the total edge weight. The zero cut and all the
distinct stars contribute to the total cut-space penalty. -/
namespace Levine.WeightedStarCount

open Anchor CutSpace FiniteGame GraphReduction QuotientBridge SpaceCensus RankSeven GradientMask Finset
open private zero_penalty from Levine.RankSevenDistance
open scoped Classical BigOperators
set_option maxHeartbeats 1800000

def degree (w : Fin 15 → ℕ) (c : Point → Bit) : ℤ :=
  ∑ v, (w v : ℤ) * indicator (bits c (numbered v))

private theorem degree_nonneg (w : Fin 15 → ℕ) (c : Point → Bit) : 0 ≤ degree w c :=
  sum_nonneg (fun _ _ => mul_nonneg (Nat.cast_nonneg _) ((by decide : ∀ a : Bool,0 ≤ indicator a) _))

theorem handshake {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v) (w : Fin 15 → ℕ) :
    ∑ c∈stars i j, degree w c ≤ 2 * (∑ v, (w v : ℤ)) := by
  have two (v : Fin 15) : ∑ k, indicator (bits (star i j k) (numbered v)) = 2 := by
    change ∑ k, indicator (bits (cutMap i j (vertex k)) (numbered v)) = 2
    simpa only [weightOn,sum_singleton,card_singleton,Nat.cast_one,mul_one]
      using star_handshake i j distinct {numbered v}
  have all : ∑ k, degree w (star i j k) = 2 * (∑ v, (w v : ℤ)) := by
    simp only [degree]
    rw [sum_comm]
    simp only [← mul_sum, two]
    rw [← sum_mul, mul_comm]
  have first := sum_le_sum_of_subset_of_nonneg (f:=degree w)
    (erase_subset (s:=univ.image (star i j)) 0) (fun c _ _ => degree_nonneg w c)
  have second := sum_image_le_of_nonneg (s:=univ) (g:=star i j) (f:=degree w) (fun c _ => degree_nonneg w c)
  exact first.trans (second.trans_eq all)

theorem stars_cost {n : ℕ} (i j : Point → Fin n) :
    let S := LinearMap.range (cutMap i j)
    8 + ∑ c∈stars i j, penalty (bits c) ≤ ∑ c:S, penalty (bits c.val) := by
  let S := LinearMap.range (cutMap i j)
  let all := univ.filter (fun c : Point → Bit => c∈S)
  have sub : insert (0 : Point → Bit) (stars i j) ⊆ all := by
    intro c hc
    apply mem_filter.mpr
    rcases mem_insert.mp hc with rfl | hs
    · exact ⟨mem_univ _,S.zero_mem⟩
    · exact ⟨mem_univ _,star_in_range i j hs⟩
  have h := sum_le_sum_of_subset_of_nonneg (f:=fun c => penalty (bits c)) sub (fun _ _ _ => penalty_nonneg _)
  have zero : (0 : Point → Bit) ∉ stars i j := notMem_erase _ _
  rw [sum_insert zero,zero_penalty] at h
  have e : (∑ c∈all, penalty (bits c)) = ∑ c:S, penalty (bits c.val) :=
    sum_subtype all (fun x => by change x ∈ univ.filter (fun c : Point → Bit => c∈S) ↔ x∈S; simp only [mem_filter,mem_univ,true_and]) _
  exact h.trans_eq e

theorem representative (b : Basis) (c : Point → Bit) (hc : coordinates c ∈ decode b) :
    ∃ m ∈ LowStarChart.candidates b, signBits m = c := by
  let q := encoded (coordinates c)
  have qmem : q ∈ items b := (decode_mem b q).mp (by simpa only [q,vector_encoded] using hc)
  obtain ⟨a,ha⟩ := (by decide : ∀ u : Four,∃ a : Fin 16, pointOfNat a.val=u) (axisValues c)
  refine ⟨CensusStars.liftMask q a, List.mem_flatMap.mpr ⟨q,(LowStarChart.mem_words b q).mpr qmem,
    List.mem_map_of_mem (List.mem_finRange a)⟩, ?_⟩
  funext v
  let t := numbered.symm v
  have flag : (CensusStars.liftMask q a).testBit t.val=bits c (numbered t) := by
    simp only [CensusStars.liftMask,Nat.testBit_mod_two_pow,decide_eq_true t.isLt,Bool.true_and,
      q,encoded,Nat.testBit_xor,section_bit,simplex_bit,ha,bits,zeroSection_coordinates,member]
    exact (by decide : ∀ x y : Bit,(decide (x+y≠0) ^^ decide (y≠0))=decide (x≠0)) _ _
  change (if (CensusStars.liftMask q a).testBit t.val then (1:Bit) else 0)=c v
  rw [flag,show numbered t=v from numbered.apply_symm_apply v]
  exact (by decide : ∀ x : Bit, (if decide (x≠0) then (1:Bit) else 0)=x) _

theorem covered {n : ℕ} (i j : Point → Fin n) (b : Basis)
    (im : LinearMap.range (projected i j) = decode b) :
    stars i j ⊆ univ.image (fun t : Fin (LowStarChart.candidates b).length =>
      signBits ((LowStarChart.candidates b).get t)) := by
  intro s hs
  obtain ⟨x,hx⟩ := star_in_range i j hs
  have qmem : coordinates s ∈ decode b := hx ▸ (im ▸ LinearMap.mem_range_self (projected i j) x)
  obtain ⟨m,hm,eq⟩ := representative b s qmem
  obtain ⟨t, ht⟩ := List.mem_iff_get.mp hm
  exact mem_image.mpr ⟨t,mem_univ _, (congrArg signBits ht).trans eq⟩

end Levine.WeightedStarCount
