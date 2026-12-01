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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameFeatureImageCacheFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/image/GameFeatureImageCacheFactory" "jm_getInstance" args))
(defn- LockedResources/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/security/licensing/LockedResources" "jm_getInstance" args))
(defn- LockedUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/security/licensing/LockedUtil" "jm_getInstance" args))
(import ../../../../../org/allbinary/graphics/form/LockablePaintable :as LockablePaintable)

# Java class PreGameLockablePaintable
(var jproto nil)
(var jnew_2 nil)
(var jm_paint nil)
(var jm_getPaintableForm nil)

    
(set jnew_2 (fn jnew_2 [_paintableForm _lockedIndex]
    (var this (table/setproto @{:jclass "PreGameLockablePaintable" :f_halfWidth 0 :f_paintableForm nil} jproto))
    
    
        (JR/superInit this (LockablePaintable/jnew_1 _lockedIndex))
        (set (this :f_paintableForm) _paintableForm)
        (set (this :f_halfWidth) (JR/idiv (JR/className (:jm_getWithKey (GameFeatureImageCacheFactory/jm_getInstance) ((LockedResources/jm_getInstance) :f_LOCKED_DEMO_GAME_FEATURE_RESOURCE))) 2))
    this))
    
(set jm_paint (fn jm_paint [this _graphics _currentIndex _x _y]
        (if (and (:jm_isLocked (LockedUtil/jm_getInstance)) (>= (:jm_getSelectedIndex (:jm_getPaintableForm this)) (:jm_getLockedIndex this)))
            (do
            (JR/className (:jm_getAnimation this))))))
    
(set jm_getPaintableForm (fn jm_getPaintableForm [this]
    (label jreturn
        (return jreturn (this :f_paintableForm)))))

(set jproto (table/setproto @{:jm_paint jm_paint :jm_getPaintableForm jm_getPaintableForm} LockablePaintable/jproto))


