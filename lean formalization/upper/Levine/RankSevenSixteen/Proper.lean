import Levine.RankSevenSixteen.Numeric29
import Levine.RankSevenSixteen.Residual29
import Levine.RankSevenSixteen.Numeric30
import Levine.RankSevenSixteen.Residual30
import Levine.RankSevenSixteen.Numeric31
import Levine.RankSevenSixteen.Residual31
import Levine.RankSevenSixteen.Numeric32
import Levine.RankSevenSixteen.Residual32
import Levine.RankSevenSixteen.Numeric37
import Levine.RankSevenSixteen.Residual37
import Levine.RankSevenSixteen.Numeric42
import Levine.RankSevenSixteen.Residual42
import Levine.RankSevenSixteen.Numeric48
import Levine.RankSevenSixteen.Residual48
import Levine.RankSevenSixteen.Numeric53
import Levine.RankSevenSixteen.Residual53
import Levine.RankSevenSixteen.Numeric54
import Levine.RankSevenSixteen.Residual54
import Levine.RankSevenSixteen.Numeric55
import Levine.RankSevenSixteen.Residual55
import Levine.RankSevenSixteen.Numeric56
import Levine.RankSevenSixteen.Residual56
import Levine.RankSevenSixteen.Numeric59
import Levine.RankSevenSixteen.Residual59
import Levine.RankSevenSixteen.Numeric60
import Levine.RankSevenSixteen.Residual60
import Levine.RankSevenSixteen.Numeric65
import Levine.RankSevenSixteen.Residual65
import Levine.RankSevenSixteen.Route
import Levine.RankSevenSixteen.Plain

namespace Levine.RankSeven.Sixteen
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
  · exact hybrid_of_covered _ _ _ plain25
  · exact hybrid_of_covered _ _ _ plain26
  · exact hybrid_of_covered _ _ _ plain27
  · exact hybrid_of_covered _ _ _ plain28
  · exact page29.verified 29 9 2 (by decide) numeric29 residual29
  · exact page30.verified 30 9 2 (by decide) numeric30 residual30
  · exact page31.verified 31 9 2 (by decide) numeric31 residual31
  · exact page32.verified 32 9 2 (by decide) numeric32 residual32
  · exact hybrid_of_covered _ _ _ plain33
  · exact hybrid_of_covered _ _ _ plain34
  · exact hybrid_of_covered _ _ _ plain35
  · exact hybrid_of_covered _ _ _ plain36
  · exact page37.verified 37 9 2 (by decide) numeric37 residual37
  · exact hybrid_of_covered _ _ _ plain38
  · exact hybrid_of_covered _ _ _ plain39
  · exact hybrid_of_covered _ _ _ plain40
  · exact hybrid_of_covered _ _ _ plain41
  · exact page42.verified 42 9 2 (by decide) numeric42 residual42
  · exact hybrid_of_covered _ _ _ plain43
  · exact hybrid_of_covered _ _ _ plain44
  · exact hybrid_of_covered _ _ _ plain45
  · exact hybrid_of_covered _ _ _ plain46
  · exact hybrid_of_covered _ _ _ plain47
  · exact page48.verified 48 9 2 (by decide) numeric48 residual48
  · exact hybrid_of_covered _ _ _ plain49
  · exact hybrid_of_covered _ _ _ plain50
  · exact hybrid_of_covered _ _ _ plain51
  · exact hybrid_of_covered _ _ _ plain52
  · exact page53.verified 53 8 3 (by decide) numeric53 residual53
  · exact page54.verified 54 8 3 (by decide) numeric54 residual54
  · exact page55.verified 55 8 3 (by decide) numeric55 residual55
  · exact page56.verified 56 8 3 (by decide) numeric56 residual56
  · exact hybrid_of_covered _ _ _ plain57
  · exact hybrid_of_covered _ _ _ plain58
  · exact page59.verified 59 8 3 (by decide) numeric59 residual59
  · exact page60.verified 60 8 3 (by decide) numeric60 residual60
  · exact hybrid_of_covered _ _ _ plain61
  · exact hybrid_of_covered _ _ _ plain62
  · exact hybrid_of_covered _ _ _ plain63
  · exact hybrid_of_covered _ _ _ plain64
  · exact page65.verified 65 8 3 (by decide) numeric65 residual65

theorem proper (p : FourSubspaces.Index) (small : p.val < 66) :
    hybrid (prices false) p (other p) = true := atIndex ⟨p.val,small⟩

end Levine.RankSeven.Sixteen
