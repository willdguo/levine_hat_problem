import Levine.LowStarSearch
import Levine.CensusStars
import Levine.GraphRankOnePlacement

/-! A chart records the actual distinct hats of a graph, together with the
star of each hat. If all vertex stars project to a line that omits a vector
of the prescribed quotient, the graph cannot realize that quotient. -/

namespace Levine.LowStarChart

open Anchor CutSpace QuotientBridge GraphReduction SpaceCensus
open private mask_small physical_tag from Levine.CensusStars

def words : Basis → List Code
  | [] => [0]
  | a::b => let t := words b; t ++ t.map (fun w => wordXor w a)

theorem mem_words (b : Basis) (w : Code) : w∈words b ↔ w∈items b := by
  induction b generalizing w with
  | nil => simp [words,items]
  | cons a b ih => simp only [words,items,List.mem_append,Finset.mem_union,List.mem_map,Finset.mem_image,ih]

def candidates (b : Basis) : List ℕ :=
  (words b).flatMap fun q => (List.finRange 16).map (CensusStars.liftMask q)

theorem candidate_iff (b : Basis) (w : ℕ) : w∈candidates b ↔ w∈CensusStars.family b := by
  simp only [candidates,CensusStars.family,List.mem_flatMap,List.mem_filter,List.mem_finRange,
    true_and,decide_eq_true_eq,mem_words]

structure Pattern {n : ℕ} (i j : Point → Fin n) (s : List ℕ) where
  hats : List (Fin n)
  tag : Fin n → ℕ
  distinct : hats.Nodup
  names : hats.map tag=s
  reads : ∀ k (v : Fin 15), (tag k).testBit v.val=
    (decide (k=i (numbered v)) != decide (k=j (numbered v)))
  ends : ∀ v, i v∈hats ∧ j v∈hats

theorem Pattern.carries {n : ℕ} {i j : Point → Fin n} {s : List ℕ} (p : Pattern i j s) :
    GraphRankOne.Carries s i j := by
  rw [← p.names]
  exact GraphRankOne.carries_stars p.hats p.distinct p.tag i j p.reads

theorem from_search (b : Basis) {n : ℕ} (i j : Point → Fin n) (dist : ∀ v,i v≠j v)
    (im : LinearMap.range (projected i j)=decode b) (bySlot : ℕ → List ℕ)
    (coversBit : ∀ m∈candidates b,∀ v<15,m.testBit v=true → m &&& (2^v-1)=0 → m∈bySlot v)
    (accept : List ℕ → Bool) (roster : List (List ℕ))
    (pass : LowStarSearch.visit bySlot accept 30 0 0 15 0 []=true)
    (leaf : ∀ ys,accept ys=true → ∃ s∈roster,s.Perm ys) :
    ∃ s∈roster, Nonempty (Pattern i j s) := by
  choose tag member eq using fun k => physical_tag b i j k
    (im ▸ LinearMap.mem_range_self (projected i j) (vertex k))
  obtain ⟨hats,nd,mem,ends⟩ := StarSearch.order_physical i j dist tag eq (candidates b) roster
    (fun k _ => (candidate_iff b _).mpr (member k))
    (fun m hm => mask_small b ((candidate_iff b m).mp hm)) (by
      intro xs len tags small nz count
      obtain ⟨ys,mem,perm⟩ := LowStarSearch.complete bySlot accept pass xs len
        (fun m hm => coversBit m (tags m hm)) small nz count
      obtain ⟨s,hs,hp⟩ := leaf ys mem
      exact ⟨s,hs,hp.trans perm⟩)
  exact ⟨hats.map tag,mem,⟨hats,tag,nd,rfl,eq,ends⟩⟩

def star (m : ℕ) (v : Point) : Bit := if m.testBit (numbered.symm v).val then 1 else 0

private theorem coordinates_lift (q : Code) (a : Fin 16) :
    coordinates (star (CensusStars.liftMask q a))=vector q := by
  have mask : Quotient.encode (vector q)=q.val := congrArg Fin.val (encoded_vector q)
  have eq : star (CensusStars.liftMask q a)=zeroSection (vector q)+QuotientSymmetry.simplex (pointOfNat a.val) := by
    funext v
    let s := numbered.symm v
    have zero := section_bit (vector q) s
    rw [mask] at zero
    have one := simplex_bit a s
    simp only [s,Equiv.apply_symm_apply] at zero one
    simp only [star,CensusStars.liftMask,Nat.testBit_mod_two_pow,decide_eq_true (numbered.symm v).isLt,
      Bool.true_and,Nat.testBit_xor,zero,one,bits,member,Pi.add_apply,QuotientSymmetry.simplex]
    exact (by decide : ∀ x y : Bit, (if decide (x≠0) ^^ decide (y≠0) then (1:Bit) else 0)=x+y) _ _
  rw [eq,map_add,QuotientSymmetry.coordinates_section,QuotientSymmetry.coordinates_simplex,add_zero]

def axis (m : ℕ) : Fin 16 := ⟨((m&&&3) ||| ((m&&&8) >>> 1) ||| ((m&&&128) >>> 4))%16,Nat.mod_lt _ (by decide)⟩

def onLine (q : Code) (m : ℕ) : Bool :=
  m==CensusStars.liftMask 0 (axis m) || m==CensusStars.liftMask q (axis m)

private theorem line_mem (q : Code) (m : ℕ) (yes : onLine q m=true) :
    coordinates (star m)∈decode [q] := by
  simp only [onLine,Bool.or_eq_true,beq_iff_eq] at yes
  rcases yes with h|h
  · have eq := (congrArg (fun x => coordinates (star x)) h).trans (coordinates_lift 0 (axis m))
    rw [vector_zero] at eq
    rw [eq]; exact Submodule.zero_mem _
  · have eq := (congrArg (fun x => coordinates (star x)) h).trans (coordinates_lift q (axis m))
    rw [eq,decode_mem]
    simp [items,wordXor]

def misses (b : Basis) (q : Code) (s : List ℕ) : Bool :=
  s.all (onLine q) && (words b).any (fun w => !(decide (w∈items [q])))

theorem rank_obstruction {n : ℕ} {i j : Point → Fin n} {s : List ℕ} (p : Pattern i j s)
    (b : Basis) (q : Code) (checked : misses b q s=true) :
    LinearMap.range (projected i j)≠decode b := by
  intro im
  obtain ⟨yes,no⟩ := Bool.and_eq_true_iff.mp checked
  obtain ⟨w,inB,out⟩ := List.any_eq_true.mp no
  have range : LinearMap.range (projected i j)≤decode [q] := by
    rw [range_vertices]
    apply Submodule.span_le.mpr
    rintro _ ⟨a,rfl⟩
    by_cases present : a∈p.hats
    · have mem : p.tag a∈s := Eq.mp (congrArg (fun ys : List ℕ => p.tag a∈ys) p.names)
        (List.mem_map_of_mem present)
      have eq : cutMap i j (vertex a)=star (p.tag a) := by
        funext v
        rw [star,star_value,p.reads,Equiv.apply_symm_apply]
        have bit : ∀ x y : Bool, (if x then 1 else 0 : Bit)+(if y then 1 else 0)=
            (if x != y then 1 else 0) := by decide
        simpa only [decide_eq_true_eq] using bit (decide (a=i v)) (decide (a=j v))
      change coordinates (cutMap i j (vertex a))∈decode [q]
      rw [eq]
      exact line_mem q _ (List.all_eq_true.mp yes _ mem)
    · have eq : cutMap i j (vertex a)=0 := by
        funext v
        have hi : a≠i v := fun h => present (h ▸ (p.ends v).1)
        have hj : a≠j v := fun h => present (h ▸ (p.ends v).2)
        simp [star_value,hi,hj]
      change coordinates (cutMap i j (vertex a))∈decode [q]
      rw [eq,map_zero]; exact Submodule.zero_mem _
  rw [im] at range
  have hw := (decode_mem [q] w).mp (range ((decode_mem b w).mpr ((mem_words b w).mp inB)))
  simp [hw] at out

end Levine.LowStarChart
