import Levine.StarNumerics
import Levine.Quotient.Archive.Bases

/-! Integer certificates for the cut penalty, indexed by the physical rank.
A cut list can be used in the largest two ranks, and a vertex-incidence
certificate supplies a separate lower bound in any indicated rank. -/

namespace Levine.MiddleRankCosts

open SpaceCensus
def lookup : Basis → Code → ℕ
  | [], w => Packed.value Packed.leaders w
  | a::b, w => lookup b w + lookup b (wordXor w a)

structure StarPrice where
  rank : ℕ
  credit : ℕ
  certificate : WeightedStarBudget.Certificate

structure Receipt where
  massBound : ℕ
  cuts : List Code
  half : ℕ
  full : ℕ
  stars : List StarPrice

def enough (r m p credit : ℕ) :=
  decide (7 * 2^p ≤ 2 * (2^(p-r) * m + credit))

def basic (p : ℕ) := 8 + (8 * (p+1) - 60)

def fromCuts (a : Receipt) (r p : ℕ) :=
  if p = r+4 then 2*a.full else if p = r+3 then 2*a.half else 0

/-- Every distance penalty is even. The strict comparison therefore suffices
when the next excluded even integer is two below the requested credit. -/
def roundedPays (b : Basis) (p credit : ℕ) (a : WeightedStarBudget.Certificate) :=
  decide (10 ≤ credit ∧ credit % 2 = 0 ∧
    2 * WeightedStarBudget.edgeSum a + WeightedStarBudget.totalLoss a b +
      a.scale * (credit-10) < a.threshold * (p+1))

def starPays (b : Basis) (a : Receipt) (r p : ℕ) (s : StarPrice) :=
  s.rank == p && decide (8 ≤ s.credit) && enough r a.massBound p s.credit &&
    (WeightedStarBudget.pays s.certificate b p s.credit || roundedPays b p s.credit s.certificate)

def rankTest (b : Basis) (a : Receipt) (r p : ℕ) :=
  enough r a.massBound p (basic p) || enough r a.massBound p (fromCuts a r p) ||
    a.stars.any (starPays b a r p)

def test (r k : ℕ) (a : Receipt) :=
  let b := Archive.basis r k
  decide (a.massBound ≤ lookup b 0) &&
    SmallCutBound.test b a.cuts a.half a.full &&
    (List.range 5).all (fun d => rankTest b a r (r+d))

end Levine.MiddleRankCosts
