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

# Java class GeographicMapCompositeInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_geographicMapCellTypeArray nil)
(var jm_getGeographicMapInterface nil)
(var jm_setGeographicMapInterface nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "GeographicMapCompositeInterface"} jproto))
    this))

    
(set jm_geographicMapCellTypeArray (fn jm_geographicMapCellTypeArray [this]
    (error (JR/newException "AbstractMethodError" "geographicMapCellTypeArray"))))
    
(set jm_getGeographicMapInterface (fn jm_getGeographicMapInterface [this]
    (error (JR/newException "AbstractMethodError" "getGeographicMapInterface"))))
    
(set jm_setGeographicMapInterface (fn jm_setGeographicMapInterface [this _geographicMapInterface]
    (error (JR/newException "AbstractMethodError" "setGeographicMapInterface"))))

(set jproto @{:jm_geographicMapCellTypeArray jm_geographicMapCellTypeArray :jm_getGeographicMapInterface jm_getGeographicMapInterface :jm_setGeographicMapInterface jm_setGeographicMapInterface})


