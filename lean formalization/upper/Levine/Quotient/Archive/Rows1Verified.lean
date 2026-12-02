import Levine.Quotient.Archive.Checks.rows1_0

namespace Levine.SpaceCensus.Archive

open CensusTable

theorem checked1 : Holds (rowTest 1) 0 (count 1) :=
  rows1_0

end Levine.SpaceCensus.Archive
