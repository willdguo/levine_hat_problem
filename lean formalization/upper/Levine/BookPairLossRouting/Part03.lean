import Levine.BookPairLossRouting.Common
import Levine.BookPairLossChecks.Part030
import Levine.BookPairLossChecks.Part031
import Levine.BookPairLossChecks.Part032
import Levine.BookPairLossChecks.Part033
import Levine.BookPairLossChecks.Part034
import Levine.BookPairLossChecks.Part035
import Levine.BookPairLossChecks.Part036
import Levine.BookPairLossChecks.Part037
import Levine.BookPairLossChecks.Part038
import Levine.BookPairLossChecks.Part039

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

theorem neg030 (j : Fin 8371) (h : j∈negatives 30) : (catalogue j).Low :=
  low_of_rows LossChecks.Part030.rows LossChecks.Part030.checked (by decide +kernel) j h

theorem neg031 (j : Fin 8371) (h : j∈negatives 31) : (catalogue j).Low :=
  low_of_rows LossChecks.Part031.rows LossChecks.Part031.checked (by decide +kernel) j h

theorem neg032 (j : Fin 8371) (h : j∈negatives 32) : (catalogue j).Low :=
  low_of_rows LossChecks.Part032.rows LossChecks.Part032.checked (by decide +kernel) j h

theorem neg033 (j : Fin 8371) (h : j∈negatives 33) : (catalogue j).Low :=
  low_of_rows LossChecks.Part033.rows LossChecks.Part033.checked (by decide +kernel) j h

theorem neg034 (j : Fin 8371) (h : j∈negatives 34) : (catalogue j).Low :=
  low_of_rows LossChecks.Part034.rows LossChecks.Part034.checked (by decide +kernel) j h

theorem neg035 (j : Fin 8371) (h : j∈negatives 35) : (catalogue j).Low :=
  low_of_rows LossChecks.Part035.rows LossChecks.Part035.checked (by decide +kernel) j h

theorem neg036 (j : Fin 8371) (h : j∈negatives 36) : (catalogue j).Low :=
  low_of_rows LossChecks.Part036.rows LossChecks.Part036.checked (by decide +kernel) j h

theorem neg037 (j : Fin 8371) (h : j∈negatives 37) : (catalogue j).Low :=
  low_of_rows LossChecks.Part037.rows LossChecks.Part037.checked (by decide +kernel) j h

theorem neg038 (j : Fin 8371) (h : j∈negatives 38) : (catalogue j).Low :=
  low_of_rows LossChecks.Part038.rows LossChecks.Part038.checked (by decide +kernel) j h

theorem neg039 (j : Fin 8371) (h : j∈negatives 39) : (catalogue j).Low :=
  low_of_rows LossChecks.Part039.rows LossChecks.Part039.checked (by decide +kernel) j h

end Levine.BookPair.Disposition
