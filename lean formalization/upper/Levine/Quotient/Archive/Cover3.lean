import Levine.Quotient.Archive.MapsVerified
import Levine.Quotient.Archive.Cover2
import Levine.Quotient.Archive.Rows2Verified
import Levine.Quotient.Archive.Dims3

namespace Levine.SpaceCensus.Archive

/-- Every admissible quotient subspace of dimension 3 is a coordinate
change of one of the 1,522 published representatives. -/
theorem cover3 : Covers 3 ((roster 3).map decode) :=
  descend 2 cover2 group_checked checked2 dims3

end Levine.SpaceCensus.Archive
