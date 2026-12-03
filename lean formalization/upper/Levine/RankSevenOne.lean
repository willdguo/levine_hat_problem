import Levine.RankSevenOneAxes
import Levine.RankSevenFrozenBudget
import Levine.RankSevenData.R01M03
import Levine.RankSevenData.R01M05
import Levine.RankSevenData.R01M06
import Levine.RankSevenData.R01M09
import Levine.RankSevenData.R01M10
import Levine.RankSevenData.R01M12

/-! Two equal axis edges freeze one of six possible frequencies. Doubling the
exterior edge whose label is that frequency pays every four-bit
syndrome image at once. -/

namespace Levine.RankSeven.OneCore

open Anchor Quotient CutSpace QuotientBridge SpaceCensus Finset Frozen
open scoped BigOperators Classical

set_option maxHeartbeats 6000000
set_option maxRecDepth 32768

def marked (t : Fin 6) : Fin 16→ℤ := ![Data.R01M03.upper,Data.R01M05.upper,Data.R01M06.upper,Data.R01M09.upper,Data.R01M10.upper,Data.R01M12.upper] t

def fixed (t : Fin 6) : Fin 16→ℤ := ![Data.R01M03.fixed,Data.R01M05.fixed,Data.R01M06.fixed,Data.R01M09.fixed,Data.R01M10.fixed,Data.R01M12.fixed] t

private theorem marked_verified (t : Fin 6) : Spectrum.capVerified (price 1 (tag t)) (marked t) := by
  fin_cases t
  · exact Data.R01M03.certificate
  · exact Data.R01M05.certificate
  · exact Data.R01M06.certificate
  · exact Data.R01M09.certificate
  · exact Data.R01M10.certificate
  · exact Data.R01M12.certificate

private theorem marked_fixed (t : Fin 6) : coefficient (price 1 (tag t)) (axis (tag t))≤fixed t (tag t) := by
  fin_cases t
  · exact Data.R01M03.point_bound _
  · exact Data.R01M05.point_bound _
  · exact Data.R01M06.point_bound _
  · exact Data.R01M09.point_bound _
  · exact Data.R01M10.point_bound _
  · exact Data.R01M12.point_bound _

private theorem tested : ∀ t : Fin 6,
    5*(∑ w : Fin 16,total (tag t) (fixed t (tag t)) (marked t) w)≤BitScores.threshold (tag t)*2048 := by decide +kernel

theorem row_one {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 1)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  obtain ⟨t,ht⟩ := axis_present d image
  exact ⟨_,pay_all d 1 (tag t) (tag t) image (axis (tag t)) (syndrome_axis _) ht _ _
    (marked_verified t) (marked_fixed t) (tested t)⟩

end Levine.RankSeven.OneCore
