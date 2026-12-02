import Levine.Quotient.CensusTable

/-! One orbit witness uses eleven bits for the free word, fifteen bits for
the change of coordinates, and thirteen bits for the target row number. -/

namespace Levine.SpaceCensus.Archive

structure PackedWitnessRow where
  members : ℕ
  count : ℕ
  data : ℕ

def PackedWitnessRow.expand (r : PackedWitnessRow) : CensusTable.RowWitnesses :=
  ⟨r.members,(List.range r.count).map (fun i => (r.data >>> (39*i)) % (2^39))⟩

end Levine.SpaceCensus.Archive
