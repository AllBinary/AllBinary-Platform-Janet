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
(defn- DropLayerFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/game/layer/drop/DropLayerFactory" "jm_getInstance" args))
(defn- PickupLayerCircularStaticPool/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/game/layer/pickup/PickupLayerCircularStaticPool" "jm_getInstance" args))
(defn- MyRandomFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../../org/allbinary/game/rand/MyRandomFactory" "jm_getInstance" args))
(import ./RaceTrackDropCellPositionGenerator :as RaceTrackDropCellPositionGenerator)

# Java class RaceTrackRandomDropCellPositionGenerator
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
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
    (var this (table/setproto @{:jclass "RaceTrackRandomDropCellPositionGenerator" :f_myRandomFactory nil :f_cellsPerRowOrColumn 0 :f_totalCells 0 :f_rowArray nil :f_columnArray nil :f_cellWidth 0 :f_cellHeight 0} jproto))
    (put this :f_myRandomFactory (MyRandomFactory/jm_getInstance))
    (put this :f_cellsPerRowOrColumn 3)
    (put this :f_totalCells (JR/i32 (* (this :f_cellsPerRowOrColumn) (this :f_cellsPerRowOrColumn))))
    (put this :f_rowArray @[0 1 2 0 1 2 0 1 2])
    (put this :f_columnArray @[0 0 0 1 1 1 2 2 2])
    
    
    (JR/superInit this (RaceTrackDropCellPositionGenerator/jnew_0))
    this))
    
(set jm_update (fn jm_update [this _allBinaryGameLayerManager _geographicMapInterface]
        ((get RaceTrackDropCellPositionGenerator/jproto :jm_update) this _allBinaryGameLayerManager _geographicMapInterface)
        (var _tiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (set (this :f_cellWidth) (JR/idiv (:jm_getCellWidth _tiledLayer) (this :f_cellsPerRowOrColumn)))
        (set (this :f_cellHeight) (JR/idiv (:jm_getCellHeight _tiledLayer) (this :f_cellsPerRowOrColumn)))))
    
(set jm_drop (fn jm_drop [this _allBinaryLayerManager _index]
        (var _geographicMapCellPosition (JR/className (this :f_list)))
        (var _point (:jm_getPoint _geographicMapCellPosition))
        (var _randomCell (:jm_getAbsoluteNextInt (this :f_myRandomFactory) (this :f_totalCells)))
        (var _row ((this :f_rowArray) _randomCell))
        (var _column ((this :f_columnArray) _randomCell))
        (var _x (JR/i32 (+ (:jm_getX _point) (JR/i32 (* _row (this :f_cellWidth))))))
        (var _y (JR/i32 (+ (:jm_getY _point) (JR/i32 (* _column (this :f_cellHeight))))))
        (var _pickedUpLayerInterfaceFactory (:jm_getRandomInstance (DropLayerFactory/jm_getInstance)))
        (var _tiledLayer (JR/className (this :f_raceTrackGeographicMap)))
        (var _pickupLayer (:jm_getInstanceXYZ (PickupLayerCircularStaticPool/jm_getInstance) _pickedUpLayerInterfaceFactory _x _y (JR/i32 (+ (:jm_getZP _tiledLayer) 3))))
        (:jm_setTiledLayer _pickupLayer _tiledLayer)
        (:jm_append _allBinaryLayerManager _pickupLayer)))

(set jproto (table/setproto @{:jm_update jm_update :jm_drop jm_drop} RaceTrackDropCellPositionGenerator/jproto))


