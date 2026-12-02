import Levine.Quotient.Archive.Checks.rows6_0
import Levine.Quotient.Archive.Checks.rows6_320
import Levine.Quotient.Archive.Checks.rows6_640

namespace Levine.SpaceCensus.Archive

open CensusTable

theorem checked6 : Holds (rowTest 6) 0 (count 6) :=
  (join rows6_0 (join rows6_320 rows6_640))

end Levine.SpaceCensus.Archive
