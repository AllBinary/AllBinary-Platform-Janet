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
# package org.allbinary.game.combat.destroy

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./DestroyableBaseBehavior :as DestroyableBaseBehavior)
(defn- DestroyedLayerProcessor/jm_getInstance [& args] (JR/call jfile "./DestroyedLayerProcessor" "jm_getInstance" args))

# Java class DestroyableSimpleBehavior
(var jproto nil)
(var jnew_1 nil)
(var jm_isDestroyed nil)
(var jm_setDestroyed nil)

    
(set jnew_1 (fn jnew_1 [_ownerLayer]
    (var this (JR/constructorTable @{:jclass "DestroyableSimpleBehavior" :jname "org.allbinary.game.combat.destroy.DestroyableSimpleBehavior" :f_ownerLayer nil :f_destroyed false} jproto))
    (JR/initReceiver this DestroyableBaseBehavior/jproto DestroyableBaseBehavior/jnew_0)
    
    (put this :f_destroyed false)
        (set (this :f_ownerLayer) _ownerLayer)
    this))
    
(set jm_isDestroyed (fn jm_isDestroyed [this]
        (this :f_destroyed)))
    
(set jm_setDestroyed (fn jm_setDestroyed [this _destroyed]
        (set (this :f_destroyed) _destroyed)
        (if (JR/invoke this :jm_isDestroyed)
            (do
            (JR/invoke (DestroyedLayerProcessor/jm_getInstance) :jm_add (this :f_ownerLayer))))))

(set jproto (table/setproto @{:java-type "DestroyableSimpleBehavior" :java-interfaces [] :jm_isDestroyed jm_isDestroyed :jm_isDestroyed_0 jm_isDestroyed :jm_setDestroyed jm_setDestroyed :jm_setDestroyed_1 jm_setDestroyed} DestroyableBaseBehavior/jproto))


