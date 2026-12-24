import Levine.RankThreeLowCharts.Chart711PublishedShards.Prices000
import Levine.RankThreeLowCharts.Chart711PublishedShards.Prices001
import Levine.RankThreeLowCharts.Chart711PublishedShards.Prices002
import Levine.RankThreeLowCharts.Chart711PublishedShards.Prices003
import Levine.RankThreeLowCharts.Chart711PublishedShards.Prices004
import Levine.RankThreeLowCharts.Chart711PublishedShards.Prices005
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves000
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves001
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves002
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves003
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves004
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves005
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves006
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves007
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves008
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves009
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves010
import Levine.RankThreeLowCharts.Chart711PublishedShards.Moves011
import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0711

namespace Levine.RankThreeLowCharts.Chart711
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start : address 711 0 = 91914 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 711 = 91981 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 711 id < 116067)
    (h : address 711 id < RankThreeLowData.upper 711) :
    moveTest (address 711 id) = true ∧
    let t := target (flat (address 711 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true := by
  have eq : address 711 id = address 711 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 ∨ id = 64 ∨ id = 65 ∨ id = 66 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 91914 = true ∧ _
    rw [target91914]
    exact ⟨move91914, price38289⟩
  · change moveTest 91915 = true ∧ _
    rw [target91915]
    exact ⟨move91915, price38304⟩
  · change moveTest 91916 = true ∧ _
    rw [target91916]
    exact ⟨move91916, price38285⟩
  · change moveTest 91917 = true ∧ _
    rw [target91917]
    exact ⟨move91917, price38300⟩
  · change moveTest 91918 = true ∧ _
    rw [target91918]
    exact ⟨move91918, price38285⟩
  · change moveTest 91919 = true ∧ _
    rw [target91919]
    exact ⟨move91919, price38300⟩
  · change moveTest 91920 = true ∧ _
    rw [target91920]
    exact ⟨move91920, price38290⟩
  · change moveTest 91921 = true ∧ _
    rw [target91921]
    exact ⟨move91921, price38305⟩
  · change moveTest 91922 = true ∧ _
    rw [target91922]
    exact ⟨move91922, price38289⟩
  · change moveTest 91923 = true ∧ _
    rw [target91923]
    exact ⟨move91923, price38304⟩
  · change moveTest 91924 = true ∧ _
    rw [target91924]
    exact ⟨move91924, price38284⟩
  · change moveTest 91925 = true ∧ _
    rw [target91925]
    exact ⟨move91925, price38292⟩
  · change moveTest 91926 = true ∧ _
    rw [target91926]
    exact ⟨move91926, price38291⟩
  · change moveTest 91927 = true ∧ _
    rw [target91927]
    exact ⟨move91927, price38306⟩
  · change moveTest 91928 = true ∧ _
    rw [target91928]
    exact ⟨move91928, price38291⟩
  · change moveTest 91929 = true ∧ _
    rw [target91929]
    exact ⟨move91929, price38306⟩
  · change moveTest 91930 = true ∧ _
    rw [target91930]
    exact ⟨move91930, price38298⟩
  · change moveTest 91931 = true ∧ _
    rw [target91931]
    exact ⟨move91931, price38288⟩
  · change moveTest 91932 = true ∧ _
    rw [target91932]
    exact ⟨move91932, price38303⟩
  · change moveTest 91933 = true ∧ _
    rw [target91933]
    exact ⟨move91933, price38288⟩
  · change moveTest 91934 = true ∧ _
    rw [target91934]
    exact ⟨move91934, price38303⟩
  · change moveTest 91935 = true ∧ _
    rw [target91935]
    exact ⟨move91935, price38286⟩
  · change moveTest 91936 = true ∧ _
    rw [target91936]
    exact ⟨move91936, price38301⟩
  · change moveTest 91937 = true ∧ _
    rw [target91937]
    exact ⟨move91937, price38286⟩
  · change moveTest 91938 = true ∧ _
    rw [target91938]
    exact ⟨move91938, price38301⟩
  · change moveTest 91939 = true ∧ _
    rw [target91939]
    exact ⟨move91939, price38287⟩
  · change moveTest 91940 = true ∧ _
    rw [target91940]
    exact ⟨move91940, price38302⟩
  · change moveTest 91941 = true ∧ _
    rw [target91941]
    exact ⟨move91941, price38287⟩
  · change moveTest 91942 = true ∧ _
    rw [target91942]
    exact ⟨move91942, price38302⟩
  · change moveTest 91943 = true ∧ _
    rw [target91943]
    exact ⟨move91943, price38286⟩
  · change moveTest 91944 = true ∧ _
    rw [target91944]
    exact ⟨move91944, price38301⟩
  · change moveTest 91945 = true ∧ _
    rw [target91945]
    exact ⟨move91945, price38287⟩
  · change moveTest 91946 = true ∧ _
    rw [target91946]
    exact ⟨move91946, price38302⟩
  · change moveTest 91947 = true ∧ _
    rw [target91947]
    exact ⟨move91947, price38287⟩
  · change moveTest 91948 = true ∧ _
    rw [target91948]
    exact ⟨move91948, price38302⟩
  · change moveTest 91949 = true ∧ _
    rw [target91949]
    exact ⟨move91949, price38286⟩
  · change moveTest 91950 = true ∧ _
    rw [target91950]
    exact ⟨move91950, price38301⟩
  · change moveTest 91951 = true ∧ _
    rw [target91951]
    exact ⟨move91951, price38288⟩
  · change moveTest 91952 = true ∧ _
    rw [target91952]
    exact ⟨move91952, price38303⟩
  · change moveTest 91953 = true ∧ _
    rw [target91953]
    exact ⟨move91953, price38294⟩
  · change moveTest 91954 = true ∧ _
    rw [target91954]
    exact ⟨move91954, price38293⟩
  · change moveTest 91955 = true ∧ _
    rw [target91955]
    exact ⟨move91955, price38295⟩
  · change moveTest 91956 = true ∧ _
    rw [target91956]
    exact ⟨move91956, price38295⟩
  · change moveTest 91957 = true ∧ _
    rw [target91957]
    exact ⟨move91957, price38299⟩
  · change moveTest 91958 = true ∧ _
    rw [target91958]
    exact ⟨move91958, price38285⟩
  · change moveTest 91959 = true ∧ _
    rw [target91959]
    exact ⟨move91959, price38300⟩
  · change moveTest 91960 = true ∧ _
    rw [target91960]
    exact ⟨move91960, price38307⟩
  · change moveTest 91961 = true ∧ _
    rw [target91961]
    exact ⟨move91961, price38297⟩
  · change moveTest 91962 = true ∧ _
    rw [target91962]
    exact ⟨move91962, price38296⟩
  · change moveTest 91963 = true ∧ _
    rw [target91963]
    exact ⟨move91963, price38299⟩
  · change moveTest 91964 = true ∧ _
    rw [target91964]
    exact ⟨move91964, price38307⟩
  · change moveTest 91965 = true ∧ _
    rw [target91965]
    exact ⟨move91965, price38296⟩
  · change moveTest 91966 = true ∧ _
    rw [target91966]
    exact ⟨move91966, price38288⟩
  · change moveTest 91967 = true ∧ _
    rw [target91967]
    exact ⟨move91967, price38303⟩
  · change moveTest 91968 = true ∧ _
    rw [target91968]
    exact ⟨move91968, price38294⟩
  · change moveTest 91969 = true ∧ _
    rw [target91969]
    exact ⟨move91969, price38293⟩
  · change moveTest 91970 = true ∧ _
    rw [target91970]
    exact ⟨move91970, price38295⟩
  · change moveTest 91971 = true ∧ _
    rw [target91971]
    exact ⟨move91971, price38295⟩
  · change moveTest 91972 = true ∧ _
    rw [target91972]
    exact ⟨move91972, price38299⟩
  · change moveTest 91973 = true ∧ _
    rw [target91973]
    exact ⟨move91973, price38307⟩
  · change moveTest 91974 = true ∧ _
    rw [target91974]
    exact ⟨move91974, price38296⟩
  · change moveTest 91975 = true ∧ _
    rw [target91975]
    exact ⟨move91975, price38299⟩
  · change moveTest 91976 = true ∧ _
    rw [target91976]
    exact ⟨move91976, price38285⟩
  · change moveTest 91977 = true ∧ _
    rw [target91977]
    exact ⟨move91977, price38300⟩
  · change moveTest 91978 = true ∧ _
    rw [target91978]
    exact ⟨move91978, price38307⟩
  · change moveTest 91979 = true ∧ _
    rw [target91979]
    exact ⟨move91979, price38296⟩
  · change moveTest 91980 = true ∧ _
    rw [target91980]
    exact ⟨move91980, price38297⟩

theorem checked711Local : Checked (Archive.basis 3 711) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row711.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 711 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal711
    (row711.sound (by decide) tags711 terminal711 replay711) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index711.hits (RankThreeLowData.stars 711) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index711.found hit pattern
  exact RankThreeGlobalCap.listed_of_shared_checks 711 localChecks id ordered f high


#print axioms checked711Local

end Levine.RankThreeLowCharts.Chart711
