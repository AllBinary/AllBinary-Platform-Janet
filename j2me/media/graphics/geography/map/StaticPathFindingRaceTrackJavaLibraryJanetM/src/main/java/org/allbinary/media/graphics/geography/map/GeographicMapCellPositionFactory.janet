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
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ./GeographicMapCellPositionBaseFactory :as GeographicMapCellPositionBaseFactory)
(defn- BasicGeographicMapCellPositionFactory/jnew_1 [& args] (JR/call jfile "./BasicGeographicMapCellPositionFactory" "jnew_1" args))

# Java class GeographicMapCellPositionFactory
(var jproto nil)
(var jcell_hashtable :jnone)
(var jstatic_hashtable nil)
(var jsetstatic_hashtable nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getHashtable nil)

(set jstatic_hashtable (fn jstatic_hashtable []
  (when (= jcell_hashtable :jnone) (set jcell_hashtable (:jm_createHashtable (StdUtil/jm_getInstance))))
  jcell_hashtable))
(set jsetstatic_hashtable (fn jsetstatic_hashtable [value] (set jcell_hashtable value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicMapCellPositionFactory" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (JR/superInit this (GeographicMapCellPositionBaseFactory/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _geographicMapInterface]
    (label jreturn
        (var _commonStrings (CommonStrings/jm_getInstance))
        (var _allBinaryTiledLayer (:jm_getAllBinaryTiledLayer _geographicMapInterface))
        (var _geographicMapCellPositionFactoryCanBeNull (JR/className (jstatic_hashtable)))
        (if (nil? _geographicMapCellPositionFactoryCanBeNull)
            (do
            (:jm_putF (this :f_logUtil) (:jm_toString (:jm_appendint (:jm_append (StringMaker/jnew_0) "Creating GeographicMapCellPositionFactory for TileLayer: ") (JR/className (:jm_getDataId _allBinaryTiledLayer)))) this (_commonStrings :f_GET_INSTANCE))
            (set _geographicMapCellPositionFactoryCanBeNull (BasicGeographicMapCellPositionFactory/jnew_1 _geographicMapInterface))
            (JR/className (jstatic_hashtable))
            (return jreturn _geographicMapCellPositionFactoryCanBeNull))
            (do
            (:jm_putF (this :f_logUtil) (:jm_toString (:jm_appendint (:jm_append (StringMaker/jnew_0) "Reusing GeographicMapCellPositionFactory for TileLayer: ") (JR/className (:jm_getDataId _allBinaryTiledLayer)))) this (_commonStrings :f_GET_INSTANCE))
            (return jreturn _geographicMapCellPositionFactoryCanBeNull))))))
    
(set jm_getHashtable (fn jm_getHashtable []
    (label jreturn
        (return jreturn (jstatic_hashtable)))))

(set jproto (table/setproto @{:jm_getInstance jm_getInstance} GeographicMapCellPositionBaseFactory/jproto))


