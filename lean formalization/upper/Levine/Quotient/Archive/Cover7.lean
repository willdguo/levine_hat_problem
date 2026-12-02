import Levine.Quotient.Archive.MapsVerified
import Levine.Quotient.Archive.Cover6
import Levine.Quotient.Archive.Rows6Verified
import Levine.Quotient.Archive.Dims7

namespace Levine.SpaceCensus.Archive

/-- Every admissible quotient subspace of dimension 7 is a coordinate
change of one of the 37 published representatives. -/
theorem cover7 : Covers 7 ((roster 7).map decode) :=
  descend 6 cover6 group_checked checked6 dims7

end Levine.SpaceCensus.Archive
