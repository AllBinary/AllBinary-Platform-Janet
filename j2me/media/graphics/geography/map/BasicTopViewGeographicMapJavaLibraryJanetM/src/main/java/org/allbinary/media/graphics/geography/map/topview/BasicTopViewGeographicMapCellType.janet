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
# package org.allbinary.media.graphics.geography.map.topview

(import ../../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- GeographicMapCellTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/GeographicMapCellTypeFactory" "jm_getInstance" args))
(defn- RaceTrackGeographicMapCellType/jnew_4 [& args] (JR/call jfile "../../../../../../../org/allbinary/media/graphics/geography/map/racetrack/RaceTrackGeographicMapCellType" "jnew_4" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "../../../../../../../org/allbinary/util/BasicArrayListS" "jnew_1" args))
(import ../../../../../../../java/lang/Integer :as Integer)

# Java class BasicTopViewGeographicMapCellType
(var jproto nil)
(var jnew_3 nil)
(var jm_createType nil)
(var jm_isType nil)
(var jm_hasType nil)
(var jm_getTypes nil)
(var jm_toString nil)

    
(set jm_createType (fn jm_createType [_name _type _cost]
    (label jreturn
        (var _types (BasicArrayListS/jnew_1 1))
        (:jm_add _types _type)
        (return jreturn (jnew_3 _name _types _cost)))))
    
(set jnew_3 (fn jnew_3 [_name _types _cost]
    (var this (table/setproto @{:jclass "BasicTopViewGeographicMapCellType" :f_logUtil nil :f_name nil :f_cost 0 :f_types nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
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
            (if (nil? ((:jm_getGeographicMapCellTypeArray (GeographicMapCellTypeFactory/jm_getInstance)) _type))
                (do
                (RaceTrackGeographicMapCellType/jnew_4 _name _type _cost 0))
                (do
                nil))
            (set (_typeArray _index) _type))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_name) _name)
        (set (this :f_cost) _cost)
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
    
(set jm_getTypes (fn jm_getTypes [this]
    (label jreturn
        (return jreturn (this :f_types)))))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (var _stringMaker (StringMaker/jnew_0))
        (var _size (length (this :f_types)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (:jm_append (:jm_appendint _stringMaker ((this :f_types) _index)) ((CommonSeps/jm_getInstance) :f_COMMA)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (return jreturn (:jm_toString _stringMaker)))))

(set jproto @{:jm_isType jm_isType :jm_hasType jm_hasType :jm_getTypes jm_getTypes :jm_toString jm_toString})


