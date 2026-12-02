import Levine.MixedCertificates.Book8Part00
import Levine.MixedCertificates.Book8Part01
import Levine.MixedCertificates.Book8Part02
import Levine.MixedCertificates.Book8Part03
import Levine.MixedCertificates.Book8Part04
import Levine.MixedCertificates.Book8Part05
import Levine.MixedCertificates.Book8Part06
import Levine.MixedCertificates.Book8Part07
import Levine.MixedCertificates.Book8Part08
import Levine.MixedCertificates.Book8Part09
import Levine.MixedCertificates.Book8Part10
import Levine.MixedCertificates.Book8Part11
import Levine.MixedCertificates.Book8Part12
import Levine.MixedCertificates.Book8Part13
import Levine.MixedCertificates.Book8Part14
import Levine.MixedCertificates.Book8Part15

namespace Levine.Mixed.Data.Book8

def rows : List Entry := [Book8Part00.rows,Book8Part01.rows,Book8Part02.rows,Book8Part03.rows,Book8Part04.rows,Book8Part05.rows,Book8Part06.rows,Book8Part07.rows,Book8Part08.rows,Book8Part09.rows,Book8Part10.rows,Book8Part11.rows,Book8Part12.rows,Book8Part13.rows,Book8Part14.rows,Book8Part15.rows].flatten

theorem checked : rows.all (valid CorePrices.Tables.core0 CorePrices.Tables.core8)=true := by
  simp only [rows,List.flatten_cons,List.flatten_nil,List.all_append,List.all_nil,Bool.true_and,Book8Part00.checked,Book8Part01.checked,Book8Part02.checked,Book8Part03.checked,Book8Part04.checked,Book8Part05.checked,Book8Part06.checked,Book8Part07.checked,Book8Part08.checked,Book8Part09.checked,Book8Part10.checked,Book8Part11.checked,Book8Part12.checked,Book8Part13.checked,Book8Part14.checked,Book8Part15.checked]

theorem count : rows.length=2016 := by decide +kernel

theorem fails {row : Entry} (h : row∈rows) : (row.1.on 8).failsJoint := fails_of_mem checked h

end Levine.Mixed.Data.Book8
