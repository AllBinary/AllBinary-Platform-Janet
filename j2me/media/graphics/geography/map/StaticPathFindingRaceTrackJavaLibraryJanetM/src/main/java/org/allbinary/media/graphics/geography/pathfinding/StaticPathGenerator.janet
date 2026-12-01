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
# package org.allbinary.media.graphics.geography.pathfinding

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- PathData/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/media/graphics/geography/map/PathData" "jm_getInstance" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(import ../../../../../../java/lang/Integer :as Integer)
(defn- PathCacheFactory/jm_getInstance [& args] (JR/call jfile "./PathCacheFactory" "jm_getInstance" args))

# Java class StaticPathGenerator
(var jproto nil)
(var jnew_0 nil)
(var jm_init nil)
(var jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList nil)
(var jm_createList nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "StaticPathGenerator" :f_logUtil nil :f_basicArrayListUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_basicArrayListUtil (BasicArrayListUtil/jm_getInstance))
        (PreLogUtil/jm_put "Using Static Path Finding" this ((CommonStrings/jm_getInstance) :f_CONSTRUCTOR))
    this))
    
(set jm_init (fn jm_init [this _geographicMapInterface _totalPaths]
    nil))
    
(set jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList (fn jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList [this _geographicMapCellPositionFactory _pathList]
    (label jreturn
        (var _list (BasicArrayListD/jnew_0))
        (var _size (:jm_size _pathList))
        (var _basicGeographicMapCellPosition nil)
        (var _geographicMapCellPosition nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _basicGeographicMapCellPosition (:jm_get _pathList _index))
            (set _geographicMapCellPosition (:jm_getAt _geographicMapCellPositionFactory (:jm_getColumn _basicGeographicMapCellPosition) (:jm_getRow _basicGeographicMapCellPosition)))
            (:jm_add _list _geographicMapCellPosition))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn _list))))
    
(set jm_createList (fn jm_createList [this _geographicMapInterface _geographicMapCellHistory _pathFindingInfo _totalPaths]
    (label jreturn
        (var _commonStrings (CommonStrings/jm_getInstance))
        (try
            (do
            (var _pathCacheFactory (PathCacheFactory/jm_getInstance))
            (var _mapIdInteger (JR/className (:jm_getAllBinaryTiledLayer _geographicMapInterface)))
            (var _list (:jm_getOrCreate _pathCacheFactory _mapIdInteger))
            (if (= _list (:jm_getImmutableInstance (this :f_basicArrayListUtil)))
                (do
                (set _list (BasicArrayListD/jnew_0))
                (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
                (var _geographicMapCellPositionFactory (:jm_getGeographicMapCellPositionFactory _geographicMapInterface))
                (var _id (JR/i32 (+ ((PathData/jm_getInstance) :f_OFFSET) (:jm_intValue _mapIdInteger))))
                (var _basicList (:jm_getOrCreate _pathCacheFactory (:jm_getAt _smallIntegerSingletonFactory _id)))
                (var _size (:jm_size _basicList))
                (var _pathList nil)
                (do
                    (var _index 0)
                    (while (< _index _size)
                        (do
                    (set _pathList (:jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList this _geographicMapCellPositionFactory (:jm_get _basicList _index)))
                    (:jm_add _list _pathList))
                        (do (set _index (JR/i32 (+ _index 1))))))
                (:jm_add _pathCacheFactory _mapIdInteger _list)
                (:jm_remove _pathCacheFactory (:jm_getAt _smallIntegerSingletonFactory _id))))
            (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) "Using Cached Path(s): ") (:jm_toString_1 (StringUtil/jm_getInstance) _list))) this (_commonStrings :f_GET_INSTANCE))
            (return jreturn _list))
            ([_e] (do
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this (_commonStrings :f_GET_INSTANCE) _e)
            (return jreturn (BasicArrayListD/jnew_0))))))))

(set jproto @{:jm_init jm_init :jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList jm_getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList :jm_createList jm_createList})


