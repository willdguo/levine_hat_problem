import Levine.RankSevenData.GlueChart
import Levine.RankSevenData.GlueProjected

/-! The marked-path and exterior forms give coordinates for the whole
eleven-dimensional chart. The physical frequency set now follows from
the projected star equations and the old endpoints at each exterior slot. -/

namespace Levine.RankSeven.GluePhysical

open Anchor CutSpace Quotient QuotientBridge GraphicMinor GraphReduction RankEight.Fourier SpaceCensus
open LowSigned Finset
open scoped BigOperators Classical

structure Stencil (k : Fin 37) (t c : ℕ) (L : Layout) (loc : Fin 15 → Point) where
  outside : Fin t → Fin 15
  positions : Fin c ↪ Fin L.count
  root : Fin L.count
  separate : ∀ i, positions i≠root
  paths : Fin c → MarkedCycles.Witness
  projections : ∀ i, MarkedCycles.projection k loc (paths i)
  connects : ∀ i, GlueChart.Path L (paths i).selected (positions i) root
  spans : ∀ z : Q,∃ u b,z=GlueCoordinates.combination (fun j=>GlueChart.slot k (outside j)) u+
    GlueCoordinates.combination (fun j=>vector (paths j).frequency) b
  unique : ∀ u v b d,
    GlueCoordinates.combination (fun j=>GlueChart.slot k (outside j)) u+
      GlueCoordinates.combination (fun j=>vector (paths j).frequency) b =
    GlueCoordinates.combination (fun j=>GlueChart.slot k (outside j)) v+
      GlueCoordinates.combination (fun j=>vector (paths j).frequency) d → u=v

def oldSet {n c : ℕ} (hat : Fin c ↪ Fin n) (root : Fin n) : Finset (Fin n) :=
  insert root (univ.image hat)

theorem outside_iff {n c : ℕ} (hat : Fin c ↪ Fin n) (root a : Fin n) :
    a∉oldSet hat root ↔ a≠root ∧ a∉Set.range hat := by
  simp [oldSet,Set.mem_range,not_or]

theorem describe {n t c : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (L : Layout) (loc : Fin 15→Point) (e : Fin L.count ↪ Fin n) (o : Fin 15→Bool)
    (matches_ : Cores.Matches L loc d.first d.second e o) (s : Stencil k t c L loc) :
    let hat:=s.positions.trans e
    let p (j : Fin t):=d.first (numbered (s.outside j))
    let q (j : Fin t):=d.second (numbered (s.outside j))
    let P:=GlueParity.projected p q (oldSet hat (e s.root))
    let f:=GlueCoordinates.lifted (fun j=>GlueChart.slot k (s.outside j))
      (fun j=>vector (s.paths j).frequency) (GlueParity.star p q) hat
    (∀ z,z∈orthogonal (Frozen.physical d k) ↔ ∃ u∈P,z=f u) ∧ Function.Injective f := by
  let hat:=s.positions.trans e
  let p (j : Fin t):=d.first (numbered (s.outside j))
  let q (j : Fin t):=d.second (numbered (s.outside j))
  let P:=GlueParity.projected p q (oldSet hat (e s.root))
  let A (j : Fin c):=vector (s.paths j).frequency
  let E (j : Fin t):=GlueChart.slot k (s.outside j)
  let f:=GlueCoordinates.lifted E A (GlueParity.star p q) hat
  change (∀ z,z∈orthogonal (Frozen.physical d k) ↔ ∃ u∈P,z=f u) ∧ Function.Injective f
  obtain ⟨l,read,determines,total⟩:=GlueCoordinates.physical d k image
  let stars (a : Fin n):=l (vertex a)
  have ext_read:=GlueChart.exterior_stars d k s.outside stars (fun a=>read (vertex a))
  have pr (j : Fin c) (a : Fin n) : pairing (A j) (stars a)=vertex a (hat j)+vertex a (e s.root) :=
    GlueChart.path_read d k L loc e o matches_ s.root (s.positions j) (s.paths j) (s.projections j)
      (s.connects j) (vertex a) _ (read _)
  have old_read:=GlueChart.old_stars A hat (e s.root) (fun i h=>s.separate i (e.injective h)) stars pr
  constructor
  · intro z
    rw [GlueCoordinates.membership E A (GlueParity.star p q) hat (e s.root) stars _ determines total
      ext_read old_read.1 old_read.2 s.spans]
    constructor
    · rintro ⟨u,all,eq⟩
      refine ⟨u,?_,eq⟩
      intro a no
      have out:=(outside_iff hat (e s.root) a).mp no
      exact all a out.1 out.2
    · rintro ⟨u,inside,eq⟩
      exact ⟨u,fun a nr ni=>inside a ((outside_iff hat (e s.root) a).mpr ⟨nr,ni⟩),eq⟩
  · intro u v h
    exact s.unique _ _ _ _ h

end Levine.RankSeven.GluePhysical
