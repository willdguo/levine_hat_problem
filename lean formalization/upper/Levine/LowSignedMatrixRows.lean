import Levine.LowSignedRecord
import Levine.LowSignedMatrixProfile

namespace Levine.LowSigned

def Row.matrixChecked (r : Row) (bank : ℕ → Profile) (prices : ℕ → MatrixProfile)
    (links : List (ℕ × ℕ)) : Bool :=
  decide (r.layout.Reads r.stars) &&
  r.layout.uniformOK bank r.tags r.exception &&
  r.special.all (fun v => (prices v.2).raw.fits r.layout v.1) &&
  r.terminal.all (fun z => decide ((r.number,z.val)∈links))

end Levine.LowSigned
