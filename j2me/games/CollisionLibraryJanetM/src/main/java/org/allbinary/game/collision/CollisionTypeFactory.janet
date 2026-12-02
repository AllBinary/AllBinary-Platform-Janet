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
# package org.allbinary.game.collision

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CollisionType/jnew_1 [& args] (JR/call jfile "./CollisionType" "jnew_1" args))

# Java class CollisionTypeFactory
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "CollisionTypeFactory" :jname "org.allbinary.game.collision.CollisionTypeFactory" :f_NONE nil :f_DAMAGE nil :f_PICKUP nil :f_COLLISION nil} jproto))
    (put this :f_NONE (CollisionType/jnew_1 "None"))
    (put this :f_DAMAGE (CollisionType/jnew_1 "Damage"))
    (put this :f_PICKUP (CollisionType/jnew_1 "Pickup"))
    (put this :f_COLLISION (CollisionType/jnew_1 "Collision"))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))

(set jproto @{:java-type "CollisionTypeFactory" :java-interfaces [] })


