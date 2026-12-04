import Levine.RankSixSigned.UnsignedOrbits
import Levine.RankSixSigned.Terminal
import Levine.RankSixSigned.Terminal443
import Levine.RankSixSigned.Terminal444
import Levine.RankSixSigned.Terminal445
import Levine.RankSixSigned.Terminal446
import Levine.RankSixSigned.Terminal447
import Levine.RankSixSigned.Terminal448
import Levine.RankSixSigned.Terminal449
import Levine.RankSixSigned.Terminal450
import Levine.RankSixSigned.Terminal451
import Levine.RankSixSigned.Terminal452
import Levine.RankSixSigned.Terminal453
import Levine.RankSixSigned.Terminal454
import Levine.RankSixSigned.Terminal455
import Levine.RankSixSigned.Terminal456
import Levine.RankSixSigned.Terminal457
import Levine.RankSixSigned.Terminal458
import Levine.RankSixSigned.Terminal459
import Levine.RankSixSigned.Terminal460
import Levine.RankSixSigned.Terminal461
import Levine.RankSixSigned.Terminal462
import Levine.RankSixSigned.Terminal463
import Levine.RankSixSigned.Terminal464
import Levine.RankSixSigned.Terminal465
import Levine.RankSixSigned.Terminal466
import Levine.RankSixSigned.Terminal467
import Levine.RankSixSigned.Terminal468
import Levine.RankSixSigned.Terminal469
import Levine.RankSixSigned.Terminal470
import Levine.RankSixSigned.Terminal471
import Levine.RankSixSigned.Terminal472
import Levine.RankSixSigned.Terminal473
import Levine.RankSixSigned.Terminal474
import Levine.RankSixSigned.Terminal475
import Levine.RankSixSigned.Terminal476

/-! The last 1,288 raw records belong to rank-six chart 251. Each unsigned
layout transports to one of 34 terminal layouts. The physical leaf may list
the hats in any order. -/
namespace Levine.RankSixSigned
open Anchor CutSpace FiniteGame GraphRankOne
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def terminal443 : SignedTerminal 443 := certificate443.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal444 : SignedTerminal 444 := certificate444.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal445 : SignedTerminal 445 := certificate445.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal446 : SignedTerminal 446 := certificate446.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal447 : SignedTerminal 447 := certificate447.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal448 : SignedTerminal 448 := certificate448.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal449 : SignedTerminal 449 := certificate449.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal450 : SignedTerminal 450 := certificate450.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal451 : SignedTerminal 451 := certificate451.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal452 : SignedTerminal 452 := certificate452.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal453 : SignedTerminal 453 := certificate453.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal454 : SignedTerminal 454 := certificate454.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal455 : SignedTerminal 455 := certificate455.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal456 : SignedTerminal 456 := certificate456.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal457 : SignedTerminal 457 := certificate457.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal458 : SignedTerminal 458 := certificate458.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal459 : SignedTerminal 459 := certificate459.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal460 : SignedTerminal 460 := certificate460.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal461 : SignedTerminal 461 := certificate461.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal462 : SignedTerminal 462 := certificate462.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal463 : SignedTerminal 463 := certificate463.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal464 : SignedTerminal 464 := certificate464.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal465 : SignedTerminal 465 := certificate465.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal466 : SignedTerminal 466 := certificate466.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal467 : SignedTerminal 467 := certificate467.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal468 : SignedTerminal 468 := certificate468.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal469 : SignedTerminal 469 := certificate469.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal470 : SignedTerminal 470 := certificate470.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal471 : SignedTerminal 471 := certificate471.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal472 : SignedTerminal 472 := certificate472.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal473 : SignedTerminal 473 := certificate473.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal474 : SignedTerminal 474 := certificate474.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal475 : SignedTerminal 475 := certificate475.terminal _ (by kernel_check_true) (by decide +kernel)
private def terminal476 : SignedTerminal 476 := certificate476.terminal _ (by kernel_check_true) (by decide +kernel)

private def layouts : Array (Σ k : Fin 477, SignedTerminal k) := #[
  ⟨443, terminal443⟩, ⟨444, terminal444⟩, ⟨445, terminal445⟩, ⟨446, terminal446⟩,
  ⟨447, terminal447⟩, ⟨448, terminal448⟩, ⟨449, terminal449⟩, ⟨450, terminal450⟩,
  ⟨451, terminal451⟩, ⟨452, terminal452⟩, ⟨453, terminal453⟩, ⟨454, terminal454⟩,
  ⟨455, terminal455⟩, ⟨456, terminal456⟩, ⟨457, terminal457⟩, ⟨458, terminal458⟩,
  ⟨459, terminal459⟩, ⟨460, terminal460⟩, ⟨461, terminal461⟩, ⟨462, terminal462⟩,
  ⟨463, terminal463⟩, ⟨464, terminal464⟩, ⟨465, terminal465⟩, ⟨466, terminal466⟩,
  ⟨467, terminal467⟩, ⟨468, terminal468⟩, ⟨469, terminal469⟩, ⟨470, terminal470⟩,
  ⟨471, terminal471⟩, ⟨472, terminal472⟩, ⟨473, terminal473⟩, ⟨474, terminal474⟩,
  ⟨475, terminal475⟩, ⟨476, terminal476⟩]

private def canonical (k : ℕ) :=
  layouts[k - 443]?.getD ⟨443, terminal443⟩

private theorem canonical_stars {k : ℕ} (low : 443 ≤ k) (high : k < 477) :
    (RawPhysical.target k).stars = (canonical k).2.stars := by
  have checked : ∀ a : Fin 34, (RawPhysical.target (443 + a.val)).stars =
      (canonical (443 + a.val)).2.stars := by decide +kernel
  let a : Fin 34 := ⟨k - 443, by omega⟩
  have eq : 443 + a.val = k := by dsimp [a]; omega
  exact eq ▸ checked a

/-- A leaf is identified by its star masks. The certificate checks that the
archived masks are distinct, so their occurrence in the actual leaf locates
distinct physical hats. All normalized orientations of this leaf are covered. -/
theorem listed (q : Fin 1288) {n : ℕ} {i j : Point → Fin n} {s : List ℕ}
    (pattern : LowStarChart.Pattern i j s)
    (includes : ∀ t ∈ (RawPhysical.source (1685 + q.val)).stars, t ∈ s)
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) :
    VisibleCensus.Listed i j := by
  let r := 1685 + q.val
  let raw := (RawPhysical.source r).stars
  obtain ⟨⟨lo, hi⟩, nodup, ⟨move⟩⟩ := unsigned_orbit q
  obtain ⟨e, incident⟩ := pattern.carries
  have located (v : Fin raw.length) : ∃ a : Fin s.length, s.get a = raw.get v :=
    List.mem_iff_get.mp (includes _ (List.get_mem raw v))
  choose loc eq using located
  have inj : Function.Injective loc := fun a b h =>
    nodup.get_inj_iff.mp ((eq a).symm.trans ((congrArg s.get h).trans (eq b)))
  have carried : Carries raw i j := by
    refine ⟨(⟨loc, inj⟩ : Fin raw.length ↪ Fin s.length).trans e, fun a v hit => ?_⟩
    exact incident (loc a) v ((eq a).symm ▸ hit)
  let k := RawPhysical.targetIndex r
  exact (canonical k).2.listed (canonical_stars lo hi ▸ move) carried f high

end Levine.RankSixSigned
