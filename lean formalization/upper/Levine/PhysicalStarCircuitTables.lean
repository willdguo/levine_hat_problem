import Levine.PhysicalStarCircuitSearch

/-! Vertices are grouped by their first incident edge. The bit set of
their chart indices verifies that the groups include every surviving
candidate. A parity witness dismisses a search leaf whose vertices
span only a proper subspace of the prescribed cuts. -/
namespace Levine.PhysicalStarCircuits
open Anchor CutSpace QuotientBridge PhysicalCutMasks SpaceCensus
open RankSeven.Ambient (packed)
open GraphicMinor.Codes (Code vector)

abbrev Slots (r : ℕ) := Array (List (Code (r+4)))

def bucket {r : ℕ} (rows : Slots r) (e : ℕ) := rows[e]?.getD []

def support (l : List ℕ) : ℕ := (l.map (fun x => 2^x)).foldr (· ||| ·) 0

private theorem support_read (l : List ℕ) (x : ℕ) : (support l).testBit x=true ↔ x∈l := by
  induction l with
  | nil => simp [support]
  | cons a l ih =>
    simpa only [support,List.map_cons,List.foldr_cons,Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,
      decide_eq_true_eq,List.mem_cons,eq_comm (a:=a) (b:=x)] using or_congr Iff.rfl ih

def present {r : ℕ} (rows : Slots r) := support
  (0::(List.finRange 15).flatMap (fun e => (bucket rows e.val).map Fin.val))

def tagged {r : ℕ} (field : Code (r+4) → ℕ) (rows : Slots r) :=
  (List.finRange 15).all (fun e => (bucket rows e.val).all fun x =>
    (field x).testBit e.val && ((field x &&& (2^e.val-1))==0))

def bySlot {r : ℕ} (field : Code (r+4) → ℕ) (rows : Slots r) (e : ℕ) := (bucket rows e).map field

private theorem prior (v t e : ℕ) (hit : t.testBit v=true) (zero : t &&& (2^e-1)=0) : e≤v := by
  by_contra wrong
  have lt : v<e := by omega
  have bit := congrArg (fun z : ℕ => z.testBit v) zero
  simp [lt,hit] at bit

theorem bucket_cover {r kept : ℕ} (field : Code (r+4) → ℕ) (zero : field 0=0) (rows : Slots r)
    (tags : tagged field rows=true) (contains : kept &&& present rows=kept) :
    ∀ t∈starWords kept field,∀ e<15,t.testBit e=true → t &&& (2^e-1)=0 → t∈bySlot field rows e := by
  rintro t mem e he hit cleared
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp mem
  have active := (List.mem_filter.mp hx).2
  have both := congrArg (fun h : ℕ => h.testBit x.val) contains
  have seen : (present rows).testBit x.val=true := by simpa [Nat.testBit_and,active] using both
  obtain empty | rest := List.mem_cons.mp ((support_read _ _).mp seen)
  · have h : x=0 := Fin.ext empty
    simp [h,zero] at hit
  · obtain ⟨a,ma,hs⟩ := List.mem_flatMap.mp rest
    obtain ⟨y,hy,ey⟩ := List.mem_map.mp hs
    have same : y=x := Fin.ext ey
    subst y
    obtain ⟨marked,leastb⟩ := Bool.and_eq_true_iff.mp
      (List.all_eq_true.mp (List.all_eq_true.mp tags a ma) x hy)
    have eq := Nat.le_antisymm (prior e _ a.val hit (beq_iff_eq.mp leastb)) (prior _ _ e marked cleared)
    exact List.mem_map.mpr ⟨x,eq ▸ hy,rfl⟩

structure Deficiency (r : ℕ) where
  edges : List (Fin 15)
  witness : Code (r+4)

def Deficiency.valid {r : ℕ} (d : Deficiency r) (m : ℕ) (field : Code (r+4) → ℕ) :=
  m.testBit d.witness.val && PhysicalLeafWitness.odd d.edges (field d.witness)

def Deficiency.holds {r : ℕ} (d : Deficiency r) (s : List ℕ) :=
  s.all fun t => !PhysicalLeafWitness.odd d.edges t

def accepts {r : ℕ} (ds : List (Deficiency r)) (graphs : List (List ℕ)) (s : List ℕ) :=
  ds.any (fun d => d.holds s) || graphs.contains s

/-- Every proposed range has a spanning physical leaf in the explicit
list. This statement allows arbitrary ambient hats and repeated stars. -/
theorem enumerated {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (small : m<2^(2^(r+4))) (distinct : ∀ v,i v≠j v)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (field : Code (r+4) → ℕ) (zero : field 0=0) (fieldRead : ∀ x,GradientMask.signBits (field x)=packed r k (vector x))
    (size : ∀ x,field x<2^15) (column : Fin 15 → ℕ)
    (read : ∀ e (x : Code (r+4)),(column e).testBit x.val=decide (packed r k (vector x) (numbered e)≠0))
    (tests : List Relation) (verified : tests.all (fun w => w.valid m column)=true)
    (rows : Slots r) (tags : tagged field rows=true)
    (letThrough : let p:=allowedBits r m (forbidden r column tests); p &&& present rows=p)
    (ds : List (Deficiency r)) (valid : ds.all (fun d => d.valid m field)=true)
    (graphs : List (List ℕ)) (pass : LowStarSearch.visit (bySlot field rows) (accepts ds graphs) 30 0 0 15 0 []=true) :
    ∃ s∈graphs,Nonempty (LowStarChart.Pattern i j s) := by
  obtain ⟨s,ok,⟨pattern⟩,_⟩ := search rep small distinct image rank field fieldRead size column read tests verified
    (bySlot field rows) (bucket_cover field zero rows tags letThrough) (accepts ds graphs) pass
  simp only [accepts,Bool.or_eq_true] at ok
  rcases ok with low|listed
  · obtain ⟨d,hd,no⟩ := List.any_eq_true.mp low
    obtain ⟨active,violation⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp valid d hd)
    exact (PhysicalLeafWitness.excludes rep field fieldRead s pattern d.edges no d.witness active violation).elim
  · exact ⟨s,List.contains_iff_mem.mp listed,⟨pattern⟩⟩

end Levine.PhysicalStarCircuits
