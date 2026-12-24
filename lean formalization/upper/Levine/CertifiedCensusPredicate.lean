import Levine.IncidenceCensusPredicate
import Levine.RankSevenRowIndices

namespace Levine.CertifiedCensus
open SpaceCensus PhysicalChartRanks

def seven (k : ℕ) := RankSeven.PhysicalRows.rows.any (fun a => a.val==k)

def beforeIncidence (r k : ℕ) := r != 2 && PhysicalCuts.remaining r k && (r != 7 || !seven k)

def unresolvedSevenCount :=
  ((List.finRange 37).filter fun k => !RankSeven.PhysicalRows.rows.contains k).length

def remaining (r k : ℕ) := r != 2 && IncidenceCensus.remaining r k && (r != 7 || !seven k)

def Required : Prop := ∀ r,3 ≤ r → r ≤ 7 → ∀ k : Fin (Archive.count r),
  remaining r k.val=true → Checked (Archive.basis r k.val)

end Levine.CertifiedCensus
