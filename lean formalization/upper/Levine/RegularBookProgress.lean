import Levine.BookPairProgress.Routes
import Levine.BookPairProgress.PricesInitial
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

abbrev pricedRows := initialRows
private theorem allPaid : AllPriced pricedRows := initialPaid

def remainingRows : List (Fin 8371) := [
  0,1,2,3,4,6,7,8,9,10,11,12,13,14,15,16,17,18,
  19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,
  37,38,39,40,41,42,43,44,63,64,65,66,67,68,69,70,71,72,
  74,75,76,77,79,81,82,83,84,86,87,88,89,90,91,92,93,94,
  95,98,99,100,101,102,103,104,106,108,110,111,112,113,114,115,116,118,
  120,121,123,124,130,131,132,133,134,135,147,150,151,152,153,154,155,156,
  157,158,159,160,161,162,163,165,166,167,168,169,170,199,200,201,202,203,
  204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,221,222,
  224,228,231,233,234,235,238,239,240,241,243,254,256,262,263,265,266,272,
  273,274,275,276,277,279,280,282,283,285,286,287,292,293,294,303,304,318,
  319,969,970,972,973,974,975,976,982,987,988,989,991,992,993,994,995,996,
  997,998,1000,1001,1002,1003,1008,1011,1012,1013,1016,1018,1020,1021,1022,1023,1024,1025,
  1027,1028,1030,1031,1033,1035,1036,1038,1039,1041,1042,1043,1044,1046,1049,1060,1065,1071,
  1086,1093,1094,1103,1122,1124,1125,1131,1318,1327,1330,1331,1332,1335,1345,1346,1349,1352,
  1353,1354,1356,1360,1367,1376,1377,1378,1379,1380,1381,1383,1385,1386,1387,1388,1389,1390,
  1391,1392,1394,1395,1397,1402,1404,1408,1410,1411,1413,1418,1419,1420,1425,1427,1428,1430,
  1431,1432,2922,2923,5836,5838,5852,5904,5950,5952,5975,6019,6061,6084,6112,6113,6127,6171,
  6178,6183,7067,7069,7260,7366,7641,7655,7707,7755,7778,7822,7864,7887,7892,7893,7919,7946,
  8131,8133,8134,8135,8136,8137,8138,8139,8140,8141,8142,8143,8144,8145,8146,8147,8148,8159,
  8161,8162,8171,8191,8203,8221,8225,8226,8227,8228,8229,8230,8231,8232,8233,8234,8235,8236,
  8237,8238,8239,8240,8241,8242,8243,8244,8245,8246,8247,8248,8249,8250,8251,8252,8253,8254,
  8255,8256,8257,8258,8259,8260,8261,8262,8263,8264,8265,8266,8268,8269,8271,8272,8273,8274,
  8277,8280,8281,8283,8284,8285,8287,8290,8291,8292,8293,8296,8297,8298,8300,8304,8305,8306,
  8308,8309,8311,8315,8318]

theorem priced_count : pricedRows.length=360 := by decide +kernel
theorem remaining_count : remainingRows.length=419 := by decide +kernel

theorem priced_distinct : pricedRows.Nodup :=
  (show List.IsChain (·<·) pricedRows by decide +kernel).pairwise.nodup
theorem remaining_distinct : remainingRows.Nodup :=
  (show List.IsChain (·<·) remainingRows by decide +kernel).pairwise.nodup

/-- Each row in the priced catalogue admits a budget for all fresh and old hat endpoints. -/
theorem priced_row (j : Fin 8371) (h : j∈pricedRows) : (catalogue j).Priced :=
  allPaid.atIndex j h

private def label (i : Fin 779) : Nat := (0x155555555555540000000000000000000000000000000000045551551154055540000000115555000000005555555500000000555555555555555555555555055555555555555555555555555555555555555400000000000000000000000155555555555555540000000000000000000000000000005555555555555555555555555555555555555555555500000000000000000000000000000055555554000000000115550000000000000000000000000000555555550000000000000000000000 >>> (2*i.val))%4
private def labelled (k : Nat) : List (Fin 8371) :=
  ((List.finRange 779).filter (fun i => label i==k)).map Disposition.positive

private theorem inLabel (i : Fin 779) (k : Nat) (h : label i=k) :
    Disposition.positive i ∈ labelled k := by
  unfold labelled
  exact List.mem_map.mpr ⟨i,List.mem_filter.mpr ⟨List.mem_finRange i,beq_iff_eq.mpr h⟩,rfl⟩

private theorem initial_label : labelled 1=initialRows := by decide +kernel
private theorem remaining_label : labelled 0=remainingRows := by decide +kernel
private theorem initial_member (i : Fin 779) (h : label i=1) : Disposition.positive i ∈ initialRows := by
  rw [←initial_label]
  exact inLabel i 1 h

private theorem remaining_member (i : Fin 779) (h : label i=0) : Disposition.positive i ∈ remainingRows := by
  rw [←remaining_label]
  exact inLabel i 0 h

private theorem labels : ∀ i : Fin 779, label i=1 ∨ label i=0 := by decide +kernel

private theorem positive_partition (i : Fin 779) :
    Disposition.positive i ∈ pricedRows ∨ Disposition.positive i ∈ remainingRows := by
  rcases labels i with one|zero
  · exact Or.inl (initial_member i one)
  · exact Or.inr (remaining_member i zero)

/-- Every normalized placement outside the displayed list already meets the
common baseline or admits a joint price for every physical arrow choice. -/
theorem catalogue_except (j : Fin 8371) (h : j∉remainingRows) : (catalogue j).Low ∨ (catalogue j).Priced := by
  rcases Disposition.low_or_positive j with low|⟨i,rfl⟩
  · exact Or.inl low
  · exact Or.inr (priced_row _ ((positive_partition i).resolve_right h))

/-- Right templates on the last geometry row whose seatings still require a check. -/
def remainingSeats : List (Fin 155) := [96,108,109,110,111,112,113,114,116,117,118,119,120,123,124,125,126,127,128,130,132,133,136,137,138,148,149,150,151]

theorem seat_count : remainingSeats.length=29 := by decide +kernel

private theorem tail_cases : ∀ j : Fin 155,
    j.val<96 ∨ j∈remainingSeats ∨ Joint.quick 0 148 j=true := by decide +kernel

/-- All triples outside these 29 entries have already passed the geometry check. -/
theorem routes_except (a : Fin 3) (i j : Fin 155)
    (outside : a=0 → i=148 → j∉remainingSeats) : Joint.run a i j=true := by
  by_cases h : a=0 ∧ i=148 ∧ 96≤j.val
  · rcases h with ⟨rfl,rfl,lower⟩
    rcases tail_cases j with small|member|checked
    · omega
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
