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
(defn- GameTickTimeDelayHelper/jnew_1 [& args] (JR/call jfile "./GameTickTimeDelayHelper" "jnew_1" args))

# Java class GameTickTimeDelayHelperFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (GameTickTimeDelayHelper/jnew_1 (JR/i32 (- 1)))))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameTickTimeDelayHelperFactory" :jname "org.allbinary.time.GameTickTimeDelayHelperFactory"} jproto))
    this))

(set jproto @{:java-type "GameTickTimeDelayHelperFactory" :java-interfaces [] })


