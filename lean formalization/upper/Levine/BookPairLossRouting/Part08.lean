import Levine.BookPairLossChecks.Part089
import Levine.BookPairLossRouting.Common

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

theorem neg080 (j : Fin 8371) (h : j∈negatives 80) : (catalogue j).Low :=
  low_of_rows LossChecks.Part080.rows LossChecks.Part080.checked (by decide +kernel) j h

theorem neg081 (j : Fin 8371) (h : j∈negatives 81) : (catalogue j).Low :=
  low_of_rows LossChecks.Part081.rows LossChecks.Part081.checked (by decide +kernel) j h

theorem neg082 (j : Fin 8371) (h : j∈negatives 82) : (catalogue j).Low :=
  low_of_rows LossChecks.Part082.rows LossChecks.Part082.checked (by decide +kernel) j h

theorem neg083 (j : Fin 8371) (h : j∈negatives 83) : (catalogue j).Low :=
  low_of_rows LossChecks.Part083.rows LossChecks.Part083.checked (by decide +kernel) j h

theorem neg084 (j : Fin 8371) (h : j∈negatives 84) : (catalogue j).Low :=
  low_of_rows LossChecks.Part084.rows LossChecks.Part084.checked (by decide +kernel) j h

theorem neg085 (j : Fin 8371) (h : j∈negatives 85) : (catalogue j).Low :=
  low_of_rows LossChecks.Part085.rows LossChecks.Part085.checked (by decide +kernel) j h

theorem neg086 (j : Fin 8371) (h : j∈negatives 86) : (catalogue j).Low :=
  low_of_rows LossChecks.Part086.rows LossChecks.Part086.checked (by decide +kernel) j h

theorem neg087 (j : Fin 8371) (h : j∈negatives 87) : (catalogue j).Low :=
  low_of_rows LossChecks.Part087.rows LossChecks.Part087.checked (by decide +kernel) j h

theorem neg088 (j : Fin 8371) (h : j∈negatives 88) : (catalogue j).Low :=
  low_of_rows LossChecks.Part088.rows LossChecks.Part088.checked (by decide +kernel) j h

theorem neg089 (j : Fin 8371) (h : j∈negatives 89) : (catalogue j).Low :=
  low_of_rows LossChecks.Part089.rows LossChecks.Part089.checked (by decide +kernel) j h

end Levine.BookPair.Disposition
