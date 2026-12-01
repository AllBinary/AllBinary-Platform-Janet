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
# package org.allbinary.game.behavior.topview

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- MultiGeographicMapBehavior/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/MultiGeographicMapBehavior" "jnew_0" args))
(defn- GravityUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/physics/acceleration/GravityUtil" "jm_getInstance" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(import ./GeographicMapTopViewLayerBehavior :as GeographicMapTopViewLayerBehavior)

# Java class GeographicMapTopViewGameLayerBehavior2
(var jproto nil)
(var jnew_3 nil)
(var jm_gravity nil)
(var jm_getPositionTopLeft nil)
(var jm_getPositionTopRight nil)
(var jm_getPositionBottomLeft nil)
(var jm_getPositionBottomRight nil)
(var jm_getLeftPosition nil)
(var jm_getRightPosition nil)
(var jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation nil)
(var jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap nil)
(var jm_moveAndLand nil)
(var jm_move nil)
(var jm_left nil)
(var jm_right nil)

    
(set jnew_3 (fn jnew_3 [_maxGravityActionIndex _autoStepBlocks _offsetY]
    (var this (table/setproto @{:jclass "GeographicMapTopViewGameLayerBehavior2" :f_gravityUtil nil :f_geographicMapBehavior nil :f_autoStepBlocks false :f_offsetY 0 :f_previousGeographicMapCellPosition nil} jproto))
    (put this :f_gravityUtil (GravityUtil/jm_getInstance))
    (put this :f_geographicMapBehavior (MultiGeographicMapBehavior/jnew_0))
    
    
    (put this :f_previousGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (JR/superInit this (GeographicMapTopViewLayerBehavior/jnew_1 _maxGravityActionIndex))
        (set (this :f_autoStepBlocks) _autoStepBlocks)
        (set (this :f_offsetY) _offsetY)
    this))
    
(set jm_gravity (fn jm_gravity [this _velocityProperties _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition]
        (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (:jm_getCellTypeAt (this :f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition)
            (var _hasSolidBlock (:jm_hasSolidBlock this _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if (not _hasSolidBlock)
                (do
                (:jm_process (this :f_gravityUtil) _velocityProperties ((this :f_gravityUtil) :f_GAME_GRAVITY_VELOCITY))
                (:jm_limitXYToForwardAndReverseMaxVelocity _velocityProperties)
                (:jm_gravity this))
                (do
                nil))))))
    
(set jm_getPositionTopLeft (fn jm_getPositionTopLeft [this _geographicMapInterfaceArray _layer _x _y]
    (label jreturn
        (var _xCellPosition (JR/i32 (+ (:jm_getXP _layer) (JR/i32 (- _x)))))
        (var _yCellPosition (JR/i32 (+ (:jm_getYP _layer) (JR/i32 (- _y)))))
        (return jreturn (JR/className (_geographicMapInterfaceArray 0))))))
    
(set jm_getPositionTopRight (fn jm_getPositionTopRight [this _geographicMapInterfaceArray _layer _x _y]
    (label jreturn
        (var _xCellPosition (JR/i32 (+ (JR/i32 (+ (:jm_getXP _layer) (JR/i32 (- _x)))) (:jm_getWidth _layer))))
        (var _yCellPosition (JR/i32 (+ (:jm_getYP _layer) (JR/i32 (- _y)))))
        (return jreturn (JR/className (_geographicMapInterfaceArray 0))))))
    
(set jm_getPositionBottomLeft (fn jm_getPositionBottomLeft [this _geographicMapInterfaceArray _layer _x _y]
    (label jreturn
        (var _xCellPosition (JR/i32 (+ (:jm_getXP _layer) (JR/i32 (- _x)))))
        (var _yCellPosition (JR/i32 (+ (JR/i32 (+ (:jm_getYP _layer) (JR/i32 (- _y)))) (:jm_getHeight _layer))))
        (return jreturn (JR/className (_geographicMapInterfaceArray 0))))))
    
(set jm_getPositionBottomRight (fn jm_getPositionBottomRight [this _geographicMapInterfaceArray _layer _x _y]
    (label jreturn
        (var _xCellPosition (JR/i32 (+ (JR/i32 (+ (:jm_getXP _layer) (JR/i32 (- _x)))) (:jm_getWidth _layer))))
        (var _yCellPosition (JR/i32 (+ (JR/i32 (+ (:jm_getYP _layer) (JR/i32 (- _y)))) (:jm_getHeight _layer))))
        (return jreturn (JR/className (_geographicMapInterfaceArray 0))))))
    
(set jm_getLeftPosition (fn jm_getLeftPosition [this _geographicMapInterfaceArray _layer]
    (label jreturn
        (var _xCellPosition (:jm_getXP _layer))
        (var _yCellPosition (JR/i32 (+ (:jm_getYP _layer) (:jm_getHeight _layer))))
        (return jreturn (JR/className (_geographicMapInterfaceArray 0))))))
    
(set jm_getRightPosition (fn jm_getRightPosition [this _geographicMapInterfaceArray _layer]
    (label jreturn
        (var _xCellPosition (JR/i32 (+ (:jm_getXP _layer) (:jm_getWidth _layer))))
        (var _yCellPosition (JR/i32 (+ (:jm_getYP _layer) (:jm_getHeight _layer))))
        (return jreturn (JR/className (_geographicMapInterfaceArray 0))))))
    
(set jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation (fn jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y]
    (label jreturn
        (var _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (var _topLeftGeographicMapCellPosition (:jm_getPositionTopLeft this _geographicMapInterfaceArray _layer _x _y))
        (set _geographicMapCellPosition (:jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap this _geographicMapInterfaceArray _geographicMapCellTypeArray _topLeftGeographicMapCellPosition _velocityProperties _layer))
        (if (= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (var _topRightGeographicMapCellPosition (:jm_getPositionTopRight this _geographicMapInterfaceArray _layer _x _y))
        (set _geographicMapCellPosition (:jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap this _geographicMapInterfaceArray _geographicMapCellTypeArray _topRightGeographicMapCellPosition _velocityProperties _layer))
        (if (= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (var _bottomLeftGeographicMapCellPosition (:jm_getPositionBottomLeft this _geographicMapInterfaceArray _layer _x _y))
        (set _geographicMapCellPosition (:jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap this _geographicMapInterfaceArray _geographicMapCellTypeArray _bottomLeftGeographicMapCellPosition _velocityProperties _layer))
        (if (= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))))
        (var _bottomRightGeographicMapCellPosition (:jm_getPositionBottomRight this _geographicMapInterfaceArray _layer _x _y))
        (set _geographicMapCellPosition (:jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap this _geographicMapInterfaceArray _geographicMapCellTypeArray _bottomRightGeographicMapCellPosition _velocityProperties _layer))
        (if (= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            nil)
            (do
            nil))
        (return jreturn _geographicMapCellPosition))))
    
(set jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap (fn jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap [this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer]
    (label jreturn
        (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (var _possibleStepGeographicMapCellPosition _geographicMapCellPosition)
            (var _tiledLayer (JR/className (_geographicMapInterfaceArray 0)))
            (if (and (and (and (> (:jm_getColumn _possibleStepGeographicMapCellPosition) 0) (> (:jm_getRow _possibleStepGeographicMapCellPosition) 0)) (< (:jm_getColumn _possibleStepGeographicMapCellPosition) (:jm_getColumns _tiledLayer))) (< (:jm_getRow _possibleStepGeographicMapCellPosition) (:jm_getRows _tiledLayer)))
                (do
                (:jm_getCellTypeAt (this :f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
                (var _hasSolidBlock (:jm_hasSolidBlock this _geographicMapInterfaceArray _geographicMapCellTypeArray))
                (var _hasOffMap (:jm_isOffMap this _geographicMapInterfaceArray _geographicMapCellTypeArray))
                (if (or _hasSolidBlock _hasOffMap)
                    (do
                    (set (this :f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
                    (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
                    (do
                    (set (this :f_previousGeographicMapCellPosition) _possibleStepGeographicMapCellPosition)
                    (return jreturn _possibleStepGeographicMapCellPosition))))))
            (do
            nil))
        (set (this :f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (return jreturn (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION)))))
    
(set jm_moveAndLand (fn jm_moveAndLand [this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y]
        (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (var _topViewCharacterInterface _layer)
            (:jm_terrainMove _topViewCharacterInterface _geographicMapInterfaceArray _geographicMapCellTypeArray _x _y))
            (do
            nil))))
    
(set jm_move (fn jm_move [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y]
    (label jreturn
        (var _geographicMapCellPosition (:jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer _x _y))
        (:jm_moveAndLand this _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition _velocityProperties _layer _x _y)
        (if (= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (return jreturn false))
            (do
            (return jreturn true))))))
    
(set jm_left (fn jm_left [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer]
        (var _geographicMapCellPosition (:jm_getLeftPosition this _geographicMapInterfaceArray _layer))
        (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (var _possibleStepGeographicMapCellPosition (JR/className (JR/className (_geographicMapInterfaceArray 0))))
            (:jm_getCellTypeAt (this :f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (var _hasSolidBlock (:jm_hasSolidBlock this _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if _hasSolidBlock
                (do
                (if (this :f_autoStepBlocks)
                    (do
                    (var _topViewCharacterInterface _layer)
                    (:jm_leftp _topViewCharacterInterface))
                    (do
                    (JR/className (:jm_getVelocityXBasicDecimalP _velocityProperties)))))
                (do
                (var _topViewCharacterInterface _layer)
                (:jm_leftp _topViewCharacterInterface)))))))
    
(set jm_right (fn jm_right [this _geographicMapInterfaceArray _geographicMapCellTypeArray _velocityProperties _layer]
        (var _geographicMapCellPosition (:jm_getRightPosition this _geographicMapInterfaceArray _layer))
        (if (not= _geographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
            (var _possibleStepGeographicMapCellPosition (JR/className (JR/className (_geographicMapInterfaceArray 0))))
            (:jm_getCellTypeAt (this :f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _possibleStepGeographicMapCellPosition)
            (var _hasSolidBlock (:jm_hasSolidBlock this _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if _hasSolidBlock
                (do
                (if (this :f_autoStepBlocks)
                    (do
                    (var _topViewCharacterInterface _layer)
                    (:jm_rightp _topViewCharacterInterface))
                    (do
                    (JR/className (:jm_getVelocityXBasicDecimalP _velocityProperties)))))
                (do
                (var _topViewCharacterInterface _layer)
                (:jm_rightp _topViewCharacterInterface)))))))

(set jproto (table/setproto @{:jm_gravity jm_gravity :jm_getPositionTopLeft jm_getPositionTopLeft :jm_getPositionTopRight jm_getPositionTopRight :jm_getPositionBottomLeft jm_getPositionBottomLeft :jm_getPositionBottomRight jm_getPositionBottomRight :jm_getLeftPosition jm_getLeftPosition :jm_getRightPosition jm_getRightPosition :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation :jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap :jm_moveAndLand jm_moveAndLand :jm_move jm_move :jm_left jm_left :jm_right jm_right} GeographicMapTopViewLayerBehavior/jproto))


