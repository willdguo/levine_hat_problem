import Levine.LocalDoubleCut
import Levine.SingleCutMatrix6

namespace Levine.LocalDoubleCut

set_option maxRecDepth 65536 in
def six : Geometry 6 where
  normal := SingleCutMatrix6.normal
  columns := SingleCutMatrix6.columns
  zero := SingleCutMatrix6.zero
  includesZero := by decide +kernel
  third := TwoCutTotals.normal_sum SingleCutMatrix6.row SingleCutMatrix6.stripes
  matrix := SingleCutMatrix6.matrix
  entries := SingleCutMatrix6.entries

end Levine.LocalDoubleCut
