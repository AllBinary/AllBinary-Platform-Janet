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
# package org.allbinary.media.graphics.geography.map

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../java/lang/Integer :as Integer)

# Java class GeographicMapInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getId nil)
(var jm_getName nil)
(var jm_reset nil)
(var jm_getAllBinaryTiledLayer nil)
(var jm_getCellPositionsAt nil)
(var jm_getCellPositionAtXY nil)
(var jm_getCellPositionAtXYNoThrow nil)
(var jm_getCellTypeFromMapCellTypeInt nil)
(var jm_getCellTypeAtXY nil)
(var jm_getCellTypeAt nil)
(var jm_getGeographicMapCellPositionFactory nil)
(var jm_getGeographicMapCellPositionFactoryInterface nil)
(var jm_getForegroundBasicColor nil)
(var jm_getBackgroundBasicColor nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicMapInterface"} jproto))
    this))

    
(set jm_getId (fn jm_getId [this]
    (error (JR/newException "AbstractMethodError" "getId"))))
    
(set jm_getName (fn jm_getName [this]
    (error (JR/newException "AbstractMethodError" "getName"))))
    
(set jm_reset (fn jm_reset [this]
    (error (JR/newException "AbstractMethodError" "reset"))))
    
(set jm_getAllBinaryTiledLayer (fn jm_getAllBinaryTiledLayer [this]
    (error (JR/newException "AbstractMethodError" "getAllBinaryTiledLayer"))))
    
(set jm_getCellPositionsAt (fn jm_getCellPositionsAt [this _layer _currentCellPositionArray _cellPositionArray]
    (error (JR/newException "AbstractMethodError" "getCellPositionsAt"))))
    
(set jm_getCellPositionAtXY (fn jm_getCellPositionAtXY [this _x _y]
    (error (JR/newException "AbstractMethodError" "getCellPositionAtXY"))))
    
(set jm_getCellPositionAtXYNoThrow (fn jm_getCellPositionAtXYNoThrow [this _x _y]
    (error (JR/newException "AbstractMethodError" "getCellPositionAtXYNoThrow"))))
    
(set jm_getCellTypeFromMapCellTypeInt (fn jm_getCellTypeFromMapCellTypeInt [this _cellTypeId]
    (error (JR/newException "AbstractMethodError" "getCellTypeFromMapCellTypeInt"))))
    
(set jm_getCellTypeAtXY (fn jm_getCellTypeAtXY [this _x _y]
    (error (JR/newException "AbstractMethodError" "getCellTypeAtXY"))))
    
(set jm_getCellTypeAt (fn jm_getCellTypeAt [this _geographicMapCellPosition]
    (error (JR/newException "AbstractMethodError" "getCellTypeAt"))))
    
(set jm_getGeographicMapCellPositionFactory (fn jm_getGeographicMapCellPositionFactory [this]
    (error (JR/newException "AbstractMethodError" "getGeographicMapCellPositionFactory"))))
    
(set jm_getGeographicMapCellPositionFactoryInterface (fn jm_getGeographicMapCellPositionFactoryInterface [this]
    (error (JR/newException "AbstractMethodError" "getGeographicMapCellPositionFactoryInterface"))))
    
(set jm_getForegroundBasicColor (fn jm_getForegroundBasicColor [this]
    (error (JR/newException "AbstractMethodError" "getForegroundBasicColor"))))
    
(set jm_getBackgroundBasicColor (fn jm_getBackgroundBasicColor [this]
    (error (JR/newException "AbstractMethodError" "getBackgroundBasicColor"))))

(set jproto @{:jm_getId jm_getId :jm_getName jm_getName :jm_reset jm_reset :jm_getAllBinaryTiledLayer jm_getAllBinaryTiledLayer :jm_getCellPositionsAt jm_getCellPositionsAt :jm_getCellPositionAtXY jm_getCellPositionAtXY :jm_getCellPositionAtXYNoThrow jm_getCellPositionAtXYNoThrow :jm_getCellTypeFromMapCellTypeInt jm_getCellTypeFromMapCellTypeInt :jm_getCellTypeAtXY jm_getCellTypeAtXY :jm_getCellTypeAt jm_getCellTypeAt :jm_getGeographicMapCellPositionFactory jm_getGeographicMapCellPositionFactory :jm_getGeographicMapCellPositionFactoryInterface jm_getGeographicMapCellPositionFactoryInterface :jm_getForegroundBasicColor jm_getForegroundBasicColor :jm_getBackgroundBasicColor jm_getBackgroundBasicColor})


