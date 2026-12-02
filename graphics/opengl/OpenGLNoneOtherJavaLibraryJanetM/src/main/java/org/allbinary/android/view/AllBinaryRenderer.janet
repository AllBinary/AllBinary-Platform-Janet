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
# package org.allbinary.android.view

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/lang/Runnable :as Runnable)

# Java class AllBinaryRenderer
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_setRunnable nil)
(var jm_clearRunnable nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AllBinaryRenderer" :jname "org.allbinary.android.view.AllBinaryRenderer"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_setRunnable (fn jm_setRunnable [this _runnable]
    nil))
    
(set jm_clearRunnable (fn jm_clearRunnable [this]
    nil))

(set jproto @{:java-type "AllBinaryRenderer" :java-interfaces [] :jm_setRunnable jm_setRunnable :types_jm_setRunnable_1 ["Any" "Runnable" ]  :jm_setRunnable_1 jm_setRunnable :jm_clearRunnable jm_clearRunnable :jm_clearRunnable_0 jm_clearRunnable})


