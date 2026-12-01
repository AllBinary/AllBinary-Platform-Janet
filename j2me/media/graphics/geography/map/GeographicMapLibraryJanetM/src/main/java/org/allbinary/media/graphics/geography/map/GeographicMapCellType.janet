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
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(import ../../../../../../java/lang/Integer :as Integer)
(defn- GeographicMapCellTypeFactory/jm_getInstance [& args] (JR/call jfile "./GeographicMapCellTypeFactory" "jm_getInstance" args))

# Java class GeographicMapCellType
(var jproto nil)
(var jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY :jnone)
(var jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY nil)
(var jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY nil)
(var jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE :jnone)
(var jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE nil)
(var jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE nil)
(var jnew_2 nil)
(var jm_getType nil)
(var jm_toString nil)

(set jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY (fn jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY []
  (when (= jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY :jnone) (set jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY (array/new-filled 0 nil)))
  jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY))
(set jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY (fn jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY [value] (set jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY value)))

(set jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE (fn jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE []
  (when (= jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE :jnone) (set jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE (jnew_2 (Integer/jstatic_MIN_VALUE) 0)))
  jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE))
(set jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE (fn jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE [value] (set jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE value)))

    
(set jnew_2 (fn jnew_2 [_type _reset]
    (var this (table/setproto @{:jclass "GeographicMapCellType" :f_logUtil nil :f_type 0} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
        (set (this :f_type) _type)
        (if (not= _type (Integer/jstatic_MIN_VALUE))
            (do
            (var _geographicMapCellTypeFactory (GeographicMapCellTypeFactory/jm_getInstance))
            (var _geographicMapCellTypeArray (:jm_getGeographicMapCellTypeArray _geographicMapCellTypeFactory))
            (if (or (nil? (_geographicMapCellTypeArray _type)) (= _reset 1))
                (do
                (set (_geographicMapCellTypeArray _type) this))
                (do
                (if (not= _reset (JR/i32 (- 1)))
                    (do
                    (error (JR/newException "RuntimeException"))))))))
    this))
    
(set jm_getType (fn jm_getType [this]
    (label jreturn
        (return jreturn (this :f_type)))))
    
(set jm_toString (fn jm_toString [this]
    (label jreturn
        (return jreturn (JR/toString (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) (this :f_type)))))))

(set jproto @{:jm_getType jm_getType :jm_toString jm_toString})


