#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.time

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../java/util/Calendar :as Calendar)
(import ../../../java/lang/Integer :as Integer)

# Java class TimeUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jcell_calendar :jnone)
(var jstatic_calendar nil)
(var jsetstatic_calendar nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_setCalendar nil)
(var jm_setCalendarWithTime nil)
(var jm_setExpirationCalendar nil)
(var jm_getTotalTime nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jstatic_calendar (fn jstatic_calendar []
  (when (= jcell_calendar :jnone) (set jcell_calendar (Calendar/jm_getInstance)))
  jcell_calendar))
(set jsetstatic_calendar (fn jsetstatic_calendar [value] (set jcell_calendar value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "TimeUtil" :jname "org.allbinary.time.TimeUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_setCalendar (fn jm_setCalendar [this _calendar _yearString _monthString _dayString _hourString]
        (var _year (JR/invoke _yearString :jm_intValue))
        (var _month (JR/invoke _monthString :jm_intValue))
        (var _day (JR/invoke _dayString :jm_intValue))
        (var _hour (JR/invoke _hourString :jm_intValue))
        (JR/invoke _calendar :jm_set _year _month _day _hour 0)))
    
(set jm_setCalendarWithTime (fn jm_setCalendarWithTime [this _calendar _yearString _monthString _dayString _hourString _minuteString _secondString]
        (var _year (JR/invoke _yearString :jm_intValue))
        (var _month (JR/invoke _monthString :jm_intValue))
        (var _day (JR/invoke _dayString :jm_intValue))
        (var _hour (JR/invoke _hourString :jm_intValue))
        (var _minute (JR/invoke _minuteString :jm_intValue))
        (var _second (JR/invoke _secondString :jm_intValue))
        (JR/invoke _calendar :jm_set _year _month _day _hour _minute _second)))
    
(set jm_setExpirationCalendar (fn jm_setExpirationCalendar [this _calendar _yearsString _monthsString _daysString _hoursString _minutesString _secondsString]
        (var _year (JR/add (JR/invoke _calendar :jm_get (Calendar/jstatic_YEAR)) (JR/invoke _yearsString :jm_intValue) true))
        (var _month (JR/add (JR/invoke _calendar :jm_get (Calendar/jstatic_MONTH)) (JR/invoke _monthsString :jm_intValue) true))
        (var _day (JR/add (JR/invoke _calendar :jm_get (Calendar/jstatic_DAY_OF_MONTH)) (JR/invoke _daysString :jm_intValue) true))
        (var _hour (JR/add (JR/invoke _calendar :jm_get (Calendar/jstatic_HOUR)) (JR/invoke _hoursString :jm_intValue) true))
        (var _minute (JR/add (JR/invoke _calendar :jm_get (Calendar/jstatic_MINUTE)) (JR/invoke _minutesString :jm_intValue) true))
        (var _second (JR/add (JR/invoke _calendar :jm_get (Calendar/jstatic_SECOND)) (JR/invoke _secondsString :jm_intValue) true))
        (JR/invoke _calendar :jm_set _year _month _day _hour _minute _second)))
    
(set jm_getTotalTime (fn jm_getTotalTime [this _yearString _monthString _dayString _hourString _minuteString _secondString]
        (var _time (JR/invoke (jstatic_calendar) :jm_getTimeInMillis))
        (JR/invoke this :jm_setExpirationCalendar (jstatic_calendar) _yearString _monthString _dayString _hourString _minuteString _secondString)
        (var _timeDelta (JR/invoke (jstatic_calendar) :jm_getTimeInMillis))
        (- _timeDelta _time)))

(set jproto @{:java-type "TimeUtil" :java-interfaces [] :jm_setCalendar jm_setCalendar :types_jm_setCalendar_5 ["Any" "Calendar" "String" "String" "String" "String" ]  :jm_setCalendar_5 jm_setCalendar :jm_setCalendarWithTime jm_setCalendarWithTime :types_jm_setCalendarWithTime_7 ["Any" "Calendar" "String" "String" "String" "String" "String" "String" ]  :jm_setCalendarWithTime_7 jm_setCalendarWithTime :jm_setExpirationCalendar jm_setExpirationCalendar :types_jm_setExpirationCalendar_7 ["Any" "Calendar" "String" "String" "String" "String" "String" "String" ]  :jm_setExpirationCalendar_7 jm_setExpirationCalendar :jm_getTotalTime jm_getTotalTime :types_jm_getTotalTime_6 ["Any" "String" "String" "String" "String" "String" "String" ]  :jm_getTotalTime_6 jm_getTotalTime})


