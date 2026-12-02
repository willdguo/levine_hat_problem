import Levine.TriangleArithmetic

/-! Computable rational data and checks for the triangle balance. -/

namespace Levine.Triangle.Numerics

def threshold (η : ℚ) := min (3/80-η) (13/640-η/4)
def numerator (η : ℚ) := 39/400+7*η/20-η^2

structure Endpoint where
  root₀ : ℚ
  root₁ : ℚ
  grid : ℤ
  power : ℚ

structure Leaf where
  price : Fin 3
  scale : ℕ
  mant : ℚ
  lower : Endpoint
  upper : Endpoint

inductive Tree where
  | leaf : Leaf → Tree
  | split : Tree → Tree → Tree

structure Slab where
  cutoff : ℚ
  root₀ : ℚ
  root₁ : ℚ
  tree : Tree

def acceptedRoots (hiη hiR u t₀ t₁ : ℚ) : Bool :=
  decide (0 ≤ t₀ ∧ 0 ≤ t₁ ∧ (hiR/2-1/16)^2+u*hiR/4 ≤ t₀^2 ∧
    (hiR/2-1/16+hiη)^2+u*hiR/4 ≤ t₁^2)

def lowerDiscount (loη hiη loR hiR t₀ t₁ : ℚ) :=
  2*(loR+loη)-2*(hiR/2-1/16+t₀)-8*(hiR/2-1/16+hiη+t₁)

def acceptedEndpoint (loη hiη v W C loR hiR : ℚ) (a : Fin 3) (e : Endpoint) : Bool :=
  let A : ℚ := priceNat a
  let K := A*threshold loη + C*priceLogUpper a-loR
  let z : ℚ := e.grid/64
  acceptedRoots hiη hiR W e.root₀ e.root₁ &&
  decide (0 ≤ e.power ∧ (2:ℚ)^e.grid ≤ e.power^64 ∧
    K ≤ v*z ∧ K ≤ W*z ∧ (32/13)*W*(8/15)/A*e.power ≤
      lowerDiscount loη hiη loR hiR e.root₀ e.root₁)

def acceptedLeaf (loη hiη D v W : ℚ) (l : Leaf) : Bool :=
  let f := estimateCost W l.scale l.mant
  let C := numerator hiη/(1/4-f)
  decide (0 < W ∧ W ≤ 13/640 ∧ 0 ≤ l.mant ∧ 1 ≤ 4*W*(2:ℚ)^l.scale*expPoly l.mant ∧
    f<1/4 ∧ 0 ≤ C ∧ W ≤ D) &&
  acceptedEndpoint loη hiη v W C (D-W) (D-v) l.price l.lower &&
  acceptedEndpoint loη hiη v W C D D l.price l.upper

def acceptedTree (loη hiη D : ℚ) : (v W : ℚ) → Tree → Bool
  | v,W,.leaf l => acceptedLeaf loη hiη D v W l
  | v,W,.split left right =>
    acceptedTree loη hiη D v ((v+W)/2) left && acceptedTree loη hiη D ((v+W)/2) W right

def gridEta (i : ℕ) : ℚ := (3/80)*i/512

def acceptedSlab (i : ℕ) (s : Slab) : Bool :=
  let α := gridEta i
  let β := gridEta (i+1)
  let S := threshold α
  decide (0 ≤ α ∧ β ≤ 3/80 ∧ S ≤ s.cutoff ∧ s.cutoff+β ≤ 1/8 ∧ 0 ≤ s.cutoff ∧
    0 ≤ lowerDiscount α β s.cutoff s.cutoff s.root₀ s.root₁) &&
    acceptedRoots β s.cutoff S s.root₀ s.root₁ &&
    acceptedTree α β s.cutoff 0 S s.tree

def Certified (η : ℝ) : Prop :=
  ∃ (i : ℕ) (s : Slab), acceptedSlab i s = true ∧ (gridEta i : ℝ) ≤ η ∧ η ≤ (gridEta (i+1) : ℝ)

end Levine.Triangle.Numerics
