import Levine.RankSevenData.GlueCoordinates
import Levine.RankSevenData.GlueParity
import Levine.RankSevenData.CoreLayouts

/-! A marked path gives a frequency for the color difference between two
old hats. The verification uses its nominal labeled endpoints, so every
physical embedding and every orientation of the marked graph is covered. -/

namespace Levine.RankSeven.GlueChart

open Anchor CutSpace Quotient QuotientBridge GraphicMinor GraphReduction RankEight.Fourier SpaceCensus
open LowSigned Finset
open scoped BigOperators Classical

def slot (k : Fin 37) (j : Fin 15) : Q :=
  fun i => BitScores.form k.val j (coordinate i)

theorem slot_read (k : Fin 37) (j : Fin 15) (z : Q) :
    pairing (slot k j) z=Ambient.packed 7 k.val z (numbered j) :=
  dual_ext (BitScores.form k.val j) z

def nominal (L : Layout) (s : ℕ) (y : Fin L.count → Bit) : Bit :=
  ∑ j : Fin 15, if s.testBit j.val then y (L.hat L.first j)+y (L.hat L.second j) else 0

def Path (L : Layout) (s : ℕ) (a root : Fin L.count) :=
  ∀ y,nominal L s y=y a+y root

instance (L : Layout) (s : ℕ) (a root : Fin L.count) : Decidable (Path L s a root) := by
  unfold Path
  infer_instance

theorem path_read {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (L : Layout) (loc : Fin 15→Point) (e : Fin L.count ↪ Fin n) (o : Fin 15→Bool)
    (place : Cores.Matches L loc d.first d.second e o) (root a : Fin L.count)
    (w : MarkedCycles.Witness) (right_form : MarkedCycles.projection k loc w)
    (path : Path L w.selected a root) (x : Observations n) (z : Q)
    (read : Ambient.packed 7 k.val z=cutMap d.first d.second x) :
    pairing (vector w.frequency) z=x (e a)+x (e root) := by
  let F := (MarkedCycles.cycleMap loc w.selected).comp (Ambient.packed 7 k.val)
  have same : pairing (vector w.frequency)=F := by
    apply LinearMap.ext
    intro u
    rw [←dual_ext (pairing (vector w.frequency)) u,←dual_ext F u]
    exact congrArg (fun v=>pairing v u) (funext right_form)
  rw [same]
  change MarkedCycles.cycleMap loc w.selected (Ambient.packed 7 k.val z)=_
  rw [read]
  refine Eq.trans ?_ (path (x ∘ e))
  simp only [MarkedCycles.cycleMap,LinearMap.sum_apply,nominal,Function.comp_apply]
  apply sum_congr rfl
  intro j _
  cases sel:w.selected.testBit j.val
  · simp
  · simp only [if_true,LinearMap.proj_apply]
    have edge:=place j
    cases sw:o j <;> simp only [sw,Bool.false_eq_true,if_false,if_true,Prod.mk.injEq] at edge
    all_goals
      change x (d.first (loc j))+x (d.second (loc j))=_
      rw [edge.1,edge.2] <;> first | rfl | exact add_comm _ _

theorem combination_read {d : ℕ} (A : Fin d→Q) (u : Cube d) (z : Q) :
    pairing (GlueCoordinates.combination A u) z=∑ j,u j * pairing (A j) z := by
  change dual (∑ j,u j • A j) z=_
  simp only [map_sum,map_smul,LinearMap.sum_apply,LinearMap.smul_apply,smul_eq_mul]
  rfl

theorem exterior_stars {n t : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (pos : Fin t → Fin 15) (stars : Fin n → Q)
    (fromCut : ∀ a,Ambient.packed 7 k.val (stars a)=cutMap d.first d.second (vertex a)) :
    ∀ u a,pairing (GlueCoordinates.combination (fun j=>slot k (pos j)) u) (stars a)=
      Quotient.dot (GlueParity.star (fun j=>d.first (numbered (pos j)))
        (fun j=>d.second (numbered (pos j))) a) u := by
  intro u a
  rw [combination_read]
  simp only [slot_read,fromCut,Quotient.dot,GlueParity.star,star_value]
  apply sum_congr rfl
  intro j _
  simp only [mul_comm]

theorem old_stars {n c : ℕ} (old : Fin c → Q) (hat : Fin c ↪ Fin n) (root : Fin n)
    (different : ∀ j,hat j≠root) (stars : Fin n → Q)
    (test : ∀ i a,pairing (old i) (stars a)=vertex a (hat i)+vertex a root) :
    (∀ u j,pairing (GlueCoordinates.combination old u) (stars (hat j))=u j) ∧
    (∀ u a,a≠root → a∉Set.range hat → pairing (GlueCoordinates.combination old u) (stars a)=0) := by
  constructor
  · intro u j
    rw [combination_read]
    simp [test,vertex,different,hat.injective.eq_iff,mul_ite]
  · intro u a nr outside
    rw [combination_read]
    apply sum_eq_zero
    intro j _
    have not_at : a≠hat j := fun h=>outside ⟨_,h.symm⟩
    simp [test,vertex,not_at,nr]

end Levine.RankSeven.GlueChart
