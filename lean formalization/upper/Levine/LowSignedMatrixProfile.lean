import Levine.LowSignedPriceMatrixMachine

namespace Levine.LowSigned

def MatrixProfile := {p : MatrixPrice // p.valid = true}

def MatrixProfile.raw (p : MatrixProfile) := p.val

theorem MatrixProfile.checked (p : MatrixProfile) : p.raw.valid = true := p.property

end Levine.LowSigned
