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
# package org.allbinary.canvas

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ./BaseGameStatistics :as BaseGameStatistics)

#ActualPlatform
# Java class GameStatisticsFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_add nil)
(var jm_toString nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameStatisticsFactory" :jname "org.allbinary.canvas.GameStatisticsFactory" :f_stringBuffer nil} jproto))
    (JR/initReceiver this BaseGameStatistics/jproto BaseGameStatistics/jnew_0)
    (put this :f_stringBuffer (StringMaker/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_add (fn jm_add [this _string]
        (if (> (JR/invoke (this :f_stringBuffer) :jm_length) 12000)
            (do
            (JR/invoke (this :f_stringBuffer) :jm_delete 0 (JR/invoke (this :f_stringBuffer) :jm_length))
            (JR/invoke (this :f_stringBuffer) :jm_append "Old Stats Cleared")))
        (JR/invoke (this :f_stringBuffer) :jm_append _string)))
    
(set jm_toString (fn jm_toString [this]
        (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/invokeFrom BaseGameStatistics/jproto this :jm_toString)) :jm_append (JR/invoke (this :f_stringBuffer) :jm_toString)) :jm_toString)))

(set jproto (table/setproto @{:java-type "GameStatisticsFactory" :java-interfaces [] :jm_add jm_add :types_jm_add_1 ["Any" "String" ]  :jm_add_1 jm_add :jm_toString jm_toString :jm_toString_0 jm_toString} BaseGameStatistics/jproto))


