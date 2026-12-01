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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../org/allbinary/game/input/RTSLayerFormFactory :as RTSLayerFormFactory)
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- ScrollSelectionForm/jm_getNullScrollSelectionForm [& args] (JR/call jfile "../../../../org/allbinary/graphics/form/ScrollSelectionForm" "jm_getNullScrollSelectionForm" args))
(defn- RTSScrollSelectionFormFactory/jm_getInstance [& args] (JR/call jfile "./RTSScrollSelectionFormFactory" "jm_getInstance" args))

# Java class AdvancedRTSLayerFormFactory
(var jproto nil)
(var jnew_2 nil)
(var jm_getInstance nil)

    
(set jnew_2 (fn jnew_2 [_label _itemArrayFactoryInterface]
    (var this (table/setproto @{:jclass "AdvancedRTSLayerFormFactory" :f_logUtil nil :f_scrollSelectionForm nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    (JR/superInit this (RTSLayerFormFactory/jnew_0))
        (var _scrollSelectionForm (ScrollSelectionForm/jm_getNullScrollSelectionForm))
        (try
            (do
            (var _items (:jm_getItems _itemArrayFactoryInterface))
            (set _scrollSelectionForm (RTSScrollSelectionFormFactory/jm_getInstance _label _items)))
            ([_e] (do
            (var _commonStrings (CommonStrings/jm_getInstance))
            (:jm_put (this :f_logUtil) (_commonStrings :f_EXCEPTION) this (_commonStrings :f_CONSTRUCTOR) _e))))
        (set (this :f_scrollSelectionForm) _scrollSelectionForm)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _rtsLayer]
    (label jreturn
        (return jreturn (this :f_scrollSelectionForm)))))

(set jproto (table/setproto @{:jm_getInstance jm_getInstance} RTSLayerFormFactory/jproto))


