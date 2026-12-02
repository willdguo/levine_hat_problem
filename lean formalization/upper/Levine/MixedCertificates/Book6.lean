import Levine.MixedCertificates.Book6Part00
import Levine.MixedCertificates.Book6Part01
import Levine.MixedCertificates.Book6Part02
import Levine.MixedCertificates.Book6Part03
import Levine.MixedCertificates.Book6Part04
import Levine.MixedCertificates.Book6Part05
import Levine.MixedCertificates.Book6Part06
import Levine.MixedCertificates.Book6Part07
import Levine.MixedCertificates.Book6Part08
import Levine.MixedCertificates.Book6Part09

namespace Levine.Mixed.Data.Book6

def rows : List Entry := [Book6Part00.rows,Book6Part01.rows,Book6Part02.rows,Book6Part03.rows,Book6Part04.rows,Book6Part05.rows,Book6Part06.rows,Book6Part07.rows,Book6Part08.rows,Book6Part09.rows].flatten

theorem checked : rows.all (valid CorePrices.Tables.core0 CorePrices.Tables.core6)=true := by
  simp only [rows,List.flatten_cons,List.flatten_nil,List.all_append,List.all_nil,Bool.true_and,Book6Part00.checked,Book6Part01.checked,Book6Part02.checked,Book6Part03.checked,Book6Part04.checked,Book6Part05.checked,Book6Part06.checked,Book6Part07.checked,Book6Part08.checked,Book6Part09.checked]

theorem count : rows.length=1248 := by decide +kernel

theorem fails {row : Entry} (h : row∈rows) : (row.1.on 6).failsJoint := fails_of_mem checked h

end Levine.Mixed.Data.Book6
