import Levine.RankThreeLowCharts.Chart701PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart701PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart701PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart701PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart701PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart701PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart701PublishedShards.Prices006
import Levine.RankThreeLowCharts.Chart701PublishedShards.Prices007
import Levine.RankThreeLowCharts.Chart701PublishedShards.Prices008
import Levine.RankThreeLowCharts.Chart701PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart701PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart701PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart701PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart701PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart701PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart701PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart701PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart701PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart701PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart701PublishedShards.Moves010
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0701

namespace Levine.RankThreeLowCharts.Chart701
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 701 0 = 91043 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 701 = 91109 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 701 id < 116067)
    (h : address 701 id < RankThreeLowData.upper 701) :
    moveTest (address 701 id) = true ∧
    let t := target (flat (address 701 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 701 id = address 701 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 ∨ id = 64 ∨ id = 65 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 91043 = true ∧ _
    rw [target91043]
    exact ⟨move91043, price37739⟩
  · change moveTest 91044 = true ∧ _
    rw [target91044]
    exact ⟨move91044, price37739⟩
  · change moveTest 91045 = true ∧ _
    rw [target91045]
    exact ⟨move91045, price37738⟩
  · change moveTest 91046 = true ∧ _
    rw [target91046]
    exact ⟨move91046, price37727⟩
  · change moveTest 91047 = true ∧ _
    rw [target91047]
    exact ⟨move91047, price37743⟩
  · change moveTest 91048 = true ∧ _
    rw [target91048]
    exact ⟨move91048, price37725⟩
  · change moveTest 91049 = true ∧ _
    rw [target91049]
    exact ⟨move91049, price37741⟩
  · change moveTest 91050 = true ∧ _
    rw [target91050]
    exact ⟨move91050, price37738⟩
  · change moveTest 91051 = true ∧ _
    rw [target91051]
    exact ⟨move91051, price37727⟩
  · change moveTest 91052 = true ∧ _
    rw [target91052]
    exact ⟨move91052, price37743⟩
  · change moveTest 91053 = true ∧ _
    rw [target91053]
    exact ⟨move91053, price37725⟩
  · change moveTest 91054 = true ∧ _
    rw [target91054]
    exact ⟨move91054, price37741⟩
  · change moveTest 91055 = true ∧ _
    rw [target91055]
    exact ⟨move91055, price37756⟩
  · change moveTest 91056 = true ∧ _
    rw [target91056]
    exact ⟨move91056, price37756⟩
  · change moveTest 91057 = true ∧ _
    rw [target91057]
    exact ⟨move91057, price37754⟩
  · change moveTest 91058 = true ∧ _
    rw [target91058]
    exact ⟨move91058, price37752⟩
  · change moveTest 91059 = true ∧ _
    rw [target91059]
    exact ⟨move91059, price37735⟩
  · change moveTest 91060 = true ∧ _
    rw [target91060]
    exact ⟨move91060, price37734⟩
  · change moveTest 91061 = true ∧ _
    rw [target91061]
    exact ⟨move91061, price37755⟩
  · change moveTest 91062 = true ∧ _
    rw [target91062]
    exact ⟨move91062, price37753⟩
  · change moveTest 91063 = true ∧ _
    rw [target91063]
    exact ⟨move91063, price37731⟩
  · change moveTest 91064 = true ∧ _
    rw [target91064]
    exact ⟨move91064, price37730⟩
  · change moveTest 91065 = true ∧ _
    rw [target91065]
    exact ⟨move91065, price37746⟩
  · change moveTest 91066 = true ∧ _
    rw [target91066]
    exact ⟨move91066, price37754⟩
  · change moveTest 91067 = true ∧ _
    rw [target91067]
    exact ⟨move91067, price37735⟩
  · change moveTest 91068 = true ∧ _
    rw [target91068]
    exact ⟨move91068, price37755⟩
  · change moveTest 91069 = true ∧ _
    rw [target91069]
    exact ⟨move91069, price37731⟩
  · change moveTest 91070 = true ∧ _
    rw [target91070]
    exact ⟨move91070, price37752⟩
  · change moveTest 91071 = true ∧ _
    rw [target91071]
    exact ⟨move91071, price37734⟩
  · change moveTest 91072 = true ∧ _
    rw [target91072]
    exact ⟨move91072, price37753⟩
  · change moveTest 91073 = true ∧ _
    rw [target91073]
    exact ⟨move91073, price37730⟩
  · change moveTest 91074 = true ∧ _
    rw [target91074]
    exact ⟨move91074, price37746⟩
  · change moveTest 91075 = true ∧ _
    rw [target91075]
    exact ⟨move91075, price37751⟩
  · change moveTest 91076 = true ∧ _
    rw [target91076]
    exact ⟨move91076, price37751⟩
  · change moveTest 91077 = true ∧ _
    rw [target91077]
    exact ⟨move91077, price37737⟩
  · change moveTest 91078 = true ∧ _
    rw [target91078]
    exact ⟨move91078, price37737⟩
  · change moveTest 91079 = true ∧ _
    rw [target91079]
    exact ⟨move91079, price37749⟩
  · change moveTest 91080 = true ∧ _
    rw [target91080]
    exact ⟨move91080, price37747⟩
  · change moveTest 91081 = true ∧ _
    rw [target91081]
    exact ⟨move91081, price37733⟩
  · change moveTest 91082 = true ∧ _
    rw [target91082]
    exact ⟨move91082, price37732⟩
  · change moveTest 91083 = true ∧ _
    rw [target91083]
    exact ⟨move91083, price37750⟩
  · change moveTest 91084 = true ∧ _
    rw [target91084]
    exact ⟨move91084, price37748⟩
  · change moveTest 91085 = true ∧ _
    rw [target91085]
    exact ⟨move91085, price37729⟩
  · change moveTest 91086 = true ∧ _
    rw [target91086]
    exact ⟨move91086, price37728⟩
  · change moveTest 91087 = true ∧ _
    rw [target91087]
    exact ⟨move91087, price37745⟩
  · change moveTest 91088 = true ∧ _
    rw [target91088]
    exact ⟨move91088, price37744⟩
  · change moveTest 91089 = true ∧ _
    rw [target91089]
    exact ⟨move91089, price37749⟩
  · change moveTest 91090 = true ∧ _
    rw [target91090]
    exact ⟨move91090, price37733⟩
  · change moveTest 91091 = true ∧ _
    rw [target91091]
    exact ⟨move91091, price37750⟩
  · change moveTest 91092 = true ∧ _
    rw [target91092]
    exact ⟨move91092, price37729⟩
  · change moveTest 91093 = true ∧ _
    rw [target91093]
    exact ⟨move91093, price37745⟩
  · change moveTest 91094 = true ∧ _
    rw [target91094]
    exact ⟨move91094, price37747⟩
  · change moveTest 91095 = true ∧ _
    rw [target91095]
    exact ⟨move91095, price37732⟩
  · change moveTest 91096 = true ∧ _
    rw [target91096]
    exact ⟨move91096, price37748⟩
  · change moveTest 91097 = true ∧ _
    rw [target91097]
    exact ⟨move91097, price37728⟩
  · change moveTest 91098 = true ∧ _
    rw [target91098]
    exact ⟨move91098, price37744⟩
  · change moveTest 91099 = true ∧ _
    rw [target91099]
    exact ⟨move91099, price37736⟩
  · change moveTest 91100 = true ∧ _
    rw [target91100]
    exact ⟨move91100, price37726⟩
  · change moveTest 91101 = true ∧ _
    rw [target91101]
    exact ⟨move91101, price37742⟩
  · change moveTest 91102 = true ∧ _
    rw [target91102]
    exact ⟨move91102, price37724⟩
  · change moveTest 91103 = true ∧ _
    rw [target91103]
    exact ⟨move91103, price37740⟩
  · change moveTest 91104 = true ∧ _
    rw [target91104]
    exact ⟨move91104, price37736⟩
  · change moveTest 91105 = true ∧ _
    rw [target91105]
    exact ⟨move91105, price37726⟩
  · change moveTest 91106 = true ∧ _
    rw [target91106]
    exact ⟨move91106, price37742⟩
  · change moveTest 91107 = true ∧ _
    rw [target91107]
    exact ⟨move91107, price37724⟩
  · change moveTest 91108 = true ∧ _
    rw [target91108]
    exact ⟨move91108, price37740⟩

theorem checked701Local : Checked (Archive.basis 3 701) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row701.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 701 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal701
    (row701.sound (by decide) tags701 terminal701 replay701) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index701.hits (RankThreeLowData.stars 701) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index701.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 701 localChecks id ordered f high


#print axioms checked701Local

end Levine.RankThreeLowCharts.Chart701
