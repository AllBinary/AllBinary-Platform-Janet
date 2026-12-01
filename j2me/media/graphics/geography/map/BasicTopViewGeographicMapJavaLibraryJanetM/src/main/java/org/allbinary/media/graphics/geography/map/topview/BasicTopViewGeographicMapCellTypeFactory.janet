# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.graphics.geography.map.topview

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory :as GeographicMapCellTypeFactory)
(defn- RaceTrackGeographicMapCellType/jnew_4 [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType" "jnew_4" args))
(defn- HashtableUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/util/HashtableUtil" "jm_getInstance" args))
(defn- BasicTopViewGeographicMapCellType/jnew_3 [& args] (JR/call jfile "./BasicTopViewGeographicMapCellType" "jnew_3" args))
(defn- BasicTopViewGeographicMapCellType/jm_createType [& args] (JR/call jfile "./BasicTopViewGeographicMapCellType" "jm_createType" args))
(defn- BasicTopViewGeographicMapStrings/jm_getInstance [& args] (JR/call jfile "./BasicTopViewGeographicMapStrings" "jm_getInstance" args))

# Java class BasicTopViewGeographicMapCellTypeFactory
(var jproto nil)
(var jnew_2 nil)
(var jm_getStartType nil)
(var jm_getEndType nil)
(var jm_getEmptyType nil)
(var jm_isPath nil)
(var jm_toString nil)

    
(set jnew_2 (fn jnew_2 [_tileTypeToTileIdsMap _maxTileId]
    (var this (table/setproto @{:jclass "BasicTopViewGeographicMapCellTypeFactory" :f_BLOCK_CELL_TYPE nil :f_OFF_MAP_CELL_TYPE nil :f_FLOOR_CELL_TYPE nil :f_DOOR_CELL_TYPE nil :f_STAIRS_UP_CELL_TYPE nil :f_STAIRS_DOWN_CELL_TYPE nil :f_OTHER_CELL_TYPE nil :f_maxTileId 0} jproto))
    
    
    
    
    
    
    
    
    (JR/superInit this (GeographicMapCellTypeFactory/jnew_0))
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/className (this :f_logUtil))
        (set (this :f_maxTileId) _maxTileId)
        (var _basicTopViewGeographicMapStrings (BasicTopViewGeographicMapStrings/jm_getInstance))
        (var _geographicMapCellTypeFactory (GeographicMapCellTypeFactory/jm_getInstance))
        (var _geographicMapCellTypeArray (:jm_getGeographicMapCellTypeArray _geographicMapCellTypeFactory))
        (var _type 0)
        (if (nil? (_geographicMapCellTypeArray _type))
            (do
            (RaceTrackGeographicMapCellType/jnew_4 ((CommonStrings/jm_getInstance) :f_UNKNOWN) _type 999 0))
            (do
            nil))
        (var _BLOCK_CELL_TYPE (BasicTopViewGeographicMapCellType/jm_createType (_basicTopViewGeographicMapStrings :f_DEFAULT) 1 1))
        (var _OFF_MAP_CELL_TYPE _BLOCK_CELL_TYPE)
        (var _FLOOR_CELL_TYPE _BLOCK_CELL_TYPE)
        (var _DOOR_CELL_TYPE _BLOCK_CELL_TYPE)
        (var _STAIRS_UP_CELL_TYPE _BLOCK_CELL_TYPE)
        (var _STAIRS_DOWN_CELL_TYPE _BLOCK_CELL_TYPE)
        (var _OTHER_CELL_TYPE _BLOCK_CELL_TYPE)
        (var _keyArray (:jm_getKeysAsArray (HashtableUtil/jm_getInstance) _tileTypeToTileIdsMap))
        (var _size (length _keyArray))
        (var _idsWithTypeList nil)
        (var _key nil)
        (var _basicPlatormGeographicMapCellType nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _key (_keyArray _index))
            (set _idsWithTypeList (:jm_get _tileTypeToTileIdsMap _key))
            (if (= _key (_basicTopViewGeographicMapStrings :f_WALL))
                (do
                (set _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType/jnew_3 (_basicTopViewGeographicMapStrings :f_WALL) _idsWithTypeList 1000))
                (set _BLOCK_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (= _key (_basicTopViewGeographicMapStrings :f_OFF_MAP))
                (do
                (set _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType/jnew_3 (_basicTopViewGeographicMapStrings :f_OFF_MAP) _idsWithTypeList 1001))
                (set _OFF_MAP_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (= _key (_basicTopViewGeographicMapStrings :f_FLOOR))
                (do
                (set _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType/jnew_3 (_basicTopViewGeographicMapStrings :f_FLOOR) _idsWithTypeList 1))
                (set _FLOOR_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (= _key (_basicTopViewGeographicMapStrings :f_DOOR))
                (do
                (set _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType/jnew_3 (_basicTopViewGeographicMapStrings :f_DOOR) _idsWithTypeList 1))
                (set _DOOR_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (= _key (_basicTopViewGeographicMapStrings :f_STAIRS_UP))
                (do
                (set _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType/jnew_3 (_basicTopViewGeographicMapStrings :f_STAIRS_UP) _idsWithTypeList 1))
                (set _STAIRS_UP_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (= _key (_basicTopViewGeographicMapStrings :f_STAIRS_DOWN))
                (do
                (set _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType/jnew_3 (_basicTopViewGeographicMapStrings :f_STAIRS_DOWN) _idsWithTypeList 1))
                (set _STAIRS_DOWN_CELL_TYPE _basicPlatormGeographicMapCellType))
                (if (= _key (_basicTopViewGeographicMapStrings :f_OTHER))
                (do
                (set _basicPlatormGeographicMapCellType (BasicTopViewGeographicMapCellType/jnew_3 (_basicTopViewGeographicMapStrings :f_OTHER) _idsWithTypeList 1))
                (set _OTHER_CELL_TYPE _basicPlatormGeographicMapCellType))))))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_BLOCK_CELL_TYPE) _BLOCK_CELL_TYPE)
        (set (this :f_OFF_MAP_CELL_TYPE) _OFF_MAP_CELL_TYPE)
        (set (this :f_FLOOR_CELL_TYPE) _FLOOR_CELL_TYPE)
        (set (this :f_DOOR_CELL_TYPE) _DOOR_CELL_TYPE)
        (set (this :f_STAIRS_UP_CELL_TYPE) _STAIRS_UP_CELL_TYPE)
        (set (this :f_STAIRS_DOWN_CELL_TYPE) _STAIRS_DOWN_CELL_TYPE)
        (set (this :f_OTHER_CELL_TYPE) _OTHER_CELL_TYPE)
        (set _type (JR/i32 (- (this :f_maxTileId) 1)))
        (if (nil? (_geographicMapCellTypeArray _type))
            (do
            (RaceTrackGeographicMapCellType/jnew_4 (_commonStrings :f_START) _type 1 0))
            (do
            nil))
        (set _type (JR/i32 (- (this :f_maxTileId) 2)))
        (if (nil? (_geographicMapCellTypeArray _type))
            (do
            (RaceTrackGeographicMapCellType/jnew_4 (_commonStrings :f_START) _type 1 0))
            (do
            nil))
    this))
    
(set jm_getStartType (fn jm_getStartType [this]
    (label jreturn
        (return jreturn (JR/i32 (- (this :f_maxTileId) 1))))))
    
(set jm_getEndType (fn jm_getEndType [this]
    (label jreturn
        (return jreturn (JR/i32 (- (this :f_maxTileId) 2))))))
    
(set jm_getEmptyType (fn jm_getEmptyType [this]
    (label jreturn
        (return jreturn ((:jm_getTypes (this :f_FLOOR_CELL_TYPE)) 0)))))
    
(set jm_isPath (fn jm_isPath [this _cellType]
    (label jreturn
        (if (:jm_isType (this :f_FLOOR_CELL_TYPE) _cellType)
            (do
            (return jreturn true)))
        (return jreturn false))))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (return jreturn (:jm_toString (:jm_append (:jm_append (:jm_append (:jm_append (:jm_append (:jm_append (:jm_append (:jm_append (:jm_append (:jm_append (:jm_append (:jm_append (:jm_append (:jm_append (StringMaker/jnew_0) "key: WALL/BLOCK_CELL_TYPE: ") (:jm_toString (this :f_BLOCK_CELL_TYPE))) "key: FLOOR_CELL_TYPE: ") (:jm_toString (this :f_FLOOR_CELL_TYPE))) "key: OTHER_CELL_TYPE: ") (:jm_toString (this :f_OTHER_CELL_TYPE))) "key: OFF_MAP_CELL_TYPE: ") (:jm_toString (this :f_OFF_MAP_CELL_TYPE))) "key: DOOR_CELL_TYPE: ") (:jm_toString (this :f_DOOR_CELL_TYPE))) "key: STAIRS_DOWN_CELL_TYPE: ") (:jm_toString (this :f_STAIRS_DOWN_CELL_TYPE))) "key: STAIRS_UP_CELL_TYPE: ") (:jm_toString (this :f_STAIRS_UP_CELL_TYPE))))))))

(set jproto (table/setproto @{:jm_getStartType jm_getStartType :jm_getEndType jm_getEndType :jm_getEmptyType jm_getEmptyType :jm_isPath jm_isPath :jm_toString jm_toString} GeographicMapCellTypeFactory/jproto))


