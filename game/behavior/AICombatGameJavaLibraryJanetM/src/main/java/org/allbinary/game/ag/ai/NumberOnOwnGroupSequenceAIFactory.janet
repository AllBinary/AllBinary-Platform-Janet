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
# package org.allbinary.game.ag.ai

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../../java/lang/Integer :as Integer)
(defn- NumberInSameGroupSequence/jm_getInstance [& args] (JR/call jfile "./NumberInSameGroupSequence" "jm_getInstance" args))
(defn- NumberOnOwnGroupSequenceAI/jnew_4 [& args] (JR/call jfile "./NumberOnOwnGroupSequenceAI" "jnew_4" args))

# Java class NumberOnOwnGroupSequenceAIFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NumberOnOwnGroupSequenceAIFactory" :jname "org.allbinary.game.ag.ai.NumberOnOwnGroupSequenceAIFactory" :f_logUtil nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    this))

    
(set jm_getInstance (fn jm_getInstance [this _hashtable _artificialIntelligenceInterface _ownerLayerInterface _gameInput]
        (var _integerArray ((NumberInSameGroupSequence/jm_getInstance) :f_NUMBER_ON_SAME_TEAM_SEQUENCE))
        (var _list (BasicArrayListD/jnew_0))
        (do
            (var _index 0)
            (var jbreak false)
            (while (and (not jbreak) (< _index (length _integerArray)))
                (label jcontinue
            (var _integerCanBeNull (JR/invoke _hashtable :jm_get (_integerArray _index)))
            (if (nil? _integerCanBeNull)
                (do
                (do (set jbreak true) (return jcontinue))))
            (JR/invoke _list :jm_add _integerCanBeNull))
                (unless jbreak (set _index (JR/i32 (+ _index 1))))))
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "Total AI Properties: ")
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke _list :jm_size))
        (JR/invoke _stringBuffer :jm_append " == Total AI: ")
        (JR/invoke _stringBuffer :jm_appendint (length _artificialIntelligenceInterface))
        (JR/invoke _stringBuffer :jm_append " + 1")
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this (_commonStrings :f_GET_INSTANCE))
        (if (> (JR/i32 (- (length _artificialIntelligenceInterface) 1)) (JR/invoke _list :jm_size))
            (do
            (error (JR/newException "Exception" "Not enough AI properties."))))
        (if (< (JR/i32 (- (length _artificialIntelligenceInterface) 1)) (JR/invoke _list :jm_size))
            (do
            (error (JR/newException "Exception" "Too Many AI properties."))))
        (var _numberOnSameTeam (array/new-filled (JR/invoke _list :jm_size) nil))
        (do
            (var _index 0)
            (while (< _index (length _numberOnSameTeam))
                (do
            (set (_numberOnSameTeam _index) ((_list :f_objectArray) _index)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (NumberOnOwnGroupSequenceAI/jnew_4 _numberOnSameTeam _artificialIntelligenceInterface _ownerLayerInterface _gameInput)))

(set jproto @{:java-type "NumberOnOwnGroupSequenceAIFactory" :java-interfaces [] :jm_getInstance jm_getInstance :types_jm_getInstance_4 ["Any" "ABHashtable" "[ArtificialIntelligenceInterface" "AllBinaryLayer" "GameInput" ]  :jm_getInstance_4 jm_getInstance})


