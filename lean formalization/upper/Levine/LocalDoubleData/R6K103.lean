import Levine.LocalDoubleData.R6K103Parts.Valid
import Levine.LocalDoubleData.R6K103Parts.RowsComplete

namespace Levine.LocalDoubleCut.R6K103
open SpaceCensus SpaceCensus.CensusTable
open Parts
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem result : PhysicalChartRanks.Checked (Archive.basis 6 103) := by
  apply Fast.checked_of_trimmed Fast.agrees_six (Archive.dims6 103 (by decide) (by decide)) (by decide)
    (show conditions 6 218=true by kernel_check_true) MarkedCutTable.all_words cert path [0, 3] (Fast.data_of_precheck cert valid)
  intro a
  simpa only [atRow, Fin.ofNat, Nat.mod_eq_of_lt a.isLt, Fin.eta] using allRows a.val (Nat.zero_le _) a.isLt


end Levine.LocalDoubleCut.R6K103
