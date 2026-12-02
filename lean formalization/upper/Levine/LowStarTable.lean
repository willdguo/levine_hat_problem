import Levine.LowStarChart
import Levine.LowUnsignedData
import Levine.Quotient.Archive.Bases
import Levine.Quotient.CensusBoolean
import Levine.GraphRankOneTables

/-! Each leaf of the complete star search has a sorted list of at most eight
vertex masks in rank two. The search checks that the list can be read back
from its integer encoding. A lookup then either supplies the very same list
in the unsigned catalogue or exhibits a line containing all its star images. -/

namespace Levine.LowStarTable

open Anchor CutSpace QuotientBridge SpaceCensus GraphReduction LowStarChart
open private sortedMasks perm_sorted from Levine.GraphRankOneTables

inductive Index where
  | empty
  | node (key ticket : ℕ) (left right : Index)

def Index.records : Index → List (ℕ × ℕ)
  | .empty => []
  | .node k t l r => (k,t)::(l.records++r.records)

def Index.find : Index → ℕ → Option ℕ
  | .empty, _ => none
  | .node k t l r, w => if w=k then some t else if w<k then l.find w else r.find w

theorem Index.find_mem {k t : ℕ} (tree : Index) (found : tree.find k=some t) : (k,t)∈tree.records := by
  induction tree with
  | empty => simp [Index.find] at found
  | node u v l r il ir =>
    by_cases h : k=u
    · subst u
      have eq : v=t := by simpa [Index.find] using found
      simp [Index.records,eq]
    · by_cases low : k<u
      · exact List.mem_cons_of_mem _ (List.mem_append_left _ (il (by simpa [Index.find,h,low] using found)))
      · exact List.mem_cons_of_mem _ (List.mem_append_right _ (ir (by simpa [Index.find,h,low] using found)))

def pack (xs : List ℕ) : ℕ := xs.length + 16*xs.foldr (fun x rest => x+32768*rest) 0

def recognize (tree : Index) (xs : List ℕ) : Bool :=
  let ys := sortedMasks xs
  let code := pack ys
  (tree.find code).isSome && (ys==LowUnsigned.unpackStars code)

def roster (tree : Index) := tree.records.map (fun p => LowUnsigned.unpackStars p.1)

theorem recognized (tree : Index) (xs : List ℕ) (h : recognize tree xs=true) :
    ∃ s∈roster tree,s.Perm xs := by
  let ys := sortedMasks xs
  let code := pack ys
  change ((tree.find code).isSome && (ys==LowUnsigned.unpackStars code))=true at h
  obtain ⟨hit,read⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨ticket,found⟩ := Option.isSome_iff_exists.mp hit
  have inList := List.mem_map_of_mem (f:=fun p : ℕ × ℕ => LowUnsigned.unpackStars p.1) (tree.find_mem found)
  exact ⟨ys,by rw [beq_iff_eq.mp read]; exact inList,perm_sorted xs⟩

def coverTest (b : Basis) (bySlot : ℕ → List ℕ) : Bool :=
  (candidates b).all fun m => (List.range 15).all fun v =>
    !(m.testBit v && ((m &&& (2^v-1))==0)) || decide (m∈bySlot v)

theorem covers {b : Basis} {bySlot : ℕ → List ℕ} (h : coverTest b bySlot=true) :
    ∀ m∈candidates b,∀ v<15,m.testBit v=true → m &&& (2^v-1)=0 → m∈bySlot v := by
  intro m hm v hv bit early
  have yes := List.all_eq_true.mp (List.all_eq_true.mp h m hm) v (List.mem_range.mpr hv)
  simpa [bit,early] using yes

def testRecord (b : Basis) (key ticket : ℕ) : Bool :=
  if h : ticket<16973 then key==LowUnsigned.recordCode ⟨ticket,h⟩ else
    misses b ⟨(ticket-16973)%2048,Nat.mod_lt _ (by decide)⟩ (LowUnsigned.unpackStars key)

def Index.validate (b : Basis) : Index → Bool
  | .empty => true
  | .node k t l r => testRecord b k t && l.validate b && r.validate b

private theorem Index.record_valid {b : Basis} (tree : Index) (h : tree.validate b=true)
    (p : ℕ × ℕ) (hp : p∈tree.records) : testRecord b p.1 p.2=true := by
  induction tree with
  | empty => simp [Index.records] at hp
  | node k t l r il ir =>
    simp only [Index.records,List.mem_cons,List.mem_append] at hp
    obtain ⟨⟨head,le⟩,ri⟩ := Bool.and_eq_true_iff.mp h |>.imp_left Bool.and_eq_true_iff.mp
    rcases hp with rfl | h | h
    · exact head
    · exact il le h
    · exact ir ri h

def ChartCovered (b : Basis) : Prop := ∀ {n : ℕ} (i j : Point → Fin n), (∀ v,i v≠j v) →
  LinearMap.range (projected i j)=decode b → ∃ k : Fin 16973, GraphRankOne.Carries (LowUnsigned.record k) i j

theorem covered (b : Basis) (tree : Index) (bySlot : ℕ → List ℕ) (candidateTest : coverTest b bySlot=true)
    (search : LowStarSearch.visit bySlot (recognize tree) 30 0 0 15 0 []=true)
    (tickets : tree.validate b=true) : ChartCovered b := by
  intro n i j distinct im
  obtain ⟨s,hs,⟨pattern⟩⟩ := from_search b i j distinct im bySlot (covers candidateTest)
    (recognize tree) (roster tree) search (recognized tree)
  obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hs
  have test := tree.record_valid tickets p hp
  by_cases h : p.2<16973
  · have eq : p.1=LowUnsigned.recordCode ⟨p.2,h⟩ := by simpa [testRecord,h] using test
    refine ⟨⟨p.2,h⟩,?_⟩
    exact Eq.mp (congrArg (fun key => GraphRankOne.Carries (LowUnsigned.unpackStars key) i j) eq) pattern.carries
  · exact (rank_obstruction pattern b _ (by simpa [testRecord,h] using test) im).elim

end Levine.LowStarTable
