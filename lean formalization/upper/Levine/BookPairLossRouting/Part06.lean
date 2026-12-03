import Levine.BookPairLossChecks.Part069
import Levine.BookPairLossRouting.Common

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

theorem neg060 (j : Fin 8371) (h : j∈negatives 60) : (catalogue j).Low :=
  low_of_rows LossChecks.Part060.rows LossChecks.Part060.checked (by decide +kernel) j h

theorem neg061 (j : Fin 8371) (h : j∈negatives 61) : (catalogue j).Low :=
  low_of_rows LossChecks.Part061.rows LossChecks.Part061.checked (by decide +kernel) j h

theorem neg062 (j : Fin 8371) (h : j∈negatives 62) : (catalogue j).Low :=
  low_of_rows LossChecks.Part062.rows LossChecks.Part062.checked (by decide +kernel) j h

theorem neg063 (j : Fin 8371) (h : j∈negatives 63) : (catalogue j).Low :=
  low_of_rows LossChecks.Part063.rows LossChecks.Part063.checked (by decide +kernel) j h

theorem neg064 (j : Fin 8371) (h : j∈negatives 64) : (catalogue j).Low :=
  low_of_rows LossChecks.Part064.rows LossChecks.Part064.checked (by decide +kernel) j h

theorem neg065 (j : Fin 8371) (h : j∈negatives 65) : (catalogue j).Low :=
  low_of_rows LossChecks.Part065.rows LossChecks.Part065.checked (by decide +kernel) j h

theorem neg066 (j : Fin 8371) (h : j∈negatives 66) : (catalogue j).Low :=
  low_of_rows LossChecks.Part066.rows LossChecks.Part066.checked (by decide +kernel) j h

theorem neg067 (j : Fin 8371) (h : j∈negatives 67) : (catalogue j).Low :=
  low_of_rows LossChecks.Part067.rows LossChecks.Part067.checked (by decide +kernel) j h

theorem neg068 (j : Fin 8371) (h : j∈negatives 68) : (catalogue j).Low :=
  low_of_rows LossChecks.Part068.rows LossChecks.Part068.checked (by decide +kernel) j h

theorem neg069 (j : Fin 8371) (h : j∈negatives 69) : (catalogue j).Low :=
  low_of_rows LossChecks.Part069.rows LossChecks.Part069.checked (by decide +kernel) j h

end Levine.BookPair.Disposition
