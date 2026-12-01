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
# package org.allbinary.media.graphics.geography.map.platform

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../../java/util/Enumeration :as Enumeration)
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- GeographicMapCellType/jnew_2 [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" "jnew_2" args))
(import ../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory :as GeographicMapCellTypeFactory)
(defn- EnumerationUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/util/EnumerationUtil" "jm_getInstance" args))
(defn- BasicPlatormGeographicMapCellType/jnew_1 [& args] (JR/call jfile "./BasicPlatormGeographicMapCellType" "jnew_1" args))
(defn- BasicPlatormGeographicMapCellType/jm_createType [& args] (JR/call jfile "./BasicPlatormGeographicMapCellType" "jm_createType" args))

# Java class BasicPlatormGeographicMapCellTypeFactory
(var jproto nil)
(var jnew_2 nil)
(var jm_getStartType nil)
(var jm_getEndType nil)
(var jm_getEmptyType nil)
(var jm_isPath nil)

    
(set jnew_2 (fn jnew_2 [_tileTypeToTileIdsMap _maxTileId]
    (var this (table/setproto @{:jclass "BasicPlatormGeographicMapCellTypeFactory" :f_enumerationUtil nil :f_BLOCK_CELL_TYPE nil :f_JUMP_THRU_CELL_TYPE nil :f_LADDER_CELL_TYPE nil :f_maxTileId 0} jproto))
    (put this :f_enumerationUtil (EnumerationUtil/jm_getInstance))
    
    
    
    
    (JR/superInit this (GeographicMapCellTypeFactory/jnew_0))
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/className (this :f_logUtil))
        (set (this :f_maxTileId) _maxTileId)
        (GeographicMapCellType/jnew_2 0 0)
        (var _BLOCK_CELL_TYPE (BasicPlatormGeographicMapCellType/jm_createType 1))
        (var _JUMP_THRU_CELL_TYPE _BLOCK_CELL_TYPE)
        (var _LADDER_CELL_TYPE _BLOCK_CELL_TYPE)
        (var _PLATFORM "Platform")
        (var _JUMP_TRHU "JumpThru")
        (var _LADDER "Ladder")
        (var _enumeration (:jm_keys _tileTypeToTileIdsMap))
        (var _idsWithTypeList nil)
        (var _key nil)
        (var _basicPlatormGeographicMapCellType nil)
        (do
            (while (:jm_hasMoreElements (this :f_enumerationUtil) _enumeration)
                (do
            (set _key (:jm_nextElement (this :f_enumerationUtil) _enumeration))
            (JR/className (this :f_logUtil))
            (set _idsWithTypeList (:jm_get _tileTypeToTileIdsMap _key))
            (set _basicPlatormGeographicMapCellType (BasicPlatormGeographicMapCellType/jnew_1 _idsWithTypeList))
            (if (= _key _PLATFORM)
                (do
                (set _BLOCK_CELL_TYPE _basicPlatormGeographicMapCellType)))
            (if (= _key _JUMP_TRHU)
                (do
                (set _JUMP_THRU_CELL_TYPE _basicPlatormGeographicMapCellType)))
            (if (= _key _LADDER)
                (do
                (set _LADDER_CELL_TYPE _basicPlatormGeographicMapCellType))))))
        (set (this :f_BLOCK_CELL_TYPE) _BLOCK_CELL_TYPE)
        (set (this :f_JUMP_THRU_CELL_TYPE) _JUMP_THRU_CELL_TYPE)
        (set (this :f_LADDER_CELL_TYPE) _LADDER_CELL_TYPE)
        (GeographicMapCellType/jnew_2 (JR/i32 (- (this :f_maxTileId) 1)) 0)
        (GeographicMapCellType/jnew_2 (JR/i32 (- (this :f_maxTileId) 2)) 0)
    this))
    
(set jm_getStartType (fn jm_getStartType [this]
    (label jreturn
        (return jreturn (JR/i32 (- (this :f_maxTileId) 1))))))
    
(set jm_getEndType (fn jm_getEndType [this]
    (label jreturn
        (return jreturn (JR/i32 (- (this :f_maxTileId) 2))))))
    
(set jm_getEmptyType (fn jm_getEmptyType [this]
    (label jreturn
        (return jreturn 0))))
    
(set jm_isPath (fn jm_isPath [this _cellType]
    (label jreturn
        (if (= (:jm_getType _cellType) 0)
            (do
            (return jreturn true)))
        (return jreturn false))))

(set jproto (table/setproto @{:jm_getStartType jm_getStartType :jm_getEndType jm_getEndType :jm_getEmptyType jm_getEmptyType :jm_isPath jm_isPath} GeographicMapCellTypeFactory/jproto))


