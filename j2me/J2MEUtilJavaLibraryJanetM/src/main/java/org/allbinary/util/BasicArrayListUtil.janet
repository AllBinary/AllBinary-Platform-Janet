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
# package org.allbinary.util

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- MyRandomFactory/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/game/rand/MyRandomFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonPhoneStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonPhoneStrings" "jm_getInstance" args))
(import ../../../java/lang/System :as System)
(defn- ImmutableBasicArrayList/jnew_2 [& args] (JR/call jfile "./ImmutableBasicArrayList" "jnew_2" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "./BasicArrayListD" "jnew_0" args))

# Java class BasicArrayListUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_getRandom nil)
(var jm_getRandomIndex nil)
(var jm_reverse nil)
(var jm_log nil)
(var jm_getImmutableInstance nil)
(var jm_main nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "BasicArrayListUtil" :jname "org.allbinary.util.BasicArrayListUtil" :f_NULL_ARRAY_OF_ARRAY nil :f_myRandomFactory nil :f_immutableInstance nil} jproto))
    (put this :f_NULL_ARRAY_OF_ARRAY (seq [jindex1 :range [0 0]] (array/new-filled 0 nil)))
    (put this :f_myRandomFactory (MyRandomFactory/jm_getInstance))
    (put this :f_immutableInstance (ImmutableBasicArrayList/jnew_2 "Immutable" 0))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_getRandom (fn jm_getRandom [this _list]
        (var _i_random (JR/invoke this :jm_getRandomIndex _list))
        ((_list :f_objectArray) _i_random)))
    
(set jm_getRandomIndex (fn jm_getRandomIndex [this _list]
        (JR/invoke (this :f_myRandomFactory) :jm_getAbsoluteNextInt (JR/invoke _list :jm_size))))
    
(set jm_reverse (fn jm_reverse [this _list]
        (var _lastMinusOneIndex (JR/i32 (- (JR/invoke _list :jm_size) 2)))
        (var _temp nil)
        (var _size (JR/idiv _lastMinusOneIndex 2))
        (var _secondSwapIndex 0)
        (do
            (var _index 0)
            (while (<= _index _size)
                (do
            (set _secondSwapIndex (JR/i32 (- _lastMinusOneIndex _index)))
            (set _temp (JR/invoke _list :jm_removeAt _index))
            (JR/invoke _list :jm_addAt _index (JR/invoke _list :jm_removeAt _secondSwapIndex))
            (JR/invoke _list :jm_addAt (JR/i32 (+ _secondSwapIndex 1)) _temp))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_log (fn jm_log [this _list]
        (var _S_LABEL " s: ")
        (var _size (JR/invoke _list :jm_size))
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append ((CommonLabels/jm_getInstance) :f_TOTAL_LABEL))
        (JR/invoke _stringBuffer :jm_appendint _size)
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (var _usedList ((_list :f_objectArray) _index))
            (JR/invoke _stringBuffer :jm_append _S_LABEL)
            (JR/invoke _stringBuffer :jm_appendint (JR/invoke _usedList :jm_size)))
                (do (set _index (JR/i32 (- _index 1))))))
        (JR/invoke _stringBuffer :jm_toString)))
    
(set jm_getImmutableInstance (fn jm_getImmutableInstance [this]
        (this :f_immutableInstance)))
    
(set jm_main (fn jm_main [_args]
        (var _commonPhoneStrings (CommonPhoneStrings/jm_getInstance))
        (var _list (BasicArrayListD/jnew_0))
        (JR/invoke _list :jm_add (_commonPhoneStrings :f_ONE))
        (JR/invoke _list :jm_add (_commonPhoneStrings :f_TWO))
        (JR/invoke _list :jm_add (_commonPhoneStrings :f_THREE))
        (JR/invoke _list :jm_add (_commonPhoneStrings :f_FOUR))
        (JR/invoke _list :jm_add (_commonPhoneStrings :f_FIVE))
        (JR/invoke _list :jm_add (_commonPhoneStrings :f_SIX))
        (JR/invoke _list :jm_add (_commonPhoneStrings :f_SEVEN))
        (JR/invoke _list :jm_add (_commonPhoneStrings :f_EIGHT))
        (JR/invoke _list :jm_add (_commonPhoneStrings :f_NINE))
        (JR/invoke (jm_getInstance) :jm_reverse _list)
        (print (JR/invoke _list :jm_toString))))

(set jproto @{:java-type "BasicArrayListUtil" :java-interfaces [] :jm_getRandom jm_getRandom :types_jm_getRandom_1 ["Any" "BasicArrayList" ]  :jm_getRandom_1 jm_getRandom :jm_getRandomIndex jm_getRandomIndex :types_jm_getRandomIndex_1 ["Any" "BasicArrayList" ]  :jm_getRandomIndex_1 jm_getRandomIndex :jm_reverse jm_reverse :types_jm_reverse_1 ["Any" "BasicArrayList" ]  :jm_reverse_1 jm_reverse :jm_log jm_log :types_jm_log_1 ["Any" "BasicArrayList" ]  :jm_log_1 jm_log :jm_getImmutableInstance jm_getImmutableInstance :jm_getImmutableInstance_0 jm_getImmutableInstance})


