# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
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
# package org.allbinary.input.motion.button

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- TouchButtonDowngradeResource/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/resource/TouchButtonDowngradeResource" "jm_getInstance" args))
(defn- TouchButtonUpgradeResource/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/resource/TouchButtonUpgradeResource" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- BasicArrayListUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CellPositionFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/CellPositionFactory" "jm_getInstance" args))
(import ./BaseTouchInput :as BaseTouchInput)
(defn- TouchButtonLocationHelper/jnew_0 [& args] (JR/call jfile "./TouchButtonLocationHelper" "jnew_0" args))
(defn- BasicTouchButtonCellPositionFactory/jnew_0 [& args] (JR/call jfile "./BasicTouchButtonCellPositionFactory" "jnew_0" args))
(defn- CommonButtons/jm_getInstance [& args] (JR/call jfile "./CommonButtons" "jm_getInstance" args))
(defn- TouchButton/jm_createButton [& args] (JR/call jfile "./TouchButton" "jm_createButton" args))
(defn- BasicTouchInputFactory/jm_getInstance [& args] (JR/call jfile "./BasicTouchInputFactory" "jm_getInstance" args))

# Java class UpgradeDowngradeTouchButtonsBuilder
(var jproto nil)
(var jnew_0 nil)
(var jm_getList nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "UpgradeDowngradeTouchButtonsBuilder" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (JR/superInit this (BaseTouchInput/jnew_0))
    this))

    
(set jm_getList (fn jm_getList [this]
    (label jreturn
        (try
            (do
            (:jm_putF (this :f_logUtil) ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
            (var _list (BasicArrayListD/jnew_0))
            (var _touchButtonLocationHelper (TouchButtonLocationHelper/jnew_0))
            (var _cellPositionFactory (CellPositionFactory/jm_getInstance))
            (var _basicTouchButtonCellPositionFactory (BasicTouchButtonCellPositionFactory/jnew_0))
            (if (and (not= (_basicTouchButtonCellPositionFactory :f_SECOND_FROM_TOP_LEFT) (_cellPositionFactory :f_NONE)) (not= (_basicTouchButtonCellPositionFactory :f_SECOND_FROM_TOP_RIGHT) (_cellPositionFactory :f_NONE)))
                (do
                (var _commonButtons (CommonButtons/jm_getInstance))
                (var _UP (TouchButton/jm_createButton ((BasicTouchInputFactory/jm_getInstance) :f_SPECIAL_BUTTON_TWO) (TouchButtonUpgradeResource/jm_getInstance) (_commonButtons :f_NORMAL_BUTTON) (_basicTouchButtonCellPositionFactory :f_SECOND_FROM_TOP_LEFT) (:jm_getColumnsRemainderHalf _touchButtonLocationHelper) (:jm_getRowsRemainderHalf _touchButtonLocationHelper)))
                (var _DOWN (TouchButton/jm_createButton ((BasicTouchInputFactory/jm_getInstance) :f_SPECIAL_BUTTON_ONE) (TouchButtonDowngradeResource/jm_getInstance) (_commonButtons :f_NORMAL_BUTTON) (_basicTouchButtonCellPositionFactory :f_SECOND_FROM_TOP_RIGHT) (:jm_getColumnsRemainderHalf _touchButtonLocationHelper) (:jm_getRowsRemainderHalf _touchButtonLocationHelper)))
                (:jm_add _list _UP)
                (:jm_add _list _DOWN)))
            (return jreturn _list))
            ([_e] (do
            (:jm_put (this :f_logUtil) ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e)
            (return jreturn (:jm_getImmutableInstance (BasicArrayListUtil/jm_getInstance)))))))))

(set jproto (table/setproto @{:jm_getList jm_getList} BaseTouchInput/jproto))


