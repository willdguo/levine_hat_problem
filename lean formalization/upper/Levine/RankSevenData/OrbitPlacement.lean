import Levine.RankSevenData.OrbitPrice

/-! A stabilizer element specifies, for each target marked slot, its source
slot and its orientation. These checks transport a certificate on one labeled
graph and one orientation orbit to every physical placement in that orbit. -/

namespace Levine.RankSeven.OrbitPlacement

open Anchor CutSpace Quotient QuotientBridge QuotientSymmetry SpaceCensus LowSigned CoreProfile

structure Move {m : ℕ} (k : Fin 37) (L X : Layout) (loc : Fin 15 → Point) (r : Fin m → Fin 15) where
  basis : Four ≃ₗ[Bit] Four
  dual : Four ≃ₗ[Bit] Four
  pair : ∀ u v, CutSpace.dot (dual u) (basis v) = CutSpace.dot u v
  forward : ∀ w ∈ Archive.basis 7 k.val, encoded (action basis (vector w)) ∈ items (Archive.basis 7 k.val)
  inverse : ∀ w ∈ Archive.basis 7 k.val, encoded (action basis.symm (vector w)) ∈ items (Archive.basis 7 k.val)
  vertices : Fin X.count ↪ Fin L.count
  source : Fin 15 → Fin 15
  flip : Fin 15 → Bool
  input : Fin m → Fin m
  slots : ∀ j, points basis (loc j) = loc (source j)
  reads : ∀ j, source (r j) = r (input j)
  ends : ∀ j,
    let a := L.hat L.first (source j)
    let b := L.hat L.second (source j)
    (vertices (X.hat X.first j), vertices (X.hat X.second j)) = if flip j then (b,a) else (a,b)

namespace Move

variable {m : ℕ} {k : Fin 37} {L X : Layout} {loc : Fin 15 → Point} {r : Fin m → Fin 15}

def orient (M : Move k L X loc r) (x : WordCode m) :=
  word fun i => x.val.testBit (M.input i).val ^^ M.flip (r i)

theorem observed (M : Move k L X loc r) (o : Fin 15 → Bool) :
    word ((fun v => o (M.source v) ^^ M.flip v) ∘ r) = M.orient (word (o ∘ r)) := by
  apply congrArg word
  funext i
  simp only [orient,Function.comp_apply,bit_word,M.reads]

theorem matches_ {n : ℕ} (M : Move k L X loc r) (d : Levine.Catalogue.Diagram n)
    (e : Fin L.count ↪ Fin n) (o : Fin 15 → Bool) (hp : Cores.Matches L loc d.first d.second e o) :
    let moved := OrbitPrice.diagram d M.basis
    Cores.Matches X loc moved.first moved.second (M.vertices.trans e)
      (fun j => o (M.source j) ^^ M.flip j) := by
  dsimp only
  intro j
  have hm := hp (M.source j)
  have ends := M.ends j
  change (d.first (points M.basis (loc j)), d.second (points M.basis (loc j))) = _
  rw [M.slots]
  cases swap : M.flip j <;> cases direction : o (M.source j) <;>
    simp only [swap, direction, Bool.false_eq_true, if_false, if_true, Bool.xor_false,
      Bool.xor_true, Bool.not_false, Bool.not_true, Function.Embedding.trans_apply] at ends hm ⊢ <;>
    obtain ⟨first,second⟩ := Prod.mk.inj ends <;> simpa only [first,second] using hm

theorem price {n : ℕ} (M : Move k L X loc r) (d : Levine.Catalogue.Diagram n)
    (im : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 k.val))
    (e : Fin L.count ↪ Fin n) (o : Fin 15 → Bool) (hp : Cores.Matches L loc d.first d.second e o)
    (p : Fin m ↪ Fin 15) (target : WordCode m) (shift : Fin 16) (rev : Bool)
    (change : Switch p (M.orient (word (o ∘ r))) target shift rev)
    (paid : Pays k X loc p r target) : ∃ w, VisibleCensus.priceCheck d w := by
  let moved := OrbitPrice.diagram d M.basis
  have chart := OrbitPrice.chart d M.basis (Archive.basis 7 k.val) im M.forward M.inverse
  obtain ⟨w,yes⟩ := paid moved chart (M.vertices.trans e) _ (M.matches_ d e o hp)
    shift rev ((M.observed o).symm ▸ change)
  exact ⟨_,OrbitPrice.pull d M.basis M.dual M.pair w yes⟩

end Move

end Levine.RankSeven.OrbitPlacement
