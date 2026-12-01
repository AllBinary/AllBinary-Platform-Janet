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
# package org.allbinary.game.layer.hud

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))

# Java class LapInfo
(var jproto nil)
(var jcell_NULL_LAP_INFO :jnone)
(var jstatic_NULL_LAP_INFO nil)
(var jsetstatic_NULL_LAP_INFO nil)
(var jnew_1 nil)
(var jm_add nil)
(var jm_getCurrentLap nil)
(var jm_getTotalLaps nil)
(var jm_isDone nil)
(var jm_toString nil)

(set jstatic_NULL_LAP_INFO (fn jstatic_NULL_LAP_INFO []
  (when (= jcell_NULL_LAP_INFO :jnone) (set jcell_NULL_LAP_INFO (jnew_1 (JR/i32 (- 1)))))
  jcell_NULL_LAP_INFO))
(set jsetstatic_NULL_LAP_INFO (fn jsetstatic_NULL_LAP_INFO [value] (set jcell_NULL_LAP_INFO value)))

    
(set jnew_1 (fn jnew_1 [_totalLaps]
    (var this (table/setproto @{:jclass "LapInfo" :f_numberOfLaps 0 :f_totalLaps 0} jproto))
    
    
        (set (this :f_totalLaps) _totalLaps)
        (set (this :f_numberOfLaps) 1)
    this))
    
(set jm_add (fn jm_add [this]
        (set (this :f_numberOfLaps) (JR/i32 (+ (this :f_numberOfLaps) 1)))))
    
(set jm_getCurrentLap (fn jm_getCurrentLap [this]
    (label jreturn
        (return jreturn (this :f_numberOfLaps)))))
    
(set jm_getTotalLaps (fn jm_getTotalLaps [this]
    (label jreturn
        (return jreturn (this :f_totalLaps)))))
    
(set jm_isDone (fn jm_isDone [this]
    (label jreturn
        (if (>= (this :f_numberOfLaps) (this :f_totalLaps))
            (do
            (return jreturn true)))
        (return jreturn false))))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "isDone: ")
        (:jm_appendboolean _stringBuffer (:jm_isDone this))
        (:jm_append _stringBuffer " CurrentLap: ")
        (:jm_appendint _stringBuffer (:jm_getCurrentLap this))
        (:jm_append _stringBuffer " Total Laps: ")
        (:jm_appendint _stringBuffer (:jm_getTotalLaps this))
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto @{:jm_add jm_add :jm_getCurrentLap jm_getCurrentLap :jm_getTotalLaps jm_getTotalLaps :jm_isDone jm_isDone :jm_toString jm_toString})


