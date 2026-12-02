import Levine.FiveHatCompatibility
import Levine.FiveHatPairRows

/-! Apply the merged-pair certificates to two high, actual finite-game
exteriors. The common strategy reads all its hats. The six-slot input
has an independent dummy bit whenever the two fifth hats coincide. -/

namespace Levine.FiveHats.Joint

open Anchor CutSpace FiniteGame Finset
open Distinct (Label)
open Exclusions (Slot)
open scoped BigOperators Classical

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {s t : Bool}

/-- For two registered, high cycle graphs, the normalized first view
and an arbitrary physical second view agree on their fifth hat, all
projected prescriptions, and the entire unordered cell partition. -/
theorem physical_pair (A : CycleChart hn g T y s) (B : CycleChart hn g T z t)
    (hT : Maximizes (halfRange hn g) T) (hy : 16/5 < exterior (halfRange hn g) T y)
    (hz : 16/5 < exterior (halfRange hn g) T z)
    (frame : Fin 3 → Three) (p q : Head → Head) (rev : Bool) (shift : Fin 8)
    (b c : Old.Base) (fresh : Bool) (layout : Layout n)
    (hbase : viewOfChange s A.change frame p rev shift = Old.base b) (hc : t = Old.chart c)
    (valid : Old.Valid (Old.anchor c) (viewOfChange t B.change frame q rev shift).basis)
    (bij : Function.Bijective q)
    (arrows : Old.SameArrows (viewOfChange t B.change frame q rev shift) (Old.base b))
    (firstHats : ∀ i, layout.site ((Old.base b).place false i) = some (A.hats i))
    (secondHats : ∀ i, layout.site ((viewOfChange t B.change frame q rev shift).place fresh i) = some (B.hats i)) :
    (Pair.mk (Old.base b) (viewOfChange t B.change frame q rev shift) fresh).Aligned := by
  let d := viewOfChange t B.change frame q rev shift
  apply compatible_physical_seeds b c d fresh hc valid bij arrows
    (fun x h => g (layout.sample rev x h)) (siteCode A.change (extend T y)) (siteCode B.change (extend T z))
  · intro l
    rw [← hbase]
    exact same_old_from_changes T y z A.change B.change frame shift s t p q rev rev l
  · intro side cut
    cases side
    · rw [← hbase]
      exact row_in_layout A hT hy frame p rev shift layout false (by simpa only [hbase] using firstHats) cut
    · exact row_in_layout B hT hz frame q rev shift layout fresh secondHats cut

end Levine.FiveHats.Joint
