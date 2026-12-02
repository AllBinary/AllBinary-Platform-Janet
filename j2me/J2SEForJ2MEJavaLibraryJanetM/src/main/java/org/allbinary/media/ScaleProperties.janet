# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))

# Java class ScaleProperties
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_toString nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "ScaleProperties" :jname "org.allbinary.media.ScaleProperties" :f_scaleX 0.0 :f_scaleY 0.0 :f_scaleWidth 0 :f_scaleHeight 0 :f_shouldScale false} jproto))
    
    
    
    
    
    this))

    
(set jm_toString (fn jm_toString [this]
        (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((CommonLabels/jm_getInstance) :f_COLON_SEP)) :jm_appendboolean (this :f_shouldScale)) :jm_append "scaleX: ") :jm_appendfloat (this :f_scaleX)) :jm_append "scaleY: ") :jm_appendfloat (this :f_scaleY)) :jm_append "scaleWidth: ") :jm_appendint (this :f_scaleWidth)) :jm_append "scaleHeight: ") :jm_appendint (this :f_scaleHeight)) :jm_toString)))

(set jproto @{:java-type "ScaleProperties" :java-interfaces [] :jm_toString jm_toString :jm_toString_0 jm_toString})


