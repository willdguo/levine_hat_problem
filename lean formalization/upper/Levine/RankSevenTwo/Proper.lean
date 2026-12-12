import Levine.RankSevenTwo.Numeric25
import Levine.RankSevenTwo.Residual25
import Levine.RankSevenTwo.Numeric51
import Levine.RankSevenTwo.Residual51
import Levine.RankSevenTwo.Numeric52
import Levine.RankSevenTwo.Residual52
import Levine.RankSevenTwo.Numeric54
import Levine.RankSevenTwo.Residual54
import Levine.RankSevenTwo.Numeric55
import Levine.RankSevenTwo.Residual55
import Levine.RankSevenTwo.Numeric57
import Levine.RankSevenTwo.Residual57
import Levine.RankSevenTwo.Numeric58
import Levine.RankSevenTwo.Residual58
import Levine.RankSevenTwo.Numeric59
import Levine.RankSevenTwo.Residual59
import Levine.RankSevenTwo.Numeric60
import Levine.RankSevenTwo.Residual60
import Levine.RankSevenTwo.Numeric61
import Levine.RankSevenTwo.Residual61
import Levine.RankSevenTwo.Numeric64
import Levine.RankSevenTwo.Residual64
import Levine.RankSevenTwo.Numeric65
import Levine.RankSevenTwo.Residual65
import Levine.RankSevenTwo.Route
import Levine.RankSevenTwo.Plain

namespace Levine.RankSeven.Two
open LiftBatch ChartWalsh

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem hybrid_of_covered (bank : PriceBank) (p : FourSubspaces.Index) (f : ℕ → Bool)
    (h : covered bank p = true) : hybrid bank p f = true := by
  suffices aux : ∀ n path, visit p (paid bank p) n path = true →
      visit p (Exceptions.accept bank p (atLeaf p f)) n path = true from aux 7 [] h
  intro n
  induction n with
  | zero =>
    intro path ok
    exact Bool.or_eq_true_iff.mpr (.inl ok)
  | succ n ih =>
    intro path ok
    rw [visit, Bool.or_eq_true] at ok ⊢
    exact ok.imp (fun a => Bool.or_eq_true_iff.mpr (.inl a))
      (fun b => List.all_eq_true.mpr fun a ha => ih _ (List.all_eq_true.mp b a ha))

private theorem atIndex (i : Fin 66) :
    hybrid (prices false) ⟨i.val, by omega⟩ (other ⟨i.val, by omega⟩) = true := by
  fin_cases i
  · exact hybrid_of_covered _ _ _ plain0
  · exact hybrid_of_covered _ _ _ plain1
  · exact hybrid_of_covered _ _ _ plain2
  · exact hybrid_of_covered _ _ _ plain3
  · exact hybrid_of_covered _ _ _ plain4
  · exact hybrid_of_covered _ _ _ plain5
  · exact hybrid_of_covered _ _ _ plain6
  · exact hybrid_of_covered _ _ _ plain7
  · exact hybrid_of_covered _ _ _ plain8
  · exact hybrid_of_covered _ _ _ plain9
  · exact hybrid_of_covered _ _ _ plain10
  · exact hybrid_of_covered _ _ _ plain11
  · exact hybrid_of_covered _ _ _ plain12
  · exact hybrid_of_covered _ _ _ plain13
  · exact hybrid_of_covered _ _ _ plain14
  · exact hybrid_of_covered _ _ _ plain15
  · exact hybrid_of_covered _ _ _ plain16
  · exact hybrid_of_covered _ _ _ plain17
  · exact hybrid_of_covered _ _ _ plain18
  · exact hybrid_of_covered _ _ _ plain19
  · exact hybrid_of_covered _ _ _ plain20
  · exact hybrid_of_covered _ _ _ plain21
  · exact hybrid_of_covered _ _ _ plain22
  · exact hybrid_of_covered _ _ _ plain23
  · exact hybrid_of_covered _ _ _ plain24
  · exact page25.verified 25 9 2 (by decide) numeric25 residual25
  · exact hybrid_of_covered _ _ _ plain26
  · exact hybrid_of_covered _ _ _ plain27
  · exact hybrid_of_covered _ _ _ plain28
  · exact hybrid_of_covered _ _ _ plain29
  · exact hybrid_of_covered _ _ _ plain30
  · exact hybrid_of_covered _ _ _ plain31
  · exact hybrid_of_covered _ _ _ plain32
  · exact hybrid_of_covered _ _ _ plain33
  · exact hybrid_of_covered _ _ _ plain34
  · exact hybrid_of_covered _ _ _ plain35
  · exact hybrid_of_covered _ _ _ plain36
  · exact hybrid_of_covered _ _ _ plain37
  · exact hybrid_of_covered _ _ _ plain38
  · exact hybrid_of_covered _ _ _ plain39
  · exact hybrid_of_covered _ _ _ plain40
  · exact hybrid_of_covered _ _ _ plain41
  · exact hybrid_of_covered _ _ _ plain42
  · exact hybrid_of_covered _ _ _ plain43
  · exact hybrid_of_covered _ _ _ plain44
  · exact hybrid_of_covered _ _ _ plain45
  · exact hybrid_of_covered _ _ _ plain46
  · exact hybrid_of_covered _ _ _ plain47
  · exact hybrid_of_covered _ _ _ plain48
  · exact hybrid_of_covered _ _ _ plain49
  · exact hybrid_of_covered _ _ _ plain50
  · exact page51.verified 51 8 3 (by decide) numeric51 residual51
  · exact page52.verified 52 8 3 (by decide) numeric52 residual52
  · exact hybrid_of_covered _ _ _ plain53
  · exact page54.verified 54 8 3 (by decide) numeric54 residual54
  · exact page55.verified 55 8 3 (by decide) numeric55 residual55
  · exact hybrid_of_covered _ _ _ plain56
  · exact page57.verified 57 8 3 (by decide) numeric57 residual57
  · exact page58.verified 58 8 3 (by decide) numeric58 residual58
  · exact page59.verified 59 8 3 (by decide) numeric59 residual59
  · exact page60.verified 60 8 3 (by decide) numeric60 residual60
  · exact page61.verified 61 8 3 (by decide) numeric61 residual61
  · exact hybrid_of_covered _ _ _ plain62
  · exact hybrid_of_covered _ _ _ plain63
  · exact page64.verified 64 8 3 (by decide) numeric64 residual64
  · exact page65.verified 65 8 3 (by decide) numeric65 residual65

theorem proper (p : FourSubspaces.Index) (small : p.val < 66) :
    hybrid (prices false) p (other p) = true := atIndex ⟨p.val,small⟩

end Levine.RankSeven.Two
