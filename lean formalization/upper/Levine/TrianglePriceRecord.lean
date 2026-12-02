import Levine.TrianglePrice
import Levine.TriangleRoster
import Levine.Terminal.Signature

namespace Levine.Triangle.Price

open Terminal FiniteGame Anchor CutSpace QuotientBridge

inductive Limit where
  | first
  | second
  | third
  deriving DecidableEq

def Limit.num : Limit → ℕ | .first => 13 | .second => 155 | .third => 77
def Limit.den : Limit → ℕ | .first => 4 | .second => 48 | .third => 24

structure Graph (row : Roster.Record) where
  n : ℕ
  edge : Terminal.Slot → Fin n × Fin n
  heads : Fin 3 → Fin n
  size_eq : n = row.stars.length
  edges_eq : ∀ v : Terminal.Slot, Roster.ends row (v.val+1) = [(edge v).1.val, (edge v).2.val]
  heads_eq : ∀ j, (heads j).val = row.heads j
  distinct : Function.Injective heads

def Graph.placement {c : Roster.Record} (g : Graph c) {n : ℕ} (e : Fin g.n ↪ Fin n)
    (i j : Point → Fin n) : Prop :=
  ∀ v : Terminal.Slot, i (numbered v) = e (g.edge v).1 ∧ j (numbered v) = e (g.edge v).2

theorem Graph.of_realization {c : Roster.Record} (g : Graph c) {n : ℕ} {i j : Point → Fin n}
    (h : (⟨c.orientation,c.stars⟩ : Signature).Realizes i j) :
    ∃ e : Fin g.n ↪ Fin n, g.placement e i j := by
  obtain ⟨place, hinj, hends⟩ := h
  have inRange (k : Fin g.n) : k.val ∈ {a | a < c.stars.length} := by
    change k.val < c.stars.length
    rw [← g.size_eq]
    exact k.isLt
  let e : Fin g.n ↪ Fin n := ⟨fun k => place k.val,
    fun a b hab => Fin.ext (hinj (inRange a) (inRange b) hab)⟩
  refine ⟨e, fun t => ?_⟩
  specialize hends t
  change (Roster.ends c (t.val+1)).map place = _ at hends
  rw [g.edges_eq] at hends
  simp only [List.map_cons, List.map_nil, List.cons.injEq, and_true] at hends
  exact ⟨hends.1.symm, hends.2.symm⟩

/-- The slope is the total normal weight divided by the full bonus. -/
def slope (kind : Limit) (b : Bonus) (w : ℕ) : Prop :=
  match b with
  | .primary => w = 12
  | .secondary _ u => 0 < u ∧ 32*w ≤ (if kind = .first then 13 else 15)*(4*u)

structure RowPrice {row : Roster.Record} (g : Graph row) (kind : Limit) (b : Bonus) where
  m : Model g.n
  edges : m.edge = g.edge
  positive : 0 < m.normalWeight
  weights : m.weightsCorrect
  coefficients : m.coefficientsCorrect
  ratio : slope kind b m.normalWeight
  cost : (kind.den : ℤ) * wordTotal g.n (cap m g.heads b) ≤
    (kind.num : ℤ) * 2^g.n * (m.normalWeight : ℤ)

def RowPrice.checked {row : Roster.Record} {g : Graph row} {kind : Limit} {b : Bonus}
    (p : RowPrice g kind b) : Checked where
  n := g.n
  model := p.m
  heads := g.heads
  bonus := b
  num := kind.num
  den := kind.den
  den_pos := by cases kind <;> decide
  weight_pos := p.positive
  weights := p.weights
  coefficients := p.coefficients
  support := p.cost

def shifts : List (Fin 16) := [1,2,3,4,5,6,9,10,11,12,13,14]

structure Record where
  row : Roster.Record
  graph : Graph row
  kind : Limit
  primary : RowPrice graph kind .primary
  secondary : List ((p : Fin 16 × ℕ) × RowPrice graph kind (.secondary p.1 p.2))
  covers : kind = .third ∨ secondary.map (fun p => p.1.1) = shifts

theorem Record.secondary_exists (c : Record) (h : c.kind ≠ .third) (a : Fin 16) (ha : a ∈ shifts) :
    ∃ u : ℕ, Nonempty (RowPrice c.graph c.kind (.secondary a u)) := by
  rw [← c.covers.resolve_left h] at ha
  obtain ⟨⟨⟨t,u⟩,p⟩, _, he⟩ := List.mem_map.mp ha
  change t = a at he
  subst t
  exact ⟨u, ⟨p⟩⟩

end Levine.Triangle.Price
