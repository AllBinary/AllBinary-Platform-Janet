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
(defn- CellPositionFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/graphics/CellPositionFactory" "jm_getInstance" args))
(defn- AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER [& args] (JR/call jfile "../../../../../../../org/allbinary/layer/AllBinaryLayer" "jstatic_NULL_ALLBINARY_LAYER" args))

# Java class DropCellPositionHistory
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_add nil)
(var jm_addAll nil)
(var jm_remove nil)
(var jm_removeAll nil)
(var jm_clear nil)
(var jm_isCellPositionWithDrop nil)
(var jm_anyCellPositionWithDrop nil)
(var jm_getCellPositionWithDrop nil)
(var jm_getLayerInterface nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "DropCellPositionHistory" :f_cellPositionFactory nil :f_positionList nil :f_layerList nil} jproto))
    (put this :f_cellPositionFactory (CellPositionFactory/jm_getInstance))
    (put this :f_positionList (BasicArrayListD/jnew_0))
    (put this :f_layerList (BasicArrayListD/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_SINGLETON)))))
    
(set jm_add (fn jm_add [this _cellPosition _layerInterface]
        (:jm_add (this :f_positionList) _cellPosition)
        (:jm_add (this :f_layerList) _layerInterface)))
    
(set jm_addAll (fn jm_addAll [this _list _layerInterface]
        (do
            (var _index (JR/i32 (- (:jm_size _list) 1)))
            (while (>= _index 0)
                (do
            (:jm_add this (:jm_get _list _index) _layerInterface))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_remove (fn jm_remove [this _cellPosition]
        (var _index (:jm_indexOf (this :f_positionList) _cellPosition))
        (if (>= _index 0)
            (do
            (:jm_removeAt (this :f_positionList) _index)
            (:jm_removeAt (this :f_layerList) _index)))))
    
(set jm_removeAll (fn jm_removeAll [this _layerInterface]
        (var _index 0)
        (do
            (while (not= _index (JR/i32 (- 1)))
                (do
            (set _index (:jm_indexOf (this :f_layerList) _layerInterface))
            (if (>= _index 0)
                (do
                (:jm_removeAt (this :f_positionList) _index)
                (:jm_removeAt (this :f_layerList) _index))))))))
    
(set jm_clear (fn jm_clear [this]
        (:jm_clear (this :f_positionList))
        (:jm_clear (this :f_layerList))))
    
(set jm_isCellPositionWithDrop (fn jm_isCellPositionWithDrop [this _cellPosition]
    (label jreturn
        (return jreturn (:jm_contains (this :f_positionList) _cellPosition)))))
    
(set jm_anyCellPositionWithDrop (fn jm_anyCellPositionWithDrop [this _list]
    (label jreturn
        (do
            (var _index (JR/i32 (- (:jm_size _list) 1)))
            (while (>= _index 0)
                (do
            (if (:jm_isCellPositionWithDrop this (:jm_get _list _index))
                (do
                (return jreturn true))))
                (do (set _index (JR/i32 (- _index 1))))))
        (return jreturn false))))
    
(set jm_getCellPositionWithDrop (fn jm_getCellPositionWithDrop [this _list]
    (label jreturn
        (var _cellPosition nil)
        (do
            (var _index (JR/i32 (- (:jm_size _list) 1)))
            (while (>= _index 0)
                (do
            (set _cellPosition (:jm_get _list _index))
            (if (:jm_isCellPositionWithDrop this _cellPosition)
                (do
                (return jreturn _cellPosition))))
                (do (set _index (JR/i32 (- _index 1))))))
        (return jreturn ((this :f_cellPositionFactory) :f_NONE)))))
    
(set jm_getLayerInterface (fn jm_getLayerInterface [this _cellPosition]
    (label jreturn
        (var _index (:jm_indexOf (this :f_positionList) _cellPosition))
        (if (>= _index 0)
            (do
            (return jreturn (:jm_get (this :f_layerList) _index)))
            (do
            (return jreturn (AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER)))))))

(set jproto @{:jm_add jm_add :jm_addAll jm_addAll :jm_remove jm_remove :jm_removeAll jm_removeAll :jm_clear jm_clear :jm_isCellPositionWithDrop jm_isCellPositionWithDrop :jm_anyCellPositionWithDrop jm_anyCellPositionWithDrop :jm_getCellPositionWithDrop jm_getCellPositionWithDrop :jm_getLayerInterface jm_getLayerInterface})


