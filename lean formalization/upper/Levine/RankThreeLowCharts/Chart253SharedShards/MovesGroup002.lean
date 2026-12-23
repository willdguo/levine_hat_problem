import Levine.RankThreeLowCharts.Chart253SharedShards.Input
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart253SharedShards.PricesGroup006

namespace Levine.RankThreeLowCharts.Chart253
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50966 : moveTest 50966 = true := by kernel_check_true
private theorem target50966 : target (flat 50966) = 17407 := of_decide_eq_true (by kernel_check_true)

private theorem move50967 : moveTest 50967 = true := by kernel_check_true
private theorem target50967 : target (flat 50967) = 17346 := of_decide_eq_true (by kernel_check_true)

private theorem move50968 : moveTest 50968 = true := by kernel_check_true
private theorem target50968 : target (flat 50968) = 17387 := of_decide_eq_true (by kernel_check_true)

private theorem move50969 : moveTest 50969 = true := by kernel_check_true
private theorem target50969 : target (flat 50969) = 17384 := of_decide_eq_true (by kernel_check_true)

private theorem move50970 : moveTest 50970 = true := by kernel_check_true
private theorem target50970 : target (flat 50970) = 17458 := of_decide_eq_true (by kernel_check_true)

private theorem move50971 : moveTest 50971 = true := by kernel_check_true
private theorem target50971 : target (flat 50971) = 17449 := of_decide_eq_true (by kernel_check_true)

private theorem move50972 : moveTest 50972 = true := by kernel_check_true
private theorem target50972 : target (flat 50972) = 17363 := of_decide_eq_true (by kernel_check_true)

private theorem move50973 : moveTest 50973 = true := by kernel_check_true
private theorem target50973 : target (flat 50973) = 17421 := of_decide_eq_true (by kernel_check_true)

private theorem move50974 : moveTest 50974 = true := by kernel_check_true
private theorem target50974 : target (flat 50974) = 17347 := of_decide_eq_true (by kernel_check_true)

private theorem move50975 : moveTest 50975 = true := by kernel_check_true
private theorem target50975 : target (flat 50975) = 17385 := of_decide_eq_true (by kernel_check_true)

private theorem move50976 : moveTest 50976 = true := by kernel_check_true
private theorem target50976 : target (flat 50976) = 17388 := of_decide_eq_true (by kernel_check_true)

private theorem move50977 : moveTest 50977 = true := by kernel_check_true
private theorem target50977 : target (flat 50977) = 17459 := of_decide_eq_true (by kernel_check_true)

private theorem move50978 : moveTest 50978 = true := by kernel_check_true
private theorem target50978 : target (flat 50978) = 17374 := of_decide_eq_true (by kernel_check_true)

private theorem move50979 : moveTest 50979 = true := by kernel_check_true
private theorem target50979 : target (flat 50979) = 17427 := of_decide_eq_true (by kernel_check_true)

private theorem move50980 : moveTest 50980 = true := by kernel_check_true
private theorem target50980 : target (flat 50980) = 17411 := of_decide_eq_true (by kernel_check_true)

private theorem move50981 : moveTest 50981 = true := by kernel_check_true
private theorem target50981 : target (flat 50981) = 17450 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 50966 ≤ a) (hi : a < 50982) :
    CheckedAddress a := by
  have choice : a = 50966 ∨ a = 50967 ∨ a = 50968 ∨ a = 50969 ∨ a = 50970 ∨ a = 50971 ∨ a = 50972 ∨ a = 50973 ∨ a = 50974 ∨ a = 50975 ∨ a = 50976 ∨ a = 50977 ∨ a = 50978 ∨ a = 50979 ∨ a = 50980 ∨ a = 50981 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50966]
    exact ⟨move50966, price17407⟩
  · unfold CheckedAddress
    rw [target50967]
    exact ⟨move50967, price17346⟩
  · unfold CheckedAddress
    rw [target50968]
    exact ⟨move50968, price17387⟩
  · unfold CheckedAddress
    rw [target50969]
    exact ⟨move50969, price17384⟩
  · unfold CheckedAddress
    rw [target50970]
    exact ⟨move50970, price17458⟩
  · unfold CheckedAddress
    rw [target50971]
    exact ⟨move50971, price17449⟩
  · unfold CheckedAddress
    rw [target50972]
    exact ⟨move50972, price17363⟩
  · unfold CheckedAddress
    rw [target50973]
    exact ⟨move50973, price17421⟩
  · unfold CheckedAddress
    rw [target50974]
    exact ⟨move50974, price17347⟩
  · unfold CheckedAddress
    rw [target50975]
    exact ⟨move50975, price17385⟩
  · unfold CheckedAddress
    rw [target50976]
    exact ⟨move50976, price17388⟩
  · unfold CheckedAddress
    rw [target50977]
    exact ⟨move50977, price17459⟩
  · unfold CheckedAddress
    rw [target50978]
    exact ⟨move50978, price17374⟩
  · unfold CheckedAddress
    rw [target50979]
    exact ⟨move50979, price17427⟩
  · unfold CheckedAddress
    rw [target50980]
    exact ⟨move50980, price17411⟩
  · unfold CheckedAddress
    rw [target50981]
    exact ⟨move50981, price17450⟩

private theorem move50982 : moveTest 50982 = true := by kernel_check_true
private theorem target50982 : target (flat 50982) = 17351 := of_decide_eq_true (by kernel_check_true)

private theorem move50983 : moveTest 50983 = true := by kernel_check_true
private theorem target50983 : target (flat 50983) = 17393 := of_decide_eq_true (by kernel_check_true)

private theorem move50984 : moveTest 50984 = true := by kernel_check_true
private theorem target50984 : target (flat 50984) = 17364 := of_decide_eq_true (by kernel_check_true)

private theorem move50985 : moveTest 50985 = true := by kernel_check_true
private theorem target50985 : target (flat 50985) = 17422 := of_decide_eq_true (by kernel_check_true)

private theorem move50986 : moveTest 50986 = true := by kernel_check_true
private theorem target50986 : target (flat 50986) = 17403 := of_decide_eq_true (by kernel_check_true)

private theorem move50987 : moveTest 50987 = true := by kernel_check_true
private theorem target50987 : target (flat 50987) = 17355 := of_decide_eq_true (by kernel_check_true)

private theorem move50988 : moveTest 50988 = true := by kernel_check_true
private theorem target50988 : target (flat 50988) = 17369 := of_decide_eq_true (by kernel_check_true)

private theorem move50989 : moveTest 50989 = true := by kernel_check_true
private theorem target50989 : target (flat 50989) = 17417 := of_decide_eq_true (by kernel_check_true)

private theorem move50990 : moveTest 50990 = true := by kernel_check_true
private theorem target50990 : target (flat 50990) = 17408 := of_decide_eq_true (by kernel_check_true)

private theorem move50991 : moveTest 50991 = true := by kernel_check_true
private theorem target50991 : target (flat 50991) = 17372 := of_decide_eq_true (by kernel_check_true)

private theorem move50992 : moveTest 50992 = true := by kernel_check_true
private theorem target50992 : target (flat 50992) = 17361 := of_decide_eq_true (by kernel_check_true)

private theorem move50993 : moveTest 50993 = true := by kernel_check_true
private theorem target50993 : target (flat 50993) = 17395 := of_decide_eq_true (by kernel_check_true)

private theorem move50994 : moveTest 50994 = true := by kernel_check_true
private theorem target50994 : target (flat 50994) = 17390 := of_decide_eq_true (by kernel_check_true)

private theorem move50995 : moveTest 50995 = true := by kernel_check_true
private theorem target50995 : target (flat 50995) = 17448 := of_decide_eq_true (by kernel_check_true)

private theorem move50996 : moveTest 50996 = true := by kernel_check_true
private theorem target50996 : target (flat 50996) = 17446 := of_decide_eq_true (by kernel_check_true)

private theorem move50997 : moveTest 50997 = true := by kernel_check_true
private theorem target50997 : target (flat 50997) = 17424 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 50982 ≤ a) (hi : a < 50998) :
    CheckedAddress a := by
  have choice : a = 50982 ∨ a = 50983 ∨ a = 50984 ∨ a = 50985 ∨ a = 50986 ∨ a = 50987 ∨ a = 50988 ∨ a = 50989 ∨ a = 50990 ∨ a = 50991 ∨ a = 50992 ∨ a = 50993 ∨ a = 50994 ∨ a = 50995 ∨ a = 50996 ∨ a = 50997 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50982]
    exact ⟨move50982, price17351⟩
  · unfold CheckedAddress
    rw [target50983]
    exact ⟨move50983, price17393⟩
  · unfold CheckedAddress
    rw [target50984]
    exact ⟨move50984, price17364⟩
  · unfold CheckedAddress
    rw [target50985]
    exact ⟨move50985, price17422⟩
  · unfold CheckedAddress
    rw [target50986]
    exact ⟨move50986, price17403⟩
  · unfold CheckedAddress
    rw [target50987]
    exact ⟨move50987, price17355⟩
  · unfold CheckedAddress
    rw [target50988]
    exact ⟨move50988, price17369⟩
  · unfold CheckedAddress
    rw [target50989]
    exact ⟨move50989, price17417⟩
  · unfold CheckedAddress
    rw [target50990]
    exact ⟨move50990, price17408⟩
  · unfold CheckedAddress
    rw [target50991]
    exact ⟨move50991, price17372⟩
  · unfold CheckedAddress
    rw [target50992]
    exact ⟨move50992, price17361⟩
  · unfold CheckedAddress
    rw [target50993]
    exact ⟨move50993, price17395⟩
  · unfold CheckedAddress
    rw [target50994]
    exact ⟨move50994, price17390⟩
  · unfold CheckedAddress
    rw [target50995]
    exact ⟨move50995, price17448⟩
  · unfold CheckedAddress
    rw [target50996]
    exact ⟨move50996, price17446⟩
  · unfold CheckedAddress
    rw [target50997]
    exact ⟨move50997, price17424⟩

private theorem move50998 : moveTest 50998 = true := by kernel_check_true
private theorem target50998 : target (flat 50998) = 17419 := of_decide_eq_true (by kernel_check_true)

private theorem move50999 : moveTest 50999 = true := by kernel_check_true
private theorem target50999 : target (flat 50999) = 17371 := of_decide_eq_true (by kernel_check_true)

private theorem move51000 : moveTest 51000 = true := by kernel_check_true
private theorem target51000 : target (flat 51000) = 17366 := of_decide_eq_true (by kernel_check_true)

private theorem move51001 : moveTest 51001 = true := by kernel_check_true
private theorem target51001 : target (flat 51001) = 17410 := of_decide_eq_true (by kernel_check_true)

private theorem move51002 : moveTest 51002 = true := by kernel_check_true
private theorem target51002 : target (flat 51002) = 17405 := of_decide_eq_true (by kernel_check_true)

private theorem move51003 : moveTest 51003 = true := by kernel_check_true
private theorem target51003 : target (flat 51003) = 17447 := of_decide_eq_true (by kernel_check_true)

private theorem move51004 : moveTest 51004 = true := by kernel_check_true
private theorem target51004 : target (flat 51004) = 17425 := of_decide_eq_true (by kernel_check_true)

private theorem move51005 : moveTest 51005 = true := by kernel_check_true
private theorem target51005 : target (flat 51005) = 17414 := of_decide_eq_true (by kernel_check_true)

private theorem move51006 : moveTest 51006 = true := by kernel_check_true
private theorem target51006 : target (flat 51006) = 17350 := of_decide_eq_true (by kernel_check_true)

private theorem move51007 : moveTest 51007 = true := by kernel_check_true
private theorem target51007 : target (flat 51007) = 17349 := of_decide_eq_true (by kernel_check_true)

private theorem move51008 : moveTest 51008 = true := by kernel_check_true
private theorem target51008 : target (flat 51008) = 17354 := of_decide_eq_true (by kernel_check_true)

private theorem move51009 : moveTest 51009 = true := by kernel_check_true
private theorem target51009 : target (flat 51009) = 17367 := of_decide_eq_true (by kernel_check_true)

private theorem move51010 : moveTest 51010 = true := by kernel_check_true
private theorem target51010 : target (flat 51010) = 17353 := of_decide_eq_true (by kernel_check_true)

private theorem move51011 : moveTest 51011 = true := by kernel_check_true
private theorem target51011 : target (flat 51011) = 17362 := of_decide_eq_true (by kernel_check_true)

private theorem move51012 : moveTest 51012 = true := by kernel_check_true
private theorem target51012 : target (flat 51012) = 17391 := of_decide_eq_true (by kernel_check_true)

private theorem move51013 : moveTest 51013 = true := by kernel_check_true
private theorem target51013 : target (flat 51013) = 17406 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 50998 ≤ a) (hi : a < 51014) :
    CheckedAddress a := by
  have choice : a = 50998 ∨ a = 50999 ∨ a = 51000 ∨ a = 51001 ∨ a = 51002 ∨ a = 51003 ∨ a = 51004 ∨ a = 51005 ∨ a = 51006 ∨ a = 51007 ∨ a = 51008 ∨ a = 51009 ∨ a = 51010 ∨ a = 51011 ∨ a = 51012 ∨ a = 51013 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50998]
    exact ⟨move50998, price17419⟩
  · unfold CheckedAddress
    rw [target50999]
    exact ⟨move50999, price17371⟩
  · unfold CheckedAddress
    rw [target51000]
    exact ⟨move51000, price17366⟩
  · unfold CheckedAddress
    rw [target51001]
    exact ⟨move51001, price17410⟩
  · unfold CheckedAddress
    rw [target51002]
    exact ⟨move51002, price17405⟩
  · unfold CheckedAddress
    rw [target51003]
    exact ⟨move51003, price17447⟩
  · unfold CheckedAddress
    rw [target51004]
    exact ⟨move51004, price17425⟩
  · unfold CheckedAddress
    rw [target51005]
    exact ⟨move51005, price17414⟩
  · unfold CheckedAddress
    rw [target51006]
    exact ⟨move51006, price17350⟩
  · unfold CheckedAddress
    rw [target51007]
    exact ⟨move51007, price17349⟩
  · unfold CheckedAddress
    rw [target51008]
    exact ⟨move51008, price17354⟩
  · unfold CheckedAddress
    rw [target51009]
    exact ⟨move51009, price17367⟩
  · unfold CheckedAddress
    rw [target51010]
    exact ⟨move51010, price17353⟩
  · unfold CheckedAddress
    rw [target51011]
    exact ⟨move51011, price17362⟩
  · unfold CheckedAddress
    rw [target51012]
    exact ⟨move51012, price17391⟩
  · unfold CheckedAddress
    rw [target51013]
    exact ⟨move51013, price17406⟩

private theorem move51014 : moveTest 51014 = true := by kernel_check_true
private theorem target51014 : target (flat 51014) = 17402 := of_decide_eq_true (by kernel_check_true)

private theorem move51015 : moveTest 51015 = true := by kernel_check_true
private theorem target51015 : target (flat 51015) = 17415 := of_decide_eq_true (by kernel_check_true)

private theorem move51016 : moveTest 51016 = true := by kernel_check_true
private theorem target51016 : target (flat 51016) = 17420 := of_decide_eq_true (by kernel_check_true)

private theorem move51017 : moveTest 51017 = true := by kernel_check_true
private theorem target51017 : target (flat 51017) = 17374 := of_decide_eq_true (by kernel_check_true)

private theorem move51018 : moveTest 51018 = true := by kernel_check_true
private theorem target51018 : target (flat 51018) = 17411 := of_decide_eq_true (by kernel_check_true)

private theorem move51019 : moveTest 51019 = true := by kernel_check_true
private theorem target51019 : target (flat 51019) = 17450 := of_decide_eq_true (by kernel_check_true)

private theorem move51020 : moveTest 51020 = true := by kernel_check_true
private theorem target51020 : target (flat 51020) = 17427 := of_decide_eq_true (by kernel_check_true)

private theorem move51021 : moveTest 51021 = true := by kernel_check_true
private theorem target51021 : target (flat 51021) = 17342 := of_decide_eq_true (by kernel_check_true)

private theorem move51022 : moveTest 51022 = true := by kernel_check_true
private theorem target51022 : target (flat 51022) = 17368 := of_decide_eq_true (by kernel_check_true)

private theorem move51023 : moveTest 51023 = true := by kernel_check_true
private theorem target51023 : target (flat 51023) = 17343 := of_decide_eq_true (by kernel_check_true)

private theorem move51024 : moveTest 51024 = true := by kernel_check_true
private theorem target51024 : target (flat 51024) = 17346 := of_decide_eq_true (by kernel_check_true)

private theorem move51025 : moveTest 51025 = true := by kernel_check_true
private theorem target51025 : target (flat 51025) = 17373 := of_decide_eq_true (by kernel_check_true)

private theorem move51026 : moveTest 51026 = true := by kernel_check_true
private theorem target51026 : target (flat 51026) = 17344 := of_decide_eq_true (by kernel_check_true)

private theorem move51027 : moveTest 51027 = true := by kernel_check_true
private theorem target51027 : target (flat 51027) = 17376 := of_decide_eq_true (by kernel_check_true)

private theorem move51028 : moveTest 51028 = true := by kernel_check_true
private theorem target51028 : target (flat 51028) = 17383 := of_decide_eq_true (by kernel_check_true)

private theorem move51029 : moveTest 51029 = true := by kernel_check_true
private theorem target51029 : target (flat 51029) = 17363 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 51014 ≤ a) (hi : a < 51030) :
    CheckedAddress a := by
  have choice : a = 51014 ∨ a = 51015 ∨ a = 51016 ∨ a = 51017 ∨ a = 51018 ∨ a = 51019 ∨ a = 51020 ∨ a = 51021 ∨ a = 51022 ∨ a = 51023 ∨ a = 51024 ∨ a = 51025 ∨ a = 51026 ∨ a = 51027 ∨ a = 51028 ∨ a = 51029 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51014]
    exact ⟨move51014, price17402⟩
  · unfold CheckedAddress
    rw [target51015]
    exact ⟨move51015, price17415⟩
  · unfold CheckedAddress
    rw [target51016]
    exact ⟨move51016, price17420⟩
  · unfold CheckedAddress
    rw [target51017]
    exact ⟨move51017, price17374⟩
  · unfold CheckedAddress
    rw [target51018]
    exact ⟨move51018, price17411⟩
  · unfold CheckedAddress
    rw [target51019]
    exact ⟨move51019, price17450⟩
  · unfold CheckedAddress
    rw [target51020]
    exact ⟨move51020, price17427⟩
  · unfold CheckedAddress
    rw [target51021]
    exact ⟨move51021, price17342⟩
  · unfold CheckedAddress
    rw [target51022]
    exact ⟨move51022, price17368⟩
  · unfold CheckedAddress
    rw [target51023]
    exact ⟨move51023, price17343⟩
  · unfold CheckedAddress
    rw [target51024]
    exact ⟨move51024, price17346⟩
  · unfold CheckedAddress
    rw [target51025]
    exact ⟨move51025, price17373⟩
  · unfold CheckedAddress
    rw [target51026]
    exact ⟨move51026, price17344⟩
  · unfold CheckedAddress
    rw [target51027]
    exact ⟨move51027, price17376⟩
  · unfold CheckedAddress
    rw [target51028]
    exact ⟨move51028, price17383⟩
  · unfold CheckedAddress
    rw [target51029]
    exact ⟨move51029, price17363⟩

end Levine.RankThreeLowCharts.Chart253
