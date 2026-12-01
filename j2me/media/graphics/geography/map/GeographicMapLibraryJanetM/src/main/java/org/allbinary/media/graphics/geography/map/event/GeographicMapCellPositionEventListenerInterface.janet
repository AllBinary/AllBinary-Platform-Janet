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
(import ../../../../../../../org/allbinary/logic/util/event/EventListenerInterface :as EventListenerInterface)

# Java class GeographicMapCellPositionEventListenerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_onGeographicMapCellPositionEvent nil)
(var jm_onRemoveGeographicMapCellPositionEvent nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicMapCellPositionEventListenerInterface"} jproto))
    this))

    
(set jm_onGeographicMapCellPositionEvent (fn jm_onGeographicMapCellPositionEvent [this _geographicMapCellPositionEvent]
    (error (JR/newException "AbstractMethodError" "onGeographicMapCellPositionEvent"))))
    
(set jm_onRemoveGeographicMapCellPositionEvent (fn jm_onRemoveGeographicMapCellPositionEvent [this _geographicMapCellPositionEvent]
    (error (JR/newException "AbstractMethodError" "onRemoveGeographicMapCellPositionEvent"))))

(set jproto @{:jm_onGeographicMapCellPositionEvent jm_onGeographicMapCellPositionEvent :jm_onRemoveGeographicMapCellPositionEvent jm_onRemoveGeographicMapCellPositionEvent})


