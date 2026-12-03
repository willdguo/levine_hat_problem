import Levine.BookPairLossChecks.Part107
import Levine.BookPairLossRouting.Common

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

theorem neg100 (j : Fin 8371) (h : j∈negatives 100) : (catalogue j).Low :=
  low_of_rows LossChecks.Part100.rows LossChecks.Part100.checked (by decide +kernel) j h

theorem neg101 (j : Fin 8371) (h : j∈negatives 101) : (catalogue j).Low :=
  low_of_rows LossChecks.Part101.rows LossChecks.Part101.checked (by decide +kernel) j h

theorem neg102 (j : Fin 8371) (h : j∈negatives 102) : (catalogue j).Low :=
  low_of_rows LossChecks.Part102.rows LossChecks.Part102.checked (by decide +kernel) j h

theorem neg103 (j : Fin 8371) (h : j∈negatives 103) : (catalogue j).Low :=
  low_of_rows LossChecks.Part103.rows LossChecks.Part103.checked (by decide +kernel) j h

theorem neg104 (j : Fin 8371) (h : j∈negatives 104) : (catalogue j).Low :=
  low_of_rows LossChecks.Part104.rows LossChecks.Part104.checked (by decide +kernel) j h

theorem neg105 (j : Fin 8371) (h : j∈negatives 105) : (catalogue j).Low :=
  low_of_rows LossChecks.Part105.rows LossChecks.Part105.checked (by decide +kernel) j h

theorem neg106 (j : Fin 8371) (h : j∈negatives 106) : (catalogue j).Low :=
  low_of_rows LossChecks.Part106.rows LossChecks.Part106.checked (by decide +kernel) j h

theorem neg107 (j : Fin 8371) (h : j∈negatives 107) : (catalogue j).Low :=
  low_of_rows LossChecks.Part107.rows LossChecks.Part107.checked (by decide +kernel) j h

end Levine.BookPair.Disposition
