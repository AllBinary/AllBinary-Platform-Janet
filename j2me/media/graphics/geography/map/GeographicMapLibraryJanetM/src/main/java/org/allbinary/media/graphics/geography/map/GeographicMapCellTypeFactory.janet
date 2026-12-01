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

# Java class GeographicMapCellTypeFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_get nil)
(var jm_getGeographicMapCellTypeArray nil)
(var jm_getStartType nil)
(var jm_getEndType nil)
(var jm_getEmptyType nil)
(var jm_isPath nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicMapCellTypeFactory" :f_logUtil nil :f_geographicMapCellTypeArray nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_geographicMapCellTypeArray (array/new-filled 512 nil))
    this))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jm_get (fn jm_get [this _type]
    (label jreturn
        (return jreturn ((this :f_geographicMapCellTypeArray) _type)))))
    
(set jm_getGeographicMapCellTypeArray (fn jm_getGeographicMapCellTypeArray [this]
    (label jreturn
        (return jreturn (this :f_geographicMapCellTypeArray)))))
    
(set jm_getStartType (fn jm_getStartType [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getEndType (fn jm_getEndType [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_getEmptyType (fn jm_getEmptyType [this]
        (error (JR/newException "RuntimeException"))))
    
(set jm_isPath (fn jm_isPath [this _cellType]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:jm_get jm_get :jm_getGeographicMapCellTypeArray jm_getGeographicMapCellTypeArray :jm_getStartType jm_getStartType :jm_getEndType jm_getEndType :jm_getEmptyType jm_getEmptyType :jm_isPath jm_isPath})


