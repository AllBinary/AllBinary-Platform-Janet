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
# package org.allbinary.graphics.form

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/canvas/Processor :as Processor)

# Java class TempHorizontalFormProcessor
(var jproto nil)
(var jnew_1 nil)
(var jm_process nil)

    
(set jnew_1 (fn jnew_1 [_scrollCurrentSelectionForm]
    (var this (JR/constructorTable @{:jclass "TempHorizontalFormProcessor" :jname "org.allbinary.graphics.form.TempHorizontalFormProcessor" :f_scrollCurrentSelectionForm nil} jproto))
    (JR/initReceiver this Processor/jproto Processor/jnew_0)
    
        (set (this :f_scrollCurrentSelectionForm) _scrollCurrentSelectionForm)
    this))
    
(set jm_process (fn jm_process [this]
        (JR/invoke (this :f_scrollCurrentSelectionForm) :jm_processTempHorizontalForm)
        (set ((this :f_scrollCurrentSelectionForm) :f_processor) (Processor/jm_getInstance))))

(set jproto (table/setproto @{:java-type "TempHorizontalFormProcessor" :java-interfaces [] :jm_process jm_process :jm_process_0 jm_process} Processor/jproto))


