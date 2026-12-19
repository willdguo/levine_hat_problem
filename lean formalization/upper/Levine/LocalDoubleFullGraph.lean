import Levine.LocalDoubleFullColumns
import Levine.StarCutCompletions
import Levine.GraphicMinorDual

/-! Choose four vertex stars whose images form a basis of the quotient.
For a full image no additional coordinate is needed to evaluate cuts.
Consequently every column is the difference of two of five labels,
including zero. The chosen stars need not be adjacent to a common vertex. -/

namespace Levine.LocalDoubleCut.Full

open Anchor CutSpace QuotientBridge PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open GraphicMinor LocalDoubleCut.Grid GraphReduction SpaceCensus
open GraphicMinor.Codes (Code vector word)
open scoped BigOperators Classical

set_option maxHeartbeats 1250000

variable {r d k n : ℕ} {ss : List Label} {x : Code d} {t : Table r d}
    {i j : Point → Fin n}

private theorem value (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) (e : Fin 15)
    {c : Point → Bit} (member : c ∈ LinearMap.range (cutMap i j))
    {y : Quotient.Cube r} (read : coordinates c = quotientMap r k y) :
    c (numbered e) = pairing (vector (t.column x e)) y := by
  have hc : coordinates c ∈ decode (Archive.basis r k) := by
    rw [read, ← quotient_range]; exact LinearMap.mem_range_self _ y
  obtain ⟨z,hz⟩ := (packed_range c).mpr hc
  have eq : tail z = y :=
    quotient_injective rank ((coordinates_packed z).symm.trans ((congrArg coordinates hz).trans read))
  rw [← eq, ← hz]
  exact Table.read ok model e z (hz.symm ▸ member)

theorem nonzero (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (distinct : ∀ v, i v ≠ j v) (e : Fin 15) : t.column x e ≠ 0 := by
  let v := numbered e
  let c := cutMap i j (vertex (i v))
  have hc : coordinates c ∈ decode (Archive.basis r k) := by
    rw [← chart]; exact LinearMap.mem_range_self (projected i j) (vertex (i v))
  obtain ⟨z,hz⟩ := (packed_range c).mpr hc
  have ev := Table.read ok model e z (hz.symm ▸ LinearMap.mem_range_self _ _)
  intro zero
  rw [hz, zero] at ev
  change c v = _ at ev
  simp [c, star_value, distinct v, pairing, Quotient.dot, Codes.vector] at ev

theorem physical_pairs (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r) :
    ∃ b : Fin r → Quotient.Cube r, ∀ e, GraphicMinor.pair b (vector (t.column x e)) := by
  obtain ⟨A,hat,card,read,_,inc,span⟩ := StarCutCompletions.physical_basis i j
  have size : Fintype.card A = r := by rw [Fintype.card_coe,card,chart,rank]
  let perm := Fintype.equivFinOfCardEq size
  have inj : Function.Injective hat := by
    intro a b he
    exact Subtype.ext ((read a).symm.trans ((congrArg (fun h => projected i j (vertex h)) he).trans (read b)))
  let stars := fun a : A => cutMap i j (vertex (hat a))
  have gen (u : Fin r) : ∃ f : A → Bit, ∀ e : Fin 15,
      vector (t.column x e) u = ∑ a, f a * stars a (numbered e) := by
    have goal : quotientMap r k (coordinate u) ∈
        (Submodule.span Bit (Set.range stars)).map coordinates := by
      rw [span, chart, ← quotient_range]
      exact LinearMap.mem_range_self _ _
    obtain ⟨c,hc,hy⟩ := goal
    have reach : c ∈ LinearMap.range (Fintype.linearCombination Bit stars) := by
      rw [Fintype.range_linearCombination]; exact hc
    obtain ⟨f,hf⟩ := reach
    refine ⟨f,fun e => ?_⟩
    have he := value ok model rank e (inc hc) hy
    rw [pairing_coordinate, ← hf, Fintype.linearCombination_apply, Finset.sum_apply] at he
    exact he.symm
  choose f hf using gen
  let b := fun a : Fin r => fun u => f u (perm.symm a)
  let label := fun z : Fin n => fun u => ∑ a : A, f u a * (if hat a = z then 1 else 0)
  have atom (z : Fin n) : GraphicMinor.atom b (label z) := by
    by_cases h : ∃ a, hat a = z
    · obtain ⟨a,rfl⟩ := h
      right
      refine ⟨perm a, ?_⟩
      funext u
      simp [label,b,inj.eq_iff]
    · left
      push_neg at h
      funext u
      simp [label,h]
  refine ⟨b, fun e => ⟨_,_,atom (i (numbered e)),atom (j (numbered e)),?_⟩⟩
  funext u
  simp only [Pi.add_apply,hf,stars,star_value,mul_add,Finset.sum_add_distrib,label]

theorem graphic {u : Table 4 d} (ok : u.valid k ss = true)
    (model : Models (physicalSpace (r:=4) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 4 k))
    (rank : Module.finrank Bit (decode (Archive.basis 4 k)) = 4) :
    ∃ a b c d : Code 4, ∀ e, (Forbidden.mask a b c d).testBit (u.column x e).val = true := by
  obtain ⟨b,hb⟩ := physical_pairs ok model chart rank
  refine ⟨word (b 0),word (b 1),word (b 2),word (b 3),fun e => ?_⟩
  simpa only [Codes.word_vector] using Dual.mask_pair b _ (hb e)

end Levine.LocalDoubleCut.Full
