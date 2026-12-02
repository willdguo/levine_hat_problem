import Levine.Quotient.Archive.MapsVerified
import Levine.Quotient.Archive.Cover1
import Levine.Quotient.Archive.Rows1Verified
import Levine.Quotient.Archive.Dims2

namespace Levine.SpaceCensus.Archive

/-- Every admissible quotient subspace of dimension 2 is a coordinate
change of one of the 130 published representatives. -/
theorem cover2 : Covers 2 ((roster 2).map decode) :=
  descend 1 cover1 group_checked checked1 dims2

end Levine.SpaceCensus.Archive
