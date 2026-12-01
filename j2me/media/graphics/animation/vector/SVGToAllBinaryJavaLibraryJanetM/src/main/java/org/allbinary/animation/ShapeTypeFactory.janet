# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.animation

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ShapeType/jnew_1 [& args] (JR/call jfile "./ShapeType" "jnew_1" args))

# Java class ShapeTypeFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "ShapeTypeFactory" :f_KEY_LINE nil :f_KEY_CIRCLE nil :f_KEY_RECTANGLE nil :f_KEY_RECT nil :f_LINE nil :f_CIRCLE nil :f_RECTANGLE nil} jproto))
    (put this :f_KEY_LINE "line")
    (put this :f_KEY_CIRCLE "circle")
    (put this :f_KEY_RECTANGLE "rectangle")
    (put this :f_KEY_RECT "rect")
    
    
    
        (set (this :f_LINE) (ShapeType/jnew_1 (this :f_KEY_LINE)))
        (set (this :f_CIRCLE) (ShapeType/jnew_1 (this :f_KEY_CIRCLE)))
        (set (this :f_RECTANGLE) (ShapeType/jnew_1 (this :f_KEY_RECTANGLE)))
    this))

(set jproto @{})


