import Levine.CutSpace

/-! Four triangle parity equations on six physical edges force one of
two graphs. A vertex star on these edges must be a cut of the formal
tetrahedron. The six edge counts then determine the multiplicity of
each of its seven nonempty cuts. -/

namespace Levine.Tetrahedron

open FiniteGame Finset
open scoped BigOperators Classical

/-- The edge order is 01, 02, 03, 12, 13, 23. -/
def simplex : Fin 6 → Fin 4 × Fin 4 := ![(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]

def doubled : Fin 6 → Fin 3 × Fin 3 := ![(1,2),(0,2),(0,1),(0,1),(0,2),(1,2)]

def evenTriangles (x : Fin 6 → Bool) : Prop :=
  (x 0 ^^ x 1 ^^ x 3) = false ∧ (x 0 ^^ x 2 ^^ x 4) = false ∧
  (x 1 ^^ x 2 ^^ x 5) = false ∧ (x 3 ^^ x 4 ^^ x 5) = false

private def pat (s : Fin 8) (v : Fin 6) : Bool :=
  (![![false,false,false,false,false,false],
    ![true,true,true,false,false,false],
    ![true,false,false,true,true,false],
    ![false,true,false,true,false,true],
    ![false,false,true,false,true,true],
    ![false,true,true,true,true,false],
    ![true,false,true,true,false,true],
    ![true,true,false,false,true,true]] : Fin 8 → Fin 6 → Bool) s v

private theorem encode : ∀ x : Fin 6 → Bool, evenTriangles x → ∃ t : Fin 8, ∀ v, pat t v=x v := by
  unfold evenTriangles
  decide

def Placed {r n : ℕ} (template : Fin 6 → Fin r × Fin r) (edges : Fin 6 → Fin n × Fin n) : Prop :=
  ∃ h : Fin r ↪ Fin n, ∀ v, let a := template v
    edges v = (h a.1,h a.2) ∨ edges v = (h a.2,h a.1)

private theorem realize {n r : ℕ} (edges : Fin 6 → Fin n × Fin n) (tpl : Fin 6 → Fin r × Fin r)
    (tag : Fin n → Fin 8) (matchTag : ∀ k v, pat (tag k) v=true ↔ k=(edges v).1 ∨ k=(edges v).2)
    (s : Fin r → Fin 8) (inj : Function.Injective s) (has : ∀ i, ∃ k,tag k=s i)
    (template : ∀ v, (tpl v).1 ≠ (tpl v).2 ∧ pat (s (tpl v).1) v=true ∧ pat (s (tpl v).2) v=true) :
    Placed tpl edges := by
  choose h hh using has
  have hInj : Function.Injective h := fun a b eq => inj ((hh a).symm.trans ((congrArg tag eq).trans (hh b)))
  refine ⟨⟨h,hInj⟩,fun v => ?_⟩
  obtain ⟨ne,l,r⟩ := template v
  rw [←hh] at l r
  have diff := hInj.ne ne
  rcases (matchTag _ _).mp l with l|l <;> rcases (matchTag _ _).mp r with r|r
  · exact (diff (l.trans r.symm)).elim
  · exact Or.inl (Prod.ext l.symm r.symm)
  · exact Or.inr (Prod.ext r.symm l.symm)
  · exact (diff (l.trans r.symm)).elim

/-- The only core graphs are a tetrahedron on four distinct physical
vertices and a triangle in which the three opposite pairs coincide.
Every edge may be oriented arbitrarily. -/
theorem physical_shapes {n : ℕ} (edges : Fin 6 → Fin n × Fin n) (loopless : ∀ v, (edges v).1≠(edges v).2)
    (triangles : ∀ x : Word n, evenTriangles (fun v => x (edges v).1 != x (edges v).2)) :
    Placed simplex edges ∨ Placed doubled edges := by
  let star (k : Fin n) (v : Fin 6) := decide (k=(edges v).1 ∨ k=(edges v).2)
  have parity (k) : evenTriangles (star k) := by
    have eq : star k = fun v => decide (k=(edges v).1) != decide (k=(edges v).2) := by
      funext v
      by_cases h : k=(edges v).1 <;> by_cases j : k=(edges v).2
      · exact (loopless v (h.symm.trans j)).elim
      all_goals simp [star,h,j,loopless,Ne.symm (loopless v)]
    rw [eq]
    exact triangles (fun l => decide (k=l))
  choose tag htag using fun k => encode (star k) (parity k)
  have matchTag (k v) : pat (tag k) v=true ↔ k=(edges v).1 ∨ k=(edges v).2 := by simp [htag,star]
  let pre (s : Fin 8) := univ.filter (fun k => tag k=s)
  let count (s : Fin 8) := (pre s).card
  have cv (v : Fin 6) : (∑ s : Fin 8, if pat s v then count s else 0)=2 := by
    let g (k : Fin n) := if pat (tag k) v then 1 else 0
    have piece (s : Fin 8) : (∑ k ∈ pre s, g k) = if pat s v then count s else 0 := by
      have same : (∑ k ∈ pre s, g k) = ∑ _k ∈ pre s, (if pat s v then 1 else 0) := by
        apply sum_congr rfl
        intro k hk
        simp only [g,(mem_filter.mp hk).2]
      rw [same]
      cases pat s v <;> simp [count]
    rw [←sum_congr rfl (fun s _ => piece s)]
    change (∑ s, ∑ k ∈ univ.filter (fun k => tag k=s), g k)=2
    rw [sum_fiberwise]
    have pair : univ.filter (fun k => pat (tag k) v=true) = {(edges v).1,(edges v).2} := by
      ext k
      simp [matchTag]
    simp only [g,Finset.sum_boole,pair]
    simp [loopless]
  have counts : (count 1=1 ∧ count 2=1 ∧ count 3=1 ∧ count 4=1) ∨
      (count 5=1 ∧ count 6=1 ∧ count 7=1) := by
    have vals : ∀ v : Fin 6, (∑ s : Fin 8, if pat s v then count s else 0)=
      ![count 1+count 2+count 6+count 7, count 1+count 3+count 5+count 7,
        count 1+count 4+count 5+count 6, count 2+count 3+count 5+count 6,
        count 2+count 4+count 5+count 7, count 3+count 4+count 6+count 7] v := by
      intro v
      fin_cases v <;> simp [Fin.sum_univ_succ,pat,add_assoc]
    have eq := fun v => (vals v).symm.trans (cv v)
    have h0 := eq 0
    have h1 := eq 1
    have h2 := eq 2
    have h3 := eq 3
    have h4 := eq 4
    have h5 := eq 5
    change count 1+count 2+count 6+count 7=2 at h0
    change count 1+count 3+count 5+count 7=2 at h1
    change count 1+count 4+count 5+count 6=2 at h2
    change count 2+count 3+count 5+count 6=2 at h3
    change count 2+count 4+count 5+count 7=2 at h4
    change count 3+count 4+count 6+count 7=2 at h5
    omega
  have occurs (s : Fin 8) (hs : count s=1) : ∃ k, tag k=s := by
    have pos : 0<count s := by omega
    obtain ⟨k,hk⟩ := card_pos.mp pos
    exact ⟨k,(mem_filter.mp hk).2⟩
  rcases counts with c|c
  · let s : Fin 4 → Fin 8 := ![1,2,3,4]
    apply Or.inl
    apply realize edges simplex tag matchTag s (by decide)
    · intro i
      apply occurs
      fin_cases i <;> simp_all [s]
    · decide
  · let s : Fin 3 → Fin 8 := ![5,6,7]
    apply Or.inr
    apply realize edges doubled tag matchTag s (by decide)
    · intro i
      apply occurs
      fin_cases i <;> simp_all [s]
    · decide

end Levine.Tetrahedron
