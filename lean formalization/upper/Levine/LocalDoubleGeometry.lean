import Levine.LocalDoubleCut
import Levine.SingleCutMatrix4
import Levine.SingleCutMatrix5

namespace Levine.LocalDoubleCut
open PhysicalCutMasks
open private stripe_rows from Levine.SingleCutMatrix4Data

def four : Geometry 4 where
  normal := SingleCutMatrix4.normal
  columns := SingleCutMatrix4.columns
  zero := SingleCutMatrix4.zero
  includesZero := by decide +kernel
  third := TwoCutTotals.normal_sum SingleCutMatrix4.row stripe_rows
  matrix := SingleCutMatrix4.matrix
  entries := SingleCutMatrix4.entries

end Levine.LocalDoubleCut
namespace Levine.LocalDoubleCut
open private stripe_rows from Levine.SingleCutMatrix5Data

set_option maxRecDepth 65536 in
def five : Geometry 5 where
  normal := SingleCutMatrix5.normal
  columns := SingleCutMatrix5.columns
  zero := SingleCutMatrix5.zero
  includesZero := by decide +kernel
  third := TwoCutTotals.normal_sum SingleCutMatrix5.row stripe_rows
  matrix := SingleCutMatrix5.matrix
  entries := SingleCutMatrix5.entries

end Levine.LocalDoubleCut
