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
# package org.allbinary.media.graphics.geography.map.racetrack.drop

(import ../../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GroupCommonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/game/identification/GroupCommonFactory" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- DirectionFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/direction/DirectionFactory" "jm_getInstance" args))
(defn- BasicGroupFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/game/identification/BasicGroupFactory" "jm_getInstance" args))
(defn- AllBinaryGameLayerManager/jstatic_ID [& args] (JR/call jfile "../../../../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" "jstatic_ID" args))
(defn- LayerCoveringCellPositionsUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/game/layer/geographic/map/LayerCoveringCellPositionsUtil" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- GeographicMapDirectionUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapDirectionUtil" "jm_getInstance" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))
(defn- DropCellPositionHistory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/media/graphics/geography/map/drop/DropCellPositionHistory" "jm_getInstance" args))
(import ./RaceTrackDropCellPositionGenerator :as RaceTrackDropCellPositionGenerator)
(defn- RaceTrackAdjacentDropLayerFactory/jm_getInstance [& args] (JR/call jfile "./RaceTrackAdjacentDropLayerFactory" "jm_getInstance" args))

# Java class RaceTrackAdjacentDropCellPositionGenerator
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getFirstNonRoadAdjacentCellPosition nil)
(var jm_update nil)
(var jm_drop nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_SINGLETON)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RaceTrackAdjacentDropCellPositionGenerator" :f_layerCoveringCellPositionsUtil nil :f_groupCommonFactory nil :f_surroundingCellPositions nil :f_hashtable nil :f_geographicMapDirectionUtil nil} jproto))
    (put this :f_layerCoveringCellPositionsUtil (LayerCoveringCellPositionsUtil/jm_getInstance))
    (put this :f_groupCommonFactory (GroupCommonFactory/jm_getInstance))
    (put this :f_surroundingCellPositions (array/new-filled 4 nil))
    (put this :f_hashtable (:jm_createHashtable (StdUtil/jm_getInstance)))
    (put this :f_geographicMapDirectionUtil (GeographicMapDirectionUtil/jm_getInstance))
    (JR/superInit this (RaceTrackDropCellPositionGenerator/jnew_0))
    this))
    
(set jm_getFirstNonRoadAdjacentCellPosition (fn jm_getFirstNonRoadAdjacentCellPosition [this _column _row]
    (label jreturn
        (var _nonRoadGeographicMapCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (var _geographicMapCellPositionFactory (JR/className (this :f_raceTrackGeographicMap)))
        (set ((this :f_surroundingCellPositions) 0) (:jm_getAt _geographicMapCellPositionFactory _column (JR/i32 (- _row 1))))
        (set ((this :f_surroundingCellPositions) 1) (:jm_getAt _geographicMapCellPositionFactory _column (JR/i32 (+ _row 1))))
        (set ((this :f_surroundingCellPositions) 2) (:jm_getAt _geographicMapCellPositionFactory (JR/i32 (- _column 1)) _row))
        (set ((this :f_surroundingCellPositions) 3) (:jm_getAt _geographicMapCellPositionFactory (JR/i32 (+ _column 1)) _row))
        (var _baseRaceTrackGeographicMap (this :f_raceTrackGeographicMap))
        (var _raceTrackGeographicMapCellTypeFactory (:jm_getGeographicMapCellTypeFactory _baseRaceTrackGeographicMap))
        (var _geographicMapCellPosition nil)
        (var _raceTrackGeographicMapCellType nil)
        (do
            (var _index (length (this :f_surroundingCellPositions)))
            (var jbreak false)
            (while (and (not jbreak) (>= (set _index (JR/i32 (- _index 1))) 0))
                (label jcontinue
            (set _geographicMapCellPosition ((this :f_surroundingCellPositions) _index))
            (set _raceTrackGeographicMapCellType (JR/className (this :f_raceTrackGeographicMap)))
            (if (not (:jm_isPath _raceTrackGeographicMapCellTypeFactory _raceTrackGeographicMapCellType))
                (do
                (set _nonRoadGeographicMapCellPosition _geographicMapCellPosition)
                (do (set jbreak true) (return jcontinue)))))))
        (return jreturn _nonRoadGeographicMapCellPosition))))
    
(set jm_update (fn jm_update [this _allBinaryGameLayerManager _geographicMapInterface]
        (:jm_put (this :f_hashtable) (AllBinaryGameLayerManager/jstatic_ID) _allBinaryGameLayerManager)
        ((get RaceTrackDropCellPositionGenerator/jproto :jm_update) this _allBinaryGameLayerManager _geographicMapInterface)))
    
(set jm_drop (fn jm_drop [this _allBinaryLayerManager _index]
    (label jreturn
        (var _geographicMapCellPosition (JR/className (this :f_list)))
        (var _randomGeographicMapCellPosition (:jm_getFirstNonRoadAdjacentCellPosition this (:jm_getColumn _geographicMapCellPosition) (:jm_getRow _geographicMapCellPosition)))
        (if (nil? _randomGeographicMapCellPosition)
            (do
            (return jreturn)))
        (var _dropCellPositionHistory (DropCellPositionHistory/jm_getInstance))
        (if (not (:jm_isCellPositionWithDrop _dropCellPositionHistory _geographicMapCellPosition))
            (do
            (var _direction (:jm_getDirectionFromCellPositionToAdjacentCellPosition (this :f_geographicMapDirectionUtil) _randomGeographicMapCellPosition _geographicMapCellPosition))
            (var _objectCanBeNull (:jm_get (this :f_hashtable) ((this :f_groupCommonFactory) :f_ID)))
            (if (not (nil? _objectCanBeNull))
                (do
                nil)
                (do
                (:jm_put (this :f_hashtable) ((this :f_groupCommonFactory) :f_ID) ((BasicGroupFactory/jm_getInstance) :f_NONE_ARRAY))))
            (:jm_put (this :f_hashtable) ((DirectionFactory/jm_getInstance) :f_NAME) _direction)
            (var _point (:jm_getPoint _randomGeographicMapCellPosition))
            (var _x (:jm_getX _point))
            (var _y (:jm_getY _point))
            (var _z (:jm_getZ _point))
            (var _layerInterface (JR/className (:jm_getRandomInstance (RaceTrackAdjacentDropLayerFactory/jm_getInstance))))
            (var _baseRaceTrackGeographicMap (this :f_raceTrackGeographicMap))
            (var _list (:jm_getAll (this :f_layerCoveringCellPositionsUtil) _baseRaceTrackGeographicMap _randomGeographicMapCellPosition _layerInterface (BasicArrayListD/jnew_0)))
            (if (:jm_anyCellPositionWithDrop _dropCellPositionHistory _list)
                (do
                (return jreturn)))
            (var _geographicMapCellType nil)
            (do
                (var _index2 (:jm_size _list))
                (while (>= (set _index2 (JR/i32 (- _index2 1))) 0)
                    (do
                (set _geographicMapCellType (JR/className (this :f_raceTrackGeographicMap)))
                (if (JR/className (this :f_raceTrackGeographicMapCellTypeFactory))
                    (do
                    (return jreturn))))))
            (:jm_addAll _dropCellPositionHistory _list _layerInterface)
            (:jm_append _allBinaryLayerManager _layerInterface))))))

(set jproto (table/setproto @{:jm_getFirstNonRoadAdjacentCellPosition jm_getFirstNonRoadAdjacentCellPosition :jm_update jm_update :jm_drop jm_drop} RaceTrackDropCellPositionGenerator/jproto))


