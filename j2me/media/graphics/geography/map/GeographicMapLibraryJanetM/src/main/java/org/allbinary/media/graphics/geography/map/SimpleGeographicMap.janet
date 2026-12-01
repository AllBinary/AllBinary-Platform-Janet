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
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../../../java/lang/Integer :as Integer)
(defn- GeographicMapCellTypeFactory/jm_getInstance [& args] (JR/call jfile "./GeographicMapCellTypeFactory" "jm_getInstance" args))

# Java class SimpleGeographicMap
(var jproto nil)
(var jnew_6 nil)
(var jm_getId nil)
(var jm_getName nil)
(var jm_reset nil)
(var jm_getAllBinaryTiledLayer nil)
(var jm_getCellTypeAt nil)
(var jm_getCellTypeFromMapCellTypeInt nil)
(var jm_getForegroundBasicColor nil)
(var jm_setForegroundBasicColor nil)
(var jm_getBackgroundBasicColor nil)
(var jm_setBackgroundBasicColor nil)

    
(set jnew_6 (fn jnew_6 [_id _name _cellTypeIdToGeographicMapCellType _tiledLayer _foregroundBasicColor _backgroundBasicColor]
    (var this (table/setproto @{:jclass "SimpleGeographicMap" :f_commonStrings nil :f_id nil :f_name nil :f_cellTypeIdToGeographicMapCellType nil :f_tiledLayer nil :f_foregroundBasicColor nil :f_backgroundBasicColor nil :f_geographicMapCellTypeFactory nil} jproto))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    
    
    
    
    (put this :f_foregroundBasicColor ((BasicColorFactory/jm_getInstance) :f_NULL_COLOR))
    (put this :f_backgroundBasicColor ((BasicColorFactory/jm_getInstance) :f_NULL_COLOR))
    (put this :f_geographicMapCellTypeFactory (GeographicMapCellTypeFactory/jm_getInstance))
        (set (this :f_id) _id)
        (set (this :f_name) _name)
        (set (this :f_cellTypeIdToGeographicMapCellType) _cellTypeIdToGeographicMapCellType)
        (set (this :f_tiledLayer) _tiledLayer)
        (:jm_setBackgroundBasicColor this _backgroundBasicColor)
        (:jm_setForegroundBasicColor this _foregroundBasicColor)
    this))
    
(set jm_getId (fn jm_getId [this]
    (label jreturn
        (return jreturn (this :f_id)))))
    
(set jm_getName (fn jm_getName [this]
    (label jreturn
        (return jreturn (this :f_name)))))
    
(set jm_reset (fn jm_reset [this]
    nil))
    
(set jm_getAllBinaryTiledLayer (fn jm_getAllBinaryTiledLayer [this]
    (label jreturn
        (return jreturn (this :f_tiledLayer)))))
    
(set jm_getCellTypeAt (fn jm_getCellTypeAt [this _cellPosition]
    (label jreturn
        (var _i_column (:jm_getColumn _cellPosition))
        (var _i_row (:jm_getRow _cellPosition))
        (var _cellTypeId (:jm_getCell (this :f_tiledLayer) _i_column _i_row))
        (if (< _cellTypeId 0)
            (do
            (set _cellTypeId (:jm_getAnimatedTile (this :f_tiledLayer) _cellTypeId))))
        (return jreturn (:jm_get (this :f_geographicMapCellTypeFactory) ((this :f_cellTypeIdToGeographicMapCellType) _cellTypeId))))))
    
(set jm_getCellTypeFromMapCellTypeInt (fn jm_getCellTypeFromMapCellTypeInt [this _cellTypeId]
    (label jreturn
        (return jreturn ((this :f_cellTypeIdToGeographicMapCellType) _cellTypeId)))))
    
(set jm_getForegroundBasicColor (fn jm_getForegroundBasicColor [this]
    (label jreturn
        (return jreturn (this :f_foregroundBasicColor)))))
    
(set jm_setForegroundBasicColor (fn jm_setForegroundBasicColor [this _foregroundBasicColor]
        (set (this :f_foregroundBasicColor) _foregroundBasicColor)))
    
(set jm_getBackgroundBasicColor (fn jm_getBackgroundBasicColor [this]
    (label jreturn
        (return jreturn (this :f_backgroundBasicColor)))))
    
(set jm_setBackgroundBasicColor (fn jm_setBackgroundBasicColor [this _backgroundBasicColor]
        (set (this :f_backgroundBasicColor) _backgroundBasicColor)))

(set jproto @{:jm_getId jm_getId :jm_getName jm_getName :jm_reset jm_reset :jm_getAllBinaryTiledLayer jm_getAllBinaryTiledLayer :jm_getCellTypeAt jm_getCellTypeAt :jm_getCellTypeFromMapCellTypeInt jm_getCellTypeFromMapCellTypeInt :jm_getForegroundBasicColor jm_getForegroundBasicColor :jm_setForegroundBasicColor jm_setForegroundBasicColor :jm_getBackgroundBasicColor jm_getBackgroundBasicColor :jm_setBackgroundBasicColor jm_setBackgroundBasicColor})


