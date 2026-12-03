import Levine.Quotient.Archive.Cover2

namespace Levine.RankTwoData

open SpaceCensus

/-- The 130 published two-dimensional basis representatives in their archive order. -/
def bases : List Basis := Archive.roster 2

/-- Every admissible two-dimensional quotient subspace is a coordinate
change of one of the published 130 representatives. -/
theorem cover : Covers 2 (bases.map decode) := Archive.cover2

end Levine.RankTwoData
