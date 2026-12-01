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
(defn- DirectionFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/direction/DirectionFactory" "jm_getInstance" args))
(defn- BasicTerrainInfo/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/game/terrain/BasicTerrainInfo" "jnew_1" args))
(defn- TerrainEventCircularStaticPool/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/terrain/TerrainEventCircularStaticPool" "jm_getInstance" args))
(defn- TerrainEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/terrain/TerrainEventHandler" "jm_getInstance" args))
(defn- AngleFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/math/AngleFactory" "jm_getInstance" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(import ./TopViewCharacterBehavior :as TopViewCharacterBehavior)

# Java class NonPlayerTopViewCharacterBehavior
(var jproto nil)
(var jnew_0 nil)
(var jm_terrainEvent nil)
(var jm_terrainMove nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "NonPlayerTopViewCharacterBehavior" :f_geographicMapBehavior nil :f_CLIFF nil} jproto))
    (put this :f_geographicMapBehavior (MultiGeographicMapBehavior/jnew_0))
    (put this :f_CLIFF (BasicTerrainInfo/jnew_1 ((AngleFactory/jm_getInstance) :f_DOWN)))
    (JR/superInit this (TopViewCharacterBehavior/jnew_0))
    this))

    
(set jm_terrainEvent (fn jm_terrainEvent [this _layer _direction _x _y _geographicMapInterfaceArray _geographicMapCellTypeArray _geographicMapCellPosition]
        (var _maxColumns (JR/className (JR/className (_geographicMapInterfaceArray 0))))
        (if (and (> (:jm_getColumn _geographicMapCellPosition) 0) (< (:jm_getColumn _geographicMapCellPosition) _maxColumns))
            (do
            (var _nextTerrainGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (var _geographicMapCellPositionFactory (JR/className (_geographicMapInterfaceArray 0)))
            (if (= _direction ((DirectionFactory/jm_getInstance) :f_LEFT))
                (do
                (set _nextTerrainGeographicMapCellPosition (:jm_getAt _geographicMapCellPositionFactory (JR/i32 (- (:jm_getColumn _geographicMapCellPosition) 1)) (:jm_getRow _geographicMapCellPosition))))
                (if (= _direction ((DirectionFactory/jm_getInstance) :f_RIGHT))
                (do
                (set _nextTerrainGeographicMapCellPosition (:jm_getAt _geographicMapCellPositionFactory (JR/i32 (+ (:jm_getColumn _geographicMapCellPosition) 1)) (:jm_getRow _geographicMapCellPosition))))))
            (:jm_getCellTypeAt (this :f_geographicMapBehavior) _geographicMapInterfaceArray _geographicMapCellTypeArray _nextTerrainGeographicMapCellPosition)
            (var _hasSolidBlock (:jm_hasSolidBlock this _geographicMapInterfaceArray _geographicMapCellTypeArray))
            (if (not _hasSolidBlock)
                (do
                (var _terrainEvent (:jm_getNext (TerrainEventCircularStaticPool/jm_getInstance) (this :f_CLIFF)))
                (:jm_fireEvent (TerrainEventHandler/jm_getInstance _layer) _terrainEvent)))))))
    
(set jm_terrainMove (fn jm_terrainMove [this _layer _geographicMapInterfaceArray _x _y]
        (:jm_moveDXY _layer _x _y)))

(set jproto (table/setproto @{:jm_terrainEvent jm_terrainEvent :jm_terrainMove jm_terrainMove} TopViewCharacterBehavior/jproto))


