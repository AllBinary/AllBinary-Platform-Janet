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
(import ./CollidableBaseBehaviorFactory :as CollidableBaseBehaviorFactory)
(defn- CollidableAlwaysPickupNeverCollideBehavior/jnew_0 [& args] (JR/call jfile "./CollidableAlwaysPickupNeverCollideBehavior" "jnew_0" args))

# Java class CollidableAlwaysPickupNeverCollideBehaviorFactory
(var jproto nil)
(var jcell_instanceC :jnone)
(var jstatic_instanceC nil)
(var jsetstatic_instanceC nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_createBehavior nil)

(set jstatic_instanceC (fn jstatic_instanceC []
  (when (= jcell_instanceC :jnone) (set jcell_instanceC (jnew_0)))
  jcell_instanceC))
(set jsetstatic_instanceC (fn jsetstatic_instanceC [value] (set jcell_instanceC value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "CollidableAlwaysPickupNeverCollideBehaviorFactory" :jname "org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehaviorFactory" :f_instance nil} jproto))
    (JR/initReceiver this CollidableBaseBehaviorFactory/jproto CollidableBaseBehaviorFactory/jnew_0)
    (put this :f_instance (CollidableAlwaysPickupNeverCollideBehavior/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instanceC)))
    
(set jm_createBehavior (fn jm_createBehavior [this]
        (this :f_instance)))

(set jproto (table/setproto @{:java-type "CollidableAlwaysPickupNeverCollideBehaviorFactory" :java-interfaces [] :jm_createBehavior jm_createBehavior :jm_createBehavior_0 jm_createBehavior} CollidableBaseBehaviorFactory/jproto))


