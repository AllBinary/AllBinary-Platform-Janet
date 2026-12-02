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
# package org.allbinary.game.input

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- PCGameKey/jm_getString [& args] (JR/call jfile "./PCGameKey" "jm_getString" args))
(defn- PCKeyFactory/jm_getInstance [& args] (JR/call jfile "./PCKeyFactory" "jm_getInstance" args))

# Java class PlatformKeyFactory
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getString nil)
(var jm_isSubmission nil)
(var jm_isDelete nil)
(var jm_isBackSpace nil)
(var jm_isUp nil)
(var jm_isDown nil)
(var jm_isEnter nil)
(var jm_isLeft nil)
(var jm_isRight nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "PlatformKeyFactory" :jname "org.allbinary.game.input.PlatformKeyFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jm_getString (fn jm_getString [this _keyCode]
        (PCGameKey/jm_getString _keyCode)))
    
(set jm_isSubmission (fn jm_isSubmission [this _input]
        (JR/invoke (PCKeyFactory/jm_getInstance) :jm_isSubmission _input)))
    
(set jm_isDelete (fn jm_isDelete [this _input]
        (JR/invoke (PCKeyFactory/jm_getInstance) :jm_isDelete _input)))
    
(set jm_isBackSpace (fn jm_isBackSpace [this _input]
        (JR/invoke (PCKeyFactory/jm_getInstance) :jm_isBackSpace _input)))
    
(set jm_isUp (fn jm_isUp [this _input]
        (JR/invoke (PCKeyFactory/jm_getInstance) :jm_isUp _input)))
    
(set jm_isDown (fn jm_isDown [this _input]
        (JR/invoke (PCKeyFactory/jm_getInstance) :jm_isDown _input)))
    
(set jm_isEnter (fn jm_isEnter [this _input]
        (JR/invoke (PCKeyFactory/jm_getInstance) :jm_isEnter _input)))
    
(set jm_isLeft (fn jm_isLeft [this _input]
        (JR/invoke (PCKeyFactory/jm_getInstance) :jm_isLeft _input)))
    
(set jm_isRight (fn jm_isRight [this _input]
        (JR/invoke (PCKeyFactory/jm_getInstance) :jm_isRight _input)))

(set jproto @{:java-type "PlatformKeyFactory" :java-interfaces [] :jm_getString jm_getString :jm_getString_1 jm_getString :jm_isSubmission jm_isSubmission :types_jm_isSubmission_1 ["Any" "Input" ]  :jm_isSubmission_1 jm_isSubmission :jm_isDelete jm_isDelete :types_jm_isDelete_1 ["Any" "Input" ]  :jm_isDelete_1 jm_isDelete :jm_isBackSpace jm_isBackSpace :types_jm_isBackSpace_1 ["Any" "Input" ]  :jm_isBackSpace_1 jm_isBackSpace :jm_isUp jm_isUp :types_jm_isUp_1 ["Any" "Input" ]  :jm_isUp_1 jm_isUp :jm_isDown jm_isDown :types_jm_isDown_1 ["Any" "Input" ]  :jm_isDown_1 jm_isDown :jm_isEnter jm_isEnter :types_jm_isEnter_1 ["Any" "Input" ]  :jm_isEnter_1 jm_isEnter :jm_isLeft jm_isLeft :types_jm_isLeft_1 ["Any" "Input" ]  :jm_isLeft_1 jm_isLeft :jm_isRight jm_isRight :types_jm_isRight_1 ["Any" "Input" ]  :jm_isRight_1 jm_isRight})


