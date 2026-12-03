import Levine.BookPairLossRouting.Common
import Levine.BookPairLossChecks.Part020
import Levine.BookPairLossChecks.Part021
import Levine.BookPairLossChecks.Part022
import Levine.BookPairLossChecks.Part023
import Levine.BookPairLossChecks.Part024
import Levine.BookPairLossChecks.Part025
import Levine.BookPairLossChecks.Part026
import Levine.BookPairLossChecks.Part027
import Levine.BookPairLossChecks.Part028
import Levine.BookPairLossChecks.Part029

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

theorem neg020 (j : Fin 8371) (h : j∈negatives 20) : (catalogue j).Low :=
  low_of_rows LossChecks.Part020.rows LossChecks.Part020.checked (by decide +kernel) j h

theorem neg021 (j : Fin 8371) (h : j∈negatives 21) : (catalogue j).Low :=
  low_of_rows LossChecks.Part021.rows LossChecks.Part021.checked (by decide +kernel) j h

theorem neg022 (j : Fin 8371) (h : j∈negatives 22) : (catalogue j).Low :=
  low_of_rows LossChecks.Part022.rows LossChecks.Part022.checked (by decide +kernel) j h

theorem neg023 (j : Fin 8371) (h : j∈negatives 23) : (catalogue j).Low :=
  low_of_rows LossChecks.Part023.rows LossChecks.Part023.checked (by decide +kernel) j h

theorem neg024 (j : Fin 8371) (h : j∈negatives 24) : (catalogue j).Low :=
  low_of_rows LossChecks.Part024.rows LossChecks.Part024.checked (by decide +kernel) j h

theorem neg025 (j : Fin 8371) (h : j∈negatives 25) : (catalogue j).Low :=
  low_of_rows LossChecks.Part025.rows LossChecks.Part025.checked (by decide +kernel) j h

theorem neg026 (j : Fin 8371) (h : j∈negatives 26) : (catalogue j).Low :=
  low_of_rows LossChecks.Part026.rows LossChecks.Part026.checked (by decide +kernel) j h

theorem neg027 (j : Fin 8371) (h : j∈negatives 27) : (catalogue j).Low :=
  low_of_rows LossChecks.Part027.rows LossChecks.Part027.checked (by decide +kernel) j h

theorem neg028 (j : Fin 8371) (h : j∈negatives 28) : (catalogue j).Low :=
  low_of_rows LossChecks.Part028.rows LossChecks.Part028.checked (by decide +kernel) j h

theorem neg029 (j : Fin 8371) (h : j∈negatives 29) : (catalogue j).Low :=
  low_of_rows LossChecks.Part029.rows LossChecks.Part029.checked (by decide +kernel) j h

end Levine.BookPair.Disposition
