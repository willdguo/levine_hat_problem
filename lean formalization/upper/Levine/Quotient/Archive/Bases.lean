import Levine.Quotient.CensusActions
import Levine.Quotient.Archive.Ranks

/-! Published basis vectors in the quotient used by the physical chart.
The roster order is the order in the eight source tables. -/

namespace Levine.SpaceCensus.Archive

def count : ℕ → ℕ
  | 1 => Rank1.count
  | 2 => Rank2.count
  | 3 => Rank3.count
  | 4 => Rank4.count
  | 5 => Rank5.count
  | 6 => Rank6.count
  | 7 => Rank7.count
  | 8 => Rank8.count
  | _ => 0

def words : ℕ → ℕ → ℕ
  | 1 => Rank1.entry
  | 2 => Rank2.entry
  | 3 => Rank3.entry
  | 4 => Rank4.entry
  | 5 => Rank5.entry
  | 6 => Rank6.entry
  | 7 => Rank7.entry
  | 8 => Rank8.entry
  | _ => fun _ => 0

def basis (d i : ℕ) : Basis := (List.range d).map (PackedActions.digit (words d i))

def roster (d : ℕ) := (List.range (count d)).map (basis d)

end Levine.SpaceCensus.Archive
