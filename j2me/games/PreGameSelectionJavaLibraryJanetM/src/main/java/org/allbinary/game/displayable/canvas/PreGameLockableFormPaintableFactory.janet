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
(import ../../../../../org/allbinary/graphics/form/ItemPaintableFactory :as ItemPaintableFactory)
(defn- PreGameLockablePaintable/jnew_2 [& args] (JR/call jfile "./PreGameLockablePaintable" "jnew_2" args))

# Java class PreGameLockableFormPaintableFactory
(var jproto nil)
(var jnew_1 nil)
(var jm_getInstanceItemPaintable nil)

    
(set jnew_1 (fn jnew_1 [_lockedIndex]
    (var this (table/setproto @{:jclass "PreGameLockableFormPaintableFactory" :f_lockedIndex 0} jproto))
    
    (JR/superInit this (ItemPaintableFactory/jnew_0))
        (set (this :f_lockedIndex) _lockedIndex)
    this))
    
(set jm_getInstanceItemPaintable (fn jm_getInstanceItemPaintable [this _paintableForm]
    (label jreturn
        (return jreturn (PreGameLockablePaintable/jnew_2 _paintableForm (this :f_lockedIndex))))))

(set jproto (table/setproto @{:jm_getInstanceItemPaintable jm_getInstanceItemPaintable} ItemPaintableFactory/jproto))


