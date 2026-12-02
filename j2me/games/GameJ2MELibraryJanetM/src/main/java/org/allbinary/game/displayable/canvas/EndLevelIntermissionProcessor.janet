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
# package org.allbinary.game.displayable.canvas

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/canvas/Processor :as Processor)

# Java class EndLevelIntermissionProcessor
(var jproto nil)
(var jnew_1 nil)
(var jm_process nil)

    
(set jnew_1 (fn jnew_1 [_gameCanvas]
    (var this (JR/constructorTable @{:jclass "EndLevelIntermissionProcessor" :jname "org.allbinary.game.displayable.canvas.EndLevelIntermissionProcessor" :f_gameCanvas nil} jproto))
    (JR/initReceiver this Processor/jproto Processor/jnew_0)
    
        (set (this :f_gameCanvas) _gameCanvas)
    this))
    
(set jm_process (fn jm_process [this]
        (JR/invoke (this :f_gameCanvas) :jm_processEndLevelIntermissionGameState)))

(set jproto (table/setproto @{:java-type "EndLevelIntermissionProcessor" :java-interfaces [] :jm_process jm_process :jm_process_0 jm_process} Processor/jproto))


