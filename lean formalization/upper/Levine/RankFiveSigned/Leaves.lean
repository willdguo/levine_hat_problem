import Levine.RankFiveSigned.Leaf000
import Levine.RankFiveSigned.Leaf001
import Levine.RankFiveSigned.Leaf002
import Levine.RankFiveSigned.Leaf003
import Levine.RankFiveSigned.Leaf004
import Levine.RankFiveSigned.Leaf005
import Levine.RankFiveSigned.Leaf006
import Levine.RankFiveSigned.Leaf007
import Levine.RankFiveSigned.Leaf008
import Levine.RankFiveSigned.Leaf009
import Levine.RankFiveSigned.Leaf010
import Levine.RankFiveSigned.Leaf011
import Levine.RankFiveSigned.Leaf012
import Levine.RankFiveSigned.Leaf013
import Levine.RankFiveSigned.Leaf014
import Levine.RankFiveSigned.Leaf015
import Levine.RankFiveSigned.Leaf016
import Levine.RankFiveSigned.Leaf017
import Levine.RankFiveSigned.Leaf018
import Levine.RankFiveSigned.Leaf019
import Levine.RankFiveSigned.Leaf020
import Levine.RankFiveSigned.Leaf021
import Levine.RankFiveSigned.Leaf022
import Levine.RankFiveSigned.Leaf023
import Levine.RankFiveSigned.Leaf024
import Levine.RankFiveSigned.Leaf025
import Levine.RankFiveSigned.Leaf026
import Levine.RankFiveSigned.Leaf027
import Levine.RankFiveSigned.Leaf028
import Levine.RankFiveSigned.Leaf029
import Levine.RankFiveSigned.Leaf030
import Levine.RankFiveSigned.Leaf031
import Levine.RankFiveSigned.Leaf032
import Levine.RankFiveSigned.Leaf033
import Levine.RankFiveSigned.Leaf034
import Levine.RankFiveSigned.Leaf035
import Levine.RankFiveSigned.Leaf036
import Levine.RankFiveSigned.Leaf037
import Levine.RankFiveSigned.Leaf038
import Levine.RankFiveSigned.Leaf039
import Levine.RankFiveSigned.Leaf040
import Levine.RankFiveSigned.Leaf041
import Levine.RankFiveSigned.Leaf042
import Levine.RankFiveSigned.Leaf043
import Levine.RankFiveSigned.Leaf044
import Levine.RankFiveSigned.Leaf045
import Levine.RankFiveSigned.Leaf046
import Levine.RankFiveSigned.Leaf047
import Levine.RankFiveSigned.Leaf048
import Levine.RankFiveSigned.Leaf049
import Levine.RankFiveSigned.Leaf050
import Levine.RankFiveSigned.Leaf051
import Levine.RankFiveSigned.Leaf052
import Levine.RankFiveSigned.Leaf053
import Levine.RankFiveSigned.Leaf054
import Levine.RankFiveSigned.Leaf055
import Levine.RankFiveSigned.Leaf056
import Levine.RankFiveSigned.Leaf057
import Levine.RankFiveSigned.Leaf058
import Levine.RankFiveSigned.Leaf059
import Levine.RankFiveSigned.Leaf060
import Levine.RankFiveSigned.Leaf061
import Levine.RankFiveSigned.Leaf062
import Levine.RankFiveSigned.Leaf063
import Levine.RankFiveSigned.Leaf064
import Levine.RankFiveSigned.Leaf065
import Levine.RankFiveSigned.Leaf066
import Levine.RankFiveSigned.Leaf067
import Levine.RankFiveSigned.Leaf068
import Levine.RankFiveSigned.Leaf069

namespace Levine.RankFiveSigned

open Anchor CutSpace FiniteGame

/-! Each chart is indexed by its original rank-five archive row. A successful
lookup supplies a certificate for arbitrary orientations and ambient hats. -/

def chartLeaf (chart pos : ℕ) : Option Leaf := do
  let blocks : Array (Array Leaf) ← match chart with
    | 2 => some #[leaves0, leaves1]
    | 21 => some #[leaves2]
    | 31 => some #[leaves3]
    | 46 => some #[leaves4, leaves5]
    | 47 => some #[leaves6, leaves7, leaves8, leaves9]
    | 62 => some #[leaves10, leaves11, leaves12]
    | 64 => some #[leaves13]
    | 104 => some #[leaves14]
    | 121 => some #[leaves15]
    | 155 => some #[leaves16]
    | 158 => some #[leaves17]
    | 173 => some #[leaves18]
    | 191 => some #[leaves19]
    | 192 => some #[leaves20]
    | 195 => some #[leaves21]
    | 206 => some #[leaves22, leaves23, leaves24, leaves25, leaves26, leaves27, leaves28, leaves29, leaves30, leaves31]
    | 208 => some #[leaves32, leaves33, leaves34, leaves35, leaves36, leaves37, leaves38, leaves39, leaves40, leaves41, leaves42, leaves43, leaves44, leaves45]
    | 217 => some #[leaves46, leaves47]
    | 223 => some #[leaves48]
    | 246 => some #[leaves49]
    | 254 => some #[leaves50]
    | 430 => some #[leaves51, leaves52]
    | 453 => some #[leaves53, leaves54]
    | 655 => some #[leaves55]
    | 760 => some #[leaves56]
    | 897 => some #[leaves57, leaves58]
    | 1111 => some #[leaves59, leaves60, leaves61, leaves62, leaves63, leaves64, leaves65, leaves66]
    | 1125 => some #[leaves67]
    | 2647 => some #[leaves68]
    | 3802 => some #[leaves69]
    | _ => none
  let block ← blocks[pos / 32]?
  block[pos % 32]?


/-- Accept an actual search leaf only when all stars of the indicated
rank-five certificate occur in its physical star list. -/
def leafTest (chart pos : ℕ) (s : List ℕ) : Bool :=
  match chartLeaf chart pos with
  | none => false
  | some row => row.stars.all (fun v => decide (v ∈ s))

theorem listed_of_test (chart pos : ℕ) {n : ℕ} {i j : Point → Fin n}
    {s : List ℕ} (pattern : LowStarChart.Pattern i j s)
    (pass : leafTest chart pos s = true)
    (f : Word n → Four →ₗ[Bit] Bit)
    (high : GraphRelabel.High i j f) : VisibleCensus.Listed i j := by
  cases hit : chartLeaf chart pos with
  | none => simp [leafTest, hit] at pass
  | some row =>
    have all : row.stars.all (fun v => decide (v ∈ s)) = true := by
      simpa only [leafTest, hit] using pass
    exact row.listed pattern (fun v hv => of_decide_eq_true (List.all_eq_true.mp all v hv)) f high

end Levine.RankFiveSigned
