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
# package org.allbinary.media.graphics.geography.map.platform

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- GeographicMapCellType/jnew_2 [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellType" "jnew_2" args))
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "../../../../../../../org/allbinary/util/BasicArrayListS" "jnew_1" args))
(import ../../../../../../../java/lang/Integer :as Integer)

# Java class BasicPlatormGeographicMapCellType
(var jproto nil)
(var jnew_1 nil)
(var jm_createType nil)
(var jm_isType nil)
(var jm_hasType nil)

    
(set jm_createType (fn jm_createType [_type]
    (label jreturn
        (var _types (BasicArrayListS/jnew_1 1))
        (:jm_add _types (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) _type))
        (var _basicPlatormGeographicMapCellType (jnew_1 _types))
        (return jreturn _basicPlatormGeographicMapCellType))))
    
(set jnew_1 (fn jnew_1 [_types]
    (var this (table/setproto @{:jclass "BasicPlatormGeographicMapCellType" :f_types nil} jproto))
    
        (var _size (:jm_size _types))
        (var _typeArray (JR/tagArray "I" (array/new-filled _size 0)))
        (var _typeAsInteger nil)
        (var _type 0)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _typeAsInteger (:jm_get _types _index))
            (set _type (:jm_intValue _typeAsInteger))
            (GeographicMapCellType/jnew_2 _type 0)
            (set (_typeArray _index) _type))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_types) _typeArray)
    this))
    
(set jm_isType (fn jm_isType [this _type]
    (label jreturn
        (return jreturn (:jm_hasType this (:jm_getType _type))))))
    
(set jm_hasType (fn jm_hasType [this _type]
    (label jreturn
        (var _size (length (this :f_types)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (if (= ((this :f_types) _index) _type)
                (do
                (return jreturn true))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn false))))

(set jproto @{:jm_isType jm_isType :jm_hasType jm_hasType})


