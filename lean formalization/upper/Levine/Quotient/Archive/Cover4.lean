import Levine.Quotient.Archive.MapsVerified
import Levine.Quotient.Archive.Cover3
import Levine.Quotient.Archive.Rows3Verified
import Levine.Quotient.Archive.Dims4

namespace Levine.SpaceCensus.Archive

/-- Every admissible quotient subspace of dimension 4 is a coordinate
change of one of the 5,952 published representatives. -/
theorem cover4 : Covers 4 ((roster 4).map decode) :=
  descend 3 cover3 group_checked checked3 dims4

end Levine.SpaceCensus.Archive
