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
# package org.allbinary.media.graphics.geography.map.drop

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class BaseDropCellPositionGenerator
(var jproto nil)
(var jnew_0 nil)
(var jm_getName nil)
(var jm_update nil)
(var jm_isDropAllowedAt nil)
(var jm_processTick nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "BaseDropCellPositionGenerator"} jproto))
    this))

    
(set jm_getName (fn jm_getName [this]
    (label jreturn
        (return jreturn (JR/className this)))))
    
(set jm_update (fn jm_update [this _allBinaryGameLayerManager _geographicMapInterface]
    nil))
    
(set jm_isDropAllowedAt (fn jm_isDropAllowedAt [this _geographicMapCellPosition]
    (label jreturn
        (return jreturn true))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
    nil))

(set jproto @{:jm_getName jm_getName :jm_update jm_update :jm_isDropAllowedAt jm_isDropAllowedAt :jm_processTick jm_processTick})


