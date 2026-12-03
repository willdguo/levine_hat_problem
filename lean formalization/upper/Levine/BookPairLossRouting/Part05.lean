import Levine.BookPairLossRouting.Common
import Levine.BookPairLossChecks.Part050
import Levine.BookPairLossChecks.Part051
import Levine.BookPairLossChecks.Part052
import Levine.BookPairLossChecks.Part053
import Levine.BookPairLossChecks.Part054
import Levine.BookPairLossChecks.Part055
import Levine.BookPairLossChecks.Part056
import Levine.BookPairLossChecks.Part057
import Levine.BookPairLossChecks.Part058
import Levine.BookPairLossChecks.Part059

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

theorem neg050 (j : Fin 8371) (h : j∈negatives 50) : (catalogue j).Low :=
  low_of_rows LossChecks.Part050.rows LossChecks.Part050.checked (by decide +kernel) j h

theorem neg051 (j : Fin 8371) (h : j∈negatives 51) : (catalogue j).Low :=
  low_of_rows LossChecks.Part051.rows LossChecks.Part051.checked (by decide +kernel) j h

theorem neg052 (j : Fin 8371) (h : j∈negatives 52) : (catalogue j).Low :=
  low_of_rows LossChecks.Part052.rows LossChecks.Part052.checked (by decide +kernel) j h

theorem neg053 (j : Fin 8371) (h : j∈negatives 53) : (catalogue j).Low :=
  low_of_rows LossChecks.Part053.rows LossChecks.Part053.checked (by decide +kernel) j h

theorem neg054 (j : Fin 8371) (h : j∈negatives 54) : (catalogue j).Low :=
  low_of_rows LossChecks.Part054.rows LossChecks.Part054.checked (by decide +kernel) j h

theorem neg055 (j : Fin 8371) (h : j∈negatives 55) : (catalogue j).Low :=
  low_of_rows LossChecks.Part055.rows LossChecks.Part055.checked (by decide +kernel) j h

theorem neg056 (j : Fin 8371) (h : j∈negatives 56) : (catalogue j).Low :=
  low_of_rows LossChecks.Part056.rows LossChecks.Part056.checked (by decide +kernel) j h

theorem neg057 (j : Fin 8371) (h : j∈negatives 57) : (catalogue j).Low :=
  low_of_rows LossChecks.Part057.rows LossChecks.Part057.checked (by decide +kernel) j h

theorem neg058 (j : Fin 8371) (h : j∈negatives 58) : (catalogue j).Low :=
  low_of_rows LossChecks.Part058.rows LossChecks.Part058.checked (by decide +kernel) j h

theorem neg059 (j : Fin 8371) (h : j∈negatives 59) : (catalogue j).Low :=
  low_of_rows LossChecks.Part059.rows LossChecks.Part059.checked (by decide +kernel) j h

end Levine.BookPair.Disposition
