import Levine.RankThreeLowCharts.Chart97PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart97PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart97PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart97PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart97PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart97PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart97PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves010
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves011
import Levine.RankThreeLowCharts.Chart97PublishedShards.Moves012
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0097

namespace Levine.RankThreeLowCharts.Chart97
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 97 0 = 33012 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 97 = 33088 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 97 id < 116067)
    (h : address 97 id < RankThreeLowData.upper 97) :
    moveTest (address 97 id) = true ∧
    let t := target (flat (address 97 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 97 id = address 97 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 ∨ id = 64 ∨ id = 65 ∨ id = 66 ∨ id = 67 ∨ id = 68 ∨ id = 69 ∨ id = 70 ∨ id = 71 ∨ id = 72 ∨ id = 73 ∨ id = 74 ∨ id = 75 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 33012 = true ∧ _
    rw [target33012]
    exact ⟨move33012, price10480⟩
  · change moveTest 33013 = true ∧ _
    rw [target33013]
    exact ⟨move33013, price10480⟩
  · change moveTest 33014 = true ∧ _
    rw [target33014]
    exact ⟨move33014, price10481⟩
  · change moveTest 33015 = true ∧ _
    rw [target33015]
    exact ⟨move33015, price10481⟩
  · change moveTest 33016 = true ∧ _
    rw [target33016]
    exact ⟨move33016, price10485⟩
  · change moveTest 33017 = true ∧ _
    rw [target33017]
    exact ⟨move33017, price10483⟩
  · change moveTest 33018 = true ∧ _
    rw [target33018]
    exact ⟨move33018, price10471⟩
  · change moveTest 33019 = true ∧ _
    rw [target33019]
    exact ⟨move33019, price10479⟩
  · change moveTest 33020 = true ∧ _
    rw [target33020]
    exact ⟨move33020, price10485⟩
  · change moveTest 33021 = true ∧ _
    rw [target33021]
    exact ⟨move33021, price10483⟩
  · change moveTest 33022 = true ∧ _
    rw [target33022]
    exact ⟨move33022, price10471⟩
  · change moveTest 33023 = true ∧ _
    rw [target33023]
    exact ⟨move33023, price10479⟩
  · change moveTest 33024 = true ∧ _
    rw [target33024]
    exact ⟨move33024, price10481⟩
  · change moveTest 33025 = true ∧ _
    rw [target33025]
    exact ⟨move33025, price10481⟩
  · change moveTest 33026 = true ∧ _
    rw [target33026]
    exact ⟨move33026, price10490⟩
  · change moveTest 33027 = true ∧ _
    rw [target33027]
    exact ⟨move33027, price10488⟩
  · change moveTest 33028 = true ∧ _
    rw [target33028]
    exact ⟨move33028, price10478⟩
  · change moveTest 33029 = true ∧ _
    rw [target33029]
    exact ⟨move33029, price10473⟩
  · change moveTest 33030 = true ∧ _
    rw [target33030]
    exact ⟨move33030, price10492⟩
  · change moveTest 33031 = true ∧ _
    rw [target33031]
    exact ⟨move33031, price10486⟩
  · change moveTest 33032 = true ∧ _
    rw [target33032]
    exact ⟨move33032, price10490⟩
  · change moveTest 33033 = true ∧ _
    rw [target33033]
    exact ⟨move33033, price10488⟩
  · change moveTest 33034 = true ∧ _
    rw [target33034]
    exact ⟨move33034, price10478⟩
  · change moveTest 33035 = true ∧ _
    rw [target33035]
    exact ⟨move33035, price10473⟩
  · change moveTest 33036 = true ∧ _
    rw [target33036]
    exact ⟨move33036, price10492⟩
  · change moveTest 33037 = true ∧ _
    rw [target33037]
    exact ⟨move33037, price10486⟩
  · change moveTest 33038 = true ∧ _
    rw [target33038]
    exact ⟨move33038, price10480⟩
  · change moveTest 33039 = true ∧ _
    rw [target33039]
    exact ⟨move33039, price10480⟩
  · change moveTest 33040 = true ∧ _
    rw [target33040]
    exact ⟨move33040, price10485⟩
  · change moveTest 33041 = true ∧ _
    rw [target33041]
    exact ⟨move33041, price10483⟩
  · change moveTest 33042 = true ∧ _
    rw [target33042]
    exact ⟨move33042, price10471⟩
  · change moveTest 33043 = true ∧ _
    rw [target33043]
    exact ⟨move33043, price10479⟩
  · change moveTest 33044 = true ∧ _
    rw [target33044]
    exact ⟨move33044, price10485⟩
  · change moveTest 33045 = true ∧ _
    rw [target33045]
    exact ⟨move33045, price10483⟩
  · change moveTest 33046 = true ∧ _
    rw [target33046]
    exact ⟨move33046, price10471⟩
  · change moveTest 33047 = true ∧ _
    rw [target33047]
    exact ⟨move33047, price10479⟩
  · change moveTest 33048 = true ∧ _
    rw [target33048]
    exact ⟨move33048, price10490⟩
  · change moveTest 33049 = true ∧ _
    rw [target33049]
    exact ⟨move33049, price10488⟩
  · change moveTest 33050 = true ∧ _
    rw [target33050]
    exact ⟨move33050, price10478⟩
  · change moveTest 33051 = true ∧ _
    rw [target33051]
    exact ⟨move33051, price10473⟩
  · change moveTest 33052 = true ∧ _
    rw [target33052]
    exact ⟨move33052, price10492⟩
  · change moveTest 33053 = true ∧ _
    rw [target33053]
    exact ⟨move33053, price10486⟩
  · change moveTest 33054 = true ∧ _
    rw [target33054]
    exact ⟨move33054, price10490⟩
  · change moveTest 33055 = true ∧ _
    rw [target33055]
    exact ⟨move33055, price10488⟩
  · change moveTest 33056 = true ∧ _
    rw [target33056]
    exact ⟨move33056, price10478⟩
  · change moveTest 33057 = true ∧ _
    rw [target33057]
    exact ⟨move33057, price10473⟩
  · change moveTest 33058 = true ∧ _
    rw [target33058]
    exact ⟨move33058, price10492⟩
  · change moveTest 33059 = true ∧ _
    rw [target33059]
    exact ⟨move33059, price10486⟩
  · change moveTest 33060 = true ∧ _
    rw [target33060]
    exact ⟨move33060, price10491⟩
  · change moveTest 33061 = true ∧ _
    rw [target33061]
    exact ⟨move33061, price10484⟩
  · change moveTest 33062 = true ∧ _
    rw [target33062]
    exact ⟨move33062, price10475⟩
  · change moveTest 33063 = true ∧ _
    rw [target33063]
    exact ⟨move33063, price10494⟩
  · change moveTest 33064 = true ∧ _
    rw [target33064]
    exact ⟨move33064, price10489⟩
  · change moveTest 33065 = true ∧ _
    rw [target33065]
    exact ⟨move33065, price10482⟩
  · change moveTest 33066 = true ∧ _
    rw [target33066]
    exact ⟨move33066, price10474⟩
  · change moveTest 33067 = true ∧ _
    rw [target33067]
    exact ⟨move33067, price10493⟩
  · change moveTest 33068 = true ∧ _
    rw [target33068]
    exact ⟨move33068, price10487⟩
  · change moveTest 33069 = true ∧ _
    rw [target33069]
    exact ⟨move33069, price10470⟩
  · change moveTest 33070 = true ∧ _
    rw [target33070]
    exact ⟨move33070, price10469⟩
  · change moveTest 33071 = true ∧ _
    rw [target33071]
    exact ⟨move33071, price10477⟩
  · change moveTest 33072 = true ∧ _
    rw [target33072]
    exact ⟨move33072, price10476⟩
  · change moveTest 33073 = true ∧ _
    rw [target33073]
    exact ⟨move33073, price10472⟩
  · change moveTest 33074 = true ∧ _
    rw [target33074]
    exact ⟨move33074, price10491⟩
  · change moveTest 33075 = true ∧ _
    rw [target33075]
    exact ⟨move33075, price10484⟩
  · change moveTest 33076 = true ∧ _
    rw [target33076]
    exact ⟨move33076, price10475⟩
  · change moveTest 33077 = true ∧ _
    rw [target33077]
    exact ⟨move33077, price10494⟩
  · change moveTest 33078 = true ∧ _
    rw [target33078]
    exact ⟨move33078, price10489⟩
  · change moveTest 33079 = true ∧ _
    rw [target33079]
    exact ⟨move33079, price10482⟩
  · change moveTest 33080 = true ∧ _
    rw [target33080]
    exact ⟨move33080, price10474⟩
  · change moveTest 33081 = true ∧ _
    rw [target33081]
    exact ⟨move33081, price10493⟩
  · change moveTest 33082 = true ∧ _
    rw [target33082]
    exact ⟨move33082, price10487⟩
  · change moveTest 33083 = true ∧ _
    rw [target33083]
    exact ⟨move33083, price10470⟩
  · change moveTest 33084 = true ∧ _
    rw [target33084]
    exact ⟨move33084, price10469⟩
  · change moveTest 33085 = true ∧ _
    rw [target33085]
    exact ⟨move33085, price10477⟩
  · change moveTest 33086 = true ∧ _
    rw [target33086]
    exact ⟨move33086, price10476⟩
  · change moveTest 33087 = true ∧ _
    rw [target33087]
    exact ⟨move33087, price10472⟩

theorem checked97Local : Checked (Archive.basis 3 97) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row97.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 97 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal97
    (row97.sound (by decide) tags97 terminal97 replay97) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index97.hits (RankThreeLowData.stars 97) s = true := by
    rw [← LayoutIndex.lookupStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index97.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 97 localChecks id ordered f high


#print axioms checked97Local

end Levine.RankThreeLowCharts.Chart97
