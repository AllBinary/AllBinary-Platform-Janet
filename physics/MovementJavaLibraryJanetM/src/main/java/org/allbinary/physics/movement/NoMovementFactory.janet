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
# package org.allbinary.physics.movement

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Movement/jnew_0 [& args] (JR/call jfile "./Movement" "jnew_0" args))

# Java class NoMovementFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getMovmentInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NoMovementFactory" :jname "org.allbinary.physics.movement.NoMovementFactory" :f_movement nil} jproto))
    (put this :f_movement (Movement/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getMovmentInstance (fn jm_getMovmentInstance [this]
        (this :f_movement)))

(set jproto @{:java-type "NoMovementFactory" :java-interfaces [] :jm_getMovmentInstance jm_getMovmentInstance :jm_getMovmentInstance_0 jm_getMovmentInstance})


