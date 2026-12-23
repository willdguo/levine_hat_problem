import Levine.RankThreeLowCharts.Chart1051SharedShards.Input
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart1051SharedShards.PricesGroup003

namespace Levine.RankThreeLowCharts.Chart1051
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107935 : moveTest 107935 = true := by kernel_check_true
private theorem target107935 : target (flat 107935) = 45495 := of_decide_eq_true (by kernel_check_true)

private theorem move107936 : moveTest 107936 = true := by kernel_check_true
private theorem target107936 : target (flat 107936) = 45506 := of_decide_eq_true (by kernel_check_true)

private theorem move107937 : moveTest 107937 = true := by kernel_check_true
private theorem target107937 : target (flat 107937) = 45508 := of_decide_eq_true (by kernel_check_true)

private theorem move107938 : moveTest 107938 = true := by kernel_check_true
private theorem target107938 : target (flat 107938) = 45507 := of_decide_eq_true (by kernel_check_true)

private theorem move107939 : moveTest 107939 = true := by kernel_check_true
private theorem target107939 : target (flat 107939) = 45508 := of_decide_eq_true (by kernel_check_true)

private theorem move107940 : moveTest 107940 = true := by kernel_check_true
private theorem target107940 : target (flat 107940) = 45507 := of_decide_eq_true (by kernel_check_true)

private theorem move107941 : moveTest 107941 = true := by kernel_check_true
private theorem target107941 : target (flat 107941) = 45507 := of_decide_eq_true (by kernel_check_true)

private theorem move107942 : moveTest 107942 = true := by kernel_check_true
private theorem target107942 : target (flat 107942) = 45507 := of_decide_eq_true (by kernel_check_true)

private theorem move107943 : moveTest 107943 = true := by kernel_check_true
private theorem target107943 : target (flat 107943) = 45508 := of_decide_eq_true (by kernel_check_true)

private theorem move107944 : moveTest 107944 = true := by kernel_check_true
private theorem target107944 : target (flat 107944) = 45508 := of_decide_eq_true (by kernel_check_true)

private theorem move107945 : moveTest 107945 = true := by kernel_check_true
private theorem target107945 : target (flat 107945) = 45494 := of_decide_eq_true (by kernel_check_true)

private theorem move107946 : moveTest 107946 = true := by kernel_check_true
private theorem target107946 : target (flat 107946) = 45493 := of_decide_eq_true (by kernel_check_true)

private theorem move107947 : moveTest 107947 = true := by kernel_check_true
private theorem target107947 : target (flat 107947) = 45504 := of_decide_eq_true (by kernel_check_true)

private theorem move107948 : moveTest 107948 = true := by kernel_check_true
private theorem target107948 : target (flat 107948) = 45492 := of_decide_eq_true (by kernel_check_true)

private theorem move107949 : moveTest 107949 = true := by kernel_check_true
private theorem target107949 : target (flat 107949) = 45450 := of_decide_eq_true (by kernel_check_true)

private theorem move107950 : moveTest 107950 = true := by kernel_check_true
private theorem target107950 : target (flat 107950) = 45449 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 107935 ≤ a) (hi : a < 107951) :
    CheckedAddress a := by
  have choice : a = 107935 ∨ a = 107936 ∨ a = 107937 ∨ a = 107938 ∨ a = 107939 ∨ a = 107940 ∨ a = 107941 ∨ a = 107942 ∨ a = 107943 ∨ a = 107944 ∨ a = 107945 ∨ a = 107946 ∨ a = 107947 ∨ a = 107948 ∨ a = 107949 ∨ a = 107950 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107935]
    exact ⟨move107935, price45495⟩
  · unfold CheckedAddress
    rw [target107936]
    exact ⟨move107936, price45506⟩
  · unfold CheckedAddress
    rw [target107937]
    exact ⟨move107937, price45508⟩
  · unfold CheckedAddress
    rw [target107938]
    exact ⟨move107938, price45507⟩
  · unfold CheckedAddress
    rw [target107939]
    exact ⟨move107939, price45508⟩
  · unfold CheckedAddress
    rw [target107940]
    exact ⟨move107940, price45507⟩
  · unfold CheckedAddress
    rw [target107941]
    exact ⟨move107941, price45507⟩
  · unfold CheckedAddress
    rw [target107942]
    exact ⟨move107942, price45507⟩
  · unfold CheckedAddress
    rw [target107943]
    exact ⟨move107943, price45508⟩
  · unfold CheckedAddress
    rw [target107944]
    exact ⟨move107944, price45508⟩
  · unfold CheckedAddress
    rw [target107945]
    exact ⟨move107945, price45494⟩
  · unfold CheckedAddress
    rw [target107946]
    exact ⟨move107946, price45493⟩
  · unfold CheckedAddress
    rw [target107947]
    exact ⟨move107947, price45504⟩
  · unfold CheckedAddress
    rw [target107948]
    exact ⟨move107948, price45492⟩
  · unfold CheckedAddress
    rw [target107949]
    exact ⟨move107949, price45450⟩
  · unfold CheckedAddress
    rw [target107950]
    exact ⟨move107950, price45449⟩

private theorem move107951 : moveTest 107951 = true := by kernel_check_true
private theorem target107951 : target (flat 107951) = 45458 := of_decide_eq_true (by kernel_check_true)

private theorem move107952 : moveTest 107952 = true := by kernel_check_true
private theorem target107952 : target (flat 107952) = 45483 := of_decide_eq_true (by kernel_check_true)

private theorem move107953 : moveTest 107953 = true := by kernel_check_true
private theorem target107953 : target (flat 107953) = 45503 := of_decide_eq_true (by kernel_check_true)

private theorem move107954 : moveTest 107954 = true := by kernel_check_true
private theorem target107954 : target (flat 107954) = 45484 := of_decide_eq_true (by kernel_check_true)

private theorem move107955 : moveTest 107955 = true := by kernel_check_true
private theorem target107955 : target (flat 107955) = 45479 := of_decide_eq_true (by kernel_check_true)

private theorem move107956 : moveTest 107956 = true := by kernel_check_true
private theorem target107956 : target (flat 107956) = 45460 := of_decide_eq_true (by kernel_check_true)

private theorem move107957 : moveTest 107957 = true := by kernel_check_true
private theorem target107957 : target (flat 107957) = 45480 := of_decide_eq_true (by kernel_check_true)

private theorem move107958 : moveTest 107958 = true := by kernel_check_true
private theorem target107958 : target (flat 107958) = 45485 := of_decide_eq_true (by kernel_check_true)

private theorem move107959 : moveTest 107959 = true := by kernel_check_true
private theorem target107959 : target (flat 107959) = 45457 := of_decide_eq_true (by kernel_check_true)

private theorem move107960 : moveTest 107960 = true := by kernel_check_true
private theorem target107960 : target (flat 107960) = 45459 := of_decide_eq_true (by kernel_check_true)

private theorem move107961 : moveTest 107961 = true := by kernel_check_true
private theorem target107961 : target (flat 107961) = 45498 := of_decide_eq_true (by kernel_check_true)

private theorem move107962 : moveTest 107962 = true := by kernel_check_true
private theorem target107962 : target (flat 107962) = 45496 := of_decide_eq_true (by kernel_check_true)

private theorem move107963 : moveTest 107963 = true := by kernel_check_true
private theorem target107963 : target (flat 107963) = 45497 := of_decide_eq_true (by kernel_check_true)

private theorem move107964 : moveTest 107964 = true := by kernel_check_true
private theorem target107964 : target (flat 107964) = 45495 := of_decide_eq_true (by kernel_check_true)

private theorem move107965 : moveTest 107965 = true := by kernel_check_true
private theorem target107965 : target (flat 107965) = 45490 := of_decide_eq_true (by kernel_check_true)

private theorem move107966 : moveTest 107966 = true := by kernel_check_true
private theorem target107966 : target (flat 107966) = 45491 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 107951 ≤ a) (hi : a < 107967) :
    CheckedAddress a := by
  have choice : a = 107951 ∨ a = 107952 ∨ a = 107953 ∨ a = 107954 ∨ a = 107955 ∨ a = 107956 ∨ a = 107957 ∨ a = 107958 ∨ a = 107959 ∨ a = 107960 ∨ a = 107961 ∨ a = 107962 ∨ a = 107963 ∨ a = 107964 ∨ a = 107965 ∨ a = 107966 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107951]
    exact ⟨move107951, price45458⟩
  · unfold CheckedAddress
    rw [target107952]
    exact ⟨move107952, price45483⟩
  · unfold CheckedAddress
    rw [target107953]
    exact ⟨move107953, price45503⟩
  · unfold CheckedAddress
    rw [target107954]
    exact ⟨move107954, price45484⟩
  · unfold CheckedAddress
    rw [target107955]
    exact ⟨move107955, price45479⟩
  · unfold CheckedAddress
    rw [target107956]
    exact ⟨move107956, price45460⟩
  · unfold CheckedAddress
    rw [target107957]
    exact ⟨move107957, price45480⟩
  · unfold CheckedAddress
    rw [target107958]
    exact ⟨move107958, price45485⟩
  · unfold CheckedAddress
    rw [target107959]
    exact ⟨move107959, price45457⟩
  · unfold CheckedAddress
    rw [target107960]
    exact ⟨move107960, price45459⟩
  · unfold CheckedAddress
    rw [target107961]
    exact ⟨move107961, price45498⟩
  · unfold CheckedAddress
    rw [target107962]
    exact ⟨move107962, price45496⟩
  · unfold CheckedAddress
    rw [target107963]
    exact ⟨move107963, price45497⟩
  · unfold CheckedAddress
    rw [target107964]
    exact ⟨move107964, price45495⟩
  · unfold CheckedAddress
    rw [target107965]
    exact ⟨move107965, price45490⟩
  · unfold CheckedAddress
    rw [target107966]
    exact ⟨move107966, price45491⟩

private theorem move107967 : moveTest 107967 = true := by kernel_check_true
private theorem target107967 : target (flat 107967) = 45506 := of_decide_eq_true (by kernel_check_true)

private theorem move107968 : moveTest 107968 = true := by kernel_check_true
private theorem target107968 : target (flat 107968) = 45505 := of_decide_eq_true (by kernel_check_true)

private theorem move107969 : moveTest 107969 = true := by kernel_check_true
private theorem target107969 : target (flat 107969) = 45460 := of_decide_eq_true (by kernel_check_true)

private theorem move107970 : moveTest 107970 = true := by kernel_check_true
private theorem target107970 : target (flat 107970) = 45506 := of_decide_eq_true (by kernel_check_true)

private theorem move107971 : moveTest 107971 = true := by kernel_check_true
private theorem target107971 : target (flat 107971) = 45485 := of_decide_eq_true (by kernel_check_true)

private theorem move107972 : moveTest 107972 = true := by kernel_check_true
private theorem target107972 : target (flat 107972) = 45479 := of_decide_eq_true (by kernel_check_true)

private theorem move107973 : moveTest 107973 = true := by kernel_check_true
private theorem target107973 : target (flat 107973) = 45495 := of_decide_eq_true (by kernel_check_true)

private theorem move107974 : moveTest 107974 = true := by kernel_check_true
private theorem target107974 : target (flat 107974) = 45480 := of_decide_eq_true (by kernel_check_true)

private theorem move107975 : moveTest 107975 = true := by kernel_check_true
private theorem target107975 : target (flat 107975) = 45496 := of_decide_eq_true (by kernel_check_true)

private theorem move107976 : moveTest 107976 = true := by kernel_check_true
private theorem target107976 : target (flat 107976) = 45503 := of_decide_eq_true (by kernel_check_true)

private theorem move107977 : moveTest 107977 = true := by kernel_check_true
private theorem target107977 : target (flat 107977) = 45458 := of_decide_eq_true (by kernel_check_true)

private theorem move107978 : moveTest 107978 = true := by kernel_check_true
private theorem target107978 : target (flat 107978) = 45504 := of_decide_eq_true (by kernel_check_true)

private theorem move107979 : moveTest 107979 = true := by kernel_check_true
private theorem target107979 : target (flat 107979) = 45505 := of_decide_eq_true (by kernel_check_true)

private theorem move107980 : moveTest 107980 = true := by kernel_check_true
private theorem target107980 : target (flat 107980) = 45484 := of_decide_eq_true (by kernel_check_true)

private theorem move107981 : moveTest 107981 = true := by kernel_check_true
private theorem target107981 : target (flat 107981) = 45498 := of_decide_eq_true (by kernel_check_true)

private theorem move107982 : moveTest 107982 = true := by kernel_check_true
private theorem target107982 : target (flat 107982) = 45483 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 107967 ≤ a) (hi : a < 107983) :
    CheckedAddress a := by
  have choice : a = 107967 ∨ a = 107968 ∨ a = 107969 ∨ a = 107970 ∨ a = 107971 ∨ a = 107972 ∨ a = 107973 ∨ a = 107974 ∨ a = 107975 ∨ a = 107976 ∨ a = 107977 ∨ a = 107978 ∨ a = 107979 ∨ a = 107980 ∨ a = 107981 ∨ a = 107982 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107967]
    exact ⟨move107967, price45506⟩
  · unfold CheckedAddress
    rw [target107968]
    exact ⟨move107968, price45505⟩
  · unfold CheckedAddress
    rw [target107969]
    exact ⟨move107969, price45460⟩
  · unfold CheckedAddress
    rw [target107970]
    exact ⟨move107970, price45506⟩
  · unfold CheckedAddress
    rw [target107971]
    exact ⟨move107971, price45485⟩
  · unfold CheckedAddress
    rw [target107972]
    exact ⟨move107972, price45479⟩
  · unfold CheckedAddress
    rw [target107973]
    exact ⟨move107973, price45495⟩
  · unfold CheckedAddress
    rw [target107974]
    exact ⟨move107974, price45480⟩
  · unfold CheckedAddress
    rw [target107975]
    exact ⟨move107975, price45496⟩
  · unfold CheckedAddress
    rw [target107976]
    exact ⟨move107976, price45503⟩
  · unfold CheckedAddress
    rw [target107977]
    exact ⟨move107977, price45458⟩
  · unfold CheckedAddress
    rw [target107978]
    exact ⟨move107978, price45504⟩
  · unfold CheckedAddress
    rw [target107979]
    exact ⟨move107979, price45505⟩
  · unfold CheckedAddress
    rw [target107980]
    exact ⟨move107980, price45484⟩
  · unfold CheckedAddress
    rw [target107981]
    exact ⟨move107981, price45498⟩
  · unfold CheckedAddress
    rw [target107982]
    exact ⟨move107982, price45483⟩

private theorem move107983 : moveTest 107983 = true := by kernel_check_true
private theorem target107983 : target (flat 107983) = 45497 := of_decide_eq_true (by kernel_check_true)

private theorem move107984 : moveTest 107984 = true := by kernel_check_true
private theorem target107984 : target (flat 107984) = 45506 := of_decide_eq_true (by kernel_check_true)

private theorem move107985 : moveTest 107985 = true := by kernel_check_true
private theorem target107985 : target (flat 107985) = 45503 := of_decide_eq_true (by kernel_check_true)

private theorem move107986 : moveTest 107986 = true := by kernel_check_true
private theorem target107986 : target (flat 107986) = 45458 := of_decide_eq_true (by kernel_check_true)

private theorem move107987 : moveTest 107987 = true := by kernel_check_true
private theorem target107987 : target (flat 107987) = 45504 := of_decide_eq_true (by kernel_check_true)

private theorem move107988 : moveTest 107988 = true := by kernel_check_true
private theorem target107988 : target (flat 107988) = 45479 := of_decide_eq_true (by kernel_check_true)

private theorem move107989 : moveTest 107989 = true := by kernel_check_true
private theorem target107989 : target (flat 107989) = 45495 := of_decide_eq_true (by kernel_check_true)

private theorem move107990 : moveTest 107990 = true := by kernel_check_true
private theorem target107990 : target (flat 107990) = 45484 := of_decide_eq_true (by kernel_check_true)

private theorem move107991 : moveTest 107991 = true := by kernel_check_true
private theorem target107991 : target (flat 107991) = 45498 := of_decide_eq_true (by kernel_check_true)

private theorem move107992 : moveTest 107992 = true := by kernel_check_true
private theorem target107992 : target (flat 107992) = 45483 := of_decide_eq_true (by kernel_check_true)

private theorem move107993 : moveTest 107993 = true := by kernel_check_true
private theorem target107993 : target (flat 107993) = 45497 := of_decide_eq_true (by kernel_check_true)

private theorem move107994 : moveTest 107994 = true := by kernel_check_true
private theorem target107994 : target (flat 107994) = 45460 := of_decide_eq_true (by kernel_check_true)

private theorem move107995 : moveTest 107995 = true := by kernel_check_true
private theorem target107995 : target (flat 107995) = 45480 := of_decide_eq_true (by kernel_check_true)

private theorem move107996 : moveTest 107996 = true := by kernel_check_true
private theorem target107996 : target (flat 107996) = 45496 := of_decide_eq_true (by kernel_check_true)

private theorem move107997 : moveTest 107997 = true := by kernel_check_true
private theorem target107997 : target (flat 107997) = 45485 := of_decide_eq_true (by kernel_check_true)

private theorem move107998 : moveTest 107998 = true := by kernel_check_true
private theorem target107998 : target (flat 107998) = 45505 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 107983 ≤ a) (hi : a < 107999) :
    CheckedAddress a := by
  have choice : a = 107983 ∨ a = 107984 ∨ a = 107985 ∨ a = 107986 ∨ a = 107987 ∨ a = 107988 ∨ a = 107989 ∨ a = 107990 ∨ a = 107991 ∨ a = 107992 ∨ a = 107993 ∨ a = 107994 ∨ a = 107995 ∨ a = 107996 ∨ a = 107997 ∨ a = 107998 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107983]
    exact ⟨move107983, price45497⟩
  · unfold CheckedAddress
    rw [target107984]
    exact ⟨move107984, price45506⟩
  · unfold CheckedAddress
    rw [target107985]
    exact ⟨move107985, price45503⟩
  · unfold CheckedAddress
    rw [target107986]
    exact ⟨move107986, price45458⟩
  · unfold CheckedAddress
    rw [target107987]
    exact ⟨move107987, price45504⟩
  · unfold CheckedAddress
    rw [target107988]
    exact ⟨move107988, price45479⟩
  · unfold CheckedAddress
    rw [target107989]
    exact ⟨move107989, price45495⟩
  · unfold CheckedAddress
    rw [target107990]
    exact ⟨move107990, price45484⟩
  · unfold CheckedAddress
    rw [target107991]
    exact ⟨move107991, price45498⟩
  · unfold CheckedAddress
    rw [target107992]
    exact ⟨move107992, price45483⟩
  · unfold CheckedAddress
    rw [target107993]
    exact ⟨move107993, price45497⟩
  · unfold CheckedAddress
    rw [target107994]
    exact ⟨move107994, price45460⟩
  · unfold CheckedAddress
    rw [target107995]
    exact ⟨move107995, price45480⟩
  · unfold CheckedAddress
    rw [target107996]
    exact ⟨move107996, price45496⟩
  · unfold CheckedAddress
    rw [target107997]
    exact ⟨move107997, price45485⟩
  · unfold CheckedAddress
    rw [target107998]
    exact ⟨move107998, price45505⟩

end Levine.RankThreeLowCharts.Chart1051
