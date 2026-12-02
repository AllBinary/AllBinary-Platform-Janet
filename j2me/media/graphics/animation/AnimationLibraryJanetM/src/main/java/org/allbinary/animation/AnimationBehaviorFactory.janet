# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.animation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnimationBehavior/jm_getInstance [& args] (JR/call jfile "./AnimationBehavior" "jm_getInstance" args))

# Java class AnimationBehaviorFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getOrCreateInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AnimationBehaviorFactory" :jname "org.allbinary.animation.AnimationBehaviorFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getOrCreateInstance (fn jm_getOrCreateInstance [this]
        (AnimationBehavior/jm_getInstance)))

(set jproto @{:java-type "AnimationBehaviorFactory" :java-interfaces [] :jm_getOrCreateInstance jm_getOrCreateInstance :jm_getOrCreateInstance_0 jm_getOrCreateInstance})


