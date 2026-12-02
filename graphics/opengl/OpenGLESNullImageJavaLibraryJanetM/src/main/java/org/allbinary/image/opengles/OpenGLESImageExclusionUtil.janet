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
# package org.allbinary.image.opengles

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class OpenGLESImageExclusionUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_isCustomScaling nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLESImageExclusionUtil" :jname "org.allbinary.image.opengles.OpenGLESImageExclusionUtil" :f_list nil} jproto))
    (put this :f_list (BasicArrayListD/jnew_0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_isCustomScaling (fn jm_isCustomScaling [this _image]
        false))

(set jproto @{:java-type "OpenGLESImageExclusionUtil" :java-interfaces [] :jm_isCustomScaling jm_isCustomScaling :types_jm_isCustomScaling_1 ["Any" "Image" ]  :jm_isCustomScaling_1 jm_isCustomScaling})


