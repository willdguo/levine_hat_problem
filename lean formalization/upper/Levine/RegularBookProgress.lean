import Levine.BookPairProgress.NewSeats
import Levine.BookPairProgress.Routes
import Levine.BookPairProgress.PricesInitial
import Levine.BookPairProgress.PricesAdditional
import Levine.BookPairLossRouting
import Levine.BookPairCoverage

namespace Levine.BookPair.Verified
open private Disposition.negative_low from Levine.BookPairLossRouting

set_option maxRecDepth 262144
set_option maxHeartbeats 0
set_option Elab.async false

/-- The 108 baseline lists contain 7,592 placements. -/
theorem negative_count : ((List.finRange 108).map (fun p => (Disposition.negatives p).size)).sum=7592 := by
  decide +kernel

/-- Every row in the negative catalogue meets the common baseline. -/
theorem negative_rows (p : Fin 108) (j : Fin 8371) (h : j∈Disposition.negatives p) : (catalogue j).Low :=
  Disposition.negative_low p j h

def pricedRows := initialRows++additionalRows
private theorem allPaid : AllPriced pricedRows := initialPaid.append additionalPaid

def remainingRows : List (Fin 8371) := [
  0,1,2,3,4,6,7,8,9,10,11,12,13,14,15,16,17,18,
  19,20,21,22,23,24,25,26,27,28,29,31,32,33,34,35,36,37,
  38,39,40,41,42,43,44,66,91,98,130,133,134,147,150,199,211,218,
  219,233,238,988,2922,2923,8131,8133,8136,8145,8148,8159,8161,8162,8171,8191,8203,8221,
  8225,8226,8227,8228,8229,8230,8231,8243,8264,8265,8266,8268,8269,8271,8272,8273,8274,8277,
  8280,8281,8283,8284,8285,8287,8290,8291,8292,8293,8296,8297,8298,8300,8304,8305,8306,8308,
  8309,8311,8315,8318]

theorem priced_count : pricedRows.length=667 := by decide +kernel
theorem remaining_count : remainingRows.length=112 := by decide +kernel

theorem remaining_distinct : remainingRows.Nodup :=
  (show List.IsChain (·<·) remainingRows by decide +kernel).pairwise.nodup

/-- Each row in the priced catalogue admits a budget for all fresh and old hat endpoints. -/
theorem priced_row (j : Fin 8371) (h : j∈pricedRows) : (catalogue j).Priced :=
  allPaid.atIndex j h

private def label (i : Fin 779) : Nat := (0x155555555555540000000000000002aaaaaaaaa8aaaaa80004555155115405554a2aaa8a115555aaaaaaaa55555555aaaaaaaa5555555555555555555555550555555555555555555555555555555555555556aaaaaaaaaaaaaaaaaaaaaaa95555555555555556aaaaaaaaaaaaaaaaaaaaaaaaa2aaaa55555555555555555555555555555555555555555555aaaaaaaaaaaaaaa28aa82aa8aaaaa855555556aaaaaaaaa11555828aaaaaaaaaa2a8aaaaaaaaaa2a555555550000000800000000000000 >>> (2*i.val))%4
private def labelled (k : Nat) : List (Fin 8371) :=
  ((List.finRange 779).filter (fun i => label i==k)).map Disposition.positive

private theorem inLabel (i : Fin 779) (k : Nat) (h : label i=k) :
    Disposition.positive i ∈ labelled k := by
  unfold labelled
  exact List.mem_map.mpr ⟨i,List.mem_filter.mpr ⟨List.mem_finRange i,beq_iff_eq.mpr h⟩,rfl⟩

private theorem initial_label : labelled 1=initialRows := by decide +kernel
private theorem remaining_label : labelled 0=remainingRows := by decide +kernel
private theorem additional_label : labelled 2=additionalRows := by decide +kernel
private theorem positive_injective : Function.Injective Disposition.positive := by
  apply List.nodup_ofFn.mp
  rw [List.ofFn_eq_map]
  exact (show List.IsChain (·<·) ((List.finRange 779).map Disposition.positive) by decide +kernel).pairwise.nodup

theorem priced_distinct : pricedRows.Nodup := by
  apply List.nodup_append.mpr
  refine ⟨(show List.IsChain (·<·) initialRows by decide +kernel).pairwise.nodup,
    (show List.IsChain (·<·) additionalRows by decide +kernel).pairwise.nodup,?_⟩
  intro j hj k hk eq
  subst k
  rw [←initial_label] at hj
  rw [←additional_label] at hk
  unfold labelled at hj hk
  obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hj
  obtain ⟨v,hv,overlap⟩ := List.mem_map.mp hk
  have vu : v=u := positive_injective overlap
  subst v
  have one : label u=1 := beq_iff_eq.mp (List.mem_filter.mp hu).2
  have two : label u=2 := beq_iff_eq.mp (List.mem_filter.mp hv).2
  omega

private theorem initial_member (i : Fin 779) (h : label i=1) : Disposition.positive i ∈ initialRows := by
  rw [←initial_label]
  exact inLabel i 1 h

private theorem remaining_member (i : Fin 779) (h : label i=0) : Disposition.positive i ∈ remainingRows := by
  rw [←remaining_label]
  exact inLabel i 0 h

private theorem additional_member (i : Fin 779) (h : label i=2) : Disposition.positive i ∈ additionalRows := by
  rw [←additional_label]
  exact inLabel i 2 h

private theorem labels : ∀ i : Fin 779, label i=1 ∨ label i=2 ∨ label i=0 := by decide +kernel

private theorem positive_partition (i : Fin 779) :
    Disposition.positive i ∈ pricedRows ∨ Disposition.positive i ∈ remainingRows := by
  rcases labels i with one|two|zero
  · exact Or.inl (List.mem_append.mpr (Or.inl (initial_member i one)))
  · exact Or.inl (List.mem_append.mpr (Or.inr (additional_member i two)))
  · exact Or.inr (remaining_member i zero)

/-- Every normalized placement outside the displayed list already meets the
common baseline or admits a joint price for every physical arrow choice. -/
theorem catalogue_except (j : Fin 8371) (h : j∉remainingRows) : (catalogue j).Low ∨ (catalogue j).Priced := by
  rcases Disposition.low_or_positive j with low|⟨i,rfl⟩
  · exact Or.inl low
  · exact Or.inr (priced_row _ ((positive_partition i).resolve_right h))

/-- Right templates on the last geometry row whose seatings still require a check. -/
def remainingSeats : List (Fin 155) := [110,111,112,113,114,116,117,118,119,120,123,124,125,126,127,128,130,132,133,136,137,138,148,149,150,151]

theorem seat_count : remainingSeats.length=26 := by decide +kernel

private theorem tail_cases : ∀ j : Fin 155,
    j.val<110 ∨ j∈remainingSeats ∨ Joint.quick 0 148 j=true := by decide +kernel

/-- All triples outside these 26 entries have already passed the geometry check. -/
theorem routes_except (a : Fin 3) (i j : Fin 155)
    (outside : a=0 → i=148 → j∉remainingSeats) : Joint.run a i j=true := by
  by_cases h : a=0 ∧ i=148 ∧ 96≤j.val
  · rcases h with ⟨rfl,rfl,lower⟩
    rcases tail_cases j with small|member|checked
    · exact Joint.VerifiedRoutes.additional lower small
    · exact False.elim (outside rfl rfl member)
    · exact Joint.of_quick checked
  · apply Joint.VerifiedRoutes.checked
    intro ha hi
    by_contra! hj
    exact h ⟨ha,hi,hj⟩

/-- Filling the remaining seats gives placement coverage for every pair of regular books. -/
theorem placement_of_remaining
    (seats : ∀ j : Fin 155, j∈remainingSeats → Joint.run 0 148 j=true) : PlacementCoverage := by
  apply placement_of_routes Singles.menu Singles.template Singles.valid Joint.frame Joint.frames_valid Joint.receipt Joint.route
  intro a i j
  by_cases h : a=0 ∧ i=148 ∧ j∈remainingSeats
  · rcases h with ⟨rfl,rfl,member⟩
    exact seats j member
  · exact routes_except a i j (fun ha hi member => h ⟨ha,hi,member⟩)

/-- The residual seats and catalogue entries imply the original geometric
and price condition for every pair among the six regular books. -/
theorem distinct_pairs_of_remaining
    (seats : ∀ j : Fin 155, j∈remainingSeats → Joint.run 0 148 j=true)
    (prices : ∀ j : Fin 8371, j∈remainingRows → (catalogue j).Low ∨ (catalogue j).Priced) :
    CorePrices.DistinctPairChecks (fun k => 4≤k.val) := by
  apply distinct_pairs_of_catalogue (placement_of_remaining seats)
  intro j
  by_cases h : j∈remainingRows
  · exact prices j h
  · exact catalogue_except j h

end Levine.BookPair.Verified
