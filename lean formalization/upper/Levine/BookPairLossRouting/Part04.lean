import Levine.BookPairLossRouting.Common
import Levine.BookPairLossChecks.Part040
import Levine.BookPairLossChecks.Part041
import Levine.BookPairLossChecks.Part042
import Levine.BookPairLossChecks.Part043
import Levine.BookPairLossChecks.Part044
import Levine.BookPairLossChecks.Part045
import Levine.BookPairLossChecks.Part046
import Levine.BookPairLossChecks.Part047
import Levine.BookPairLossChecks.Part048
import Levine.BookPairLossChecks.Part049

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

theorem neg040 (j : Fin 8371) (h : j∈negatives 40) : (catalogue j).Low :=
  low_of_rows LossChecks.Part040.rows LossChecks.Part040.checked (by decide +kernel) j h

theorem neg041 (j : Fin 8371) (h : j∈negatives 41) : (catalogue j).Low :=
  low_of_rows LossChecks.Part041.rows LossChecks.Part041.checked (by decide +kernel) j h

theorem neg042 (j : Fin 8371) (h : j∈negatives 42) : (catalogue j).Low :=
  low_of_rows LossChecks.Part042.rows LossChecks.Part042.checked (by decide +kernel) j h

theorem neg043 (j : Fin 8371) (h : j∈negatives 43) : (catalogue j).Low :=
  low_of_rows LossChecks.Part043.rows LossChecks.Part043.checked (by decide +kernel) j h

theorem neg044 (j : Fin 8371) (h : j∈negatives 44) : (catalogue j).Low :=
  low_of_rows LossChecks.Part044.rows LossChecks.Part044.checked (by decide +kernel) j h

theorem neg045 (j : Fin 8371) (h : j∈negatives 45) : (catalogue j).Low :=
  low_of_rows LossChecks.Part045.rows LossChecks.Part045.checked (by decide +kernel) j h

theorem neg046 (j : Fin 8371) (h : j∈negatives 46) : (catalogue j).Low :=
  low_of_rows LossChecks.Part046.rows LossChecks.Part046.checked (by decide +kernel) j h

theorem neg047 (j : Fin 8371) (h : j∈negatives 47) : (catalogue j).Low :=
  low_of_rows LossChecks.Part047.rows LossChecks.Part047.checked (by decide +kernel) j h

theorem neg048 (j : Fin 8371) (h : j∈negatives 48) : (catalogue j).Low :=
  low_of_rows LossChecks.Part048.rows LossChecks.Part048.checked (by decide +kernel) j h

theorem neg049 (j : Fin 8371) (h : j∈negatives 49) : (catalogue j).Low :=
  low_of_rows LossChecks.Part049.rows LossChecks.Part049.checked (by decide +kernel) j h

end Levine.BookPair.Disposition
