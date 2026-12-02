import Levine.SevenProductBasisTables

/-! An integer table of intersections evaluates the seven-old-edge
invariant directly from its three generators. -/

namespace Levine.SevenProduct.Bases
open Anchor CutSpace FiniteGame Finset
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

def intersection : Code → ℕ := ![1426216202, 1426216202, 1347703136, 1347441808, 1157961237, 1157699909, 2505139541, 1615958101, 1426216202, 71827728, 1365266512, 1419006032, 1175524613, 1229264133, 1615958101, 2505139541]

def crossing (a b : Code) := (intersection a >>> (2*b.val))%4

private theorem crossing_eq : ∀ a b : Code,crossing a b=
    meet (SevenHat.edge (Fin.ofNat 15 (a.val-1))) (SevenHat.edge (Fin.ofNat 15 (b.val-1))) := by
  decide +kernel

def total (e : Fin 7 → Code) : ℕ :=
  16384*crossing (e 1) (e 0) +
  268435456*crossing (e 2) (e 0) + 1073741824*crossing (e 2) (e 1) +
  4398046511104*crossing (e 3) (e 0) + 17592186044416*crossing (e 3) (e 1) + 70368744177664*crossing (e 3) (e 2) +
  72057594037927936*crossing (e 4) (e 0) + 288230376151711744*crossing (e 4) (e 1) + 1152921504606846976*crossing (e 4) (e 2) + 4611686018427387904*crossing (e 4) (e 3) +
  1180591620717411303424*crossing (e 5) (e 0) + 4722366482869645213696*crossing (e 5) (e 1) + 18889465931478580854784*crossing (e 5) (e 2) + 75557863725914323419136*crossing (e 5) (e 3) + 302231454903657293676544*crossing (e 5) (e 4) +
  19342813113834066795298816*crossing (e 6) (e 0) + 77371252455336267181195264*crossing (e 6) (e 1) + 309485009821345068724781056*crossing (e 6) (e 2) + 1237940039285380274899124224*crossing (e 6) (e 3) + 4951760157141521099596496896*crossing (e 6) (e 4) + 19807040628566084398385987584*crossing (e 6) (e 5)
theorem total_eq (e : Fin 7 → Code) : total e =
    shapeKey (fun i => SevenHat.edge (Fin.ofNat 15 ((e i).val-1))) := by
  simp only [shapeKey,Fin.sum_univ_succ,Fin.sum_univ_zero,total,← crossing_eq]
  simp (disch := decide) only [if_pos,if_neg]
  norm_num
  simp only [show (Fin.succ (2:Fin 3))=(3:Fin 4) by decide,
    show (Fin.succ (2:Fin 4))=(3:Fin 5) by decide,
    show (Fin.succ (3:Fin 4))=(4:Fin 5) by decide,
    show (Fin.succ (2:Fin 5))=(3:Fin 6) by decide,
    show (Fin.succ (3:Fin 5))=(4:Fin 6) by decide,
    show (Fin.succ (4:Fin 5))=(5:Fin 6) by decide,
    show (Fin.succ (2:Fin 6))=(3:Fin 7) by decide,
    show (Fin.succ (3:Fin 6))=(4:Fin 7) by decide,
    show (Fin.succ (4:Fin 6))=(5:Fin 7) by decide,
    show (Fin.succ (5:Fin 6))=(6:Fin 7) by decide]
  ring

def fastKey (t : Triple) := total (oldCode t)

theorem fastKey_eq (t : Triple) : fastKey t=shapeKey (tripleEdges t) := total_eq _

end Levine.SevenProduct.Bases
