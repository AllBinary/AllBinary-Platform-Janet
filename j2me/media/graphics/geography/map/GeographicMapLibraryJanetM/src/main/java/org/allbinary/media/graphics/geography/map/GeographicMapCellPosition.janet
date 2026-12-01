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
# package org.allbinary.media.graphics.geography.map

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../../org/allbinary/graphics/CellPosition :as CellPosition)
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))

# Java class GeographicMapCellPosition
(var jproto nil)
(var jnew_6 nil)
(var jm_getPoint nil)
(var jm_getMidPoint nil)
(var jm_setMidPoint nil)

    
(set jnew_6 (fn jnew_6 [_column _row _columns _rows _width _height]
    (var this (table/setproto @{:jclass "GeographicMapCellPosition" :f_point nil :f_midPoint nil} jproto))
    
    
        (JR/superInit this (CellPosition/jnew_4 _column _row _columns _rows))
        (var _x (JR/i32 (* (:jm_getColumn this) _width)))
        (var _y (JR/i32 (* (:jm_getRow this) _height)))
        (var _pointFactory (PointFactory/jm_getInstance))
        (set (this :f_point) (:jm_createXY _pointFactory _x _y))
        (set (this :f_midPoint) (:jm_createXY _pointFactory (JR/i32 (+ _x (brshift _width 1))) (JR/i32 (+ _y (brshift _height 1)))))
    this))
    
(set jm_getPoint (fn jm_getPoint [this]
    (label jreturn
        (return jreturn (this :f_point)))))
    
(set jm_getMidPoint (fn jm_getMidPoint [this]
    (label jreturn
        (return jreturn (this :f_midPoint)))))
    
(set jm_setMidPoint (fn jm_setMidPoint [this _midPoint]
        (set (this :f_midPoint) _midPoint)))

(set jproto (table/setproto @{:jm_getPoint jm_getPoint :jm_getMidPoint jm_getMidPoint :jm_setMidPoint jm_setMidPoint} CellPosition/jproto))


