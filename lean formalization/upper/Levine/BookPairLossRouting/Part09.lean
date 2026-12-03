import Levine.BookPairLossChecks.Part099
import Levine.BookPairLossRouting.Common

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

theorem neg090 (j : Fin 8371) (h : j∈negatives 90) : (catalogue j).Low :=
  low_of_rows LossChecks.Part090.rows LossChecks.Part090.checked (by decide +kernel) j h

theorem neg091 (j : Fin 8371) (h : j∈negatives 91) : (catalogue j).Low :=
  low_of_rows LossChecks.Part091.rows LossChecks.Part091.checked (by decide +kernel) j h

theorem neg092 (j : Fin 8371) (h : j∈negatives 92) : (catalogue j).Low :=
  low_of_rows LossChecks.Part092.rows LossChecks.Part092.checked (by decide +kernel) j h

theorem neg093 (j : Fin 8371) (h : j∈negatives 93) : (catalogue j).Low :=
  low_of_rows LossChecks.Part093.rows LossChecks.Part093.checked (by decide +kernel) j h

theorem neg094 (j : Fin 8371) (h : j∈negatives 94) : (catalogue j).Low :=
  low_of_rows LossChecks.Part094.rows LossChecks.Part094.checked (by decide +kernel) j h

theorem neg095 (j : Fin 8371) (h : j∈negatives 95) : (catalogue j).Low :=
  low_of_rows LossChecks.Part095.rows LossChecks.Part095.checked (by decide +kernel) j h

theorem neg096 (j : Fin 8371) (h : j∈negatives 96) : (catalogue j).Low :=
  low_of_rows LossChecks.Part096.rows LossChecks.Part096.checked (by decide +kernel) j h

theorem neg097 (j : Fin 8371) (h : j∈negatives 97) : (catalogue j).Low :=
  low_of_rows LossChecks.Part097.rows LossChecks.Part097.checked (by decide +kernel) j h

theorem neg098 (j : Fin 8371) (h : j∈negatives 98) : (catalogue j).Low :=
  low_of_rows LossChecks.Part098.rows LossChecks.Part098.checked (by decide +kernel) j h

theorem neg099 (j : Fin 8371) (h : j∈negatives 99) : (catalogue j).Low :=
  low_of_rows LossChecks.Part099.rows LossChecks.Part099.checked (by decide +kernel) j h

end Levine.BookPair.Disposition
