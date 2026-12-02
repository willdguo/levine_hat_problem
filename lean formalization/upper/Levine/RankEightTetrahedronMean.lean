import Levine.RankEightTetrahedronSum
import Levine.RankEightCoordinates
import Levine.FourSubspaces

/-! The coefficient estimates apply to the actual set of characters
of any subgroup satisfying the two injectivity conditions in the
rank-eight tetrahedron argument. -/

namespace Levine.RankEight.Tetrahedron

open Finset
open scoped BigOperators Classical

abbrev Frequency := Fin 4096

def frequencySum (u v : Frequency) : Frequency :=
  ⟨u.val ^^^ v.val,Nat.xor_lt_two_pow (n:=12) u.isLt v.isLt⟩

def syn (z : Frequency) : Syndrome := ⟨syndrome .tetrahedron z.val,syndrome_lt .tetrahedron _⟩
def extWord (z : Frequency) : ℕ := exterior .tetrahedron z.val

private theorem syn_add (u v : Frequency) : syn (frequencySum u v)=addCode (syn u) (syn v) := by
  apply Fin.ext
  change syndrome .tetrahedron (u.val ^^^ v.val)=_ % 16
  rw [syndrome_add]
  exact (Nat.mod_eq_of_lt (Nat.xor_lt_two_pow (n:=4) (syn u).isLt (syn v).isLt)).symm

private theorem ext_add (u v : Frequency) : extWord (frequencySum u v)=extWord u ^^^ extWord v :=
  exterior_add _ _ _

private theorem syn_zero : syn 0=0 := by decide
private theorem ext_zero : extWord 0=0 := by decide

private def row (k : FourSubspaces.Index) : Finset Syndrome :=
  univ.filter (fun s => s≠0 ∧ FourSubspaces.has k s=true)

private theorem size_cases : ∀ k : FourSubspaces.Index, (row k).card≤7 ∨ row k=nonzero := by
  decide +kernel

private theorem expensive_codes (z : Frequency) (h : extWord z=1) (hc : largeSyndrome (syn z).val=true) :
    z.val ∈ ([9,10,13,14] : List ℕ) := by
  change z.val >>> 3=1 at h
  rw [Nat.shiftRight_eq_div_pow] at h
  have small : z.val=8 ∨ z.val=9 ∨ z.val=10 ∨ z.val=11 ∨ z.val=12 ∨ z.val=13 ∨ z.val=14 ∨ z.val=15 := by omega
  rcases small with h|h|h|h|h|h|h|h
  all_goals first
    | rw [h]; decide
    | change largeSyndrome (syndrome .tetrahedron z.val)=true at hc; rw [h] at hc; contradiction

private theorem no_cancel : ∀ i∈([3,12,15] : List Syndrome), ∀ c : Syndrome,
    largeSyndrome c.val=true → addCode i c≠0 := by decide

theorem fourier_sum (p : Finset Frequency) (zero : 0∈p)
    (closed : ∀ x∈p, ∀ y∈p,frequencySum x y∈p)
    (ri : Set.InjOn syn (p : Set Frequency)) (oi : Set.InjOn extWord (p : Set Frequency)) :
    ∑ z∈p,spectrum z.val ≤ 24574 := by
  let R := p.image syn
  have atR (s : Syndrome) : s∈R ↔ ∃ z∈p,syn z=s := mem_image
  let pick (s : Syndrome) : Frequency := if hs : s∈R then Classical.choose ((atR s).mp hs) else 0
  have picked (s : Syndrome) (hs : s∈R) : pick s∈p ∧ syn (pick s)=s := by
    dsimp only [pick]
    rw [dif_pos hs]
    exact Classical.choose_spec ((atR s).mp hs)
  have back (z : Frequency) (hz : z∈p) : pick (syn z)=z := by
    obtain ⟨inP,same⟩ := picked _ (mem_image_of_mem _ hz)
    exact ri inP hz same
  let q := (p.erase 0).image syn
  have neSyn (z : Frequency) (hz : z∈p) : syn z=0 ↔ z=0 :=
    ⟨fun h => ri hz zero (h.trans syn_zero.symm),fun h => h ▸ syn_zero⟩
  have neExt (z : Frequency) (hz : z∈p) : extWord z=0 ↔ z=0 :=
    ⟨fun h => oi hz zero (h.trans ext_zero.symm),fun h => h ▸ ext_zero⟩
  have q_mem (s : Syndrome) : s∈q ↔ s≠0 ∧ s∈R := by
    constructor
    · rintro h
      obtain ⟨z,hz,rfl⟩ := mem_image.mp h
      obtain ⟨nz,h⟩ := mem_erase.mp hz
      exact ⟨fun z0 => nz ((neSyn z h).mp z0),mem_image_of_mem _ h⟩
    · rintro ⟨nz,h⟩
      obtain ⟨z,hz,rfl⟩ := (atR _).mp h
      exact mem_image_of_mem _ (mem_erase.mpr ⟨fun z0 => nz ((neSyn z hz).mpr z0),hz⟩)
  have plusR (i j : Syndrome) (hi : i∈R) (hj : j∈R) :
      pick (addCode i j)=frequencySum (pick i) (pick j) := by
    obtain ⟨x,hx⟩ := picked i hi
    obtain ⟨y,hy⟩ := picked j hj
    have hz := closed _ x _ y
    calc
      pick (addCode i j)=pick (syn (frequencySum (pick i) (pick j))) := by rw [syn_add,hx,hy]
      _ = _ := back _ hz
  obtain ⟨k,coverage⟩ := FourSubspaces.covers_closed (fun s => s∈R)
    ((atR 0).mpr ⟨0,zero,syn_zero⟩) (fun i j hi hj => by
      obtain ⟨x,hx,rfl⟩ := (atR _).mp hi
      obtain ⟨y,hy,rfl⟩ := (atR _).mp hj
      exact (atR _).mpr ⟨_,closed _ hx _ hy,syn_add _ _⟩)
  have size_eq : row k=q := by
    ext s
    simp [row,q_mem,coverage]
  let a (s) := spectrum (pick s).val
  let b (s) := extWord (pick s)
  have cap (i) (h : i∈q) : a i ≤ upper .tetrahedron i.val (b i) := by
    obtain ⟨ni,inR⟩ := (q_mem i).mp h
    obtain ⟨inP,eq⟩ := picked i inR
    have nz : pick i≠0 := fun z => ni (eq.symm.trans ((neSyn _ inP).mpr z))
    have bound := (bounds (pick i)).1 (Nat.pos_of_ne_zero (fun h => nz ((neExt _ inP).mp h)))
    have si : syndrome .tetrahedron (pick i).val=i.val := congrArg Fin.val eq
    simpa only [si] using bound (by rw [si]; exact Nat.pos_of_ne_zero (fun h => ni (Fin.ext h)))
  have inject : Set.InjOn b (q : Set Syndrome) := by
    intro i hi j hj h
    obtain ⟨pi,si⟩ := picked i ((q_mem i).mp hi).2
    obtain ⟨pj,sj⟩ := picked j ((q_mem j).mp hj).2
    exact si.symm.trans ((congrArg syn (oi pi pj h)).trans sj)
  have sum : ∑ i∈q,a i≤436 := by
    rcases size_cases k with small|all
    · rw [size_eq] at small
      exact (sparse_sum q a b inject small cap).trans (by decide)
    · have full : q=nonzero := size_eq.symm.trans all
      have nr (s : Syndrome) (ns : s≠0) : s∈R := ((q_mem s).mp (by simpa [full,nonzero] using ns)).2
      rw [full] at cap inject ⊢
      apply full_sum a b inject cap
      · have h := plusR 3 12 (nr 3 (by decide)) (nr 12 (by decide))
        change pick 15=frequencySum (pick 3) (pick 12) at h
        exact (congrArg extWord h).trans (ext_add _ _)
      · intro c hc bc i hi
        have cn : c≠0 := by rintro rfl; contradiction
        have ineq : i≠0 := (by decide : ∀ j∈([3,12,15] : List Syndrome),j≠0) i hi
        obtain ⟨pc,sc⟩ := picked c (nr c cn)
        obtain ⟨pi,si⟩ := picked i (nr i ineq)
        have si' : syndrome .tetrahedron (pick i).val=i.val := congrArg Fin.val si
        let pz := frequencySum (pick i) (pick c)
        have pMem : pz∈p := closed _ pi _ pc
        have sz : syn pz=addCode i c := by rw [show syn pz=_ from syn_add _ _,si,sc]
        have extNZ : extWord pz≠0 := fun h => no_cancel i hi c hc (sz.symm.trans
          ((neSyn pz pMem).mpr ((neExt pz pMem).mp h)))
        have idx := expensive_codes (pick c) bc (by rw [sc]; exact hc)
        have use := (bounds (pick i)).2 (pick c).val idx
        have member : pairedSyndrome i.val=true := (by decide : ∀ j∈([3,12,15] : List Syndrome),pairedSyndrome j.val=true) i hi
        have extI : extWord (pick i)≠0 := fun h => ineq (si.symm.trans ((neSyn _ pi).mpr ((neExt _ pi).mp h)))
        specialize use (Nat.pos_of_ne_zero extI) (by rw [si'];exact member) (Nat.pos_of_ne_zero extNZ)
        have selected := plusR i c (nr i ineq) (nr c cn)
        have val3 : i.val=3 ↔ i=3 := by
          change i.val=(3 : Syndrome).val ↔ i=3
          exact Fin.ext_iff.symm
        simpa only [a,b,selected,frequencySum,extWord,si',val3] using use
  have reindex : (∑ i∈q,a i)=∑ z∈p.erase 0,spectrum z.val := by
    dsimp only [q]
    rw [sum_image (fun x hx y hy => ri (mem_of_mem_erase hx) (mem_of_mem_erase hy))]
    exact sum_congr rfl (fun z hz => congrArg (fun w : Frequency => spectrum w.val) (back _ (mem_of_mem_erase hz)))
  rw [reindex] at sum
  have total := p.sum_erase_add (fun z => spectrum z.val) zero
  change (∑ z∈p.erase 0,spectrum z.val)+spectrum 0=∑ z∈p,spectrum z.val at total
  rw [constant] at total
  omega

end Levine.RankEight.Tetrahedron
