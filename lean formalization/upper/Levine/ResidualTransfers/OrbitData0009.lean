import Levine.ResidualTransfers.Data0009
import Levine.BookPairTicketBatch
import Levine.BookPairSymmetryGroup
import Levine.BookPairCatalogue

/-! Exact ticket symmetries for catalogue row 9. -/
namespace Levine.BookPair.ResidualTransfers.Row0009
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private def action1 : Action (catalogue 9) where
  hats := packed 12 0xbc9a876543210 0xbc9a876543210 (by decide +kernel) (by decide +kernel)
  slots := packed 7 0x54761032 0x54761032 (by decide +kernel) (by decide +kernel)
  states i := Fin.ofNat 32 (((0x7b9acdeb38398a49ca30ffbbc5a928bdab418820 : ℕ) >>> (5*i.val)) % 32)

private theorem ok1 : action1.check = true := by kernel_check_true

private def action2 : Action (catalogue 9) where
  hats := packed 12 0xa9cb876543210 0xa9cb876543210 (by decide +kernel) (by decide +kernel)
  slots := packed 7 0x32107654 0x32107654 (by decide +kernel) (by decide +kernel)
  states i := Fin.ofNat 32 (((0x7b9ac5a928bdab49ca30ffbbcdeb38398a418820 : ℕ) >>> (5*i.val)) % 32)

private theorem ok2 : action2.check = true := by kernel_check_true

private def action4 : Action (catalogue 9) where
  hats := packed 12 0xcba9785643210 0xcba9785643210 (by decide +kernel) (by decide +kernel)
  slots := packed 7 0x54761032 0x54761032 (by decide +kernel) (by decide +kernel)
  states i := Fin.ofNat 32 (((0x73dacdeb3831ca49ca30f7fbc5a928b5eb418820 : ℕ) >>> (5*i.val)) % 32)

private theorem ok4 : action4.check = true := by kernel_check_true

private def action8 : Action (catalogue 9) where
  hats := packed 12 0xcba9658743210 0xcba9658743210 (by decide +kernel) (by decide +kernel)
  slots := packed 7 0x32107654 0x32107654 (by decide +kernel) (by decide +kernel)
  states i := Fin.ofNat 32 (((0x73dac5a909bdab49ca30f7fbcdeb19398a418820 : ℕ) >>> (5*i.val)) % 32)

private theorem ok8 : action8.check = true := by kernel_check_true

private def action16 : Action (catalogue 9) where
  hats := packed 12 0x8765cba943210 0x8765cba943210 (by decide +kernel) (by decide +kernel)
  slots := packed 7 0x76543210 0x76543210 (by decide +kernel) (by decide +kernel)
  states i := Fin.ofNat 32 (((0xf7fbcdeb19b5eb49ca117b9ac5a928398a418820 : ℕ) >>> (5*i.val)) % 32)

private theorem ok16 : action16.check = true := by kernel_check_true

private def action32 : Action (catalogue 9) where
  hats := packed 12 0xbca9786534210 0xbca9786534210 (by decide +kernel) (by decide +kernel)
  slots := packed 7 0x54763210 0x54763210 (by decide +kernel) (by decide +kernel)
  states i := Fin.ofNat 32 (((0xbdab4deb38ffbbc9ca30398a45a9287b9ac18820 : ℕ) >>> (5*i.val)) % 32)

private theorem ok32 : action32.check = true := by kernel_check_true

private def action64 : Action (catalogue 9) where
  hats := packed 12 0xcab9867542310 0xcab9867542310 (by decide +kernel) (by decide +kernel)
  slots := packed 7 0x16523470 0x16523470 (by decide +kernel) (by decide +kernel)
  states i := Fin.ofNat 32 (((0xffbbcad2f6ce37a9ca307b9ac290e64a16a18820 : ℕ) >>> (5*i.val)) % 32)

private theorem ok64 : action64.check = true := by kernel_check_true

private def item0 : {a : Action (catalogue 9) // a.check = true} := Action.identity (catalogue 9)
private def item1 : {a : Action (catalogue 9) // a.check = true} := ⟨action1, ok1⟩
private def item2 : {a : Action (catalogue 9) // a.check = true} := ⟨action2, ok2⟩
private def item4 : {a : Action (catalogue 9) // a.check = true} := ⟨action4, ok4⟩
private def item8 : {a : Action (catalogue 9) // a.check = true} := ⟨action8, ok8⟩
private def item16 : {a : Action (catalogue 9) // a.check = true} := ⟨action16, ok16⟩
private def item32 : {a : Action (catalogue 9) // a.check = true} := ⟨action32, ok32⟩
private def item64 : {a : Action (catalogue 9) // a.check = true} := ⟨action64, ok64⟩
private def item3 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item1 item2
private def item5 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item1 item4
private def item9 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item1 item8
private def item17 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item1 item16
private def item33 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item1 item32
private def item66 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item1 item64
private def item6 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item2 item4
private def item10 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item2 item8
private def item18 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item2 item16
private def item35 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item2 item32
private def item65 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item2 item64
private def item12 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item4 item8
private def item20 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item4 item16
private def item36 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item4 item32
private def item72 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item4 item64
private def item24 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item8 item16
private def item44 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item8 item32
private def item68 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item8 item64
private def item48 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item16 item32
private def item80 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item16 item64
private def item34 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item32 item2
private def item40 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item32 item8
private def item96 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item32 item64
private def item128 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item64 item32
private def item7 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item3 item4
private def item11 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item3 item8
private def item19 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item3 item16
private def item67 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item3 item64
private def item13 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item5 item8
private def item21 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item5 item16
private def item37 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item5 item32
private def item74 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item5 item64
private def item25 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item9 item16
private def item45 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item9 item32
private def item70 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item9 item64
private def item49 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item17 item32
private def item82 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item17 item64
private def item41 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item33 item8
private def item98 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item33 item64
private def item131 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item66 item32
private def item14 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item6 item8
private def item22 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item6 item16
private def item39 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item6 item32
private def item73 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item6 item64
private def item26 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item10 item16
private def item47 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item10 item32
private def item69 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item10 item64
private def item51 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item18 item32
private def item81 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item18 item64
private def item43 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item35 item8
private def item99 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item35 item64
private def item129 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item65 item32
private def item28 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item12 item16
private def item76 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item12 item64
private def item52 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item20 item32
private def item88 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item20 item64
private def item38 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item36 item2
private def item104 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item36 item64
private def item140 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item72 item32
private def item60 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item24 item32
private def item84 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item24 item64
private def item46 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item44 item2
private def item108 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item44 item64
private def item132 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item68 item32
private def item56 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item48 item2
private def item50 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item48 item8
private def item112 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item48 item64
private def item144 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item80 item32
private def item42 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item34 item8
private def item97 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item34 item64
private def item100 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item40 item64
private def item160 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item96 item32
private def item130 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item128 item2
private def item136 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item128 item8
private def item15 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item7 item8
private def item23 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item7 item16
private def item75 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item7 item64
private def item27 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item11 item16
private def item71 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item11 item64
private def item83 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item19 item64
private def item29 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item13 item16
private def item78 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item13 item64
private def item53 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item21 item32
private def item90 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item21 item64
private def item106 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item37 item64
private def item143 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item74 item32
private def item61 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item25 item32
private def item86 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item25 item64
private def item110 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item45 item64
private def item135 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item70 item32
private def item57 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item49 item2
private def item114 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item49 item64
private def item147 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item82 item32
private def item102 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item41 item64
private def item163 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item98 item32
private def item139 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item131 item8
private def item30 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item14 item16
private def item77 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item14 item64
private def item55 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item22 item32
private def item89 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item22 item64
private def item107 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item39 item64
private def item141 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item73 item32
private def item63 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item26 item32
private def item85 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item26 item64
private def item111 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item47 item64
private def item133 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item69 item32
private def item59 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item51 item2
private def item115 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item51 item64
private def item145 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item81 item32
private def item103 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item43 item64
private def item162 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item99 item32
private def item137 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item129 item8
private def item92 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item28 item64
private def item54 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item52 item8
private def item120 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item52 item64
private def item156 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item88 item32
private def item105 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item38 item64
private def item172 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item104 item32
private def item142 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item140 item2
private def item62 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item60 item8
private def item124 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item60 item64
private def item148 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item84 item32
private def item109 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item46 item64
private def item168 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item108 item32
private def item134 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item132 item2
private def item58 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item56 item8
private def item116 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item56 item64
private def item113 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item50 item64
private def item176 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item112 item32
private def item152 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item144 item2
private def item146 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item144 item8
private def item101 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item42 item64
private def item161 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item97 item32
private def item164 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item100 item32
private def item138 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item130 item8
private def item31 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item15 item16
private def item79 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item15 item64
private def item91 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item23 item64
private def item87 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item27 item64
private def item94 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item29 item64
private def item122 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item53 item64
private def item159 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item90 item32
private def item175 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item106 item32
private def item126 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item61 item64
private def item151 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item86 item32
private def item171 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item110 item32
private def item118 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item57 item64
private def item179 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item114 item32
private def item155 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item147 item2
private def item167 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item102 item32
private def item93 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item30 item64
private def item123 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item55 item64
private def item157 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item89 item32
private def item174 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item107 item32
private def item127 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item63 item64
private def item149 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item85 item32
private def item170 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item111 item32
private def item119 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item59 item64
private def item178 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item115 item32
private def item153 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item145 item2
private def item166 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item103 item32
private def item121 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item54 item64
private def item188 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item120 item32
private def item158 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item156 item8
private def item173 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item105 item32
private def item125 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item62 item64
private def item184 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item124 item32
private def item150 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item148 item8
private def item169 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item109 item32
private def item117 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item58 item64
private def item180 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item116 item32
private def item177 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item113 item32
private def item154 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item152 item8
private def item165 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item101 item32
private def item95 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item31 item64
private def item191 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item122 item32
private def item187 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item126 item32
private def item183 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item118 item32
private def item190 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item123 item32
private def item186 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item127 item32
private def item182 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item119 item32
private def item189 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item121 item32
private def item185 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item125 item32
private def item181 : {a : Action (catalogue 9) // a.check = true} := Action.multiply item117 item32

def orbitPlan : Plan (catalogue 9) where
  actions := #[item0, item1, item2, item3, item4, item5, item6, item7, item8, item9, item10, item11, item12, item13, item14, item15, item16, item17, item18, item19, item20, item21, item22, item23, item24, item25, item26, item27, item28, item29, item30, item31, item32, item33, item34, item35, item36, item37, item38, item39, item40, item41, item42, item43, item44, item45, item46, item47, item48, item49, item50, item51, item52, item53, item54, item55, item56, item57, item58, item59, item60, item61, item62, item63, item64, item65, item66, item67, item68, item69, item70, item71, item72, item73, item74, item75, item76, item77, item78, item79, item80, item81, item82, item83, item84, item85, item86, item87, item88, item89, item90, item91, item92, item93, item94, item95, item96, item97, item98, item99, item100, item101, item102, item103, item104, item105, item106, item107, item108, item109, item110, item111, item112, item113, item114, item115, item116, item117, item118, item119, item120, item121, item122, item123, item124, item125, item126, item127, item128, item129, item130, item131, item132, item133, item134, item135, item136, item137, item138, item139, item140, item141, item142, item143, item144, item145, item146, item147, item148, item149, item150, item151, item152, item153, item154, item155, item156, item157, item158, item159, item160, item161, item162, item163, item164, item165, item166, item167, item168, item169, item170, item171, item172, item173, item174, item175, item176, item177, item178, item179, item180, item181, item182, item183, item184, item185, item186, item187, item188, item189, item190, item191]
  routes := .node 17 (.node 8 (.node 4 (.node 2 (.node 1 (.leaf 0x1194400461100129c4004a5100128440049110010dc40043510010c440042110010444004d2b00124ac004a2b0012a2c004a6600118ac00468b00119980043660010e2c00432b00108ac00412b001342c004a0b001242c004a70001291800460b00119c00046460010dc00043460010c2c00420b001042c004d06001292c004a6b0012418004a06001192c00466b001181800436b0010d2c00430600108180041060000000004a610012904000000000000000466100119040000000010d840043410000000000000000000000266100079d8001e8000079ec001e710007998001e7000079ac001e610007284001c610006d84001a610009904001e9b0007958001e5b0007944001e8b0007918001e4b0007904001c810007104001b41000690400000000078ec001e1b0007858001e1100078ac001e0b000781800000000070840000000000000000000000000000113b000446c001116000444400112b000442c0011060000000000e610003904000000000000000000000010ec00041b000105800041100010ac00040b000101800000000005840001410000000000000)
    (.leaf 0x3f59000fd44000000000fa64003e9100000000000000000000003759000d57a00355d000d57700355f400d56700355b400d56a003559000d3a30034d9000d264003459000dd44003555000d55a003555c00d55d003553400d547003552800d5440034e0c00d344003491000d144000000000d53b003546c00d516003544400d52b003542c00d506000000000d3210000000000000000000000000000320ec00c81b003205800c81100320ac00c80b0032018000000003159000c5440000000000000000000000bb3b002ec6c00bb16002ec4400bb2b002ec2c00bb06000000000b864002e1100000000000000000000002b8ec00ae1b002b85800ae11002b8ac00ae0b002b818000000002ad8400ab4100000000000000000000004d3b00118ec00469b00119d800493b00128ec004a9b00129d80043760010e6c00433b00108ec00413b001346c00461b0011a00004656001286c00491b0012a00004a560010e000043560010c6c00421b001046c004d16001196c00467b0011858004a5b00129ec004916001285800437b0010d6c00431600108580041160013444004671))
    (.node 1 (.leaf 0x4408000e63000390c000e020003408000c02000107000041f0001048000415000103c00040c0001014000402000058c0001430000408000002000000001653b005946c016516005944401652b005942c01650600000000162640058910000000000000000000000410ec00fd3b003f55000fd7a00400ec01013b00401e8010054003e9e800fa54003e8ec00f93b003e0ec01041b003f46c00fd74003f56801011b004006c01005a00401d000fa74003e96800fa1b003e46c00f81b004105800fd57003f5dc00fd1600401dc0100570040058010116003e9dc00fa57003e85800f916003e058010411003f5f400fd5d003f44401005d00401f4010111004004400fa7d003e97400fa11003e44400f81100410ac01002b00404ac010067004013400fd2b003f53400fd67003e99c00fa4d003e8ac00f92b003e0ac01040b004042c01000b004011c01006d003f42c00fd6d003f51c00fa6d003e91c00fa0b003e42c00f80b004101801006a0040128010006004041800fd4a003f5a800fd06003e9a800fa4a003e81800f906003e01800000000401100100640000000000000)
    (.leaf 0x10c7c00421f001047c004d12001194c0046730011848004a73001294c004a1200124480043730010d4c0043120010848004112001345400467900119640046150012964004a790012454004a150010de40043590010c540042150010454004d0f001283c00490f00129a0004a4e001183c00464e00119a00043680010d3800430f001083c00410f001343000490c0012830004a4800129b800460c00119b80046480010db80043480010c3000420c0010430004d0500129a4004a490012814004905001192400466900118140043690010d2400430500108140041050013408004a43001298c0049020012808004663001190c0046020010d8c0043430010c08004202001040800266300079f8001e7800079cc001e7900079a0001e6e00079a4001e630007290001c630006d8c001a63000990c001e580007978001e530007964001e4e0007920001e49000790c001c84000710c001b43000690c0026020007870001e1f0007848001e15000783c001e0c0007814001e020007088001c020006c08001a02000640800111c000447c001112000445400110f0004430001105)))
    (.node 2 (.node 1 (.leaf 0x4101401004c00401b0010105004001400fd4c003f5b000fd05003e9b000fa4c003e81400f905003e01401040200401880100420040008010102003f58800fd42003f40800fa62003e90800fa02003e40800f802003758800d57200355f000d57f00355d400d56500355bc00d56c003558800d3a20034d8800d262003458800dd42003557000d552003557c00d555003553c00d545003553000d5420034e0800d342003490800d142003740800d51c003547c00d512003545400d50f003543000d505003540800d3220034c0800d202003440800d002003207000c852003204800c815003203c00c845003201400c802003158800c542003140800c4020030c0800bb1c002ed4800bb12002ec5400bb0f002ed1400bb05002ec0800b862002e10800b802002dc0800b602002b87000ae1f002b84800ae15002b83c00ae0c002b81400ae02002ad8c00ab43002ac0800aa02002a408004d1c001187000465800119f8004a1c0012470004a7e001296000437e0010d6000431c001087000411c001347c00461f00119e000465e001247c004a1f0012978004a780010de000435e)
    (.leaf 0x7878001e190007838001e090007820001e030007090001c030006c0c001a03000640c001118000444c00111e000446400110e0004424001108000440c000e640003908000e03000340c000c0300010600004130001078000419000103800040900010200004030000590000142000040c000003005b40801651c0059548016512005945401650f0059514016505005940801626200589080162020058408016002004107000fd1c003f57000fd72004047001001c0040170010072003e9c800fa5c003e87000f91c003e070010452003f47c00fd7c003f54801001f004054801007c004014800fa7c003e94800fa1f003e54800f852004104800fd5f003f5fc00fd12004017c01007f0040448010012003e9fc00fa5f003e84800f912003e048010415003f5d400fd55003f4540100750040154010015004045400fa75003e95400fa15003e45400f815004103c01010f004003c01004f004019400fd0f003f53c00fd65003e99400fa4f003e83c00f90f003e03c010445004003001014500401bc010045003f43000fd6f003f51400fa6f003e91400fa0c003e51400f845))
    (.node 1 (.leaf 0x129e8004918001286000437a0010d700043180010860004118001344c00461300119d000465200129d0004a52001284c0049130010dd00043520010c4c004213001044c004d1e001197c004677001187800491e0012878004a5f00129dc0043770010d7c00431e001087800411e001346400467d0011954004619001286400491900129f4004a550010df40043550010c640042190010464004d0e001293c004a670012438004a0e001183800464f001199c0043670010d3c00430e001083800410e0013424004a6d0012914004a09001242400460900119b40046450010db40043450010c240042090010424004d080012420004a080012930004a6a001193000466a001182000436a0010d300043080010820004108001340c004a03001240c004a64001290800466400119080046030010d900043420010c0c004203001040c00266400079e8001e7400079dc001e7d000799c001e6d00079a8001e64000728c001c640006d90001a640009908001e5c0007948001e5f0007954001e4f0007914001e4c0007908001c820007108001b4200069080026030007860001e13)
    (.leaf 0x3e99800fa4e003e83800f90e003e03801040900401200100700040424010009003f42400fd70003f52000fa70003e92000fa09003e42400f8090041124010008004052401006b004012400fd49003f5ac00fd08003e9ac00fa49003e82000f949003e124010403004040c010003004010c010061003f58400fd43003f40c00fa61003e90c00fa03003e40c00f803003758400d576003560000d57b00355c400d56600355c000d56b003558400d3a10034d8400d261003458400dd43003556000d55e003554c00d559003553800d548003552400d5430034e1000d343003490c00d143003740c00d518003544c00d51e003546400d50e003542400d508003540c00d3240034c0c00d203003440c00d003003206000c813003214c00c819003203800c809003212400c803003158400c543003140c00c4030030c0c00bb18002ec4c00bb53002ec6400bb0e002ec2400bb49002ec0c00b861002e10c00b803002dc0c00b603002b86000ae13002b87800ae19002b83800ae09002b82000ae03002ad9000ab42002ac0c00aa03002a40c004d18001186000465c00119e8004a5c))))
    (.node 4 (.node 2 (.node 1 (.leaf 0x6d88001a620009910001e540007968001e570007974001e4d000791c001e4a0007910001c830007110001b4400069100026040007850001e170007868001e1d0007834001e0a000781c001e04000708c001c040006c10001a040006410001114000445c00111a000447400110d00044280011070004410000e620003910000e040003410000c040001050000417000106800041d000103400040a000101c00040400005880001440000410000004005b40c016518005944c016553005946401650e0059424016549005940c016261005890c016203005840c016003004106000fd18003f56000fd7600401d80100580040060010118003e9d800fa58003e86000f918003e060010413003f44c00fd80003f57801005e0040200010113004004c00fa80003e97800fa13003e44c00f813004114c00fd53003f5ec00fd1e004007801015300401ec010053003e9ec00fa53003e87800f953003e14c010419003f5c400fd59003f464010119004006401005900401c400fa71003e96400fa19003e46400f8190041038010066004013801000e004043800fd0e003f53800fd66)
    (.leaf 0x2b85000ae17002b86800ae1d002b83400ae0a002b81c00ae04002ad8800ab44002ac1000aa04002a410004d14001185000465400119c8004a720012950004a1400124500043720010d500043140010850004114001345c00461700119f000465a0012968004a7c001245c004a170010df000435a0010c5c004217001045c004d1a001195c00467f0011868004a1a0012468004a7f001295c00437f0010d5c00431a001086800411a0013474004675001197400461d0012474004a1d0012974004a750010dd400435d0010c7400421d0010474004d0d0012994004a4d001283400490d001183400464d00119940043650010d3400430d001083400410d0013428004a4700129bc00490a001282800460a00119bc0046470010dbc0043470010c2800420a0010428004d07001281c00490700129b0004a4a001192800466c001181c00436c0010d28004307001081c00410700134100049040012810004a44001298800466200119100046040010d880043440010c10004204001041000266200079c8001e7c00079fc001e750007994001e6f00079b0001e620007288001c62))
    (.node 1 (.leaf 0x3f47401001d0040544010079004014400fa79003e94400fa1d003e54400f851004103401008b00401a001010d004003400fd0d003f62c00fd68003e9a000fa8b003e83400f90d003e03401040a00401b8010046004002801010a003f42800fd6e003f51800fa6e003e91800fa0a003e42800f80a004101c010107004001c01004b00401a400fd4b003f5a400fd07003e9a400fa4b003e81c00f907003e01c0104410040010010141004018c010041003f58c00fd41003f41000fa63003e90400fa04003e50400f841003758c00d57e00355e000d57300355e400d56800355b800d569003558c00d3a40034d8c00d263003458c00dd41003566c00d556003556c00d551003562c00d546003552c00d5410034e0400d341003490400d141003741000d514003545c00d51a003547400d50d003542800d507003541000d3230034c1000d204003441000d041003205000c817003206800c851003203400c80a003201c00c841003158c00c541003141000c4410030d0400bb14002ec5c00bb1a002ed4400bb0d002ec2800bb07002ed0400b863002e10400b804002dd0400b604)
    (.leaf 0x17b00805ce02016e88805ba02016e40805b802000000005ef3b017bc6c05ef16017bc4405ef2b017bc2c05ef06000000005ed210000000000000000000005d662017590805d602017340805db220176c0805d502017300805d6640176c8405d921017680805d322017288805d6440000000000000000000005d3020172808000000000000005d3210000000000000017240805ce640173910000000000000000000001728840000000000000000000017088405c321017048405c02100000000000000000000000000016f8840000000000000000000016e8840000000000000000000005b504016514005945c01651a005954401650d0059428016507005950401626300589040162040058504016041004105000fd14003f66c00fd7e004026c01007e0040450010014003e9f800fa9b003e85000f914003e050010417003f45c00fd78003f5580100780040158010017004045c00fa78003e95800fa17003e45c00f817004106800fd5b003f5cc00fd1a004046801001a004016c010073003e9cc00fa5b003e86800f91a003e068010451003f5e400fd51)))
    (.node 2 (.node 1 (.leaf 0x18f858063816018e0d8063612018dc54063c16018f030063a16018e8080613320184c48060112017bc48063e11018e0c4063811018dc44063611018f0c4063c11018e814063a110184cd4061315018045405ef15018f8ac063a2b018e87c063c32018f05406360f018dc30063805018e08806132c0184c3c06010f017bc3c063e0b018e870063a0b018f048063c0b018dc2c06360b018e0940638020184cbc06130c018043005ef0c018f818063c06018f098063a06018e854063806018e098063605018dc080613250184c14060105017bc14000000018f084000000018e848000000018e08400000000000000000000184c88061302018040805ef02017088805c322017048805c0220186c8406133b0184d000613360184cc406132b0184cc00613260184c84061121018480805ff22017b48805ce620170c0805c202017040805c00200000000613200184c6c0613160184c440613100184c2c0613060000000000000000000005ff02017b40805ce42016f88805be02016f40805bc02000000006013b018046c060116018044406012b018042c060106000000005ff21)
    (.leaf 0x17b60c05ec44017b51005eb43016e58405baa1016e98405b861017559005dba30176d9005cc640176e0805d5420176d0805cc420170a0805be820170d0805ba82017558c05d2630174e9005d363017259005bd64017068c05c164016e59005db81017660405d382017690805ca82017060805bd42017050805b9420176e9005d3a3017669005da640172a8c05bea30170a8c05c364016ea8c05d5410174e0405d2410174d0405c9420170e0805be42017090805ba420176d8c05d364017698c05d963017299005be640170e8c05c264016e99005db41017690405d342017650405ca42017020805bc42017010805b842017318c05c9630172a9005ca63017218c05bc64017028c05c064016e19005cc410172a0405c941017290405c8410000000000000018f870063e1f018f848063e15018f83c063e0c018f814063e020186c88061b02018240805f702018f8ec06361c018dc7c063812018e0d4063a3b018e830063c25018f00806133f0184c7006011c017bc70063e1b018dc6c06361b018e0c8063815018e83c063a1b018f014063c220184cf006131f018047c05ef1f))
    (.node 1 (.leaf 0x176e8405d3a2017668405da620172a8805d603017540c05d3240174c0c05d203017241005be620170e8805c262016e98805db43017690c05d344017650c05ca440170e0c05be44017091005ba440176d8405d362017698405d961017298805ce61017390c05ce03017340c05cc03017289005ca03017240c05c803016f18805c0a2017018805b862017310c05ca84017250c05ca43017210c05c083016f11005c044016e11005cc61017258405caa1017298405c861017089005c324017049005c024017f98405ffa2017fd8805ec610170a1005c1840170e1005c084018461005ff84018490c05ed84016f58405bea1016f98405bc610170c0c05c203017040c05c003017fe840611a1018498405eda1016fa1005bd43016f90c05bc43017fe0c05fe43017fd1005ec43017068405c2a10170e8405c0a1016f89005be03016f40c05bc03017fd84061262018458405ed610170d0c05c143017090c05c043018491005ff43018450c05ed43017058405c361017098405c061016e89005ba03016e40c05b803017b18805eda2017b58805eb61016ea1005b943016e90c05b843)
    (.node 1 (.leaf 0x18440c05ff04017b41005ce41017fe0805fe41017fd0805ec41017069005c2a40170e9005c0a4017fe900611a4018498c05eda4016fa0405bd41016f90405bc41016f88c05be04016f41005bc04017fc9005ff03017f80c05ec040173810061242017fd04061141017b50405c1630170d8c05c263017018c05ff630184990061163017b58c05c341017050405c241017010405ba23016e81005b904016e01005ed24017b40c05ec03017ac0c05d663017590405d604017350405ed82017b10805ed42017ad0405b963016ea9005ba63016e18c05ec64017b68c05ed64017ad8c05ba81016e50405ba41016e10405db230176c1005d504017301005db83017551005db44017311005d5620176e8805db62017318805d6610176c9005d924017681005d323017288c05bd62017068805c162016e58805db84017661005d383017691005ca830170a0c05be830170d1005ba83017558405d2610174e8405d361017258805d6430176c0c05da03017640c05d304017281005bea20170a8805c362016ea8805d5430174e1005d2430174d0c05c944017060c05bd44017051005b944)
    (.leaf 0x2164f0085b3202170d408562f0215c40085722020f0b008492c020bcb008222c021742c08593f021642c085c0b0216c2c08560b0215c9408570b020f0bc08492f020bcbc08222f0217418085b06021701808590602164d40857060215cbc085606020f094084925020bc9408222500000000000000000000085932000000008572c0000000000000020f088084922020bc880822220000000084920021246c0849160212444084910021242c0849060000000083a220000000082d220207d88000000020f080083c1b020f058083c11020f040083c0b020f0180000000000000000000020b8880821220000000082f20020bc6c082f16020bc44082f10020bc2c082f06000000000000000000000000000207c88000000020895008221b0208858082211020893408220b02088180000000000000081f440000000000000017088c05c323017048c05c0230184490061204017fc8c05ed23017398c061181017fe04061241017b60405bd63016fa9005be63016f18c05fe63017fe8c05ff64017b18c05c281017060405c381017020405c304017081005c1040170010061203))))))
    (.node 8 (.node 4 (.node 2 (.node 1 (.leaf 0x20f1b00000000000000000000023e8c8000000023e0b0000000000000008dd22023a88808d022020f188000000023a88008ea1b023a85808ea11023a84008ea0b023a8180000000233e840000000233888082ea1000000008dd54023746c08dd16023744408dd4d023742c08dd0600000000000000233e1008cf22020ed88000000023408008d01b023405808d011023404008d00b023401800000000000000000000000000083a620211110083c54020f168083c57020f174083c4d020f11c083c4a020f110083b44020ba10083a44020861000000002174fc085d3c02174c8085d3502174b0085d2f0217494085d220211088085122020dc88082a22021748008563c0215c80085735021648008592f0216c94085c22020f0fc08493f020bcfc08223f021746c08561b0215cc808571b02164b008591b0217094085b22020f0f008493c020bcf008223c02174580857160215cf00856160216c58085c160216458085922020f0c8084932020bcc8082232021744408573f0215c440856110217044085b110216494085911020f0d4084935020bcd40822350217440085910)
    (.leaf 0x23412808d0440233d1008cd440233910083aa10000000097154025c46c097116025c44409714d025c42c097106000000008e862025b9100000000211d88083744020bd50082f5a020bd5c082f5d020bd34082f47020bd28082f44020b910082c44020b510081f84000000008fe3f023f8f008fe32023f8d408fe2c023f8bc08fe25023f88808e522023c88808d822021118808fe20023dcf008f820023e0d408fa20023e8bc08fc25023f48808dd3f023a8fc08d03f020f1c808fe1b023dc6c08f832023e06c08fa2c023e86c08fd25023f08808dd3c023a8f008d03c020f1f008fe16023e05808f83c023dc5808fc16023f45808fa16023e88808dd32023a8c808d032020f1fc08fe11023e0fc08f811023dc4408fd11023f04408fa25023e84408dd35023a8d408d035020f1d408fe10023e84008fa3c023f0c808fd35023dcbc08f810023e08808dd2c023a8b008d02c020f19408fe0b023e8fc08fa0b023f42c08fc0b023dc2c08f825023e02c08dd2f023a8bc08d02f020f1bc08fe06023f01808fd06023e81808fa35023e01808f82f023dc1808dd25023a89408d025))
    (.node 1 (.leaf 0x27e08009f81b027e05809f811027e04009f80b027e018000000023c9880000000264d880851620267c800998200266480099a200266c80099c200267480099e20023a9c80996200262dc80849720267c6c09981b026686c09991b026706c099b1b026786c099d1b023a9f009961b0262df008497c0267c5809991602668580998160267458099e160266c58099c16023a9fc0996160262dfc08497f0267c44099a1102664440998110267844099d110267044099b11023a9d40996110262dd40849750267c40099b100267040099d1002678400998100266440099a10023a9940996100262d940849650267c2c099c0b0266c2c099e0b026742c09980b026682c09990b023a9bc09960b0262dbc08496f0267c18099d060267818099b0602670180999060266818099806023a9b00996060262db008496c0000000000000000000000000000000000000000000000000000023a9880000000262d880849620000000098b200262c6c098b160262c44098b100262c2c098b06000000008cea1025ba10000000020b68408d844023415008d05a023415c08d05d023413408d047)
    (.leaf 0x262cf009713c020bdf009f83202668fc09993c02660d4099d2c02678bc099c250266c8808d07f0262cc8097132020bdfc09f83502664fc099a3c02660c8099e2c02674bc099b25026708808d0750262cd4097135020bdd409f82c02670fc099b3c02674c8099e3502660bc099a25026648808d0650262cb009712c020bd9409f82f0266cfc099c3c02678c8099d3502660b0099925026688808d06f0262cbc09712f020bdbc09f82502674fc099e3c02670c8099b3502668b009992f026608808d06c0262c94097125020bdb009f82202678fc099d3c0266cc8099c3502664b0099a2f026609408d0620262c88097122020bd8809f62202658fc09963c02658c809963502658b009962f02658940996220233588096ea1025b988082c62023c91008ea54023a96808ea57023a97408ea4d023a91c08ea4a023a91008cf620233a1008e844020b9880993440262d50098b5a0262d5c098b5d0262d34098b470262d28098b440233988098822025b888082d6202145100849540212568084957021257408494d021251c08494a0212510083a84020b6100847440207e84000000)))
    (.node 2 (.node 1 (.leaf 0x216588000000000000008fc6202676ec099d620216d88000000000000008fd620267b00099e620217188000000000000008fab10266ec4099c6202166c4000000000000008f762026629809986202159880ae047000000008f8ab02666ac099a620215eac00000002b648808f8620266ac00999620215d8800000000000000abf2202aca100ab22202a988809f884026725c099d9a0266e50099e9d02666280998870266a340ab2a102342840971840262e10082fa1023f91008fa44023f11008fa94023f51008f88a023dd1008f844000000008dd84023421008ea84020f284099f440266d10099d440267110099e4402669100998440266510000000023aa84098ba10212684085d440216510085b440216650085c440215e280856440215d10000000020f210082f8402126100822840000000099f3f0267cf0099f320267cd4099f2c0267cbc099f250267c8808d8620264c88097922020dd8809f83f02660f0099a3202664d4099c2c0266cbc099d25026788808d0720262cfc09713f020bdc809f83c02660fc09993202668d4099b2c02670bc099e25026748808d07c)
    (.leaf 0x2bc9f00af82502bc8940aec2502b81bc0ada2502b809408fe6c027e2c0099f6c02175b00afe0602bf41808fc6c02676d8099d6c0216db00af25a02bf49408fa6c02672ec099b6c02165b00af20602bc41808fac00266f00099c6c02167000af80602bdc1808fd6c0267ac4099e6c02171b00ae04d02b941808f8a60266698099a6c0215e980aec0602bac1808f76c02662ac09986c02159b00ada0602b64180abf2502aca340ab22502a98940ae00602b649408f86c0266a8409996c0215db009f88d026765c099c9a0267a50099b9d026622809998702acac0099a8402342c009718d0262e34082fb0023f92808fc4a023e92808fd4a023ea7408f74a023e21c0abf06023e12808dd8d023423408ea8d020f2c0099f4a0267528099b4a0267928099c4a0266128099a4a02ac81809994a023aac0098bb002126c0085d4a0216d2808594a021712808599d021592808578702a981808574a020f234082f8d021263408228d00000000af27202bf8880af22202be0880ae06502bb0880ae02202b688808fe62027e284099f6202175880af25402bf48808fa6202672d8099b62))
    (.node 1 (.leaf 0x212698085d4d021713408599a0216d3408594d02a984008574d0215934085784020f228082f8a021262808228a02c442c0af22f02be0bc0af27f02bf8bc0ae02f02b68bc0ae06c02bb0bc08fe6f027e2ac099f6f02175bc0af80b02bdc2c08fd6f0267ad8099e6f02171bc0af20b02bc42c08fabb0266eec099c6f02166ec0af25702bf4bc08fa6f0267300099b6f02165bc0afe0b02bf42c08fc6f02676c4099d6f0216dbc0ae00b02b64bc08f86f0266a9809996f0215dbc0ada0b02b642c0abf2f02aca1c0ab22f02a98bc0aec0b02bac2c08f76f02662c009986f02159bc0ae04402b942c08f8a10266684099a6f0215e8409f8870266e5c099e9a0267250099d9d0266a280ab2ab026663409988402342ac0971870262e1c082fab023f91c08fa97023f51c08fa47023f11c08f84702afc2c08f88d023dd1c08dd87023421c08ea87020f2ac099f47026711c099e470266d1c099d47026651c0ab20b026691c099847023aaac098bab02126ac085d47021665c085c47021651c085b470215d1c0aa60b0215e34085647020f21c082f87021261c08228702c44180afe25)
    (.leaf 0x23f61008dd9d023427408ea9d020f2c4099f5d026697409985d02665740ab2110266d74099d5d0267174099e5d023aac4098bb102126c4085d5d0215e5c08565d0215d740aa6110216574085b5d0216634085c84020f274082f9d021267408229d02c44400af82c02bc8b00afe2c02bc9d40ada2c02b80b00aec2c02b818808fe65027e298099f6502175940af21002bc4b008fab60266ed8099c6502166d80af81002bdcb008fd650267aec099e6502171940afe1002bf44008fc650267700099d650216d940af25d02bf4b008fa6502672c4099b6502165940ada4d02b64400abf2c02aca280ab22c02a98b00ae01002b64b008f8650266aac0999650215d940ae04a02b94b008f8b002666c0099a650215ec00aec4402bacb008f7650266284099865021599409f88a0267a5c099b9a0267650099c9d02aca98099a870266234099984023429809718a0262e28082fa6023f93408fd4d023ea6808fc4d023e9340abf10023e13408f74d023e21008dd8a023422808ea8a020f298099f4d0267934099c4d0267534099b4d02ac84009994d0266134099a4d023aa98098ba6))))
    (.node 4 (.node 2 (.node 1 (.leaf 0x267628099c870267a34099b8402343000971940262e50082fc0023f95c08f757023e2680abf16023e15c08fc57023e95c08fd8d023ea1008dd94023425008ea94020f300099f57026615c099a5702ac858099957026755c099b57026795c099c57023ab00098bc00212700085d57021595c08579a02a98580857570216d5c0859570217234085984020f250082f94021265008229402c44440ae07202bb0d40ae03502b68d40af26502bf8d40af23502be0d408fe75027e2c4099f7502175d40aec1102bac4408f77502662d809987502159d40ae05a02b944408f8bb02666ec099a750215eec0ae01102b64d408f8750266b000999750215dd40ada1102b64440abf3502aca740ab23502a98d40af24d02bf4d408fa750267298099b7502165d40afe1102bf44408fc7502676ac099d750216dd40af81102bdc4408fd750267ac0099e7502171d40af21102bc44408faa10266e84099c75021668409f89d026665c09989a0266a500ab2b10267228099d870266e34099e8402342c409719d0262e74082fb1023f97408f897023dd7408f85d02afc4408fa5d023f17408fa8d)
    (.leaf 0x2bf4f008fa7c02672c0099b7c02165f00afe1b02bf46c08fca10267684099d7c0216e8409f89a0266a5c0ab2bb026665009989d0266e28099e870267234099d8402342ec09719a0262e68082fbb023f96808f85a02afc6c08f894023dd6808fa8a023f56808fa5a023f21008dd9a023426808ea9a020f2ec099f5a02665680ab21b026696809985a0267168099e5a0266d68099d5a023aaec098bbb02126ec085d5a0215d680aa61b0215e5008565a0216628085c5a0216568085b84020f268082f9a021266808229a02c44580aec3202b81f00ada3202b80c80afe3202bc9bc0af83202bc8c808fe7f027e300099f7f02175fc0ae05402b945808f8b602666d8099a7f0215ed80aec1602bac5808f77f02662ec09987f02159fc0ada1602b64580abf3202aca500ab23202a98c80ae01602b64c808f87f0266ac409997f0215dfc0afe1602bf45808fc7f0267698099d7f0216dfc0af24702bf4c808fa7f02672ac099b7f02165fc0af21602bc45808fab00266ec0099c7f02166c00af81602bdc5808fda10267a84099e7f021728409f894026625c09999a02acb00099a9d))
    (.node 1 (.leaf 0x2662c409987202159c80af22002bc4fc08faa60266e98099c7202166980af84702bdcfc08fd720267aac099e7202171c80afe4a02bf48008fc7202676c0099d720216dc80af24402bf4fc08fa720267284099b7202165c809f89702acad8099a9a026625009999d0267a28099b870267634099c8402342d80971970262e5c082fb6023f9500abf20023e15008f754023e27408fd54023ea1c08fc8d023e95008dd97023425c08ea97020f2d8099f5402ac8800999540266150099a540267950099c540267550099b54023aad8098bb602126d8085d5402a9880085754021595008579d02171500859870216e34085954020f25c082f97021265c08229702c446c0ae03c02b68f00ae07f02bb0f00af23c02be0f00af26c02bf98808fe7c027e2ec099f7c02175f00ae01b02b64f008f87c0266ad809997c0215df00ada1b02b646c0abf3c02aca680ab23c02a98f00aec1b02bac6c08f77c026630009987c02159f00ae05d02b946c08f8b102666c4099a7c0215ec40af81b02bdc6c08fd7c0267a98099e7c02171f00af21b02bc46c08faab0266eac099c7c02166ac0af24a)
    (.leaf 0x2bb2280ae08a02b828408fea60267e9809f86502176980e600b02bca1c0af2bb02be21c0afe8702bb21c0ae0b002b821c08feab0267eac09f86f02176ac0e600602bfa340af88d02bcb000af28d02b82340ae0ab02bb23408feb00267ec009f86c02176c000000002be2100afe8402bca100af2b102b82980ae08402bb21008fea10267e8409f86202176840e3aa10267e5c099f9a0267e50099f9d0267e28099f870267e34099f8402362840979840264e100837a1000000008fe97023fa6808fe94023fa7408fe8a023fa1c08fe8d023fa1008e584023621008f2840211284000000027e15009f85a027e15c09f85d027e13409f847027e12809f844023ca840993a10214684000000021765c085d9a0217650085d9d0217628085d870217634085d8402112100837840214610082a8402c44800ada3f02b80fc0aec3f02b81d40af86502bc8fc0afe3f02bc98808fe72027e2d8099f7202175c80ada5402b64800abf3f02aca5c0ab23f02a98fc0ae02002b64fc08f8720266aec0999720215dc80ae05702b94fc08f8c00266700099a720215f000aec5d02bacfc08f772)))
    (.node 2 (.node 1 (.leaf 0x3b85840edf4403b710c00000003b85880ee06103b85100ee04303bb8880ee63f03b98f00ee63203b98d40ee62c03b98bc0ee62503b988800000003b98800ee61b03b98580ee61103b98400ee60b03b981800000003b80840ee10203b7c880edc62000000000000000000000edc0203b7110000000000000000000002c45c80b117c02c45fc0b117502c45940b116f02c45b00b11620257d880aa162028018808be6202c45500b115a02c455c0b115d02c45340b114702c45280b114402a8510095f44028011008be4400000000e603f03980f00e603203980d40e602c03980bc0e602503980880e4722038ea100e3a22038b8880e602002bb25c0ae09702b82c40af2a602bca5c0afe9702be28408feb60267ed809f87202176d80e601b02bb2680ae0c002b82680af29a02bcaac0af89a02bfa8408febb0267eec09f87c02176ec0e601602b82500ae0bb02bb2500afe9402be2500af2b002bca5008fec00267f0009f87f02177000e601102b82d80ae09d02bb2740af89d02bfa740af29d02bca8408feb10267ec409f87502176c40e601002bcad80af28a02bfa280af88a)
    (.leaf 0x3d21100f474403d35100edf4203b82900ee16303de08800000003da0fc0f682003da0f00f681b03da0c80f681603da0d40f681103da0b00f681003da0bc0f680b03da0940f680603da08800000003d34880f592203d44fc0f513c03d44c80f513503d44b00f512f03d44940f512203d35840f306403cb8900edf2400000000f512003d446c0f511603d44440f511003d442c0f510600000000f304203d350c0f2e0300000000edf0300000000f482203d1c0800000000000000f3d2203cd4fc0f353c03cd4c80f353503cd4b00f352f03cd4940f352200000000f352003cd46c0f351603cd4440f351003cd42c0f350600000000f2e6303bf0080f2e2203b850800000003cb90400000003b81040ee16403b818c0eeea103bba100ee6b603b9a5c0ee6bb03b9a680ee6c003b9a500ee6b103b9a740ee6a603b9a280ee6ab03b9a1c0ee6b003b9a340ee6a103b9a100edf6203bb9100ee65403b99680ee65703b99740ee64d03b991c0ee64a03b99100ee08403b7e100ee14303b71840eee6203b99c80ee67c03b99fc0ee67503b99940ee66f03b99b00ee66203b7e840ee0a1))
    (.node 1 (.leaf 0x3da2980f68ab03da2c00f68a103d1d840f4da103cb9900ee02403cf5080f357203cd5480f355f03cd5540f356503cd5140f354c03cd5080f2ea103cba040efc4103cc0100ee10403d2d880f306203cb88c0f48a103d34840f59a103d46d80f51bb03d47000f51b103d46980f51ab03d46c00f51a103de1880f687203da1f00f687f03da1d40f686503da1bc0f686c03da1880f476203cba8c0f4d6203b82040f486203d360c0f304103b85040edfa303b7d900f594403cf4900f515403cd4dc0f515a03cd4d00f515703cd4e80f515d03cd4f40f514d03cd4a80f514703cd4b40f514a03cd49c0f514403cd4900f300303cf5100f355403cd5680f355703cd5740f354d03cd51c0f354a03cd5100f2ea403cba100efc0303b840c0f788403da25c0f689a03da2500f689d03da2280f688703da2340f688403d36100f474303cb9080f2e4403b800c0f4b4403d22100f4d0203cc1100f2e0403de1100f685403da1680f685703da1740f684d03da11c0f684a03da1100f598403d465c0f519a03d46500f519d03d46280f518703d46340f518403d36880f2e8203cc18c0edf82)
    (.node 1 (.leaf 0x41f0840000000000000000000041e88400000000000001077210000000000000041c904000000041c88400000004149d810543b04148ec105220041495810541b041490010521b041496c10541604148d8105216041494410541104148c4105211041499810542b04148ac105210041491810540b04148c010520b041492c105406041489810520604149040000000414884000000041198410486104125841046a104119041048410411a04104941000000000000004118840000000410904000000041088400000003d65900f598203cf4100f59a303cf48c0f594200000000f3d4103d64900f590303cd4500f353304064fc0f357e03cd45c0f3538040646c0f355603cd4680f353e04064580f355b03cd4740f353904064440f355103cd4340f352904064b00f356803cd4280f352e040642c0f354603cd41c0f352804064180f354b03cd4100f352300000000f354103cf40c0f596203cd4600f517203cd44c0f517c03cd4780f517f03cd4640f517503cd4380f516503cd4240f516f03cd4200f516c03cd40c0f516203cb9880f78a103da2d80f68bb03da3000f68b1)
    (.leaf 0x41f484107e02))))))

end Levine.BookPair.ResidualTransfers.Row0009
