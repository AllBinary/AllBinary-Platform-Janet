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
# package org.allbinary.graphics.form

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/FeaturedAnimationInterfaceFactoryInterfaceFactory" "jm_getInstance" args))
(defn- LockedResources/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/system/security/licensing/LockedResources" "jm_getInstance" args))
(defn- LockedUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/system/security/licensing/LockedUtil" "jm_getInstance" args))
(import ./ItemPaintable :as ItemPaintable)

# Java class LockablePaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_paint nil)
(var jm_getLockedIndex nil)
(var jm_getAnimation nil)

    
(set jnew_1 (fn jnew_1 [_lockedIndex]
    (var this (JR/constructorTable @{:jclass "LockablePaintable" :jname "org.allbinary.graphics.form.LockablePaintable" :f_animation nil :f_lockedIndex 0} jproto))
    (JR/initReceiver this ItemPaintable/jproto ItemPaintable/jnew_0)
    (put this :f_animation (JR/invoke (JR/invoke (FeaturedAnimationInterfaceFactoryInterfaceFactory/jm_getInstance) :jm_get ((LockedResources/jm_getInstance) :f_LOCKED_DEMO_GAME_FEATURE_RESOURCE)) :jm_getInstance 0))
    
        (set (this :f_lockedIndex) _lockedIndex)
    this))
    
(set jm_paint (fn jm_paint [this _graphics _currentIndex _x _y]
        (if (and (JR/invoke (LockedUtil/jm_getInstance) :jm_isLocked) (>= _currentIndex (JR/invoke this :jm_getLockedIndex)))
            (do
            (JR/invoke (JR/invoke this :jm_getAnimation) :jm_paintXY _graphics _x _y)))))
    
(set jm_getLockedIndex (fn jm_getLockedIndex [this]
        (this :f_lockedIndex)))
    
(set jm_getAnimation (fn jm_getAnimation [this]
        (this :f_animation)))

(set jproto (table/setproto @{:java-type "LockablePaintable" :java-interfaces [] :jm_paint jm_paint :types_jm_paint_4 ["Any" "Graphics" "INT" "INT" "INT" ]  :jm_paint_4 jm_paint :jm_getLockedIndex jm_getLockedIndex :jm_getLockedIndex_0 jm_getLockedIndex :jm_getAnimation jm_getAnimation :jm_getAnimation_0 jm_getAnimation} ItemPaintable/jproto))


