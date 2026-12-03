import Levine.SmallCutCheck
import Levine.SmallCutData
import Levine.RankFiveMass
import Levine.Quotient.Archive.Dims4

/-! Each selected row supplies distinct cuts whose aggregate contribution
is large enough both in the full cut space and in each of its hyperplanes.
The same check recomputes the quotient mass from its archived basis. -/
namespace Levine.SmallCutTests
open SpaceCensus SpaceCensus.CensusTable SmallCutData
open private lookupCost lookup_eq from Levine.RankFiveMass
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def entry (r k : ℕ) := if r=4 then entry4 k else entry6 k
def selected (r k : ℕ) := if r=4 then selected4 k else selected6 k
def bound (r : ℕ) := if r=4 then 54 else 220
def half (r : ℕ) := if r=4 then 8 else 16

def test (r k : ℕ) := !selected r k ||
  (decide (bound r ≤ lookupCost (Archive.basis r k) 0) &&
    SmallCutBound.test (Archive.basis r k) (unpack 30 (entry r k)) (half r) (2*half r))

end Levine.SmallCutTests
