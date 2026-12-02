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
# package org.allbinary.midlet

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../org/allbinary/canvas/Processor :as Processor)
(import ../../../java/lang/System :as System)

# Java class MidletExitProcessor
(var jproto nil)
(var jnew_1 nil)
(var jm_process nil)

    
(set jnew_1 (fn jnew_1 [_midlet]
    (var this (JR/constructorTable @{:jclass "MidletExitProcessor" :jname "org.allbinary.midlet.MidletExitProcessor" :f_midlet nil} jproto))
    (JR/initReceiver this Processor/jproto Processor/jnew_0)
    
        (set (this :f_midlet) _midlet)
    this))
    
(set jm_process (fn jm_process [this]
        (System/jm_exit 0)))

(set jproto (table/setproto @{:java-type "MidletExitProcessor" :java-interfaces [] :jm_process jm_process :jm_process_0 jm_process} Processor/jproto))


