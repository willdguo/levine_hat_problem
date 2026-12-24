import Levine.LocalDoubleStackedSearch
import Levine.LocalDoubleSixMasks

/-! UNCOMPILED source proposal: contract label complement to six coordinates. -/

namespace Levine.LocalDoubleCut.SixFrameProposal

open Anchor CutSpace QuotientBridge PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open GraphicMinor LocalDoubleCut.Grid SpaceCensus
open GraphicMinor.Codes (Code xor vector word fromNat)
open private edge_pair from Levine.PhysicalCutEdgeColumns
open private vanish from Levine.LocalDoubleFullColumns
open private full bit_full union union_bit wrong wrong_bit from Levine.LocalDoubleFullMasks
open scoped Classical BigOperators

set_option maxHeartbeats 1500000

variable {q d k n : ℕ} {i j : Point → Fin n} {ss : List Label} {x : Code d}

structure Frame (q d : ℕ) where
  pivots : Fin q → Fin 15
  added : Fin 15 → List (Fin q)
  table : Full.Table 6 d

def changeKey (f : Fin q → Fin 15) (k : ℕ) (a : Cells 6) : List (Fin q) → Cells 6
  | [] => a
  | j :: js => xor (edgeKey (field k) (f j)) (changeKey f k a js)

def Frame.valid (k : ℕ) (ss : List Label) (t : Frame q d) :=
  (List.finRange 15).all fun e =>
    changeKey t.pivots k (edgeKey (field k) e) (t.added e) ==
      cell (labelSum ss (t.table.route e).blocks) (t.table.base e)

private theorem read_key (k : ℕ) (z : Quotient.Cube 10) (e : Fin 15) :
    pairing (vector (edgeKey (r:=6) (field k) e)) z = packed 6 k z (numbered e) := by
  simpa only [Codes.vector_word] using edge_pair (r:=6) (field k) (field_read k) e (word z)

private theorem changed (f : Fin q → Fin 15) (z : Quotient.Cube 10)
    (zero : ∀ a, packed 6 k z (numbered (f a)) = 0) (a : Cells 6) (js : List (Fin q)) :
    pairing (vector (changeKey f k a js)) z = pairing (vector a) z := by
  induction js with
  | nil => rfl
  | cons p ps ih =>
    rw [changeKey, Codes.vector_xor, show ∀ a b : Quotient.Cube 10,
        pairing (a+b) z = pairing a z + pairing b z from
      fun _ _ => by simp [pairing, Quotient.dot, add_mul, Finset.sum_add_distrib],
      read_key,zero,zero_add,ih]

variable {t : Frame q d}

theorem Frame.read (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=6) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 k))
    (X : Fin n → Bit) (zero : ∀ a, cutMap i j X (numbered (t.pivots a)) = 0) :
    ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (vector (t.table.column x e)) y := by
  have hc : coordinates (cutMap i j X) ∈ decode (Archive.basis 6 k) := by
    rw [← chart]
    exact LinearMap.mem_range_self (projected i j) X
  obtain ⟨z,hz⟩ := (packed_range (r:=6) (k:=k) _).mpr hc
  refine ⟨tail z,fun e => ?_⟩
  let a := changeKey t.pivots k (edgeKey (field k) e) (t.added e)
  let blocks := (t.table.route e).blocks
  let b := cell (labelSum ss blocks) (combine 6 x blocks)
  have relation : a = cell (labelSum ss blocks) (t.table.base e) :=
    beq_iff_eq.mp (List.all_eq_true.mp ok e (List.mem_finRange e))
  have sum : xor a b = cell 0 (t.table.column x e) := by
    rw [relation]
    unfold b
    rw [xor_cell,show xor (labelSum ss blocks) (labelSum ss blocks) = 0
      from Fin.ext (Nat.xor_self _)]
    rfl
  have inside : packed 6 k z ∈ LinearMap.range (cutMap i j) := ⟨X,hz.symm⟩
  have vz : pairing (vector b) z = 0 :=
    (mem_orthogonal _ _).mp (computed_normal _ model blocks) z inside
  have va : pairing (vector a) z = cutMap i j X (numbered e) := by
    have kill (j : Fin q) : packed 6 k z (numbered (t.pivots j)) = 0 := by rw [hz, zero]
    unfold a
    rw [changed _ _ kill, read_key, hz]
  rw [← vanish, ← sum, Codes.vector_xor,
    show pairing (vector a + vector b) z = pairing (vector a) z + pairing (vector b) z by
      simp [pairing, Quotient.dot, add_mul, Finset.sum_add_distrib], vz, add_zero, va]



/- A fixed coordinate permutation brings the chosen 2x2 minor to the
   last two coordinates. The determinant gate is checked for every lift. -/
structure Hint (q d : ℕ) where
  frame : Frame q d
  pivot : Six.Pivot
  perm : Equiv.Perm (Fin 6)

private def matrix (h : Hint q d) : OneExtra.Matrix 6 :=
  fun e u => wrong h.frame.table e 0 (h.perm u)

private theorem read_matrix (h : Hint q d) (x : Code d) (e : Fin 15) :
    OneExtra.read (matrix h) x.val e =
      (vector (h.frame.table.column x e)) ∘ h.perm := by
  funext u
  simp only [OneExtra.read,matrix,wrong_bit,show (0 : Code 6).val = 0 from rfl,
    Nat.zero_testBit,Bool.xor_false,Function.comp_apply]
  rfl

private theorem pairing_perm (p : Equiv.Perm (Fin 6)) (a b : Quotient.Cube 6) :
    pairing (a ∘ p) (b ∘ p) = pairing a b := by
  change (∑ u, a (p u) * b (p u)) = ∑ u, a u * b u
  exact Equiv.sum_comp p (fun u => a u * b u)

private theorem graphic {h : Hint q d} (ok : h.frame.valid k ss = true)
    (model : Models (physicalSpace (r:=6) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 k))
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6+q)
    (one : Six.det (OneExtra.read (matrix h) x.val h.pivot.1)
      (OneExtra.read (matrix h) x.val h.pivot.2) = 1) :
    ∃ m ∈ Full.Roster.masks, ∀ e, m.testBit (word
      (Six.project (OneExtra.read (matrix h) x.val h.pivot.1)
        (OneExtra.read (matrix h) x.val h.pivot.2)
        (OneExtra.read (matrix h) x.val e))).val = true := by
  simp only [read_matrix] at one ⊢
  let edges : Fin (q+2) → Point :=
    Fin.cons (numbered h.pivot.1)
      (Fin.cons (numbered h.pivot.2) (fun u => numbered (h.frame.pivots u)))
  refine Contraction.graphic (i:=i) (j:=j) edges (by omega) ?_
  intro X same
  obtain ⟨y,eq⟩ := Frame.read ok model chart X (fun u => by
    simpa [edges] using same u.succ.succ)
  let y' := y ∘ h.perm
  have eq' (e : Fin 15) : cutMap i j X (numbered e) =
      pairing (vector (h.frame.table.column x e) ∘ h.perm) y' :=
    (eq e).trans (pairing_perm h.perm _ y).symm
  have vanishA : pairing (vector (h.frame.table.column x h.pivot.1) ∘ h.perm) y' = 0 :=
    (eq' _).symm.trans (by simpa [edges] using same 0)
  have vanishB : pairing (vector (h.frame.table.column x h.pivot.2) ∘ h.perm) y' = 0 :=
    (eq' _).symm.trans (by simpa [edges] using same (Fin.succ (0 : Fin (q+1))))
  exact ⟨Six.low y',fun e => (eq' e).trans (Six.reads one _ _ vanishA vanishB)⟩

open private bad det_bit conflict occurs_bit from Levine.LocalDoubleSixMasks

private theorem not_bad {h : Hint q d} (ok : h.frame.valid k ss = true)
    (model : Models (physicalSpace (r:=6) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 k))
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6+q) :
    (bad d (matrix h) h.pivot).testBit x.val ≠ true := by
  intro hit
  rw [bad,Nat.testBit_and,Nat.testBit_xor,bit_full] at hit
  obtain ⟨on,off⟩ := Bool.and_eq_true_iff.mp hit
  have one : Six.det (OneExtra.read (matrix h) x.val h.pivot.1)
      (OneExtra.read (matrix h) x.val h.pivot.2) = 1 := by
    rw [←det_bit,on];rfl
  obtain ⟨m,mem,yes⟩ := graphic ok model chart dim one
  have clear : (conflict d (matrix h) h.pivot m).testBit x.val = false := by
    apply Bool.eq_false_iff.mpr
    intro blocked
    obtain ⟨u,_,hh⟩ := (union_bit _ _ _).mp blocked
    split at hh
    · simp at hh
    · rename_i fail
      obtain ⟨e,rfl⟩ := occurs_bit _ _ _ hh
      exact fail (yes e)
  have seen := (union_bit (fun z => full d ^^^ conflict d (matrix h) h.pivot z)
    Full.Roster.masks x.val).mpr
    ⟨m,mem,by rw [Nat.testBit_xor,bit_full,clear];rfl⟩
  rw [seen] at off
  contradiction

/-- Contracted edges may become loops. Therefore only the sound bad
pair mask is removed, not Six.permitted's original no-loop test. -/
private def retain (d : ℕ) (ts : List (Hint q d)) :=
  full d ^^^ union (fun h => bad d (matrix h) h.pivot) ts

private theorem retain_bit {ts : List (Hint q d)}
    (ok : ts.all (fun h => h.frame.valid k ss) = true)
    (model : Models (physicalSpace (r:=6) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 k))
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6+q) :
    (retain d ts).testBit x.val = true := by
  have clear : (union (fun h : Hint q d => bad d (matrix h) h.pivot) ts).testBit x.val = false := by
    apply Bool.eq_false_iff.mpr
    intro hh
    obtain ⟨h,mem,hit⟩ := (union_bit _ _ _).mp hh
    exact not_bad (List.all_eq_true.mp ok h mem) model chart dim hit
  rw [retain,Nat.testBit_xor,bit_full,clear]
  rfl

open RankSeven ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse
open private used from Levine.ChartWalshCombined
open private force force_eq from Levine.ChartWalshSparse
open private scan scan_sound from Levine.LocalDoubleFull
open Full (gather gather_bit)

def remaining (rot : List (Move (6+4))) (ts : List (Hint q d)) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := gather d (Bundle.union rot e.scheme prices)
  retain d ts ^^^ (retain d ts &&& paid)

def test (rot : List (Move (6+4))) (k : ℕ) (ts : List (Hint q d)) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  decide ((6+4)-(FourSubspaces.basis p).length = 6+q) &&
    ts.all (fun h => h.frame.valid k e.scheme.basis) && e.scheme.valid 6 p &&
    scan (fun a => force (Basic.reduced 6 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (remaining rot ts e w)

theorem resolved {rot : List (Move (6+4))} (ok : Rotates (r:=6) rot)
    (patterns : Patterns 6) (ts : List (Hint q d)) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index)
    (yes : test rot k ts e w guard p = true) : Star.Resolved 6 k w guard p := by
  intro n i j distinct _ chart rank T image
  obtain ⟨inputs,checks⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨both,sv⟩ := Bool.and_eq_true_iff.mp inputs
  obtain ⟨size,tv⟩ := Bool.and_eq_true_iff.mp both
  obtain ⟨x,hx⟩ := index_of_valid image sv
  have full := Ambient.covers i j chart rank
  have dim := Star.rank_eq chart rank image
  rw [of_decide_eq_true size] at dim
  have live := retain_bit tv hx chart dim
  let cs := e.indices.filterMap (fun i => w.prices[i]?)
  cases hit : (Bundle.union rot e.scheme cs).testBit (32*x.val+31) with
  | true =>
    obtain ⟨c,hc,h⟩ := used rot e.scheme cs _ hit
    obtain ⟨a,_,mem⟩ := List.mem_filterMap.mp hc
    exact Or.inl ⟨c,List.mem_of_getElem? mem,nonnegative ok full image sv x hx c h⟩
  | false =>
    refine Or.inr ⟨e.address x.val,maskAt 6 e.scheme x,
      maskAt_iff patterns full image sv x hx,?_⟩
    have bit : (remaining rot ts e w).testBit x.val = true := by
      rw [remaining,Nat.testBit_xor,Nat.testBit_and,gather_bit,live]
      change (true ^^ (true && (Bundle.union rot e.scheme cs).testBit (32*x.val+31))) = true
      rw [hit]
      rfl
    have checked := scan_sound _ _ _ _ checks x.val x.isLt bit
    simpa only [Nat.zero_add,force_eq,Basic.reduced_eq patterns,
      show fromNat d x.val = x from Fin.ext (Nat.mod_eq_of_lt x.isLt)] using checked

end Levine.LocalDoubleCut.SixFrameProposal
