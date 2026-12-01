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
# package org.allbinary.media.graphics.geography.map.racetrack

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullImage/jstatic_NULL_IMAGE [& args] (JR/call jfile "../../../../../../../javax/microedition/lcdui/NullImage" "jstatic_NULL_IMAGE" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(import ../../../../../../../java/lang/Integer :as Integer)

# Java class RaceTrackData
(var jproto nil)
(var jnew_7 nil)
(var jm_setMapArray nil)
(var jm_getMapArray nil)
(var jm_setCellTypeIdToGeographicMapCellTypeArray nil)
(var jm_getCellTypeIdToGeographicMapCellTypeArray nil)
(var jm_setCellWidth nil)
(var jm_getCellWidth nil)
(var jm_setCellHeight nil)
(var jm_getCellHeight nil)
(var jm_getOverPassGeographicMapCellPositionArray nil)
(var jm_setOverPassGeographicMapCellPositionArray nil)
(var jm_getTileSetImage nil)
(var jm_setTileSetImage nil)
(var jm_getMiniTileSetImage nil)
(var jm_setMiniTileSetImage nil)
(var jm_getMiniCellWidth nil)
(var jm_setMiniCellWidth nil)
(var jm_getMiniCellHeight nil)
(var jm_setMiniCellHeight nil)
(var jm_setId nil)
(var jm_getId nil)

    
(set jnew_7 (fn jnew_7 [_id _cellWidth _cellHeight _miniCellWidth _miniCellHeight _cellTypeIdToGeographicMapCellTypeArray _mapArray]
    (var this (table/setproto @{:jclass "RaceTrackData" :f_tileSetImage nil :f_miniTileSetImage nil :f_cellWidth 0 :f_cellHeight 0 :f_miniCellWidth 0 :f_miniCellHeight 0 :f_mapArray nil :f_cellTypeIdToGeographicMapCellTypeArray nil :f_NO_OVER_PASSES_ARRAY nil :f_overPassGeographicMapCellPositionArray nil :f_id nil} jproto))
    (put this :f_tileSetImage (NullImage/jstatic_NULL_IMAGE))
    (put this :f_miniTileSetImage (NullImage/jstatic_NULL_IMAGE))
    (put this :f_cellWidth 0)
    (put this :f_cellHeight 0)
    (put this :f_miniCellWidth 0)
    (put this :f_miniCellHeight 0)
    (put this :f_mapArray ((NullUtil/jm_getInstance) :f_NULL_INT_ARRAY_ARRAY))
    (put this :f_cellTypeIdToGeographicMapCellTypeArray ((NullUtil/jm_getInstance) :f_NULL_INT_ARRAY))
    (put this :f_NO_OVER_PASSES_ARRAY (array/new-filled 0 nil))
    (put this :f_overPassGeographicMapCellPositionArray (this :f_NO_OVER_PASSES_ARRAY))
    
        (set (this :f_id) _id)
        (set (this :f_cellWidth) _cellWidth)
        (set (this :f_cellHeight) _cellHeight)
        (set (this :f_miniCellWidth) _miniCellWidth)
        (set (this :f_miniCellHeight) _miniCellHeight)
        (set (this :f_mapArray) _mapArray)
        (set (this :f_cellTypeIdToGeographicMapCellTypeArray) _cellTypeIdToGeographicMapCellTypeArray)
    this))
    
(set jm_setMapArray (fn jm_setMapArray [this _mapArray]
        (set (this :f_mapArray) _mapArray)))
    
(set jm_getMapArray (fn jm_getMapArray [this]
    (label jreturn
        (return jreturn (this :f_mapArray)))))
    
(set jm_setCellTypeIdToGeographicMapCellTypeArray (fn jm_setCellTypeIdToGeographicMapCellTypeArray [this _cellTypeIdToGeographicMapCellTypeArray]
        (set (this :f_cellTypeIdToGeographicMapCellTypeArray) _cellTypeIdToGeographicMapCellTypeArray)))
    
(set jm_getCellTypeIdToGeographicMapCellTypeArray (fn jm_getCellTypeIdToGeographicMapCellTypeArray [this]
    (label jreturn
        (return jreturn (this :f_cellTypeIdToGeographicMapCellTypeArray)))))
    
(set jm_setCellWidth (fn jm_setCellWidth [this _cellWidth]
        (set (this :f_cellWidth) _cellWidth)))
    
(set jm_getCellWidth (fn jm_getCellWidth [this]
    (label jreturn
        (return jreturn (this :f_cellWidth)))))
    
(set jm_setCellHeight (fn jm_setCellHeight [this _cellHeight]
        (set (this :f_cellHeight) _cellHeight)))
    
(set jm_getCellHeight (fn jm_getCellHeight [this]
    (label jreturn
        (return jreturn (this :f_cellHeight)))))
    
(set jm_getOverPassGeographicMapCellPositionArray (fn jm_getOverPassGeographicMapCellPositionArray [this]
    (label jreturn
        (return jreturn (this :f_overPassGeographicMapCellPositionArray)))))
    
(set jm_setOverPassGeographicMapCellPositionArray (fn jm_setOverPassGeographicMapCellPositionArray [this _overPassGeographicMapCellPositionArray]
        (set (this :f_overPassGeographicMapCellPositionArray) _overPassGeographicMapCellPositionArray)))
    
(set jm_getTileSetImage (fn jm_getTileSetImage [this]
    (label jreturn
        (return jreturn (this :f_tileSetImage)))))
    
(set jm_setTileSetImage (fn jm_setTileSetImage [this _tileSetImage]
        (set (this :f_tileSetImage) _tileSetImage)))
    
(set jm_getMiniTileSetImage (fn jm_getMiniTileSetImage [this]
    (label jreturn
        (return jreturn (this :f_miniTileSetImage)))))
    
(set jm_setMiniTileSetImage (fn jm_setMiniTileSetImage [this _miniTileSetImage]
        (set (this :f_miniTileSetImage) _miniTileSetImage)))
    
(set jm_getMiniCellWidth (fn jm_getMiniCellWidth [this]
    (label jreturn
        (return jreturn (this :f_miniCellWidth)))))
    
(set jm_setMiniCellWidth (fn jm_setMiniCellWidth [this _miniCellWidth]
        (set (this :f_miniCellWidth) _miniCellWidth)))
    
(set jm_getMiniCellHeight (fn jm_getMiniCellHeight [this]
    (label jreturn
        (return jreturn (this :f_miniCellHeight)))))
    
(set jm_setMiniCellHeight (fn jm_setMiniCellHeight [this _miniCellHeight]
        (set (this :f_miniCellHeight) _miniCellHeight)))
    
(set jm_setId (fn jm_setId [this _id]
        (set (this :f_id) _id)))
    
(set jm_getId (fn jm_getId [this]
    (label jreturn
        (return jreturn (this :f_id)))))

(set jproto @{:jm_setMapArray jm_setMapArray :jm_getMapArray jm_getMapArray :jm_setCellTypeIdToGeographicMapCellTypeArray jm_setCellTypeIdToGeographicMapCellTypeArray :jm_getCellTypeIdToGeographicMapCellTypeArray jm_getCellTypeIdToGeographicMapCellTypeArray :jm_setCellWidth jm_setCellWidth :jm_getCellWidth jm_getCellWidth :jm_setCellHeight jm_setCellHeight :jm_getCellHeight jm_getCellHeight :jm_getOverPassGeographicMapCellPositionArray jm_getOverPassGeographicMapCellPositionArray :jm_setOverPassGeographicMapCellPositionArray jm_setOverPassGeographicMapCellPositionArray :jm_getTileSetImage jm_getTileSetImage :jm_setTileSetImage jm_setTileSetImage :jm_getMiniTileSetImage jm_getMiniTileSetImage :jm_setMiniTileSetImage jm_setMiniTileSetImage :jm_getMiniCellWidth jm_getMiniCellWidth :jm_setMiniCellWidth jm_setMiniCellWidth :jm_getMiniCellHeight jm_getMiniCellHeight :jm_setMiniCellHeight jm_setMiniCellHeight :jm_setId jm_setId :jm_getId jm_getId})


