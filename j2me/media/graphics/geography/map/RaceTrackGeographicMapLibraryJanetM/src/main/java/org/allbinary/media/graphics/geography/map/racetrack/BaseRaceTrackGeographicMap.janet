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
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ../../../../../../../org/allbinary/media/graphics/geography/map/BasicGeographicMap :as BasicGeographicMap)
(import ../../../../../../../java/lang/Integer :as Integer)

# Java class BaseRaceTrackGeographicMap
(var jproto nil)
(var jnew_7 nil)
(var jm_getRaceTrackInfo nil)
(var jm_setRaceTrackInfo nil)
(var jm_setMiniBasicGeographicMap nil)
(var jm_getMiniBasicGeographicMap nil)
(var jm_getRaceTrackData nil)
(var jm_setRaceTrackData nil)
(var jm_getId nil)
(var jm_getName nil)
(var jm_reset nil)
(var jm_getAllBinaryTiledLayer nil)
(var jm_getCellTypeFromMapCellTypeInt nil)
(var jm_getCellTypeAt nil)
(var jm_getForegroundBasicColor nil)
(var jm_getBackgroundBasicColor nil)

    
(set jnew_7 (fn jnew_7 [_raceTrackInfo _raceTrackData _tiledLayer _miniGeographicMap _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory]
    (var this (table/setproto @{:jclass "BaseRaceTrackGeographicMap" :f_logUtil nil :f_raceTrackInfo nil :f_raceTrackData nil :f_miniGeographicMap nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
        (JR/superInit this (BasicGeographicMap/jnew_9 (:jm_getId _raceTrackInfo) (:jm_getName _raceTrackInfo) (:jm_getCellTypeIdToGeographicMapCellTypeArray _raceTrackData) _tiledLayer (:jm_getForegroundBasicColor _raceTrackInfo) (:jm_getBackgroundBasicColor _raceTrackInfo) _geographicMapCellPositionFactoryInterface _geographicMapCellPositionBaseFactory _geographicMapCellTypeFactory))
        (set (this :f_raceTrackInfo) _raceTrackInfo)
        (set (this :f_raceTrackData) _raceTrackData)
        (set (this :f_miniGeographicMap) _miniGeographicMap)
        (var _miniTiledLayer (:jm_getAllBinaryTiledLayer (this :f_miniGeographicMap)))
        (if (not= (:jm_getColumns _miniTiledLayer) (JR/className (:jm_getGeographicMapCellPositionFactory this)))
            (do
            (var _error (:jm_toString (:jm_appendint (:jm_append (:jm_appendint (:jm_append (StringMaker/jnew_0) "RaceTrackMap has incorrect Mini Map columns: ") (:jm_getColumns _miniTiledLayer)) " != ") (JR/className (:jm_getGeographicMapCellPositionFactory this)))))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_putF (this :f_logUtil) (_commonStrings :f_EXCEPTION) this (_commonStrings :f_CONSTRUCTOR))
            (error (JR/newException "Exception" _error))))
        (if (not= (:jm_getRows _miniTiledLayer) (JR/className (:jm_getGeographicMapCellPositionFactory this)))
            (do
            (var _error "RaceTrackMap has incorrect Mini Map rows")
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_putF (this :f_logUtil) (_commonStrings :f_EXCEPTION) this (_commonStrings :f_CONSTRUCTOR))
            (error (JR/newException "Exception" _error))))
    this))
    
(set jm_getRaceTrackInfo (fn jm_getRaceTrackInfo [this]
    (label jreturn
        (return jreturn (this :f_raceTrackInfo)))))
    
(set jm_setRaceTrackInfo (fn jm_setRaceTrackInfo [this _aRaceTrackInfo]
        (set (this :f_raceTrackInfo) _aRaceTrackInfo)))
    
(set jm_setMiniBasicGeographicMap (fn jm_setMiniBasicGeographicMap [this _miniBasicGeographicMap]
        (set (this :f_miniGeographicMap) _miniBasicGeographicMap)))
    
(set jm_getMiniBasicGeographicMap (fn jm_getMiniBasicGeographicMap [this]
    (label jreturn
        (return jreturn (this :f_miniGeographicMap)))))
    
(set jm_getRaceTrackData (fn jm_getRaceTrackData [this]
    (label jreturn
        (return jreturn (this :f_raceTrackData)))))
    
(set jm_setRaceTrackData (fn jm_setRaceTrackData [this _raceTrackData]
        (set (this :f_raceTrackData) _raceTrackData)))
    
(set jm_getId (fn jm_getId [this]
    (label jreturn
        (return jreturn ((get BasicGeographicMap/jproto :jm_getId) this)))))
    
(set jm_getName (fn jm_getName [this]
    (label jreturn
        (return jreturn ((get BasicGeographicMap/jproto :jm_getName) this)))))
    
(set jm_reset (fn jm_reset [this]
        ((get BasicGeographicMap/jproto :jm_reset) this)))
    
(set jm_getAllBinaryTiledLayer (fn jm_getAllBinaryTiledLayer [this]
    (label jreturn
        (return jreturn ((get BasicGeographicMap/jproto :jm_getAllBinaryTiledLayer) this)))))
    
(set jm_getCellTypeFromMapCellTypeInt (fn jm_getCellTypeFromMapCellTypeInt [this _cellTypeId]
    (label jreturn
        (return jreturn ((get BasicGeographicMap/jproto :jm_getCellTypeFromMapCellTypeInt) this _cellTypeId)))))
    
(set jm_getCellTypeAt (fn jm_getCellTypeAt [this _cellPosition]
    (label jreturn
        (return jreturn ((get BasicGeographicMap/jproto :jm_getCellTypeAt) this _cellPosition)))))
    
(set jm_getForegroundBasicColor (fn jm_getForegroundBasicColor [this]
    (label jreturn
        (return jreturn ((get BasicGeographicMap/jproto :jm_getForegroundBasicColor) this)))))
    
(set jm_getBackgroundBasicColor (fn jm_getBackgroundBasicColor [this]
    (label jreturn
        (return jreturn ((get BasicGeographicMap/jproto :jm_getBackgroundBasicColor) this)))))

(set jproto (table/setproto @{:jm_getRaceTrackInfo jm_getRaceTrackInfo :jm_setRaceTrackInfo jm_setRaceTrackInfo :jm_setMiniBasicGeographicMap jm_setMiniBasicGeographicMap :jm_getMiniBasicGeographicMap jm_getMiniBasicGeographicMap :jm_getRaceTrackData jm_getRaceTrackData :jm_setRaceTrackData jm_setRaceTrackData :jm_getId jm_getId :jm_getName jm_getName :jm_reset jm_reset :jm_getAllBinaryTiledLayer jm_getAllBinaryTiledLayer :jm_getCellTypeFromMapCellTypeInt jm_getCellTypeFromMapCellTypeInt :jm_getCellTypeAt jm_getCellTypeAt :jm_getForegroundBasicColor jm_getForegroundBasicColor :jm_getBackgroundBasicColor jm_getBackgroundBasicColor} BasicGeographicMap/jproto))


