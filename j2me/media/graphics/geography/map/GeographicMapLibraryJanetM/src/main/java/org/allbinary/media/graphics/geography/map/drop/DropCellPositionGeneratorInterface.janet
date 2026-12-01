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

# Java class DropCellPositionGeneratorInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getName nil)
(var jm_update nil)
(var jm_processTick nil)
(var jm_isDropAllowedAt nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "DropCellPositionGeneratorInterface"} jproto))
    this))

    
(set jm_getName (fn jm_getName [this]
    (error (JR/newException "AbstractMethodError" "getName"))))
    
(set jm_update (fn jm_update [this _allBinaryGameLayerManager _geographicMapInterface]
    (error (JR/newException "AbstractMethodError" "update"))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
    (error (JR/newException "AbstractMethodError" "processTick"))))
    
(set jm_isDropAllowedAt (fn jm_isDropAllowedAt [this _geographicMapCellPosition]
    (error (JR/newException "AbstractMethodError" "isDropAllowedAt"))))

(set jproto @{:jm_getName jm_getName :jm_update jm_update :jm_processTick jm_processTick :jm_isDropAllowedAt jm_isDropAllowedAt})


