import Levine.Quotient.Archive.MapsVerified
import Levine.Quotient.Archive.Cover4
import Levine.Quotient.Archive.Rows4Verified
import Levine.Quotient.Archive.Dims5

namespace Levine.SpaceCensus.Archive

/-- Every admissible quotient subspace of dimension 5 is a coordinate
change of one of the 4,349 published representatives. -/
theorem cover5 : Covers 5 ((roster 5).map decode) :=
  descend 4 cover4 group_checked checked4 dims5

end Levine.SpaceCensus.Archive
