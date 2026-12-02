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
# package org.allbinary.logic.system.security.licensing

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class LockedUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_isLocked nil)
(var jm_isLockedFeature nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "LockedUtil" :jname "org.allbinary.logic.system.security.licensing.LockedUtil"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_isLocked (fn jm_isLocked [this]
        true))
    
(set jm_isLockedFeature (fn jm_isLockedFeature [this _lockableFeatrue]
        true))

(set jproto @{:java-type "LockedUtil" :java-interfaces ["LockedUtilInterface" ] :jm_isLocked jm_isLocked :jm_isLocked_0 jm_isLocked :jm_isLockedFeature jm_isLockedFeature :types_jm_isLockedFeature_1 ["Any" "LockableFeature" ]  :jm_isLockedFeature_1 jm_isLockedFeature})


