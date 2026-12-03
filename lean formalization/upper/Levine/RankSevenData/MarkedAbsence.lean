import Levine.RankSevenData.OldDomain

/-! A subset of marked edges whose boundary contains a marked vertex cannot
give a physical annihilator frequency. The vertex star supplies an explicit
cut on which its character is nonzero. -/

namespace Levine.RankSeven.MarkedAbsence

open Anchor CutSpace Quotient QuotientBridge GraphicMinor GraphReduction RankEight.Fourier SpaceCensus
open LowSigned CoreProfile SpaceCensus.Packed Finset
open scoped BigOperators Classical

structure Witness (L : Layout) where
  edgeSet : MarkedCycles.Witness
  hat : Fin L.count

def Valid (k : Fin 37) (L : Layout) (loc : Fin 15 → Point) (w : Witness L) :=
  MarkedCycles.projection k loc w.edgeSet ∧ GlueChart.nominal L w.edgeSet.selected (vertex w.hat) ≠ 0

instance (k : Fin 37) (L : Layout) (loc : Fin 15 → Point) (w : Witness L) :
    Decidable (Valid k L loc w) := by unfold Valid; infer_instance

theorem excludes {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (im : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 k.val))
    (L : Layout) (loc : Fin 15 → Point) (e : Fin L.count ↪ Fin n) (o : Fin 15 → Bool)
    (placed : Cores.Matches L loc d.first d.second e o) (w : Witness L) (ok : Valid k L loc w) :
    vector w.edgeSet.frequency ∉ orthogonal (Frozen.physical d k) := by
  obtain ⟨l,read,determines,_⟩ := GlueCoordinates.physical d k im
  let x := vertex (e w.hat)
  let z := l x
  let form := (MarkedCycles.cycleMap loc w.edgeSet.selected).comp (Ambient.packed 7 k.val)
  have dual_ : pairing (vector w.edgeSet.frequency) = form := by
    apply LinearMap.ext
    intro v
    rw [←dual_ext (pairing (vector w.edgeSet.frequency)) v,←dual_ext form v]
    exact congrArg (fun u=>pairing u v) (funext ok.1)
  have obs : pairing (vector w.edgeSet.frequency) z = GlueChart.nominal L w.edgeSet.selected (vertex w.hat) := by
    rw [dual_]
    change MarkedCycles.cycleMap loc w.edgeSet.selected (Ambient.packed 7 k.val (l x)) = _
    rw [read]
    simp only [MarkedCycles.cycleMap,LinearMap.sum_apply,GlueChart.nominal]
    apply sum_congr rfl
    intro j _
    cases sel:w.edgeSet.selected.testBit j.val
    · simp
    · simp only [if_true,LinearMap.proj_apply]
      have edge := placed j
      cases sw:o j <;> simp only [sw,Bool.false_eq_true,if_false,if_true,Prod.mk.injEq] at edge
      all_goals
        change x (d.first (loc j)) + x (d.second (loc j)) = _
        rw [edge.1,edge.2]
        simp only [x,vertex,e.injective.eq_iff]
        first | rfl | exact add_comm _ _
  intro h
  exact ok.2 (obs.symm.trans ((determines _).mp h (e w.hat)))

def codes {L : Layout} (xs : List (Witness L)) : List Code := xs.map (fun w=>w.edgeSet.frequency)

theorem pays {m : ℕ} (k : Fin 37) (L : Layout) (loc : Fin 15 → Point)
    (p : Fin m ↪ Fin 15) (r : Fin m → Fin 15) (positions : ∀ j,loc (r j)=numbered (p j))
    (ref : WordCode m) (xs : List (Witness L)) (valid : ∀ w∈xs,Valid k L loc w)
    (primal q : List ℕ) (offset : ℕ) (tree : FrequencyTree.Tree)
    (fits : Fits k L p r ref (fun z => (value primal (encoded z) : ℤ)))
    (law : ∀ z, FrequencyTree.score q offset z = coefficient (fun x => (value primal (encoded x) : ℤ)) z)
    (ok : FrequencyTree.check q offset (OldDomain.domain (codes xs)) 12288 [0] tree = true) :
    Pays k L loc p r ref := by
  intro n d im e o placed shift rev observed
  refine ⟨_,CoreProfile.price d k im L loc e o placed p r positions ref shift rev observed _ fits ?_⟩
  let T:=Frozen.physical d k
  have absent (v : Code) (hv : v ∈ codes xs) : vector v ∉ orthogonal T := by
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hv
    exact excludes d k im L loc e o placed w (valid w hw)
  have b := OldDomain.bound (Ambient.covers d.first d.second im (Ambient.seven_rank k)) (codes xs)
    absent q offset 12288 tree ok
  simp only [law] at b
  change (∑ x : T, (value primal (encoded x.val) : ℤ)) ≤ 6 * (Fintype.card T : ℤ)
  by_contra! high
  have h:=required T (fun z=>(value primal (encoded z):ℤ)) high
  norm_num at h
  exact (not_lt_of_ge b) h

end Levine.RankSeven.MarkedAbsence
