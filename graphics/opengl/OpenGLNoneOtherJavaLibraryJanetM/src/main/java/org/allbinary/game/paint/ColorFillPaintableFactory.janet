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
# package org.allbinary.game.paint

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- OperatingSystemFactory/jm_getInstance_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/system/os/OperatingSystemFactory" "jm_getInstance_0" args))
(defn- ColorFillPaintable/jnew_1 [& args] (JR/call jfile "./ColorFillPaintable" "jnew_1" args))
(defn- OverScanColorFillPaintable/jnew_1 [& args] (JR/call jfile "./OverScanColorFillPaintable" "jnew_1" args))

# Java class ColorFillPaintableFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance_0 nil)
(var jm_getInstance_2 nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ColorFillPaintableFactory" :jname "org.allbinary.game.paint.ColorFillPaintableFactory"} jproto))
    this))

    
(set jm_getInstance_0 (fn jm_getInstance_0 []
        (jstatic_instance)))
    
(set jm_getInstance_2 (fn jm_getInstance_2 [this _basicColor _forThreedCanvas]
        (var _operatingSystem (JR/invoke (OperatingSystemFactory/jm_getInstance_0) :jm_getOperatingSystemInstance))
        (if (JR/invoke _operatingSystem :jm_isOverScan)
            (do
            (break (OverScanColorFillPaintable/jnew_1 _basicColor)))
            (do
            (break (ColorFillPaintable/jnew_1 _basicColor))))))

(set jproto @{:java-type "ColorFillPaintableFactory" :java-interfaces [] :jm_getInstance_2 jm_getInstance_2 :types_jm_getInstance_2 ["Any" "BasicColor" "BOOLEAN" ] })


