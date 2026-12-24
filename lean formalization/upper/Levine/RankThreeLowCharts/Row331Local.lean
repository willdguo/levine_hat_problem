import Levine.RankThreeLowCharts.Chart331PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart331PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart331PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart331PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart331PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart331PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart331PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart331PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart331PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart331PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart331PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart331PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart331PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart331PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart331PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart331PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart331PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart331PublishedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0331

namespace Levine.RankThreeLowCharts.Chart331
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 331 0 = 61954 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 331 = 62014 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 331 id < 116067)
    (h : address 331 id < RankThreeLowData.upper 331) :
    moveTest (address 331 id) = true ∧
    let t := target (flat (address 331 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 331 id = address 331 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 61954 = true ∧ _
    rw [target61954]
    exact ⟨move61954, price20963⟩
  · change moveTest 61955 = true ∧ _
    rw [target61955]
    exact ⟨move61955, price20959⟩
  · change moveTest 61956 = true ∧ _
    rw [target61956]
    exact ⟨move61956, price20963⟩
  · change moveTest 61957 = true ∧ _
    rw [target61957]
    exact ⟨move61957, price20959⟩
  · change moveTest 61958 = true ∧ _
    rw [target61958]
    exact ⟨move61958, price20958⟩
  · change moveTest 61959 = true ∧ _
    rw [target61959]
    exact ⟨move61959, price20958⟩
  · change moveTest 61960 = true ∧ _
    rw [target61960]
    exact ⟨move61960, price20965⟩
  · change moveTest 61961 = true ∧ _
    rw [target61961]
    exact ⟨move61961, price20961⟩
  · change moveTest 61962 = true ∧ _
    rw [target61962]
    exact ⟨move61962, price20965⟩
  · change moveTest 61963 = true ∧ _
    rw [target61963]
    exact ⟨move61963, price20961⟩
  · change moveTest 61964 = true ∧ _
    rw [target61964]
    exact ⟨move61964, price20955⟩
  · change moveTest 61965 = true ∧ _
    rw [target61965]
    exact ⟨move61965, price20953⟩
  · change moveTest 61966 = true ∧ _
    rw [target61966]
    exact ⟨move61966, price20949⟩
  · change moveTest 61967 = true ∧ _
    rw [target61967]
    exact ⟨move61967, price20943⟩
  · change moveTest 61968 = true ∧ _
    rw [target61968]
    exact ⟨move61968, price20969⟩
  · change moveTest 61969 = true ∧ _
    rw [target61969]
    exact ⟨move61969, price20945⟩
  · change moveTest 61970 = true ∧ _
    rw [target61970]
    exact ⟨move61970, price20941⟩
  · change moveTest 61971 = true ∧ _
    rw [target61971]
    exact ⟨move61971, price20967⟩
  · change moveTest 61972 = true ∧ _
    rw [target61972]
    exact ⟨move61972, price20949⟩
  · change moveTest 61973 = true ∧ _
    rw [target61973]
    exact ⟨move61973, price20945⟩
  · change moveTest 61974 = true ∧ _
    rw [target61974]
    exact ⟨move61974, price20955⟩
  · change moveTest 61975 = true ∧ _
    rw [target61975]
    exact ⟨move61975, price20943⟩
  · change moveTest 61976 = true ∧ _
    rw [target61976]
    exact ⟨move61976, price20969⟩
  · change moveTest 61977 = true ∧ _
    rw [target61977]
    exact ⟨move61977, price20953⟩
  · change moveTest 61978 = true ∧ _
    rw [target61978]
    exact ⟨move61978, price20941⟩
  · change moveTest 61979 = true ∧ _
    rw [target61979]
    exact ⟨move61979, price20967⟩
  · change moveTest 61980 = true ∧ _
    rw [target61980]
    exact ⟨move61980, price20951⟩
  · change moveTest 61981 = true ∧ _
    rw [target61981]
    exact ⟨move61981, price20947⟩
  · change moveTest 61982 = true ∧ _
    rw [target61982]
    exact ⟨move61982, price20951⟩
  · change moveTest 61983 = true ∧ _
    rw [target61983]
    exact ⟨move61983, price20947⟩
  · change moveTest 61984 = true ∧ _
    rw [target61984]
    exact ⟨move61984, price20962⟩
  · change moveTest 61985 = true ∧ _
    rw [target61985]
    exact ⟨move61985, price20957⟩
  · change moveTest 61986 = true ∧ _
    rw [target61986]
    exact ⟨move61986, price20962⟩
  · change moveTest 61987 = true ∧ _
    rw [target61987]
    exact ⟨move61987, price20957⟩
  · change moveTest 61988 = true ∧ _
    rw [target61988]
    exact ⟨move61988, price20956⟩
  · change moveTest 61989 = true ∧ _
    rw [target61989]
    exact ⟨move61989, price20956⟩
  · change moveTest 61990 = true ∧ _
    rw [target61990]
    exact ⟨move61990, price20964⟩
  · change moveTest 61991 = true ∧ _
    rw [target61991]
    exact ⟨move61991, price20960⟩
  · change moveTest 61992 = true ∧ _
    rw [target61992]
    exact ⟨move61992, price20964⟩
  · change moveTest 61993 = true ∧ _
    rw [target61993]
    exact ⟨move61993, price20960⟩
  · change moveTest 61994 = true ∧ _
    rw [target61994]
    exact ⟨move61994, price20954⟩
  · change moveTest 61995 = true ∧ _
    rw [target61995]
    exact ⟨move61995, price20952⟩
  · change moveTest 61996 = true ∧ _
    rw [target61996]
    exact ⟨move61996, price20948⟩
  · change moveTest 61997 = true ∧ _
    rw [target61997]
    exact ⟨move61997, price20942⟩
  · change moveTest 61998 = true ∧ _
    rw [target61998]
    exact ⟨move61998, price20968⟩
  · change moveTest 61999 = true ∧ _
    rw [target61999]
    exact ⟨move61999, price20944⟩
  · change moveTest 62000 = true ∧ _
    rw [target62000]
    exact ⟨move62000, price20940⟩
  · change moveTest 62001 = true ∧ _
    rw [target62001]
    exact ⟨move62001, price20966⟩
  · change moveTest 62002 = true ∧ _
    rw [target62002]
    exact ⟨move62002, price20948⟩
  · change moveTest 62003 = true ∧ _
    rw [target62003]
    exact ⟨move62003, price20944⟩
  · change moveTest 62004 = true ∧ _
    rw [target62004]
    exact ⟨move62004, price20954⟩
  · change moveTest 62005 = true ∧ _
    rw [target62005]
    exact ⟨move62005, price20942⟩
  · change moveTest 62006 = true ∧ _
    rw [target62006]
    exact ⟨move62006, price20968⟩
  · change moveTest 62007 = true ∧ _
    rw [target62007]
    exact ⟨move62007, price20952⟩
  · change moveTest 62008 = true ∧ _
    rw [target62008]
    exact ⟨move62008, price20940⟩
  · change moveTest 62009 = true ∧ _
    rw [target62009]
    exact ⟨move62009, price20966⟩
  · change moveTest 62010 = true ∧ _
    rw [target62010]
    exact ⟨move62010, price20950⟩
  · change moveTest 62011 = true ∧ _
    rw [target62011]
    exact ⟨move62011, price20946⟩
  · change moveTest 62012 = true ∧ _
    rw [target62012]
    exact ⟨move62012, price20950⟩
  · change moveTest 62013 = true ∧ _
    rw [target62013]
    exact ⟨move62013, price20946⟩

theorem checked331Local : Checked (Archive.basis 3 331) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row331.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 331 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal331
    (row331.sound (by decide) tags331 terminal331 replay331) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index331.hits (RankThreeLowData.stars 331) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index331.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 331 localChecks id ordered f high


#print axioms checked331Local

end Levine.RankThreeLowCharts.Chart331
