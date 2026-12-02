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
# package org.allbinary.layer

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./LayerManagerLoggingBase :as LayerManagerLoggingBase)

# Java class LayerManagerNoDebug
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

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "LayerManagerNoDebug" :jname "org.allbinary.layer.LayerManagerNoDebug"} jproto))
    (JR/initReceiver this LayerManagerLoggingBase/jproto LayerManagerLoggingBase/jnew_0)
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))

(set jproto (table/setproto @{:java-type "LayerManagerNoDebug" :java-interfaces [] } LayerManagerLoggingBase/jproto))


