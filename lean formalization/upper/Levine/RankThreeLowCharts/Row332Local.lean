import Levine.RankThreeLowCharts.Chart332PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart332PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart332PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart332PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart332PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart332PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart332PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart332PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart332PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart332PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart332PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart332PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart332PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart332PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart332PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart332PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart332PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart332PublishedShards.Moves009
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0332

namespace Levine.RankThreeLowCharts.Chart332
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 332 0 = 62014 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 332 = 62074 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 332 id < 116067)
    (h : address 332 id < RankThreeLowData.upper 332) :
    moveTest (address 332 id) = true ∧
    let t := target (flat (address 332 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 332 id = address 332 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 62014 = true ∧ _
    rw [target62014]
    exact ⟨move62014, price20995⟩
  · change moveTest 62015 = true ∧ _
    rw [target62015]
    exact ⟨move62015, price20989⟩
  · change moveTest 62016 = true ∧ _
    rw [target62016]
    exact ⟨move62016, price20989⟩
  · change moveTest 62017 = true ∧ _
    rw [target62017]
    exact ⟨move62017, price20995⟩
  · change moveTest 62018 = true ∧ _
    rw [target62018]
    exact ⟨move62018, price20994⟩
  · change moveTest 62019 = true ∧ _
    rw [target62019]
    exact ⟨move62019, price20988⟩
  · change moveTest 62020 = true ∧ _
    rw [target62020]
    exact ⟨move62020, price20988⟩
  · change moveTest 62021 = true ∧ _
    rw [target62021]
    exact ⟨move62021, price20994⟩
  · change moveTest 62022 = true ∧ _
    rw [target62022]
    exact ⟨move62022, price20983⟩
  · change moveTest 62023 = true ∧ _
    rw [target62023]
    exact ⟨move62023, price20979⟩
  · change moveTest 62024 = true ∧ _
    rw [target62024]
    exact ⟨move62024, price20973⟩
  · change moveTest 62025 = true ∧ _
    rw [target62025]
    exact ⟨move62025, price20999⟩
  · change moveTest 62026 = true ∧ _
    rw [target62026]
    exact ⟨move62026, price20993⟩
  · change moveTest 62027 = true ∧ _
    rw [target62027]
    exact ⟨move62027, price20975⟩
  · change moveTest 62028 = true ∧ _
    rw [target62028]
    exact ⟨move62028, price20982⟩
  · change moveTest 62029 = true ∧ _
    rw [target62029]
    exact ⟨move62029, price20971⟩
  · change moveTest 62030 = true ∧ _
    rw [target62030]
    exact ⟨move62030, price20997⟩
  · change moveTest 62031 = true ∧ _
    rw [target62031]
    exact ⟨move62031, price20987⟩
  · change moveTest 62032 = true ∧ _
    rw [target62032]
    exact ⟨move62032, price20982⟩
  · change moveTest 62033 = true ∧ _
    rw [target62033]
    exact ⟨move62033, price20975⟩
  · change moveTest 62034 = true ∧ _
    rw [target62034]
    exact ⟨move62034, price20971⟩
  · change moveTest 62035 = true ∧ _
    rw [target62035]
    exact ⟨move62035, price20997⟩
  · change moveTest 62036 = true ∧ _
    rw [target62036]
    exact ⟨move62036, price20987⟩
  · change moveTest 62037 = true ∧ _
    rw [target62037]
    exact ⟨move62037, price20979⟩
  · change moveTest 62038 = true ∧ _
    rw [target62038]
    exact ⟨move62038, price20983⟩
  · change moveTest 62039 = true ∧ _
    rw [target62039]
    exact ⟨move62039, price20973⟩
  · change moveTest 62040 = true ∧ _
    rw [target62040]
    exact ⟨move62040, price20999⟩
  · change moveTest 62041 = true ∧ _
    rw [target62041]
    exact ⟨move62041, price20993⟩
  · change moveTest 62042 = true ∧ _
    rw [target62042]
    exact ⟨move62042, price20981⟩
  · change moveTest 62043 = true ∧ _
    rw [target62043]
    exact ⟨move62043, price20977⟩
  · change moveTest 62044 = true ∧ _
    rw [target62044]
    exact ⟨move62044, price20977⟩
  · change moveTest 62045 = true ∧ _
    rw [target62045]
    exact ⟨move62045, price20981⟩
  · change moveTest 62046 = true ∧ _
    rw [target62046]
    exact ⟨move62046, price20992⟩
  · change moveTest 62047 = true ∧ _
    rw [target62047]
    exact ⟨move62047, price20986⟩
  · change moveTest 62048 = true ∧ _
    rw [target62048]
    exact ⟨move62048, price20986⟩
  · change moveTest 62049 = true ∧ _
    rw [target62049]
    exact ⟨move62049, price20992⟩
  · change moveTest 62050 = true ∧ _
    rw [target62050]
    exact ⟨move62050, price20991⟩
  · change moveTest 62051 = true ∧ _
    rw [target62051]
    exact ⟨move62051, price20985⟩
  · change moveTest 62052 = true ∧ _
    rw [target62052]
    exact ⟨move62052, price20985⟩
  · change moveTest 62053 = true ∧ _
    rw [target62053]
    exact ⟨move62053, price20991⟩
  · change moveTest 62054 = true ∧ _
    rw [target62054]
    exact ⟨move62054, price20978⟩
  · change moveTest 62055 = true ∧ _
    rw [target62055]
    exact ⟨move62055, price20972⟩
  · change moveTest 62056 = true ∧ _
    rw [target62056]
    exact ⟨move62056, price20998⟩
  · change moveTest 62057 = true ∧ _
    rw [target62057]
    exact ⟨move62057, price20990⟩
  · change moveTest 62058 = true ∧ _
    rw [target62058]
    exact ⟨move62058, price20974⟩
  · change moveTest 62059 = true ∧ _
    rw [target62059]
    exact ⟨move62059, price20970⟩
  · change moveTest 62060 = true ∧ _
    rw [target62060]
    exact ⟨move62060, price20996⟩
  · change moveTest 62061 = true ∧ _
    rw [target62061]
    exact ⟨move62061, price20984⟩
  · change moveTest 62062 = true ∧ _
    rw [target62062]
    exact ⟨move62062, price20974⟩
  · change moveTest 62063 = true ∧ _
    rw [target62063]
    exact ⟨move62063, price20970⟩
  · change moveTest 62064 = true ∧ _
    rw [target62064]
    exact ⟨move62064, price20996⟩
  · change moveTest 62065 = true ∧ _
    rw [target62065]
    exact ⟨move62065, price20984⟩
  · change moveTest 62066 = true ∧ _
    rw [target62066]
    exact ⟨move62066, price20978⟩
  · change moveTest 62067 = true ∧ _
    rw [target62067]
    exact ⟨move62067, price20972⟩
  · change moveTest 62068 = true ∧ _
    rw [target62068]
    exact ⟨move62068, price20998⟩
  · change moveTest 62069 = true ∧ _
    rw [target62069]
    exact ⟨move62069, price20990⟩
  · change moveTest 62070 = true ∧ _
    rw [target62070]
    exact ⟨move62070, price20980⟩
  · change moveTest 62071 = true ∧ _
    rw [target62071]
    exact ⟨move62071, price20976⟩
  · change moveTest 62072 = true ∧ _
    rw [target62072]
    exact ⟨move62072, price20976⟩
  · change moveTest 62073 = true ∧ _
    rw [target62073]
    exact ⟨move62073, price20980⟩

theorem checked332Local : Checked (Archive.basis 3 332) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row332.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 332 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal332
    (row332.sound (by decide) tags332 terminal332 replay332) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index332.hits (RankThreeLowData.stars 332) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index332.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 332 localChecks id ordered f high


#print axioms checked332Local

end Levine.RankThreeLowCharts.Chart332
