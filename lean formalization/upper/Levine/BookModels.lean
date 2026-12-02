import Levine.CorePair
import Levine.CorePriceData

/-! The six book graphs use the same two hubs. Each of their seven
pairs has one edge out of each hub. Some leaves coincide, and one edge
joining the hubs has weight zero. These are the integer models for the
paired book calculation in the computational supplement. -/

namespace Levine.Books

open Anchor CutSpace FiniteGame Terminal CorePrices OldProfile
open scoped BigOperators

abbrev Kind := Fin 6

def core (k : Kind) : Fin 10 := ⟨4+k.val, by omega⟩

/-- Leaf endpoints in the order identified, ordinary, double fold,
first fold, second fold, and split. The hub labels are zero and one. -/
def leaves : Kind → Fin 7 → ℕ × ℕ := ![
  ![(2,2),(3,3),(4,4),(2,2),(5,5),(6,6),(7,7)],
  ![(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8)],
  ![(2,2),(3,3),(2,3),(4,4),(5,5),(6,6),(7,7)],
  ![(2,2),(3,3),(2,4),(5,5),(6,6),(7,7),(8,8)],
  ![(2,2),(3,3),(4,2),(5,5),(6,6),(7,7),(8,8)],
  ![(2,2),(3,3),(5,4),(6,6),(7,7),(8,8),(9,9)]]

def pairWeight : Kind → Fin 7 → ℤ := ![
  fun _ => 24, fun _ => 24, ![28,28,28,21,21,21,21],
  ![21,21,42,21,21,21,21], ![21,21,42,21,21,21,21], ![21,21,42,21,21,21,21]]

/-- Slots correspond to nonzero four-bit directions in numeric order.
The pair containing direction `v` also contains `v XOR 6`. -/
def pairOf : Slot → Option (Fin 7 × Bool) := ![
  some (0,false), some (1,true),  some (2,true),  some (1,false),
  some (2,false), none,           some (0,true),  some (3,false),
  some (4,false), some (5,true),  some (6,true),  some (5,false),
  some (6,false), some (3,true),  some (4,true)]

def edge (k : Kind) (s : Slot) : ℕ × ℕ :=
  match pairOf s with
  | some (t,false) => (1,(leaves k t).1)
  | some (t,true) => (0,(leaves k t).2)
  | none => (0,1)

def weight (k : Kind) (s : Slot) : ℤ := ((pairOf s).map (fun p => pairWeight k p.1)).getD 0

set_option maxRecDepth 8192
set_option maxHeartbeats 1600000

theorem model_agrees : ∀ (k : Kind) (s : Slot),
    let m := (corePrice (core k)).m
    ((m.edge s).1.val,(m.edge s).2.val) = edge k s ∧
      168*m.weight s = 4*(m.normalWeight : ℤ)*weight k s := by decide +kernel

def score (k : Kind) (x : ℕ → Bool) (r : Label) : ℤ :=
  ∑ s, weight k s * ((indicator (x (edge k s).1) - indicator (x (edge k s).2))*phase r s)

/-- Both descriptions have the same score, pointwise in the input and
output label. This also fixes the integer scale of a joint loss price. -/
theorem score_eq (k : Kind) (x : ℕ → Bool) (r : Label) :
    168*(corePrice (core k)).score (fun i => x i.val) r =
    4*((corePrice (core k)).m.normalWeight : ℤ)*score k x r := by
  let d := corePrice (core k)
  change 168*d.score _ r = 4*(d.m.normalWeight : ℤ)*score k x r
  unfold Dual.score Model.exterior score
  rw [Certificate.sum_exterior_weights, Finset.mul_sum, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  obtain ⟨endpoints, scale⟩ := model_agrees k s
  have left := congrArg Prod.fst endpoints
  have right := congrArg Prod.snd endpoints
  change (d.m.edge s).1.val = _ at left
  change (d.m.edge s).2.val = _ at right
  change 168*d.m.weight s = 4*(d.m.normalWeight : ℤ)*weight k s at scale
  rw [d.normals s, ← mul_assoc, scale]
  simp only [Model.cost, left, right, mul_assoc]

/-- The integer identity applies to any placement, signed coordinate
change, and physical hat word, including overlapping chart placements. -/
theorem readScore_eq (k : Kind) {m : ℕ} (q : SevenProduct.Gauge)
    (a : Fin (coreScreen (core k)).size → Fin m) (w : Word m) (r : SevenProduct.Code) :
    let x := fun i => if h : i < (coreScreen (core k)).size then
      if q.complement then !(w (a ⟨i,h⟩)) else w (a ⟨i,h⟩) else false
    168*(corePrice (core k)).readScore q a w r =
      4*((corePrice (core k)).m.normalWeight : ℤ)*score k x (q.read r) := by
  dsimp only
  simpa only [Dual.readScore, Fin.is_lt, dif_pos, Fin.eta] using
    score_eq k (fun i => if h : i < (coreScreen (core k)).size then
      if q.complement then !(w (a ⟨i,h⟩)) else w (a ⟨i,h⟩) else false) (q.read r)

end Levine.Books
