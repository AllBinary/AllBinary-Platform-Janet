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
# package org.allbinary.media.graphics.geography.map.event

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CellPositionFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/graphics/CellPositionFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject :as AllBinaryEventObject)

# Java class GeographicMapCellPositionEvent
(var jproto nil)
(var jnew_2 nil)
(var jm_init nil)
(var jm_setGeographicMapCellPosition nil)
(var jm_getGeographicMapCellPosition nil)
(var jm_toString nil)

    
(set jnew_2 (fn jnew_2 [_anyType _geographicMapCellPosition]
    (var this (table/setproto @{:jclass "GeographicMapCellPositionEvent" :f_geographicMapCellPosition nil} jproto))
    (put this :f_geographicMapCellPosition ((CellPositionFactory/jm_getInstance) :f_NONE))
        (JR/superInit this (AllBinaryEventObject/jnew_1 _anyType))
        (set (this :f_geographicMapCellPosition) _geographicMapCellPosition)
    this))
    
(set jm_init (fn jm_init [this _anyType]
        (:jm_setSource this _anyType)))
    
(set jm_setGeographicMapCellPosition (fn jm_setGeographicMapCellPosition [this _geographicMapCellPosition]
        (set (this :f_geographicMapCellPosition) _geographicMapCellPosition)))
    
(set jm_getGeographicMapCellPosition (fn jm_getGeographicMapCellPosition [this]
    (label jreturn
        (return jreturn (this :f_geographicMapCellPosition)))))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer "CellPositionEvent: ")
        (:jm_append _stringBuffer "\nGeographicMapCellPosition: ")
        (:jm_append _stringBuffer (:jm_toString_1 (StringUtil/jm_getInstance) (:jm_getGeographicMapCellPosition this)))
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto (table/setproto @{:jm_init jm_init :jm_setGeographicMapCellPosition jm_setGeographicMapCellPosition :jm_getGeographicMapCellPosition jm_getGeographicMapCellPosition :jm_toString jm_toString} AllBinaryEventObject/jproto))


