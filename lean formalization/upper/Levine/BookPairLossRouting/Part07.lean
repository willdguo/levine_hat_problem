import Levine.BookPairLossChecks.Part079
import Levine.BookPairLossRouting.Common

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

theorem neg070 (j : Fin 8371) (h : j∈negatives 70) : (catalogue j).Low :=
  low_of_rows LossChecks.Part070.rows LossChecks.Part070.checked (by decide +kernel) j h

theorem neg071 (j : Fin 8371) (h : j∈negatives 71) : (catalogue j).Low :=
  low_of_rows LossChecks.Part071.rows LossChecks.Part071.checked (by decide +kernel) j h

theorem neg072 (j : Fin 8371) (h : j∈negatives 72) : (catalogue j).Low :=
  low_of_rows LossChecks.Part072.rows LossChecks.Part072.checked (by decide +kernel) j h

theorem neg073 (j : Fin 8371) (h : j∈negatives 73) : (catalogue j).Low :=
  low_of_rows LossChecks.Part073.rows LossChecks.Part073.checked (by decide +kernel) j h

theorem neg074 (j : Fin 8371) (h : j∈negatives 74) : (catalogue j).Low :=
  low_of_rows LossChecks.Part074.rows LossChecks.Part074.checked (by decide +kernel) j h

theorem neg075 (j : Fin 8371) (h : j∈negatives 75) : (catalogue j).Low :=
  low_of_rows LossChecks.Part075.rows LossChecks.Part075.checked (by decide +kernel) j h

theorem neg076 (j : Fin 8371) (h : j∈negatives 76) : (catalogue j).Low :=
  low_of_rows LossChecks.Part076.rows LossChecks.Part076.checked (by decide +kernel) j h

theorem neg077 (j : Fin 8371) (h : j∈negatives 77) : (catalogue j).Low :=
  low_of_rows LossChecks.Part077.rows LossChecks.Part077.checked (by decide +kernel) j h

theorem neg078 (j : Fin 8371) (h : j∈negatives 78) : (catalogue j).Low :=
  low_of_rows LossChecks.Part078.rows LossChecks.Part078.checked (by decide +kernel) j h

theorem neg079 (j : Fin 8371) (h : j∈negatives 79) : (catalogue j).Low :=
  low_of_rows LossChecks.Part079.rows LossChecks.Part079.checked (by decide +kernel) j h

end Levine.BookPair.Disposition
