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
# package org.allbinary.android.input.motion

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AnalogLocationInputFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/analog/AnalogLocationInputFactory" "jm_getInstance" args))
(import ./AnalogControllerVisitor :as AnalogControllerVisitor)

# Java class AllAnalogControllerVisitor
(var jproto nil)
(var jnew_0 nil)
(var jm_process nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AllAnalogControllerVisitor" :jname "org.allbinary.android.input.motion.AllAnalogControllerVisitor"} jproto))
    (JR/initReceiver this AnalogControllerVisitor/jproto AnalogControllerVisitor/jnew_0)
    this))

    
(set jm_process (fn jm_process [this _allbinaryLayerManager _analogLocationInputProcessor]
        (var _analogLocationInputList (JR/invoke (AnalogLocationInputFactory/jm_getInstance) :jm_getList))
        (var _analogLocationInput nil)
        (do
            (var _index (JR/i32 (- (JR/invoke _analogLocationInputList :jm_size) 1)))
            (while (>= _index 0)
                (do
            (set _analogLocationInput (JR/invoke _analogLocationInputList :jm_get _index))
            (JR/invoke _analogLocationInputProcessor :jm_process _allbinaryLayerManager _analogLocationInput))
                (do (set _index (JR/i32 (- _index 1))))))))

(set jproto (table/setproto @{:java-type "AllAnalogControllerVisitor" :java-interfaces [] :jm_process jm_process :types_jm_process_2 ["Any" "AllBinaryLayerManager" "AnalogLocationInputProcessor" ]  :jm_process_2 jm_process} AnalogControllerVisitor/jproto))


