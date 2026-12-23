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

private theorem move50902 : moveTest 50902 = true := by kernel_check_true
private theorem target50902 : target (flat 50902) = 17436 := of_decide_eq_true (by kernel_check_true)

private theorem move50903 : moveTest 50903 = true := by kernel_check_true
private theorem target50903 : target (flat 50903) = 17456 := of_decide_eq_true (by kernel_check_true)

private theorem move50904 : moveTest 50904 = true := by kernel_check_true
private theorem target50904 : target (flat 50904) = 17398 := of_decide_eq_true (by kernel_check_true)

private theorem move50905 : moveTest 50905 = true := by kernel_check_true
private theorem target50905 : target (flat 50905) = 17378 := of_decide_eq_true (by kernel_check_true)

private theorem move50906 : moveTest 50906 = true := by kernel_check_true
private theorem target50906 : target (flat 50906) = 17431 := of_decide_eq_true (by kernel_check_true)

private theorem move50907 : moveTest 50907 = true := by kernel_check_true
private theorem target50907 : target (flat 50907) = 17435 := of_decide_eq_true (by kernel_check_true)

private theorem move50908 : moveTest 50908 = true := by kernel_check_true
private theorem target50908 : target (flat 50908) = 17397 := of_decide_eq_true (by kernel_check_true)

private theorem move50909 : moveTest 50909 = true := by kernel_check_true
private theorem target50909 : target (flat 50909) = 17454 := of_decide_eq_true (by kernel_check_true)

private theorem move50910 : moveTest 50910 = true := by kernel_check_true
private theorem target50910 : target (flat 50910) = 17457 := of_decide_eq_true (by kernel_check_true)

private theorem move50911 : moveTest 50911 = true := by kernel_check_true
private theorem target50911 : target (flat 50911) = 17453 := of_decide_eq_true (by kernel_check_true)

private theorem move50912 : moveTest 50912 = true := by kernel_check_true
private theorem target50912 : target (flat 50912) = 17348 := of_decide_eq_true (by kernel_check_true)

private theorem move50913 : moveTest 50913 = true := by kernel_check_true
private theorem target50913 : target (flat 50913) = 17389 := of_decide_eq_true (by kernel_check_true)

private theorem move50914 : moveTest 50914 = true := by kernel_check_true
private theorem target50914 : target (flat 50914) = 17386 := of_decide_eq_true (by kernel_check_true)

private theorem move50915 : moveTest 50915 = true := by kernel_check_true
private theorem target50915 : target (flat 50915) = 17460 := of_decide_eq_true (by kernel_check_true)

private theorem move50916 : moveTest 50916 = true := by kernel_check_true
private theorem target50916 : target (flat 50916) = 17377 := of_decide_eq_true (by kernel_check_true)

private theorem move50917 : moveTest 50917 = true := by kernel_check_true
private theorem target50917 : target (flat 50917) = 17430 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 50902 ≤ a) (hi : a < 50918) :
    CheckedAddress a := by
  have choice : a = 50902 ∨ a = 50903 ∨ a = 50904 ∨ a = 50905 ∨ a = 50906 ∨ a = 50907 ∨ a = 50908 ∨ a = 50909 ∨ a = 50910 ∨ a = 50911 ∨ a = 50912 ∨ a = 50913 ∨ a = 50914 ∨ a = 50915 ∨ a = 50916 ∨ a = 50917 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50902]
    exact ⟨move50902, price17436⟩
  · unfold CheckedAddress
    rw [target50903]
    exact ⟨move50903, price17456⟩
  · unfold CheckedAddress
    rw [target50904]
    exact ⟨move50904, price17398⟩
  · unfold CheckedAddress
    rw [target50905]
    exact ⟨move50905, price17378⟩
  · unfold CheckedAddress
    rw [target50906]
    exact ⟨move50906, price17431⟩
  · unfold CheckedAddress
    rw [target50907]
    exact ⟨move50907, price17435⟩
  · unfold CheckedAddress
    rw [target50908]
    exact ⟨move50908, price17397⟩
  · unfold CheckedAddress
    rw [target50909]
    exact ⟨move50909, price17454⟩
  · unfold CheckedAddress
    rw [target50910]
    exact ⟨move50910, price17457⟩
  · unfold CheckedAddress
    rw [target50911]
    exact ⟨move50911, price17453⟩
  · unfold CheckedAddress
    rw [target50912]
    exact ⟨move50912, price17348⟩
  · unfold CheckedAddress
    rw [target50913]
    exact ⟨move50913, price17389⟩
  · unfold CheckedAddress
    rw [target50914]
    exact ⟨move50914, price17386⟩
  · unfold CheckedAddress
    rw [target50915]
    exact ⟨move50915, price17460⟩
  · unfold CheckedAddress
    rw [target50916]
    exact ⟨move50916, price17377⟩
  · unfold CheckedAddress
    rw [target50917]
    exact ⟨move50917, price17430⟩

private theorem move50918 : moveTest 50918 = true := by kernel_check_true
private theorem target50918 : target (flat 50918) = 17434 := of_decide_eq_true (by kernel_check_true)

private theorem move50919 : moveTest 50919 = true := by kernel_check_true
private theorem target50919 : target (flat 50919) = 17396 := of_decide_eq_true (by kernel_check_true)

private theorem move50920 : moveTest 50920 = true := by kernel_check_true
private theorem target50920 : target (flat 50920) = 17382 := of_decide_eq_true (by kernel_check_true)

private theorem move50921 : moveTest 50921 = true := by kernel_check_true
private theorem target50921 : target (flat 50921) = 17445 := of_decide_eq_true (by kernel_check_true)

private theorem move50922 : moveTest 50922 = true := by kernel_check_true
private theorem target50922 : target (flat 50922) = 17444 := of_decide_eq_true (by kernel_check_true)

private theorem move50923 : moveTest 50923 = true := by kernel_check_true
private theorem target50923 : target (flat 50923) = 17401 := of_decide_eq_true (by kernel_check_true)

private theorem move50924 : moveTest 50924 = true := by kernel_check_true
private theorem target50924 : target (flat 50924) = 17375 := of_decide_eq_true (by kernel_check_true)

private theorem move50925 : moveTest 50925 = true := by kernel_check_true
private theorem target50925 : target (flat 50925) = 17412 := of_decide_eq_true (by kernel_check_true)

private theorem move50926 : moveTest 50926 = true := by kernel_check_true
private theorem target50926 : target (flat 50926) = 17451 := of_decide_eq_true (by kernel_check_true)

private theorem move50927 : moveTest 50927 = true := by kernel_check_true
private theorem target50927 : target (flat 50927) = 17428 := of_decide_eq_true (by kernel_check_true)

private theorem move50928 : moveTest 50928 = true := by kernel_check_true
private theorem target50928 : target (flat 50928) = 17395 := of_decide_eq_true (by kernel_check_true)

private theorem move50929 : moveTest 50929 = true := by kernel_check_true
private theorem target50929 : target (flat 50929) = 17372 := of_decide_eq_true (by kernel_check_true)

private theorem move50930 : moveTest 50930 = true := by kernel_check_true
private theorem target50930 : target (flat 50930) = 17424 := of_decide_eq_true (by kernel_check_true)

private theorem move50931 : moveTest 50931 = true := by kernel_check_true
private theorem target50931 : target (flat 50931) = 17390 := of_decide_eq_true (by kernel_check_true)

private theorem move50932 : moveTest 50932 = true := by kernel_check_true
private theorem target50932 : target (flat 50932) = 17448 := of_decide_eq_true (by kernel_check_true)

private theorem move50933 : moveTest 50933 = true := by kernel_check_true
private theorem target50933 : target (flat 50933) = 17361 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 50918 ≤ a) (hi : a < 50934) :
    CheckedAddress a := by
  have choice : a = 50918 ∨ a = 50919 ∨ a = 50920 ∨ a = 50921 ∨ a = 50922 ∨ a = 50923 ∨ a = 50924 ∨ a = 50925 ∨ a = 50926 ∨ a = 50927 ∨ a = 50928 ∨ a = 50929 ∨ a = 50930 ∨ a = 50931 ∨ a = 50932 ∨ a = 50933 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50918]
    exact ⟨move50918, price17434⟩
  · unfold CheckedAddress
    rw [target50919]
    exact ⟨move50919, price17396⟩
  · unfold CheckedAddress
    rw [target50920]
    exact ⟨move50920, price17382⟩
  · unfold CheckedAddress
    rw [target50921]
    exact ⟨move50921, price17445⟩
  · unfold CheckedAddress
    rw [target50922]
    exact ⟨move50922, price17444⟩
  · unfold CheckedAddress
    rw [target50923]
    exact ⟨move50923, price17401⟩
  · unfold CheckedAddress
    rw [target50924]
    exact ⟨move50924, price17375⟩
  · unfold CheckedAddress
    rw [target50925]
    exact ⟨move50925, price17412⟩
  · unfold CheckedAddress
    rw [target50926]
    exact ⟨move50926, price17451⟩
  · unfold CheckedAddress
    rw [target50927]
    exact ⟨move50927, price17428⟩
  · unfold CheckedAddress
    rw [target50928]
    exact ⟨move50928, price17395⟩
  · unfold CheckedAddress
    rw [target50929]
    exact ⟨move50929, price17372⟩
  · unfold CheckedAddress
    rw [target50930]
    exact ⟨move50930, price17424⟩
  · unfold CheckedAddress
    rw [target50931]
    exact ⟨move50931, price17390⟩
  · unfold CheckedAddress
    rw [target50932]
    exact ⟨move50932, price17448⟩
  · unfold CheckedAddress
    rw [target50933]
    exact ⟨move50933, price17361⟩

private theorem move50934 : moveTest 50934 = true := by kernel_check_true
private theorem target50934 : target (flat 50934) = 17419 := of_decide_eq_true (by kernel_check_true)

private theorem move50935 : moveTest 50935 = true := by kernel_check_true
private theorem target50935 : target (flat 50935) = 17446 := of_decide_eq_true (by kernel_check_true)

private theorem move50936 : moveTest 50936 = true := by kernel_check_true
private theorem target50936 : target (flat 50936) = 17371 := of_decide_eq_true (by kernel_check_true)

private theorem move50937 : moveTest 50937 = true := by kernel_check_true
private theorem target50937 : target (flat 50937) = 17425 := of_decide_eq_true (by kernel_check_true)

private theorem move50938 : moveTest 50938 = true := by kernel_check_true
private theorem target50938 : target (flat 50938) = 17410 := of_decide_eq_true (by kernel_check_true)

private theorem move50939 : moveTest 50939 = true := by kernel_check_true
private theorem target50939 : target (flat 50939) = 17366 := of_decide_eq_true (by kernel_check_true)

private theorem move50940 : moveTest 50940 = true := by kernel_check_true
private theorem target50940 : target (flat 50940) = 17414 := of_decide_eq_true (by kernel_check_true)

private theorem move50941 : moveTest 50941 = true := by kernel_check_true
private theorem target50941 : target (flat 50941) = 17405 := of_decide_eq_true (by kernel_check_true)

private theorem move50942 : moveTest 50942 = true := by kernel_check_true
private theorem target50942 : target (flat 50942) = 17447 := of_decide_eq_true (by kernel_check_true)

private theorem move50943 : moveTest 50943 = true := by kernel_check_true
private theorem target50943 : target (flat 50943) = 17350 := of_decide_eq_true (by kernel_check_true)

private theorem move50944 : moveTest 50944 = true := by kernel_check_true
private theorem target50944 : target (flat 50944) = 17354 := of_decide_eq_true (by kernel_check_true)

private theorem move50945 : moveTest 50945 = true := by kernel_check_true
private theorem target50945 : target (flat 50945) = 17349 := of_decide_eq_true (by kernel_check_true)

private theorem move50946 : moveTest 50946 = true := by kernel_check_true
private theorem target50946 : target (flat 50946) = 17391 := of_decide_eq_true (by kernel_check_true)

private theorem move50947 : moveTest 50947 = true := by kernel_check_true
private theorem target50947 : target (flat 50947) = 17367 := of_decide_eq_true (by kernel_check_true)

private theorem move50948 : moveTest 50948 = true := by kernel_check_true
private theorem target50948 : target (flat 50948) = 17415 := of_decide_eq_true (by kernel_check_true)

private theorem move50949 : moveTest 50949 = true := by kernel_check_true
private theorem target50949 : target (flat 50949) = 17406 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 50934 ≤ a) (hi : a < 50950) :
    CheckedAddress a := by
  have choice : a = 50934 ∨ a = 50935 ∨ a = 50936 ∨ a = 50937 ∨ a = 50938 ∨ a = 50939 ∨ a = 50940 ∨ a = 50941 ∨ a = 50942 ∨ a = 50943 ∨ a = 50944 ∨ a = 50945 ∨ a = 50946 ∨ a = 50947 ∨ a = 50948 ∨ a = 50949 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50934]
    exact ⟨move50934, price17419⟩
  · unfold CheckedAddress
    rw [target50935]
    exact ⟨move50935, price17446⟩
  · unfold CheckedAddress
    rw [target50936]
    exact ⟨move50936, price17371⟩
  · unfold CheckedAddress
    rw [target50937]
    exact ⟨move50937, price17425⟩
  · unfold CheckedAddress
    rw [target50938]
    exact ⟨move50938, price17410⟩
  · unfold CheckedAddress
    rw [target50939]
    exact ⟨move50939, price17366⟩
  · unfold CheckedAddress
    rw [target50940]
    exact ⟨move50940, price17414⟩
  · unfold CheckedAddress
    rw [target50941]
    exact ⟨move50941, price17405⟩
  · unfold CheckedAddress
    rw [target50942]
    exact ⟨move50942, price17447⟩
  · unfold CheckedAddress
    rw [target50943]
    exact ⟨move50943, price17350⟩
  · unfold CheckedAddress
    rw [target50944]
    exact ⟨move50944, price17354⟩
  · unfold CheckedAddress
    rw [target50945]
    exact ⟨move50945, price17349⟩
  · unfold CheckedAddress
    rw [target50946]
    exact ⟨move50946, price17391⟩
  · unfold CheckedAddress
    rw [target50947]
    exact ⟨move50947, price17367⟩
  · unfold CheckedAddress
    rw [target50948]
    exact ⟨move50948, price17415⟩
  · unfold CheckedAddress
    rw [target50949]
    exact ⟨move50949, price17406⟩

private theorem move50950 : moveTest 50950 = true := by kernel_check_true
private theorem target50950 : target (flat 50950) = 17353 := of_decide_eq_true (by kernel_check_true)

private theorem move50951 : moveTest 50951 = true := by kernel_check_true
private theorem target50951 : target (flat 50951) = 17362 := of_decide_eq_true (by kernel_check_true)

private theorem move50952 : moveTest 50952 = true := by kernel_check_true
private theorem target50952 : target (flat 50952) = 17420 := of_decide_eq_true (by kernel_check_true)

private theorem move50953 : moveTest 50953 = true := by kernel_check_true
private theorem target50953 : target (flat 50953) = 17402 := of_decide_eq_true (by kernel_check_true)

private theorem move50954 : moveTest 50954 = true := by kernel_check_true
private theorem target50954 : target (flat 50954) = 17342 := of_decide_eq_true (by kernel_check_true)

private theorem move50955 : moveTest 50955 = true := by kernel_check_true
private theorem target50955 : target (flat 50955) = 17344 := of_decide_eq_true (by kernel_check_true)

private theorem move50956 : moveTest 50956 = true := by kernel_check_true
private theorem target50956 : target (flat 50956) = 17343 := of_decide_eq_true (by kernel_check_true)

private theorem move50957 : moveTest 50957 = true := by kernel_check_true
private theorem target50957 : target (flat 50957) = 17383 := of_decide_eq_true (by kernel_check_true)

private theorem move50958 : moveTest 50958 = true := by kernel_check_true
private theorem target50958 : target (flat 50958) = 17373 := of_decide_eq_true (by kernel_check_true)

private theorem move50959 : moveTest 50959 = true := by kernel_check_true
private theorem target50959 : target (flat 50959) = 17426 := of_decide_eq_true (by kernel_check_true)

private theorem move50960 : moveTest 50960 = true := by kernel_check_true
private theorem target50960 : target (flat 50960) = 17376 := of_decide_eq_true (by kernel_check_true)

private theorem move50961 : moveTest 50961 = true := by kernel_check_true
private theorem target50961 : target (flat 50961) = 17429 := of_decide_eq_true (by kernel_check_true)

private theorem move50962 : moveTest 50962 = true := by kernel_check_true
private theorem target50962 : target (flat 50962) = 17413 := of_decide_eq_true (by kernel_check_true)

private theorem move50963 : moveTest 50963 = true := by kernel_check_true
private theorem target50963 : target (flat 50963) = 17392 := of_decide_eq_true (by kernel_check_true)

private theorem move50964 : moveTest 50964 = true := by kernel_check_true
private theorem target50964 : target (flat 50964) = 17368 := of_decide_eq_true (by kernel_check_true)

private theorem move50965 : moveTest 50965 = true := by kernel_check_true
private theorem target50965 : target (flat 50965) = 17416 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 50950 ≤ a) (hi : a < 50966) :
    CheckedAddress a := by
  have choice : a = 50950 ∨ a = 50951 ∨ a = 50952 ∨ a = 50953 ∨ a = 50954 ∨ a = 50955 ∨ a = 50956 ∨ a = 50957 ∨ a = 50958 ∨ a = 50959 ∨ a = 50960 ∨ a = 50961 ∨ a = 50962 ∨ a = 50963 ∨ a = 50964 ∨ a = 50965 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50950]
    exact ⟨move50950, price17353⟩
  · unfold CheckedAddress
    rw [target50951]
    exact ⟨move50951, price17362⟩
  · unfold CheckedAddress
    rw [target50952]
    exact ⟨move50952, price17420⟩
  · unfold CheckedAddress
    rw [target50953]
    exact ⟨move50953, price17402⟩
  · unfold CheckedAddress
    rw [target50954]
    exact ⟨move50954, price17342⟩
  · unfold CheckedAddress
    rw [target50955]
    exact ⟨move50955, price17344⟩
  · unfold CheckedAddress
    rw [target50956]
    exact ⟨move50956, price17343⟩
  · unfold CheckedAddress
    rw [target50957]
    exact ⟨move50957, price17383⟩
  · unfold CheckedAddress
    rw [target50958]
    exact ⟨move50958, price17373⟩
  · unfold CheckedAddress
    rw [target50959]
    exact ⟨move50959, price17426⟩
  · unfold CheckedAddress
    rw [target50960]
    exact ⟨move50960, price17376⟩
  · unfold CheckedAddress
    rw [target50961]
    exact ⟨move50961, price17429⟩
  · unfold CheckedAddress
    rw [target50962]
    exact ⟨move50962, price17413⟩
  · unfold CheckedAddress
    rw [target50963]
    exact ⟨move50963, price17392⟩
  · unfold CheckedAddress
    rw [target50964]
    exact ⟨move50964, price17368⟩
  · unfold CheckedAddress
    rw [target50965]
    exact ⟨move50965, price17416⟩

end Levine.RankThreeLowCharts.Chart253
