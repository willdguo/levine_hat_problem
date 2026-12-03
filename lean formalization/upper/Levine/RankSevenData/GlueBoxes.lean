import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.List.Basic

/-! Each exterior slot with one or two old endpoints contributes a small
list of possible boundary masks. Addition of these masks is bitwise XOR.
An upper table estimates a Fourier coefficient from the current boundary
and the numbers of remaining contributions of the two kinds. The search
discards a box as soon as the sum of the estimates pays the price. -/

namespace Levine.RankSeven.GlueBoxes

structure Step where
  slot : ℕ
  pair : Bool
  deriving DecidableEq

abbrev Boundary := ℕ → ℕ
abbrev Table := ℕ → ℕ → ℕ → ℕ → ℕ

def tally (pair : Bool) (u : ℕ) (remaining : List Step) : ℕ :=
  (remaining.filter (fun s=> (s.pair == pair) && u.testBit s.slot)).length

def update (current : Boundary) (s : Step) (mask : ℕ) : Boundary :=
  fun u=>if u.testBit s.slot then current u ^^^ mask else current u

def cost (F : ℕ → ℕ → ℕ) (xs : List ℕ) (b : Boundary) :=
  (xs.map (fun u=>F u (b u))).sum

def top (B : Table) (remaining : List Step) (b : Boundary) (u : ℕ) :=
  B u (tally false u remaining) (tally true u remaining) (b u)

def cuts (B : Table) (limit : ℕ) (xs : List ℕ) (remaining : List Step) (b : Boundary) :=
  xs.any (fun u=>top B remaining b u == 0) ||
    decide ((xs.map (top B remaining b)).sum ≤ limit)

def check (B : Table) (limit : ℕ) (xs : List ℕ) (opts : Bool → List ℕ)
    (finish : Boundary → Bool) : List Step → Boundary → Bool
  | [], b => cuts B limit xs [] b || finish b
  | s::l, b => cuts B limit xs (s::l) b ||
      (opts s.pair).all (fun v=>check B limit xs opts finish l (update b s v))

inductive Completes (opts : Bool → List ℕ) : List Step → Boundary → Boundary → Prop where
  | nil (b : Boundary) : Completes opts [] b b
  | cons {s : Step} {l : List Step} {b z : Boundary} {v : ℕ}
      (mem : v∈opts s.pair) (tail : Completes opts l (update b s v) z) :
      Completes opts (s::l) b z

private theorem map_mono (xs : List ℕ) (f g : ℕ→ℕ) (h : ∀ u∈xs,f u≤g u) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons u l ih =>
    simp only [List.map_cons,List.sum_cons]
    exact Nat.add_le_add (h u (List.mem_cons_self ..)) (ih (fun i m=>h i (List.mem_cons_of_mem _ m)))

private theorem bound (opts : Bool → List ℕ) (F : ℕ → ℕ → ℕ) (B : Table)
    (base : ∀ u z,F u z ≤ B u 0 0 z)
    (one : ∀ u a b z,∀ v∈opts false,B u a b (z ^^^ v)≤B u (a+1) b z)
    (two : ∀ u a b z,∀ v∈opts true,B u a b (z ^^^ v)≤B u a (b+1) z)
    {l : List Step} {b z : Boundary} (legal : Completes opts l b z) (u : ℕ) :
    F u (z u)≤top B l b u := by
  induction legal with
  | nil b => exact base _ _
  | @cons s l b z v hv _ ih =>
    apply ih.trans
    cases h:u.testBit s.slot <;> cases hs:s.pair <;>
      simp only [top,tally,update,List.filter_cons,h,hs,Bool.and_false,Bool.and_true,
        Bool.false_eq_true,beq_self_eq_true,if_true,if_false,
        Bool.false_and,Bool.true_and,List.length_cons,le_refl] at *
    · exact one _ _ _ _ _ hv
    · exact two _ _ _ _ _ hv

/-- Zero is reserved for a forbidden frequency. Actual frequencies have
positive encoded weights, even when the unshifted coefficient is negative. -/
theorem sound (xs : List ℕ) (opts : Bool → List ℕ) (F : ℕ → ℕ → ℕ) (B : Table) (limit : ℕ)
    (base : ∀ u z,F u z≤B u 0 0 z)
    (one : ∀ u a b z,∀ v∈opts false,B u a b (z ^^^ v)≤B u (a+1) b z)
    (two : ∀ u a b z,∀ v∈opts true,B u a b (z ^^^ v)≤B u a (b+1) z)
    (finish : Boundary → Bool) {l : List Step} {b z : Boundary} (legal : Completes opts l b z)
    (positive : ∀ u∈xs,0<F u (z u)) (yes : check B limit xs opts finish l b=true) :
    cost F xs z≤limit ∨ finish z=true := by
  have pruned {l : List Step} {b : Boundary} (ok : cuts B limit xs l b=true)
      (walk : Completes opts l b z) : cost F xs z≤limit := by
    rcases Bool.or_eq_true_iff.mp ok with forbidden|small
    · obtain ⟨u,mem,v⟩:=List.any_eq_true.mp forbidden
      have zero : top B l b u=0 := beq_iff_eq.mp v
      have h:=bound opts F B base one two walk u
      rw [zero] at h
      exact ((not_lt_of_ge h) (positive u mem)).elim
    · exact (map_mono xs _ _ (fun u _=>bound opts F B base one two walk u)).trans (of_decide_eq_true small)
  induction legal with
  | nil b =>
    rcases Bool.or_eq_true_iff.mp yes with early|finished
    · exact Or.inl (pruned early (.nil _))
    · exact Or.inr finished
  | @cons s l b z v hv walk ih =>
    rcases Bool.or_eq_true_iff.mp yes with early|later
    · exact Or.inl (pruned early (.cons hv walk))
    · apply ih <;> first | exact positive | exact List.all_eq_true.mp later v hv | exact pruned

end Levine.RankSeven.GlueBoxes
