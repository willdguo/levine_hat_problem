import Levine.LocalDoubleStackedSearch

/-! Contract q chosen edges to leave five coordinates. On every assignment
where a further edge has a nonzero pivot bit, contract it as well. The
resulting four-dimensional columns must fit a graphic roster. Both the
pivot bit and the projected columns are evaluated for all lifts at once.
No assertion about a lift is made when the selected bit vanishes. -/

namespace Levine.LocalDoubleCut.FiveFrame

open Anchor CutSpace QuotientBridge PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open GraphicMinor LocalDoubleCut.Grid SpaceCensus
open GraphicMinor.Codes (Code xor vector word fromNat)
open private edge_pair from Levine.PhysicalCutEdgeColumns
open private vanish from Levine.LocalDoubleFullColumns
open private full bit_full union union_bit wrong wrong_bit from Levine.LocalDoubleFullMasks
open private drop project plane bad conflict occurs_bit from Levine.LocalDoubleFiveMasks
open scoped Classical BigOperators

set_option maxHeartbeats 1500000

variable {q d k n : ℕ} {i j : Point → Fin n} {ss : List Label} {x : Code d}

structure Frame (q d : ℕ) where
  pivots : Fin q → Fin 15
  added : Fin 15 → List (Fin q)
  table : Full.Table 5 d
  pivot : Five.Pivot

def changeKey (f : Fin q → Fin 15) (k : ℕ) (a : Cells 5) : List (Fin q) → Cells 5
  | [] => a
  | j :: js => xor (edgeKey (field k) (f j)) (changeKey f k a js)

def Frame.valid (k : ℕ) (ss : List Label) (t : Frame q d) :=
  (List.finRange 15).all fun e =>
    changeKey t.pivots k (edgeKey (field k) e) (t.added e) ==
      cell (labelSum ss (t.table.route e).blocks) (t.table.base e)

private theorem read_key (k : ℕ) (z : Quotient.Cube 9) (e : Fin 15) :
    pairing (vector (edgeKey (r:=5) (field k) e)) z = packed 5 k z (numbered e) := by
  simpa only [Codes.vector_word] using edge_pair (r:=5) (field k) (field_read k) e (word z)

private theorem changed (f : Fin q → Fin 15) (z : Quotient.Cube 9)
    (zero : ∀ a, packed 5 k z (numbered (f a)) = 0) (a : Cells 5) (js : List (Fin q)) :
    pairing (vector (changeKey f k a js)) z = pairing (vector a) z := by
  induction js with
  | nil => rfl
  | cons p ps ih =>
    rw [changeKey, Codes.vector_xor, show ∀ a b : Quotient.Cube 9,
        pairing (a+b) z = pairing a z + pairing b z from
      fun _ _ => by simp [pairing, Quotient.dot, add_mul, Finset.sum_add_distrib],
      read_key,zero,zero_add,ih]

variable {t : Frame q d}

theorem Frame.read (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=5) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 5 k))
    (X : Fin n → Bit) (zero : ∀ a, cutMap i j X (numbered (t.pivots a)) = 0) :
    ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (vector (t.table.column x e)) y := by
  have hc : coordinates (cutMap i j X) ∈ decode (Archive.basis 5 k) := by
    rw [← chart]
    exact LinearMap.mem_range_self (projected i j) X
  obtain ⟨z,hz⟩ := (packed_range (r:=5) (k:=k) _).mpr hc
  refine ⟨tail z,fun e => ?_⟩
  let a := changeKey t.pivots k (edgeKey (field k) e) (t.added e)
  let blocks := (t.table.route e).blocks
  let b := cell (labelSum ss blocks) (combine 5 x blocks)
  have relation : a = cell (labelSum ss blocks) (t.table.base e) :=
    beq_iff_eq.mp (List.all_eq_true.mp ok e (List.mem_finRange e))
  have sum : xor a b = cell 0 (t.table.column x e) := by
    rw [relation]
    unfold b
    rw [xor_cell,show xor (labelSum ss blocks) (labelSum ss blocks) = 0
      from Fin.ext (Nat.xor_self _)]
    rfl
  have inside : packed 5 k z ∈ LinearMap.range (cutMap i j) := ⟨X,hz.symm⟩
  have vz : pairing (vector b) z = 0 :=
    (mem_orthogonal _ _).mp (computed_normal _ model blocks) z inside
  have va : pairing (vector a) z = cutMap i j X (numbered e) := by
    have kill (j : Fin q) : packed 5 k z (numbered (t.pivots j)) = 0 := by rw [hz, zero]
    unfold a
    rw [changed _ _ kill, read_key, hz]
  rw [← vanish, ← sum, Codes.vector_xor,
    show pairing (vector a + vector b) z = pairing (vector a) z + pairing (vector b) z by
      simp [pairing, Quotient.dot, add_mul, Finset.sum_add_distrib], vz, add_zero, va]

private def low (b : Fin 5) (u : Quotient.Cube 5) : Quotient.Cube 4 :=
  fun j => u (drop b j)

private theorem trim (b : Fin 5) (v y : Quotient.Cube 5) (h : v b = 0) :
    pairing v y = pairing (low b v) (low b y) := by
  change (∑ j, v j * y j) = ∑ j, low b v j * low b y j
  fin_cases b <;> simp [Fin.sum_univ_succ,low,drop] at h ⊢ <;>
    simp [h] <;> ac_rfl

private theorem projected_pair (b : Fin 5) (a u y : Quotient.Cube 5)
    (one : a b = 1) (zero : pairing a y = 0) :
    pairing u y = pairing (project b a u) (low b y) := by
  have vanish : (u + u b • a) b = 0 := by
    change u b + u b * a b = 0
    rw [one,mul_one]
    exact (by decide : ∀ c : Bit, c+c=0) _
  have add : pairing (u + u b • a) y = pairing u y + u b * pairing a y := by
    simp [pairing, Quotient.dot, add_mul, Finset.sum_add_distrib, Finset.mul_sum, mul_assoc]
  rw [zero,mul_zero,add_zero] at add
  exact add.symm.trans (trim b _ y vanish)

private def matrix (t : Frame q d) : Five.Matrix :=
  fun e => wrong t.table e 0

private theorem read_matrix (t : Frame q d) (x : Code d) (e : Fin 15) :
    Five.read (matrix t) x.val e = vector (t.table.column x e) := by
  funext j
  simp only [Five.read,matrix,wrong_bit,show (0 : Code 5).val = 0 from rfl,
    Nat.zero_testBit,Bool.xor_false]
  rfl

private theorem graphic (ok : t.valid k ss = true)
    (model : Models (physicalSpace (r:=5) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 5 k))
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 5+q)
    (one : Five.read (matrix t) x.val t.pivot.1 t.pivot.2 = 1) :
    ∃ m ∈ Full.Roster.masks, ∀ e, m.testBit (word
      (project t.pivot.2 (Five.read (matrix t) x.val t.pivot.1)
        (Five.read (matrix t) x.val e))).val = true := by
  simp only [read_matrix] at one ⊢
  let edges : Fin (q+1) → Point :=
    Fin.cons (numbered t.pivot.1) (fun u => numbered (t.pivots u))
  refine Contraction.graphic (i:=i) (j:=j) edges (by omega) ?_
  intro X same
  obtain ⟨y,eq⟩ := Frame.read ok model chart X (fun u => by
    simpa [edges] using same u.succ)
  have van : pairing (vector (t.table.column x t.pivot.1)) y = 0 :=
    (eq _).symm.trans (by simpa [edges] using same 0)
  exact ⟨low t.pivot.2 y, fun e => (eq e).trans (projected_pair _ _ _ y one van)⟩

private def retain (d : ℕ) (ts : List (Frame q d)) :=
  full d ^^^ Full.Stacked.reject d ts
    (fun t => matrix t t.pivot.1 t.pivot.2) (fun t => plane (matrix t) t.pivot)

private theorem retain_bit {ts : List (Frame q d)}
    (ok : ts.all (Frame.valid k ss) = true)
    (model : Models (physicalSpace (r:=5) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 5 k))
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 5+q) :
    (retain d ts).testBit x.val = true := by
  rw [retain,Full.Stacked.reject_eq,Nat.testBit_xor,bit_full]
  suffices h : (union (fun t : Frame q d => bad d (matrix t) t.pivot) ts).testBit x.val ≠ true by
    simp only [Full.Stacked.pass,Full.Roster.sparse_eq]
    change (true ^^ (union (fun t : Frame q d => bad d (matrix t) t.pivot) ts).testBit x.val) = true
    rw [Bool.eq_false_iff.mpr h]
    rfl
  intro hit
  obtain ⟨t,mem,h⟩ := (union_bit _ _ _).mp hit
  let p := t.pivot
  let v := matrix t
  change (bad d v p).testBit x.val = true at h
  rw [bad,Nat.testBit_and,Nat.testBit_xor,bit_full] at h
  obtain ⟨on,off⟩ := Bool.and_eq_true_iff.mp h
  have one : Five.read v x.val p.1 p.2 = 1 := by rw [Five.read,on];rfl
  obtain ⟨m,inside,yes⟩ := graphic (List.all_eq_true.mp ok t mem) model chart dim one
  have clear : (conflict d v p m).testBit x.val = false := by
    apply Bool.eq_false_iff.mpr
    intro blocked
    obtain ⟨s,_,hit⟩ := (union_bit _ _ _).mp blocked
    split at hit
    · simp at hit
    · rename_i fail
      obtain ⟨e,rfl⟩ := occurs_bit _ _ _ hit
      exact fail (yes e)
  have seen := (union_bit (fun z => full d ^^^ conflict d v p z) Full.Roster.masks x.val).mpr
    ⟨m,inside,by rw [Nat.testBit_xor,bit_full,clear];rfl⟩
  rw [seen] at off
  contradiction


open RankSeven ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse
open private used from Levine.ChartWalshCombined
open private force force_eq from Levine.ChartWalshSparse
open private scan scan_sound from Levine.LocalDoubleFull
open Full (gather gather_bit)

def remaining (rot : List (Move (5+4))) (ts : List (Frame q d)) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := gather d (Bundle.union rot e.scheme prices)
  retain d ts ^^^ (retain d ts &&& paid)

def test (rot : List (Move (5+4))) (k : ℕ) (ts : List (Frame q d)) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  decide ((5+4)-(FourSubspaces.basis p).length = 5+q) &&
    ts.all (Frame.valid k e.scheme.basis) && e.scheme.valid 5 p &&
    scan (fun a => force (Basic.reduced 5 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (remaining rot ts e w)

theorem resolved {rot : List (Move (5+4))} (ok : Rotates (r:=5) rot)
    (patterns : Patterns 5) (ts : List (Frame q d)) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index)
    (yes : test rot k ts e w guard p = true) : Star.Resolved 5 k w guard p := by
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
    refine Or.inr ⟨e.address x.val,maskAt 5 e.scheme x,
      maskAt_iff patterns full image sv x hx,?_⟩
    have bit : (remaining rot ts e w).testBit x.val = true := by
      rw [remaining,Nat.testBit_xor,Nat.testBit_and,gather_bit,live]
      change (true ^^ (true && (Bundle.union rot e.scheme cs).testBit (32*x.val+31))) = true
      rw [hit]
      rfl
    have checked := scan_sound _ _ _ _ checks x.val x.isLt bit
    simpa only [Nat.zero_add,force_eq,Basic.reduced_eq patterns,
      show fromNat d x.val = x from Fin.ext (Nat.mod_eq_of_lt x.isLt)] using checked

end Levine.LocalDoubleCut.FiveFrame
