import Levine.RankSevenData.CycleBits

/-! Each marked graph carries either a list of forced frequencies that pays for
the physical chart, or a nonzero forced frequency with zero syndrome. -/

namespace Levine.RankSeven.CollapsedProof

open Anchor CutSpace Quotient QuotientBridge GraphicMinor SpaceCensus RankEight.Fourier GraphReduction MarkedCycles
open scoped BigOperators Classical

structure Entry where
  graph : List ℕ
  cycles : List MarkedCycles.Witness
  impossible : Bool
  mark : Fin 16
  deriving DecidableEq

def tags {n : ℕ} (d : Levine.Catalogue.Diagram n) (loc : Fin 15 → Point) (hats : List (Fin n)) :=
  hats.map fun v => Cores.tagAt loc (cutMap d.first d.second (vertex v))

private theorem zero_syndrome {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 k.val))
    (z : Code) (forced : vector z ∈ orthogonal (Frozen.physical d k))
    (zero : FrequencyTree.tag z = 0) : z = 0 := by
  let H := orthogonal (Frozen.physical d k)
  have he : (⟨vector z, forced⟩ : H) = 0 :=
    Ambient.syndrome_injective (Frozen.physical d k)
      (Ambient.covers d.first d.second image (Ambient.seven_rank k)) (by
        change Ambient.syndrome (r := 7) (vector z) = Ambient.syndrome (r := 7) (0 : Q)
        calc
          Ambient.syndrome (r := 7) (vector z) = FrequencyTree.tag z := by
            rw [←FrequencyTree.encoded_tag, encoded_vector]
          _ = 0 := zero
          _ = _ := by decide)
  have eq := congrArg (fun x : H => encoded x.val) he
  change encoded (vector z) = encoded (0 : Q) at eq
  rw [encoded_vector] at eq
  exact eq.trans (Fin.ext (by simp [encoded, encode]))

theorem price_or_hard {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 k.val))
    (loc : Fin 15 → Point) (columns : Fin 11 → ℕ)
    (graphs hard : List (List ℕ)) (bank : List Entry) (accepted : Fin 16 → List (List Code))
    (read : ∀ i, Cores.tagAt loc (Ambient.packed 7 k.val (coordinate i)) = columns i)
    (physical : ∃ hats : List (Fin n), hats.Nodup ∧ tags d loc hats ∈ graphs ∧
      ∀ s, d.first (loc s) ∈ hats ∧ d.second (loc s) ∈ hats)
    (coverage : graphs.all (fun g => hard.contains g || bank.any (fun row => row.graph == g)) = true)
    (cycles : bank.all (fun row => row.cycles.all (fun w => CycleBits.projected columns w &&
      row.graph.all (fun s => !(CycleBits.odd (w.selected &&& s))))) = true)
    (payments : bank.all (fun row => if row.impossible then row.cycles.any
      (fun w => decide (w.frequency ≠ 0 ∧ FrequencyTree.tag w.frequency = 0))
      else (accepted row.mark).contains (row.cycles.map MarkedCycles.Witness.frequency)) = true)
    (pay : ∀ (m : Fin 16) (zs : List Code), zs ∈ accepted m →
      (∀ z ∈ zs, vector z ∈ orthogonal (Frozen.physical d k)) →
      VisibleCensus.priceCheck d (BitScores.normals m)) :
    (∃ w, VisibleCensus.priceCheck d w) ∨ ∃ hats : List (Fin n), hats.Nodup ∧ tags d loc hats ∈ hard := by
  obtain ⟨hats, nd, listed, ends⟩ := physical
  have hit := List.all_eq_true.mp coverage (tags d loc hats) listed
  rcases Bool.or_eq_true_iff.mp hit with rest | good
  · exact Or.inr ⟨hats, nd, List.contains_iff_mem.mp rest⟩
  obtain ⟨c, mem, equal⟩ := List.any_eq_true.mp good
  have eq : c.graph = tags d loc hats := beq_iff_eq.mp equal
  have checked := List.all_eq_true.mp cycles c mem
  have actual (w : MarkedCycles.Witness) (hw : w ∈ c.cycles) : vector w.frequency ∈ orthogonal (Frozen.physical d k) := by
    obtain ⟨proj, even⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp checked w hw)
    rw [eq] at even
    apply present d k loc hats ends w (CycleBits.confirms k loc columns read w proj)
    intro z hz
    exact CycleBits.vanishes w.selected z (List.all_eq_true.mp even z hz)
  have chosen := List.all_eq_true.mp payments c mem
  cases h : c.impossible with
  | true =>
    simp only [h, if_true] at chosen
    obtain ⟨w, hw, test⟩ := List.any_eq_true.mp chosen
    obtain ⟨ne, z⟩ := of_decide_eq_true test
    exact (ne (zero_syndrome d k image w.frequency (actual w hw) z)).elim
  | false =>
    simp only [h, Bool.false_eq_true, if_false] at chosen
    refine Or.inl ⟨_, pay c.mark _ (List.contains_iff_mem.mp chosen) ?_⟩
    intro z hz
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp hz
    exact actual w hw

end Levine.RankSeven.CollapsedProof
