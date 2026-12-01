# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CircularIndexUtil/jm_createInstance [& args] (JR/call jfile "../../../../org/allbinary/util/CircularIndexUtil" "jm_createInstance" args))
(defn- LayerCoveringCellPositionsUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/layer/geographic/map/LayerCoveringCellPositionsUtil" "jm_getInstance" args))
(defn- CellPositionsUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/media/graphics/geography/map/CellPositionsUtil" "jm_getInstance" args))
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListS" "jnew_1" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ./GeographicMapCellPositionAreaBase :as GeographicMapCellPositionAreaBase)

# Java class GeographicMapCellPositionArea
(var jproto nil)
(var jnew_1 nil)
(var jm_update nil)
(var jm_getOccupyingGeographicMapCellPositionList nil)
(var jm_getSurroundingGeographicMapCellPositionList nil)
(var jm_getNextSurroundingGeographicMapCellPosition nil)

    
(set jnew_1 (fn jnew_1 [_layerInterface]
    (var this (table/setproto @{:jclass "GeographicMapCellPositionArea" :f_cellPositionsUtil nil :f_layerCoveringCellPositionsUtil nil :f_reusableOccupyingGeographicMapCellPositionList nil :f_reusableSurroundingGeographicMapCellPositionList nil :f_surroundingCircularIndexUtil nil :f_layerInterface nil :f_LIST nil :f_occupyingGeographicMapCellPositionList nil :f_surroundingGeographicMapCellPositionList nil} jproto))
    (put this :f_cellPositionsUtil (CellPositionsUtil/jm_getInstance))
    (put this :f_layerCoveringCellPositionsUtil (LayerCoveringCellPositionsUtil/jm_getInstance))
    (put this :f_reusableOccupyingGeographicMapCellPositionList (BasicArrayListS/jnew_1 4))
    (put this :f_reusableSurroundingGeographicMapCellPositionList (BasicArrayListS/jnew_1 12))
    (put this :f_surroundingCircularIndexUtil (CircularIndexUtil/jm_createInstance 0))
    
    (put this :f_LIST (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance)))
    (put this :f_occupyingGeographicMapCellPositionList (this :f_LIST))
    (put this :f_surroundingGeographicMapCellPositionList (this :f_LIST))
    (JR/superInit this (GeographicMapCellPositionAreaBase/jnew_0))
        (set (this :f_layerInterface) _layerInterface)
    this))
    
(set jm_update (fn jm_update [this _geographicMapInterface]
        (set (this :f_occupyingGeographicMapCellPositionList) (:jm_getAllXY (this :f_layerCoveringCellPositionsUtil) _geographicMapInterface (this :f_layerInterface) (:jm_getXP (this :f_layerInterface)) (:jm_getYP (this :f_layerInterface)) (this :f_reusableOccupyingGeographicMapCellPositionList)))
        (set (this :f_surroundingGeographicMapCellPositionList) (:jm_getAllSurrounding (this :f_cellPositionsUtil) _geographicMapInterface (this :f_occupyingGeographicMapCellPositionList) (this :f_reusableSurroundingGeographicMapCellPositionList)))
        (:jm_setSize (this :f_surroundingCircularIndexUtil) (:jm_size (this :f_surroundingGeographicMapCellPositionList)))))
    
(set jm_getOccupyingGeographicMapCellPositionList (fn jm_getOccupyingGeographicMapCellPositionList [this]
    (label jreturn
        (return jreturn (this :f_occupyingGeographicMapCellPositionList)))))
    
(set jm_getSurroundingGeographicMapCellPositionList (fn jm_getSurroundingGeographicMapCellPositionList [this]
    (label jreturn
        (return jreturn (this :f_surroundingGeographicMapCellPositionList)))))
    
(set jm_getNextSurroundingGeographicMapCellPosition (fn jm_getNextSurroundingGeographicMapCellPosition [this]
    (label jreturn
        (var _geographicMapCellPosition (:jm_get (this :f_surroundingGeographicMapCellPositionList) (:jm_getIndex (this :f_surroundingCircularIndexUtil))))
        (:jm_next (this :f_surroundingCircularIndexUtil))
        (return jreturn _geographicMapCellPosition))))

(set jproto (table/setproto @{:jm_update jm_update :jm_getOccupyingGeographicMapCellPositionList jm_getOccupyingGeographicMapCellPositionList :jm_getSurroundingGeographicMapCellPositionList jm_getSurroundingGeographicMapCellPositionList :jm_getNextSurroundingGeographicMapCellPosition jm_getNextSurroundingGeographicMapCellPosition} GeographicMapCellPositionAreaBase/jproto))


