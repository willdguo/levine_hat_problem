import Levine.BookPairDisposition
import Levine.BookPairLossEntry
import Levine.BookPairShapeChecks

namespace Levine.BookPair.Disposition

theorem low_of_rows (bag : Array LossEntry) (checked : bag.all LossEntry.valid=true)
    {p : Fin 108} (eq : bag.map LossEntry.index=negatives p) (j : Fin 8371) (mem : j∈negatives p) :
    (catalogue j).Low := by
  rw [←eq] at mem
  obtain ⟨r,hr,rfl⟩ := Array.mem_map.mp mem
  exact r.low (shape_valid _) (shape_valid _) (Array.all_eq_true'.mp checked _ hr)

end Levine.BookPair.Disposition
