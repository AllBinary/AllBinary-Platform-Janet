# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- SelectAdvancedRTSLayerVisitor/jnew_1 [& args] (JR/call jfile "./SelectAdvancedRTSLayerVisitor" "jnew_1" args))

# Java class SelectAdvancedRTSLayerVisitorFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_create nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
    (label jreturn
        (return jreturn (jstatic_instance)))))
    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "SelectAdvancedRTSLayerVisitorFactory"} jproto))
    this))
    
(set jm_create (fn jm_create [this _selectedRTSLayersPlayerGameInput]
    (label jreturn
        (return jreturn (SelectAdvancedRTSLayerVisitor/jnew_1 _selectedRTSLayersPlayerGameInput)))))

(set jproto @{:jm_create jm_create})


