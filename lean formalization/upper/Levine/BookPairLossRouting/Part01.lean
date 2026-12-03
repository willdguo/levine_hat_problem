import Levine.BookPairLossRouting.Common
import Levine.BookPairLossChecks.Part010
import Levine.BookPairLossChecks.Part011
import Levine.BookPairLossChecks.Part012
import Levine.BookPairLossChecks.Part013
import Levine.BookPairLossChecks.Part014
import Levine.BookPairLossChecks.Part015
import Levine.BookPairLossChecks.Part016
import Levine.BookPairLossChecks.Part017
import Levine.BookPairLossChecks.Part018
import Levine.BookPairLossChecks.Part019

namespace Levine.BookPair.Disposition
set_option maxRecDepth 65536
set_option maxHeartbeats 42000000

theorem neg010 (j : Fin 8371) (h : j∈negatives 10) : (catalogue j).Low :=
  low_of_rows LossChecks.Part010.rows LossChecks.Part010.checked (by decide +kernel) j h

theorem neg011 (j : Fin 8371) (h : j∈negatives 11) : (catalogue j).Low :=
  low_of_rows LossChecks.Part011.rows LossChecks.Part011.checked (by decide +kernel) j h

theorem neg012 (j : Fin 8371) (h : j∈negatives 12) : (catalogue j).Low :=
  low_of_rows LossChecks.Part012.rows LossChecks.Part012.checked (by decide +kernel) j h

theorem neg013 (j : Fin 8371) (h : j∈negatives 13) : (catalogue j).Low :=
  low_of_rows LossChecks.Part013.rows LossChecks.Part013.checked (by decide +kernel) j h

theorem neg014 (j : Fin 8371) (h : j∈negatives 14) : (catalogue j).Low :=
  low_of_rows LossChecks.Part014.rows LossChecks.Part014.checked (by decide +kernel) j h

theorem neg015 (j : Fin 8371) (h : j∈negatives 15) : (catalogue j).Low :=
  low_of_rows LossChecks.Part015.rows LossChecks.Part015.checked (by decide +kernel) j h

theorem neg016 (j : Fin 8371) (h : j∈negatives 16) : (catalogue j).Low :=
  low_of_rows LossChecks.Part016.rows LossChecks.Part016.checked (by decide +kernel) j h

theorem neg017 (j : Fin 8371) (h : j∈negatives 17) : (catalogue j).Low :=
  low_of_rows LossChecks.Part017.rows LossChecks.Part017.checked (by decide +kernel) j h

theorem neg018 (j : Fin 8371) (h : j∈negatives 18) : (catalogue j).Low :=
  low_of_rows LossChecks.Part018.rows LossChecks.Part018.checked (by decide +kernel) j h

theorem neg019 (j : Fin 8371) (h : j∈negatives 19) : (catalogue j).Low :=
  low_of_rows LossChecks.Part019.rows LossChecks.Part019.checked (by decide +kernel) j h

end Levine.BookPair.Disposition
