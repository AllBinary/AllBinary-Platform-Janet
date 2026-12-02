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
# package org.allbinary.game.score

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./Scoreable :as Scoreable)

# Java class NoScoreable
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_addPoints nil)
(var jm_removePoints nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NoScoreable" :jname "org.allbinary.game.score.NoScoreable"} jproto))
        (JR/initReceiver this Scoreable/jproto Scoreable/jnew_1 0)
    this))
    
(set jm_addPoints (fn jm_addPoints [this _points]
    nil))
    
(set jm_removePoints (fn jm_removePoints [this _points]
    nil))

(set jproto (table/setproto @{:java-type "NoScoreable" :java-interfaces [] :jm_addPoints jm_addPoints :jm_addPoints_1 jm_addPoints :jm_removePoints jm_removePoints :jm_removePoints_1 jm_removePoints} Scoreable/jproto))


