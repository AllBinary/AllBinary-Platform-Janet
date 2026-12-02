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
# package org.allbinary.input.motion.button

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/InputFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- TouchButtonInput/jnew_2 [& args] (JR/call jfile "./TouchButtonInput" "jnew_2" args))

# Java class BasicTouchInputFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_init nil)
(var jm_updateAll nil)
(var jm_updateAllFromList nil)
(var jm_getList nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "BasicTouchInputFactory" :jname "org.allbinary.input.motion.button.BasicTouchInputFactory" :f_logUtil nil :f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY nil :f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY nil :f_SPECIAL_BUTTON_SIX nil :f_SPECIAL_BUTTON_FIVE nil :f_SPECIAL_BUTTON_FOUR nil :f_SPECIAL_BUTTON_THREE nil :f_SPECIAL_BUTTON_TWO nil :f_SPECIAL_BUTTON_ONE nil :f_UP nil :f_LEFT nil :f_RIGHT nil :f_DOWN nil :f_NONE nil :f_initialized false :f_list nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    
    
    
    
    
    
    
    
    
    
    
    (put this :f_initialized false)
    (put this :f_list (BasicArrayListD/jnew_0))
        (var _MAX ((InputFactory/jm_getInstance) :f_MAX))
        (set (this :f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 41)) "Button 7 - Testing Only May Cross Over Key Values"))
        (set (this :f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 42)) "Button 8 - Testing Only May Cross Over Key Values"))
        (set (this :f_SPECIAL_BUTTON_SIX) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 30)) "Button 6"))
        (set (this :f_SPECIAL_BUTTON_FIVE) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 31)) "Button 5"))
        (set (this :f_SPECIAL_BUTTON_FOUR) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 32)) "Button 4"))
        (set (this :f_SPECIAL_BUTTON_THREE) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 33)) "Button 3"))
        (set (this :f_SPECIAL_BUTTON_TWO) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 34)) "Button 2"))
        (set (this :f_SPECIAL_BUTTON_ONE) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 35)) "Button 1"))
        (set (this :f_UP) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 36)) "Up Button"))
        (set (this :f_LEFT) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 37)) "Left Button"))
        (set (this :f_RIGHT) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 38)) "Right Button"))
        (set (this :f_DOWN) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 39)) "Down Button"))
        (set (this :f_NONE) (TouchButtonInput/jnew_2 (JR/i32 (- _MAX 40)) "No Button"))
    this))
    
(set jm_init (fn jm_init [this _inputToGameKeyMapping]
        (if (not (this :f_initialized))
            (do
            (set (this :f_initialized) true)
            (JR/invoke (this :f_list) :jm_add (this :f_UP))
            (JR/invoke (this :f_list) :jm_add (this :f_LEFT))
            (JR/invoke (this :f_list) :jm_add (this :f_RIGHT))
            (JR/invoke (this :f_list) :jm_add (this :f_DOWN))
            (JR/invoke (this :f_list) :jm_add (this :f_SPECIAL_BUTTON_TWO))
            (JR/invoke (this :f_list) :jm_add (this :f_SPECIAL_BUTTON_FOUR))
            (JR/invoke (this :f_list) :jm_add (this :f_SPECIAL_BUTTON_THREE))
            (JR/invoke (this :f_list) :jm_add (this :f_SPECIAL_BUTTON_ONE))
            (JR/invoke (this :f_list) :jm_add (this :f_SPECIAL_BUTTON_FIVE))
            (JR/invoke (this :f_list) :jm_add (this :f_SPECIAL_BUTTON_SIX))
            (JR/invoke (this :f_list) :jm_add (this :f_SPECIAL_BUTTON_SIX))
            (JR/invoke (this :f_list) :jm_add (this :f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY))
            (JR/invoke (this :f_list) :jm_add (this :f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY))
            (JR/invoke this :jm_updateAllFromList (this :f_list) _inputToGameKeyMapping)))))
    
(set jm_updateAll (fn jm_updateAll [this _inputToGameKeyMapping]
        (JR/invoke this :jm_updateAllFromList (this :f_list) _inputToGameKeyMapping)))
    
(set jm_updateAllFromList (fn jm_updateAllFromList [this _list _inputToGameKeyMapping]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((CommonLabels/jm_getInstance) :f_START_LABEL)) :jm_appendint (JR/invoke _list :jm_size)) :jm_toString) this "updateAll")
        (var _touchButtonInput nil)
        (do
            (var _index (JR/i32 (- (JR/invoke _list :jm_size) 1)))
            (while (>= _index 0)
                (do
            (set _touchButtonInput ((_list :f_objectArray) _index))
            (JR/invoke _touchButtonInput :jm_update _inputToGameKeyMapping))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_getList (fn jm_getList [this]
        (this :f_list)))

(set jproto @{:java-type "BasicTouchInputFactory" :java-interfaces [] :jm_init jm_init :types_jm_init_1 ["Any" "InputToGameKeyMapping" ]  :jm_init_1 jm_init :jm_updateAll jm_updateAll :types_jm_updateAll_1 ["Any" "InputToGameKeyMapping" ]  :jm_updateAll_1 jm_updateAll :jm_updateAllFromList jm_updateAllFromList :types_jm_updateAllFromList_2 ["Any" "BasicArrayList" "InputToGameKeyMapping" ]  :jm_updateAllFromList_2 jm_updateAllFromList :jm_getList jm_getList :jm_getList_0 jm_getList})


