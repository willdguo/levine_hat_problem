import Levine.Quotient.Archive.MapsVerified
import Levine.Quotient.Archive.Cover5
import Levine.Quotient.Archive.Rows5Verified
import Levine.Quotient.Archive.Dims6

namespace Levine.SpaceCensus.Archive

/-- Every admissible quotient subspace of dimension 6 is a coordinate
change of one of the 648 published representatives. -/
theorem cover6 : Covers 6 ((roster 6).map decode) :=
  descend 5 cover5 group_checked checked5 dims6

end Levine.SpaceCensus.Archive
