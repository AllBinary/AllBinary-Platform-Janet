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
# package org.allbinary.media.graphics.geography.map.drop

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- MyRandomFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/game/rand/MyRandomFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(import ./BaseDropCellPositionGenerator :as BaseDropCellPositionGenerator)

# Java class AnyRandomDropCellPositionGenerator
(var jproto nil)
(var jnew_0 nil)
(var jm_update nil)
(var jm_processTick nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "AnyRandomDropCellPositionGenerator" :f_list nil :f_geographicMapInterface nil} jproto))
    (put this :f_list (BasicArrayListD/jnew_0))
    (put this :f_geographicMapInterface ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
    (JR/superInit this (BaseDropCellPositionGenerator/jnew_0))
    this))

    
(set jm_update (fn jm_update [this _allBinaryGameLayerManager _geographicMapInterface]
        (set (this :f_geographicMapInterface) _geographicMapInterface)
        (var _basicGeographicMapCellPositionFactory (:jm_getGeographicMapCellPositionFactory _geographicMapInterface))
        (var _randomFactory (MyRandomFactory/jm_getInstance))
        (var _tiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (var _total (JR/i32 (* (:jm_getColumns _tiledLayer) (:jm_getRows _tiledLayer))))
        (var _randomColumn 0)
        (var _randomRow 0)
        (var _geographicMapCellPosition nil)
        (do
            (var _index _total)
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _randomColumn (:jm_getAbsoluteNextInt _randomFactory (:jm_getColumns _tiledLayer)))
            (set _randomRow (:jm_getAbsoluteNextInt _randomFactory (:jm_getRows _tiledLayer)))
            (set _geographicMapCellPosition (:jm_getAt _basicGeographicMapCellPositionFactory _randomColumn _randomRow))
            (if (:jm_isDropAllowedAt this _geographicMapCellPosition)
                (do
                (:jm_add (this :f_list) _geographicMapCellPosition))))))))
    
(set jm_processTick (fn jm_processTick [this _allBinaryLayerManager]
    nil))

(set jproto (table/setproto @{:jm_update jm_update :jm_processTick jm_processTick} BaseDropCellPositionGenerator/jproto))


