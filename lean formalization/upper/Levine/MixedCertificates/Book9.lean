import Levine.MixedCertificates.Book9Part00
import Levine.MixedCertificates.Book9Part01
import Levine.MixedCertificates.Book9Part02
import Levine.MixedCertificates.Book9Part03
import Levine.MixedCertificates.Book9Part04
import Levine.MixedCertificates.Book9Part05
import Levine.MixedCertificates.Book9Part06
import Levine.MixedCertificates.Book9Part07
import Levine.MixedCertificates.Book9Part08
import Levine.MixedCertificates.Book9Part09
import Levine.MixedCertificates.Book9Part10
import Levine.MixedCertificates.Book9Part11
import Levine.MixedCertificates.Book9Part12
import Levine.MixedCertificates.Book9Part13
import Levine.MixedCertificates.Book9Part14
import Levine.MixedCertificates.Book9Part15
import Levine.MixedCertificates.Book9Part16
import Levine.MixedCertificates.Book9Part17
import Levine.MixedCertificates.Book9Part18
import Levine.MixedCertificates.Book9Part19
import Levine.MixedCertificates.Book9Part20
import Levine.MixedCertificates.Book9Part21
import Levine.MixedCertificates.Book9Part22
import Levine.MixedCertificates.Book9Part23

namespace Levine.Mixed.Data.Book9

def rows : List Entry := [Book9Part00.rows,Book9Part01.rows,Book9Part02.rows,Book9Part03.rows,Book9Part04.rows,Book9Part05.rows,Book9Part06.rows,Book9Part07.rows,Book9Part08.rows,Book9Part09.rows,Book9Part10.rows,Book9Part11.rows,Book9Part12.rows,Book9Part13.rows,Book9Part14.rows,Book9Part15.rows,Book9Part16.rows,Book9Part17.rows,Book9Part18.rows,Book9Part19.rows,Book9Part20.rows,Book9Part21.rows,Book9Part22.rows,Book9Part23.rows].flatten

theorem checked : rows.all (valid CorePrices.Tables.core0 CorePrices.Tables.core9)=true := by
  simp only [rows,List.flatten_cons,List.flatten_nil,List.all_append,List.all_nil,Bool.true_and,Book9Part00.checked,Book9Part01.checked,Book9Part02.checked,Book9Part03.checked,Book9Part04.checked,Book9Part05.checked,Book9Part06.checked,Book9Part07.checked,Book9Part08.checked,Book9Part09.checked,Book9Part10.checked,Book9Part11.checked,Book9Part12.checked,Book9Part13.checked,Book9Part14.checked,Book9Part15.checked,Book9Part16.checked,Book9Part17.checked,Book9Part18.checked,Book9Part19.checked,Book9Part20.checked,Book9Part21.checked,Book9Part22.checked,Book9Part23.checked]

theorem count : rows.length=2976 := by decide +kernel

theorem fails {row : Entry} (h : row∈rows) : (row.1.on 9).failsJoint := fails_of_mem checked h

end Levine.Mixed.Data.Book9
