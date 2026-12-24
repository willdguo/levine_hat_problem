import Levine.RankThreeLowCharts.Chart1152PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Prices008
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Prices009
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart1152PublishedShards.Moves008
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay1152

namespace Levine.RankThreeLowCharts.Chart1152
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 1152 0 = 109943 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1152 = 109997 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1152 id < 116067)
    (h : address 1152 id < RankThreeLowData.upper 1152) :
    moveTest (address 1152 id) = true ∧
    let t := target (flat (address 1152 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 1152 id = address 1152 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 109943 = true ∧ _
    rw [target109943]
    exact ⟨move109943, price46407⟩
  · change moveTest 109944 = true ∧ _
    rw [target109944]
    exact ⟨move109944, price46407⟩
  · change moveTest 109945 = true ∧ _
    rw [target109945]
    exact ⟨move109945, price46422⟩
  · change moveTest 109946 = true ∧ _
    rw [target109946]
    exact ⟨move109946, price46411⟩
  · change moveTest 109947 = true ∧ _
    rw [target109947]
    exact ⟨move109947, price46414⟩
  · change moveTest 109948 = true ∧ _
    rw [target109948]
    exact ⟨move109948, price46393⟩
  · change moveTest 109949 = true ∧ _
    rw [target109949]
    exact ⟨move109949, price46421⟩
  · change moveTest 109950 = true ∧ _
    rw [target109950]
    exact ⟨move109950, price46420⟩
  · change moveTest 109951 = true ∧ _
    rw [target109951]
    exact ⟨move109951, price46427⟩
  · change moveTest 109952 = true ∧ _
    rw [target109952]
    exact ⟨move109952, price46396⟩
  · change moveTest 109953 = true ∧ _
    rw [target109953]
    exact ⟨move109953, price46419⟩
  · change moveTest 109954 = true ∧ _
    rw [target109954]
    exact ⟨move109954, price46392⟩
  · change moveTest 109955 = true ∧ _
    rw [target109955]
    exact ⟨move109955, price46400⟩
  · change moveTest 109956 = true ∧ _
    rw [target109956]
    exact ⟨move109956, price46396⟩
  · change moveTest 109957 = true ∧ _
    rw [target109957]
    exact ⟨move109957, price46395⟩
  · change moveTest 109958 = true ∧ _
    rw [target109958]
    exact ⟨move109958, price46425⟩
  · change moveTest 109959 = true ∧ _
    rw [target109959]
    exact ⟨move109959, price46405⟩
  · change moveTest 109960 = true ∧ _
    rw [target109960]
    exact ⟨move109960, price46391⟩
  · change moveTest 109961 = true ∧ _
    rw [target109961]
    exact ⟨move109961, price46418⟩
  · change moveTest 109962 = true ∧ _
    rw [target109962]
    exact ⟨move109962, price46413⟩
  · change moveTest 109963 = true ∧ _
    rw [target109963]
    exact ⟨move109963, price46417⟩
  · change moveTest 109964 = true ∧ _
    rw [target109964]
    exact ⟨move109964, price46397⟩
  · change moveTest 109965 = true ∧ _
    rw [target109965]
    exact ⟨move109965, price46390⟩
  · change moveTest 109966 = true ∧ _
    rw [target109966]
    exact ⟨move109966, price46398⟩
  · change moveTest 109967 = true ∧ _
    rw [target109967]
    exact ⟨move109967, price46399⟩
  · change moveTest 109968 = true ∧ _
    rw [target109968]
    exact ⟨move109968, price46426⟩
  · change moveTest 109969 = true ∧ _
    rw [target109969]
    exact ⟨move109969, price46404⟩
  · change moveTest 109970 = true ∧ _
    rw [target109970]
    exact ⟨move109970, price46401⟩
  · change moveTest 109971 = true ∧ _
    rw [target109971]
    exact ⟨move109971, price46406⟩
  · change moveTest 109972 = true ∧ _
    rw [target109972]
    exact ⟨move109972, price46402⟩
  · change moveTest 109973 = true ∧ _
    rw [target109973]
    exact ⟨move109973, price46409⟩
  · change moveTest 109974 = true ∧ _
    rw [target109974]
    exact ⟨move109974, price46408⟩
  · change moveTest 109975 = true ∧ _
    rw [target109975]
    exact ⟨move109975, price46403⟩
  · change moveTest 109976 = true ∧ _
    rw [target109976]
    exact ⟨move109976, price46410⟩
  · change moveTest 109977 = true ∧ _
    rw [target109977]
    exact ⟨move109977, price46415⟩
  · change moveTest 109978 = true ∧ _
    rw [target109978]
    exact ⟨move109978, price46412⟩
  · change moveTest 109979 = true ∧ _
    rw [target109979]
    exact ⟨move109979, price46416⟩
  · change moveTest 109980 = true ∧ _
    rw [target109980]
    exact ⟨move109980, price46394⟩
  · change moveTest 109981 = true ∧ _
    rw [target109981]
    exact ⟨move109981, price46424⟩
  · change moveTest 109982 = true ∧ _
    rw [target109982]
    exact ⟨move109982, price46423⟩
  · change moveTest 109983 = true ∧ _
    rw [target109983]
    exact ⟨move109983, price46422⟩
  · change moveTest 109984 = true ∧ _
    rw [target109984]
    exact ⟨move109984, price46393⟩
  · change moveTest 109985 = true ∧ _
    rw [target109985]
    exact ⟨move109985, price46421⟩
  · change moveTest 109986 = true ∧ _
    rw [target109986]
    exact ⟨move109986, price46420⟩
  · change moveTest 109987 = true ∧ _
    rw [target109987]
    exact ⟨move109987, price46427⟩
  · change moveTest 109988 = true ∧ _
    rw [target109988]
    exact ⟨move109988, price46391⟩
  · change moveTest 109989 = true ∧ _
    rw [target109989]
    exact ⟨move109989, price46418⟩
  · change moveTest 109990 = true ∧ _
    rw [target109990]
    exact ⟨move109990, price46411⟩
  · change moveTest 109991 = true ∧ _
    rw [target109991]
    exact ⟨move109991, price46414⟩
  · change moveTest 109992 = true ∧ _
    rw [target109992]
    exact ⟨move109992, price46413⟩
  · change moveTest 109993 = true ∧ _
    rw [target109993]
    exact ⟨move109993, price46417⟩
  · change moveTest 109994 = true ∧ _
    rw [target109994]
    exact ⟨move109994, price46394⟩
  · change moveTest 109995 = true ∧ _
    rw [target109995]
    exact ⟨move109995, price46424⟩
  · change moveTest 109996 = true ∧ _
    rw [target109996]
    exact ⟨move109996, price46423⟩

theorem checked1152Local : Checked (Archive.basis 3 1152) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1152.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1152 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1152
    (row1152.sound (by decide) tags1152 terminal1152 replay1152) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1152.hits (RankThreeLowData.stars 1152) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1152.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 1152 localChecks id ordered f high


#print axioms checked1152Local

end Levine.RankThreeLowCharts.Chart1152
