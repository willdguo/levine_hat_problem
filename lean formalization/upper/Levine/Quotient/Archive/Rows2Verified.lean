import Levine.Quotient.Archive.Checks.rows2_0
import Levine.Quotient.Archive.Checks.rows2_64
import Levine.Quotient.Archive.Checks.rows2_128

namespace Levine.SpaceCensus.Archive

open CensusTable

theorem checked2 : Holds (rowTest 2) 0 (count 2) :=
  (join rows2_0 (join rows2_64 rows2_128))

end Levine.SpaceCensus.Archive
