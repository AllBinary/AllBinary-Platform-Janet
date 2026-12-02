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
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(import ./GeographicMapCellHistoryProgressBase :as GeographicMapCellHistoryProgressBase)
(defn- GeographicMapCellHistory/jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY [& args] (JR/call jfile "./GeographicMapCellHistory" "jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY" args))

# Java class GeographicMapCellHistoryProgress
(var jproto nil)
(var jnew_1 nil)
(var jm_init nil)
(var jm_isAnyProgress nil)

    
(set jnew_1 (fn jnew_1 [_geographicMapCellHistoryArray]
    (var this (table/setproto @{:jclass "GeographicMapCellHistoryProgress" :f_totalVisitedArray nil :f_geographicMapCellHistoryArray nil} jproto))
    (put this :f_totalVisitedArray ((NullUtil/jm_getInstance) :f_NULL_INT_ARRAY))
    (put this :f_geographicMapCellHistoryArray (GeographicMapCellHistory/jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY))
    (JR/superInit this (GeographicMapCellHistoryProgressBase/jnew_0))
        (set (this :f_geographicMapCellHistoryArray) _geographicMapCellHistoryArray)
        (:jm_init this)
    this))
    
(set jm_init (fn jm_init [this]
        (set (this :f_totalVisitedArray) (JR/tagArray "I" (array/new-filled (length (this :f_geographicMapCellHistoryArray)) 0)))))
    
(set jm_isAnyProgress (fn jm_isAnyProgress [this]
    (label jreturn
        (var _isProgressing false)
        (var _size (length (this :f_geographicMapCellHistoryArray)))
        (var _currentTotalVisited 0)
        (var _totalVisited 0)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _totalVisited (JR/className ((this :f_geographicMapCellHistoryArray) _index)))
            (set _currentTotalVisited ((this :f_totalVisitedArray) _index))
            (if (< _currentTotalVisited _totalVisited)
                (do
                (set _isProgressing true)
                (set ((this :f_totalVisitedArray) _index) _totalVisited))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _isProgressing))))

(set jproto (table/setproto @{:jm_init jm_init :jm_isAnyProgress jm_isAnyProgress} GeographicMapCellHistoryProgressBase/jproto))


