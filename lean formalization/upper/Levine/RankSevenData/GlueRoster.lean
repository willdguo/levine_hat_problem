import Levine.RankSevenData.GlueAssignments
import Levine.RankSevenData.LocalPrice

/-! The exterior search runs over binary subspaces, a single-endpoint mask,
and one old-hat label per exterior edge. The following theorem supplies those
data for an arbitrary physical diagram and recovers its whole annihilator. -/

namespace Levine.RankSeven.GlueRoster

open Anchor CutSpace Quotient QuotientBridge GraphicMinor GraphReduction RankEight.Fourier SpaceCensus LowSigned
open scoped BigOperators Classical
open private encode_lt from Levine.Quotient.RankOne

def even (t single u : ℕ) :=
  decide (dot (GlueProjected.cube t single) (GlueProjected.cube t u) = 0)

theorem enumeration {n t c : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 k.val))
    (layout : Layout) (loc : Fin 15 → Point) (e : Fin layout.count ↪ Fin n) (o : Fin 15 → Bool)
    (matches_ : Cores.Matches layout loc d.first d.second e o)
    (s : GluePhysical.Stencil k t c layout loc) :
    let hat := s.positions.trans e
    let p (j : Fin t) := d.first (numbered (s.outside j))
    let q (j : Fin t) := d.second (numbered (s.outside j))
    let O := GluePhysical.oldSet hat (e s.root)
    let single := encode (GlueParity.singles p q O)
    let mask (j : Fin t) := GlueLabels.label hat (p j) ^^^ GlueLabels.label hat (q j)
    let ext (j : Fin t) := encode (GlueChart.slot k (s.outside j))
    let old (i : Fin c) := encode (vector (s.paths i).frequency)
    let read (u : ℕ) := GlueEncoding.key ext old u (GlueEncoding.applyBits mask u)
    ∃ L ∈ GlueCatalogue.roster t, L.length ≤ 16 ∧ single < 2^t ∧ L.all (even t single) = true ∧
      (∀ u, u ∈ L ↔ ∃ x ∈ GlueParity.projected p q O, encode x = u) ∧
      GlueBoxes.Completes (GlueAssignments.choices c)
        (GlueAssignments.steps (GlueAssignments.capacity L single) (List.finRange t))
        (fun _ => 0) (GlueEncoding.applyBits mask) ∧
      (L.map read).Nodup ∧ LocalPrice.Exact d k (L.map read) := by
  dsimp only
  let hat := s.positions.trans e
  let p (j : Fin t) := d.first (numbered (s.outside j))
  let q (j : Fin t) := d.second (numbered (s.outside j))
  let O := GluePhysical.oldSet hat (e s.root)
  let P := GlueParity.projected p q O
  let single := encode (GlueParity.singles p q O)
  let mask (j : Fin t) := GlueLabels.label hat (p j) ^^^ GlueLabels.label hat (q j)
  let E (j : Fin t) := GlueChart.slot k (s.outside j)
  let A (i : Fin c) := vector (s.paths i).frequency
  let f := GlueCoordinates.lifted E A (GlueParity.star p q) hat
  let read (u : ℕ) := GlueEncoding.key (fun j => encode (E j)) (fun i => encode (A i))
    u (GlueEncoding.applyBits mask u)
  let T := Frozen.physical d k
  have desc : (∀ z, z ∈ orthogonal T ↔ ∃ u ∈ P, z = f u) ∧ Function.Injective f :=
    GluePhysical.describe d k image layout loc e o matches_ s
  obtain ⟨L, mem, nd, rep⟩ := GlueProjected.catalogue P
  have exact_ := GlueEncoding.exact_roster P T f desc.2 desc.1 L nd rep read (fun x => by
    apply Fin.ext
    have he := GlueEncoding.reads E A p q hat x
    change (GlueEncoding.liftedWord (fun j => encode (E j)) (fun i => encode (A i)) mask (encode x)) % 2048 = _
    rw [he]
    exact Nat.mod_eq_of_lt (encode_lt (f x)))
  exact ⟨L, mem,
    GlueProjected.at_most_sixteen P T (Ambient.covers d.first d.second image (Ambient.seven_rank k))
      f (fun x h => (desc.1 _).mpr ⟨x,h,rfl⟩) desc.2.injOn L nd rep,
    encode_lt _, List.all_eq_true.mpr (fun u hu => by
      obtain ⟨x, hx, rfl⟩ := (rep _).mp hu
      simpa only [even, GlueProjected.decode_encode, decide_eq_true_eq] using GlueParity.even p q O x hx),
    rep, GlueAssignments.physical hat (e s.root) (fun i h => s.separate i (e.injective h))
      p q (fun j => d.distinct (numbered (s.outside j))) L rep, exact_⟩

end Levine.RankSeven.GlueRoster
