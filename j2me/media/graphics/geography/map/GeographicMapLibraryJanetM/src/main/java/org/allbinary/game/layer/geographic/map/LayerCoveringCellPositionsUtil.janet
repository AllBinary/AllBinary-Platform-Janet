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
# package org.allbinary.game.layer.geographic.map

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CellPositionsUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/media/graphics/geography/map/CellPositionsUtil" "jm_getInstance" args))

# Java class LayerCoveringCellPositionsUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getAllXY nil)
(var jm_getAll nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "LayerCoveringCellPositionsUtil" :f_cellPositionsUtil nil} jproto))
    (put this :f_cellPositionsUtil (CellPositionsUtil/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_getAllXY (fn jm_getAllXY [this _geographicMapInterface _layerInterface _x _y _reusableList]
    (label jreturn
        (var _topLeftGeographicMapCellPosition (:jm_getCellPositionAtXY _geographicMapInterface _x _y))
        (return jreturn (:jm_getAll this _geographicMapInterface _topLeftGeographicMapCellPosition _layerInterface _reusableList)))))
    
(set jm_getAll (fn jm_getAll [this _geographicMapInterface _topLeftGeographicMapCellPosition _layerInterface _reusableList]
    (label jreturn
        (:jm_clear _reusableList)
        (var _columns (JR/idiv (:jm_getWidth _layerInterface) (JR/className (:jm_getAllBinaryTiledLayer _geographicMapInterface))))
        (var _rows (JR/idiv (:jm_getHeight _layerInterface) (JR/className (:jm_getAllBinaryTiledLayer _geographicMapInterface))))
        (if (= _columns 0)
            (do
            (set _columns 1)))
        (if (= _rows 0)
            (do
            (set _rows 1)))
        (return jreturn (:jm_getAll (this :f_cellPositionsUtil) _geographicMapInterface _topLeftGeographicMapCellPosition _columns _rows _reusableList)))))

(set jproto @{:jm_getAllXY jm_getAllXY :jm_getAll jm_getAll})


