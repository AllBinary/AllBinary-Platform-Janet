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
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))

# Java class LayerProcessor
(var jproto nil)
(var jnew_1 nil)
(var jm_processAt nil)
(var jm_isProcessorLayer nil)
(var jm_getLayerManager nil)
(var jm_process nil)

    
(set jnew_1 (fn jnew_1 [_layerManager]
    (var this (JR/constructorTable @{:jclass "LayerProcessor" :jname "org.allbinary.layer.LayerProcessor" :f_commonStrings nil :f_layerManager nil} jproto))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    
        (set (this :f_layerManager) _layerManager)
    this))
    
(set jm_processAt (fn jm_processAt [this _allBinaryLayerManager _layerInterface _index]
        (error (JR/newException "Exception" ((this :f_commonStrings) :f_NOT_IMPLEMENTED)))))
    
(set jm_isProcessorLayer (fn jm_isProcessorLayer [this _layerInterface]
        (error (JR/newException "Exception" ((this :f_commonStrings) :f_NOT_IMPLEMENTED)))))
    
(set jm_getLayerManager (fn jm_getLayerManager [this]
        (this :f_layerManager)))
    
(set jm_process (fn jm_process [this _allBinaryLayerManager]
        (var _layerManager (JR/invoke this :jm_getLayerManager))
        (var _size (JR/invoke _layerManager :jm_getSize))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invoke this :jm_processAt _allBinaryLayerManager (JR/invoke _layerManager :jm_getLayerAt _index) _index))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto @{:java-type "LayerProcessor" :java-interfaces ["LayerProcessorInterface" ] :jm_processAt jm_processAt :types_jm_processAt_3 ["Any" "AllBinaryLayerManager" "AllBinaryLayer" "INT" ]  :jm_processAt_3 jm_processAt :jm_isProcessorLayer jm_isProcessorLayer :types_jm_isProcessorLayer_1 ["Any" "AllBinaryLayer" ]  :jm_isProcessorLayer_1 jm_isProcessorLayer :jm_getLayerManager jm_getLayerManager :jm_getLayerManager_0 jm_getLayerManager :jm_process jm_process :types_jm_process_1 ["Any" "AllBinaryLayerManager" ]  :jm_process_1 jm_process})


