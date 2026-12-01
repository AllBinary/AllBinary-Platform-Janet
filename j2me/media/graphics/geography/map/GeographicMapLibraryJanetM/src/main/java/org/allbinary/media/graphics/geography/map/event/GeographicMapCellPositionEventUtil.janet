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
(defn- GeographicMapCellPositionEvent/jnew_2 [& args] (JR/call jfile "./GeographicMapCellPositionEvent" "jnew_2" args))
(defn- GeographicMapCellPositionEventHandler/jm_getInstance [& args] (JR/call jfile "./GeographicMapCellPositionEventHandler" "jm_getInstance" args))

# Java class GeographicMapCellPositionEventUtil
(var jproto nil)
(var jnew_1 nil)
(var jm_update nil)
(var jm_remove nil)

    
(set jnew_1 (fn jnew_1 [_anyType]
    (var this (table/setproto @{:jclass "GeographicMapCellPositionEventUtil" :f_geographicMapCellPositionEvent nil :f_geographicMapCellPositionEventHandler nil} jproto))
    
    (put this :f_geographicMapCellPositionEventHandler (GeographicMapCellPositionEventHandler/jm_getInstance))
        (set (this :f_geographicMapCellPositionEvent) (GeographicMapCellPositionEvent/jnew_2 _anyType ((CellPositionFactory/jm_getInstance) :f_NONE)))
    this))
    
(set jm_update (fn jm_update [this _geographicMapCellPositionTracking]
        (:jm_setGeographicMapCellPosition (this :f_geographicMapCellPositionEvent) (:jm_getCurrentGeographicMapCellPosition _geographicMapCellPositionTracking))
        (:jm_fireEvent (this :f_geographicMapCellPositionEventHandler) (this :f_geographicMapCellPositionEvent))))
    
(set jm_remove (fn jm_remove [this _geographicMapCellPositionTracking]
        (:jm_setGeographicMapCellPosition (this :f_geographicMapCellPositionEvent) (:jm_getCurrentGeographicMapCellPosition _geographicMapCellPositionTracking))
        (:jm_fireRemoveEvent (this :f_geographicMapCellPositionEventHandler) (this :f_geographicMapCellPositionEvent))))

(set jproto @{:jm_update jm_update :jm_remove jm_remove})


