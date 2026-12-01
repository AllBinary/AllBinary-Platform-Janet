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
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- BooleanFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/java/bool/BooleanFactory" "jm_getInstance" args))
(defn- AnimationBehavior/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/animation/AnimationBehavior" "jm_getInstance" args))
(defn- TextAnimation/jnew_2 [& args] (JR/call jfile "../../../../../../org/allbinary/animation/text/TextAnimation" "jnew_2" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(import ../../../../../../java/lang/Boolean :as Boolean)

# Java class GeographicMapCellHistory
(var jproto nil)
(var jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY :jnone)
(var jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY nil)
(var jsetstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY nil)
(var jnew_0 nil)
(var jm_updateMeasurement nil)
(var jm_getTotalVisited nil)
(var jm_getTotalNotVisited nil)
(var jm_getSize nil)
(var jm_trackAll nil)
(var jm_track nil)
(var jm_getTracked nil)
(var jm_getVisited nil)
(var jm_getAfterIfNotLast nil)
(var jm_getFirstUnvisited nil)
(var jm_getFirstUnvisitedIndex nil)
(var jm_getInPathButNotTracked nil)
(var jm_isVisited nil)
(var jm_visit nil)
(var jm_isAllVisited nil)
(var jm_isAllVisited2 nil)
(var jm_isPortionVisited nil)
(var jm_reset nil)
(var jm_paintNotVisitedRelativeToPoint nil)
(var jm_paintNotVisited nil)
(var jm_init nil)

(set jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY (fn jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY []
  (when (= jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY :jnone) (set jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY (array/new-filled 0 nil)))
  jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY))
(set jsetstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY (fn jsetstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY [value] (set jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicMapCellHistory" :f_logUtil nil :f_booleanFactory nil :f_list nil :f_visitedList nil :f_MISSED_INFO nil :f_animation nil :f_myFontProcessor nil :f_totalVisited 0 :f_halfWidth 0 :f_fontHeight 0 :f_RED 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_booleanFactory (BooleanFactory/jm_getInstance))
    
    
    (put this :f_MISSED_INFO "Missed")
    (put this :f_animation (TextAnimation/jnew_2 (this :f_MISSED_INFO) (AnimationBehavior/jm_getInstance)))
    (put this :f_myFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    
    (put this :f_halfWidth 0)
    (put this :f_fontHeight 0)
    (put this :f_RED (JR/className ((BasicColorFactory/jm_getInstance) :f_RED)))
        (set (this :f_list) (BasicArrayListD/jnew_0))
        (set (this :f_visitedList) (BasicArrayListD/jnew_0))
        (:jm_init this)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (:jm_getFont _graphics))
        (set (this :f_fontHeight) (:jm_getHeight _font))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_getTotalVisited (fn jm_getTotalVisited [this]
    (label jreturn
        (return jreturn (this :f_totalVisited)))))
    
(set jm_getTotalNotVisited (fn jm_getTotalNotVisited [this]
    (label jreturn
        (return jreturn (JR/i32 (- (:jm_getSize this) (this :f_totalVisited)))))))
    
(set jm_getSize (fn jm_getSize [this]
    (label jreturn
        (return jreturn (:jm_size (this :f_list))))))
    
(set jm_trackAll (fn jm_trackAll [this _list]
        (var _size (:jm_size _list))
        (:jm_ensureCapacity (this :f_list) _size)
        (:jm_ensureCapacity (this :f_visitedList) _size)
        (var _geographicMapCellPosition nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _geographicMapCellPosition (:jm_get _list _index))
            (:jm_track this _geographicMapCellPosition))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_track (fn jm_track [this _geographicMapCellPosition]
        (if (not (:jm_contains (this :f_list) _geographicMapCellPosition))
            (do
            (:jm_add (this :f_list) _geographicMapCellPosition)
            (:jm_add (this :f_visitedList) ((this :f_booleanFactory) :f_FALSE))))))
    
(set jm_getTracked (fn jm_getTracked [this]
    (label jreturn
        (return jreturn (this :f_list)))))
    
(set jm_getVisited (fn jm_getVisited [this]
    (label jreturn
        (return jreturn (this :f_visitedList)))))
    
(set jm_getAfterIfNotLast (fn jm_getAfterIfNotLast [this _geographicMapCellPosition]
    (label jreturn
        (var _localList (this :f_list))
        (var _index (:jm_indexOf _localList _geographicMapCellPosition))
        (if (> (:jm_size _localList) (JR/i32 (+ _index 1)))
            (do
            (return jreturn (:jm_get _localList (JR/i32 (+ _index 1))))))
        (return jreturn _geographicMapCellPosition))))
    
(set jm_getFirstUnvisited (fn jm_getFirstUnvisited [this]
    (label jreturn
        (var _localList (this :f_list))
        (var _localVisitedList (this :f_visitedList))
        (var _size (:jm_size _localVisitedList))
        (var _value nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _value (:jm_get (this :f_visitedList) _index))
            (if (= _value ((this :f_booleanFactory) :f_FALSE))
                (do
                (return jreturn (:jm_get _localList _index)))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn (:jm_get _localList 0)))))
    
(set jm_getFirstUnvisitedIndex (fn jm_getFirstUnvisitedIndex [this]
    (label jreturn
        (var _localVisitedList (this :f_visitedList))
        (var _size (:jm_size _localVisitedList))
        (var _value nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _value (:jm_get (this :f_visitedList) _index))
            (if (= _value ((this :f_booleanFactory) :f_FALSE))
                (do
                (return jreturn _index))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn 0))))
    
(set jm_getInPathButNotTracked (fn jm_getInPathButNotTracked [this _pathList]
    (label jreturn
        (var _inPathButNotTrackedList (BasicArrayListD/jnew_0))
        (var _localList (this :f_list))
        (var _size (:jm_size _pathList))
        (var _geographicMapCellPosition nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _geographicMapCellPosition (:jm_get _pathList _index))
            (if (not (:jm_contains _localList _geographicMapCellPosition))
                (do
                (:jm_add _inPathButNotTrackedList _geographicMapCellPosition))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _inPathButNotTrackedList))))
    
(set jm_isVisited (fn jm_isVisited [this _geographicMapCellPosition]
    (label jreturn
        (var _index (:jm_indexOf (this :f_list) _geographicMapCellPosition))
        (if (not= _index (JR/i32 (- 1)))
            (do
            (var _value (:jm_get (this :f_visitedList) _index))
            (if (= _value ((this :f_booleanFactory) :f_TRUE))
                (do
                (return jreturn true))))
            (do
            nil))
        (return jreturn false))))
    
(set jm_visit (fn jm_visit [this _geographicMapCellPosition]
    (label jreturn
        (var _index (:jm_indexOf (this :f_list) _geographicMapCellPosition))
        (var _value nil)
        (if (not= _index (JR/i32 (- 1)))
            (do
            (set _value (:jm_get (this :f_visitedList) _index))
            (var _TRUE ((this :f_booleanFactory) :f_TRUE))
            (if (not= _value _TRUE)
                (do
                (:jm_set (this :f_visitedList) _index _TRUE)
                (set (this :f_totalVisited) (JR/i32 (+ (this :f_totalVisited) 1)))
                (return jreturn true))))
            (do
            nil))
        (return jreturn false))))
    
(set jm_isAllVisited (fn jm_isAllVisited [this]
    (label jreturn
        (if (= (this :f_totalVisited) (JR/i32 (- (:jm_getSize this) 1)))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_isAllVisited2 (fn jm_isAllVisited2 [this]
    (label jreturn
        (if (= (this :f_totalVisited) (:jm_getSize this))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_isPortionVisited (fn jm_isPortionVisited [this _basicDecimal]
    (label jreturn
        (var _size (:jm_getSize this))
        (var _numberRequired (JR/idiv (JR/i32 (blshift _size (:jm_getScaledFactor _basicDecimal))) (:jm_getUnscaled _basicDecimal)))
        (var _numberNotVisited (JR/i32 (- (JR/i32 (- (:jm_getSize this) 1)) (this :f_totalVisited))))
        (if (> (JR/i32 (- _size _numberNotVisited)) _numberRequired)
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_reset (fn jm_reset [this]
        (var _localVisitedList (this :f_visitedList))
        (var _localFalseBoolean ((this :f_booleanFactory) :f_FALSE))
        (var _size (:jm_size _localVisitedList))
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (:jm_set _localVisitedList _index _localFalseBoolean))
                (do (set _index (JR/i32 (- _index 1))))))
        (set (this :f_totalVisited) 0)))
    
(set jm_paintNotVisitedRelativeToPoint (fn jm_paintNotVisitedRelativeToPoint [this _graphics _tiledLayer _point]
        (var _x (JR/i32 (- (:jm_getX _point) (:jm_getXP _tiledLayer))))
        (var _y (JR/i32 (- (:jm_getY _point) (:jm_getYP _tiledLayer))))
        (if (= (this :f_halfWidth) 0)
            (do
            (set (this :f_halfWidth) (brshift (JR/className (:jm_getFont _graphics)) 1))))
        (var _height (JR/i32 (* 2 (this :f_fontHeight))))
        (:jm_paintXY (this :f_animation) _graphics (JR/i32 (+ _x (this :f_halfWidth))) (JR/i32 (+ _y _height)))))
    
(set jm_paintNotVisited (fn jm_paintNotVisited [this _graphics _geographicMapInterface]
        (try
            (do
            (:jm_process (this :f_myFontProcessor) _graphics)
            (:jm_setColor _graphics (this :f_RED))
            (var _localVisitedList (this :f_visitedList))
            (var _size (:jm_size _localVisitedList))
            (var _geographicMapCellPosition nil)
            (var _isCellVisitedBoolean nil)
            (do
                (var _index _size)
                (while (>= (set _index (JR/i32 (- _index 1))) 0)
                    (do
                (set _geographicMapCellPosition (:jm_get (this :f_list) _index))
                (set _isCellVisitedBoolean (:jm_get _localVisitedList _index))
                (if (not (:jm_booleanValue _isCellVisitedBoolean))
                    (do
                    (:jm_paintNotVisitedRelativeToPoint this _graphics (:jm_getAllBinaryTiledLayer _geographicMapInterface) (:jm_getPoint _geographicMapCellPosition))))))))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this "paintNotVisited" _e))))))
    
(set jm_init (fn jm_init [this]
        (:jm_clear (this :f_list))
        (:jm_clear (this :f_visitedList))
        (set (this :f_totalVisited) 0)))

(set jproto @{:jm_updateMeasurement jm_updateMeasurement :jm_getTotalVisited jm_getTotalVisited :jm_getTotalNotVisited jm_getTotalNotVisited :jm_getSize jm_getSize :jm_trackAll jm_trackAll :jm_track jm_track :jm_getTracked jm_getTracked :jm_getVisited jm_getVisited :jm_getAfterIfNotLast jm_getAfterIfNotLast :jm_getFirstUnvisited jm_getFirstUnvisited :jm_getFirstUnvisitedIndex jm_getFirstUnvisitedIndex :jm_getInPathButNotTracked jm_getInPathButNotTracked :jm_isVisited jm_isVisited :jm_visit jm_visit :jm_isAllVisited jm_isAllVisited :jm_isAllVisited2 jm_isAllVisited2 :jm_isPortionVisited jm_isPortionVisited :jm_reset jm_reset :jm_paintNotVisitedRelativeToPoint jm_paintNotVisitedRelativeToPoint :jm_paintNotVisited jm_paintNotVisited :jm_init jm_init})


