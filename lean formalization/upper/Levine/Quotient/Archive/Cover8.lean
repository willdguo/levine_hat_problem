import Levine.Quotient.Archive.MapsVerified
import Levine.Quotient.Archive.Cover7
import Levine.Quotient.Archive.Rows7Verified
import Levine.Quotient.Archive.Dims8

namespace Levine.SpaceCensus.Archive

/-- Every admissible quotient subspace of dimension 8 is a coordinate
change of one of the 1 published representatives. -/
theorem cover8 : Covers 8 ((roster 8).map decode) :=
  descend 7 cover7 group_checked checked7 dims8

end Levine.SpaceCensus.Archive
