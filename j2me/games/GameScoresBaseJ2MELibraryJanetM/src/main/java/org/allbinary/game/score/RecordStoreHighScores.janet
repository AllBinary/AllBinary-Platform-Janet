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
# package org.allbinary.game.score

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/io/ByteArrayInputStream :as ByteArrayInputStream)
(import ../../../../java/io/DataInputStream :as DataInputStream)
(import ../../../../java/io/EOFException :as EOFException)
(import ../../../../java/io/IOException :as IOException)
(defn- RecordComparator/jstatic_PRECEDES [& args] (JR/call jfile "../../../../javax/microedition/rms/RecordComparator" "jstatic_PRECEDES" args))
(defn- RecordComparator/jstatic_FOLLOWS [& args] (JR/call jfile "../../../../javax/microedition/rms/RecordComparator" "jstatic_FOLLOWS" args))
(defn- RecordStore/jm_openRecordStore [& args] (JR/call jfile "../../../../javax/microedition/rms/RecordStore" "jm_openRecordStore" args))
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- GameInfo/jstatic_NONE [& args] (JR/call jfile "../../../../org/allbinary/game/GameInfo" "jstatic_NONE" args))
(defn- NullRecordComparator/jstatic_NULL_RECORD_COMPARATOR [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/NullRecordComparator" "jstatic_NULL_RECORD_COMPARATOR" args))
(defn- NullRecordFilter/jstatic_NULL_RECORD_FILTER [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/NullRecordFilter" "jstatic_NULL_RECORD_FILTER" args))
(defn- NullRecordStore/jstatic_NULL_RECORD_STORE [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/NullRecordStore" "jstatic_NULL_RECORD_STORE" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- PlatformRecordIdUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/persistance/PlatformRecordIdUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ./HighScores :as HighScores)
(defn- HighScore/jnew_4 [& args] (JR/call jfile "./HighScore" "jnew_4" args))

# Java class RecordStoreHighScores
(var jproto nil)
(var jcell_hashTable :jnone)
(var jstatic_hashTable nil)
(var jsetstatic_hashTable nil)
(var jnew_6 nil)
(var jm_getInstance nil)
(var jm_getRecordId nil)
(var jm_addHighScore nil)
(var jm_removeLowestHighScore nil)
(var jm_load nil)
(var jm_isTooManyHighScores nil)
(var jm_isBestScore nil)
(var jm_toString nil)

(set jstatic_hashTable (fn jstatic_hashTable []
  (when (= jcell_hashTable :jnone) (set jcell_hashTable (JR/invoke (StdUtil/jm_getInstance) :jm_createHashtable)))
  jcell_hashTable))
(set jsetstatic_hashTable (fn jsetstatic_hashTable [value] (set jcell_hashTable value)))

    
(set jnew_6 (fn jnew_6 [_abeClientInformation _gameInfo _name _heading _columnTwoHeading _recordComparatorInterface]
    (var this (JR/constructorTable @{:jclass "RecordStoreHighScores" :jname "org.allbinary.game.score.RecordStoreHighScores" :f_logUtil nil :f_commonStrings nil :f_platformRecordIdUtil nil :f_tsUtil nil :f_RECORD_ID nil :f_MAXHIGHSCORES 0 :f_gameInfo nil :f_abeClientInformation nil :f_recordComparatorInterface nil} jproto))
        (JR/initReceiver this HighScores/jproto HighScores/jnew_3 _name _heading _columnTwoHeading)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_platformRecordIdUtil (PlatformRecordIdUtil/jm_getInstance))
    (put this :f_tsUtil (TsUtil/jm_getInstance))
    (put this :f_RECORD_ID "_HS")
    (put this :f_MAXHIGHSCORES 100)
    
    
    
        (set (this :f_abeClientInformation) _abeClientInformation)
        (set (this :f_gameInfo) _gameInfo)
        (set (this :f_recordComparatorInterface) _recordComparatorInterface)
        (JR/invoke this :jm_load)
    this))
    
(set jm_getInstance (fn jm_getInstance [_abeClientInformation _gameInfo _highScoreName _heading _columnTwoHeading _recordComparatorInterface]
        (var _highScoresCanBeNull (JR/invoke (jstatic_hashTable) :jm_get _highScoreName))
        (if (nil? _highScoresCanBeNull)
            (do
            (var _highScores (jnew_6 _abeClientInformation _gameInfo _highScoreName _heading _columnTwoHeading _recordComparatorInterface))
            (JR/invoke (jstatic_hashTable) :jm_put (JR/invoke _highScores :jm_getName) _highScores)
            (break _highScores)))
        (break _highScoresCanBeNull)))
    
(set jm_getRecordId (fn jm_getRecordId [this _abeClientInformation]
        (JR/invoke (this :f_platformRecordIdUtil) :jm_getRecordId _abeClientInformation (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((CommonSeps/jm_getInstance) :f_UNDERSCORE)) :jm_append (JR/invoke this :jm_getName)) :jm_append (this :f_RECORD_ID)) :jm_toString))))
    
(set jm_addHighScore (fn jm_addHighScore [this _newHighScore]
        (var _recordStore (NullRecordStore/jstatic_NULL_RECORD_STORE))
        (defer (do
            (try
                (do
                (if (not (nil? _recordStore))
                    (do
                    (PreLogUtil/jm_put "Closing RecordStore" this ((this :f_commonStrings) :f_ADD))
                    (JR/invoke _recordStore :jm_closeRecordStore))))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_ADD) _e)))))
            (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Adding HighScore: ") :jm_appendlong (JR/invoke _newHighScore :jm_getScore)) :jm_toString) this ((this :f_commonStrings) :f_ADD))
            (if (JR/invoke this :jm_isTooManyHighScores)
                (do
                (JR/invoke (this :f_logUtil) :jm_putF "Removing Lowest Score" this ((this :f_commonStrings) :f_ADD))
                (JR/invoke this :jm_removeLowestHighScore)))
            (set _recordStore (RecordStore/jm_openRecordStore (JR/invoke this :jm_getRecordId (this :f_abeClientInformation)) true))
            (var _highScoreBytes (JR/invoke _newHighScore :jm_getAsBytes))
            (var _recordId (JR/invoke _recordStore :jm_addRecord _highScoreBytes 0 (length _highScoreBytes)))
            (JR/invoke this :jm_load))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_ADD) _e)))))))
    
(set jm_removeLowestHighScore (fn jm_removeLowestHighScore [this]
        (var _recordStore (NullRecordStore/jstatic_NULL_RECORD_STORE))
        (defer (do
            (try
                (do
                (if (not (nil? _recordStore))
                    (do
                    (PreLogUtil/jm_put "Closing RecordStore" this "removeLowestHighScore")
                    (JR/invoke _recordStore :jm_closeRecordStore))))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "removeLowestHighScore" _e)))))
            (try
            (do
            (set _recordStore (RecordStore/jm_openRecordStore (JR/invoke this :jm_getRecordId (this :f_abeClientInformation)) true))
            (var _recordEnum (JR/invoke _recordStore :jm_enumerateRecords (NullRecordFilter/jstatic_NULL_RECORD_FILTER) (NullRecordComparator/jstatic_NULL_RECORD_COMPARATOR) true))
            (var _scoreComparator (this :f_recordComparatorInterface))
            (var _bestHighScore (HighScore/jnew_4 (JR/i32 (- 1)) "none" (GameInfo/jstatic_NONE) (JR/invoke _scoreComparator :jm_getBestScore)))
            (var _recordAsBytes nil)
            (var _byteArrayInputStream nil)
            (var _inputStream nil)
            (do
                (while (JR/invoke _recordEnum :jm_hasNextElement)
                    (do
                (var _id (JR/invoke _recordEnum :jm_nextRecordId))
                (set _recordAsBytes (JR/invoke (this :f_tsUtil) :jm_getRecord _recordStore _id))
                (if (not (nil? _recordAsBytes))
                    (do
                    (set _byteArrayInputStream (ByteArrayInputStream/jnew_1 _recordAsBytes))
                    (set _inputStream (DataInputStream/jnew_1 _byteArrayInputStream))
                    (var _name (JR/invoke _inputStream :jm_readUTF))
                    (var _nextScore (JR/invoke _inputStream :jm_readLong))
                    (var _nextCurrentHighScore (HighScore/jnew_4 _id _name (GameInfo/jstatic_NONE) _nextScore))
                    (if (= (JR/invoke (this :f_recordComparatorInterface) :jm_compare (JR/invoke _nextCurrentHighScore :jm_getAsBytes) (JR/invoke _bestHighScore :jm_getAsBytes)) (RecordComparator/jstatic_FOLLOWS))
                        (do
                        (set _bestHighScore _nextCurrentHighScore))))))))
            (if (not= (JR/invoke _bestHighScore :jm_getId) (JR/i32 (- 1)))
                (do
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Removing Lowest HighScore: ") :jm_appendlong (JR/invoke _bestHighScore :jm_getScore)) :jm_toString) this ((this :f_commonStrings) :f_LOAD))
                (JR/invoke _recordStore :jm_deleteRecord (JR/invoke _bestHighScore :jm_getId)))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this "removeLowestHighScore" _e)))))))
    
(set jm_load (fn jm_load [this]
        (var _recordStore (NullRecordStore/jstatic_NULL_RECORD_STORE))
        (defer (do
            (try
                (do
                (if (not (nil? _recordStore))
                    (do
                    (PreLogUtil/jm_put "Closing RecordStore" this ((this :f_commonStrings) :f_LOAD))
                    (JR/invoke _recordStore :jm_closeRecordStore))))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_LOAD) _e)))))
            (try
            (do
            (set _recordStore (RecordStore/jm_openRecordStore (JR/invoke this :jm_getRecordId (this :f_abeClientInformation)) true))
            (JR/invoke this :jm_setList (BasicArrayListD/jnew_0))
            (var _recordEnum (JR/invoke _recordStore :jm_enumerateRecords (NullRecordFilter/jstatic_NULL_RECORD_FILTER) (NullRecordComparator/jstatic_NULL_RECORD_COMPARATOR) true))
            (var _recordAsBytes nil)
            (var _byteArrayInputStream nil)
            (var _inputStream nil)
            (do
                (while (JR/invoke _recordEnum :jm_hasNextElement)
                    (do
                (var _id (JR/invoke _recordEnum :jm_nextRecordId))
                (set _recordAsBytes (JR/invoke (this :f_tsUtil) :jm_getRecord _recordStore _id))
                (if (not (nil? _recordAsBytes))
                    (do
                    (set _byteArrayInputStream (ByteArrayInputStream/jnew_1 _recordAsBytes))
                    (set _inputStream (DataInputStream/jnew_1 _byteArrayInputStream))
                    (try
                        (do
                        (var _name (JR/invoke _inputStream :jm_readUTF))
                        (var _score (JR/invoke _inputStream :jm_readLong))
                        (var _newHighScore (HighScore/jnew_4 _id _name (GameInfo/jstatic_NONE) _score))
                        (var _list (JR/invoke this :jm_getList))
                        (var _size (JR/invoke _list :jm_size))
                        (var _lastIndex _size)
                        (do
                            (var _index 0)
                            (var jbreak false)
                            (while (and (not jbreak) (< _index _size))
                                (label jcontinue
                            (var _highScore ((_list :f_objectArray) _index))
                            (if (= (JR/invoke (this :f_recordComparatorInterface) :jm_compare (JR/invoke _newHighScore :jm_getAsBytes) (JR/invoke _highScore :jm_getAsBytes)) (RecordComparator/jstatic_PRECEDES))
                                (do
                                (set _lastIndex _index)
                                (do (set jbreak true) (return jcontinue)))))
                                (unless jbreak (set _index (JR/i32 (+ _index 1))))))
                        (JR/invoke _list :jm_addAt _lastIndex _newHighScore))
                        ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                        (JR/invoke (this :f_logUtil) :jm_put "EOF" this ((this :f_commonStrings) :f_LOAD) _e)
                        (error _e))))))))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put "No High Scores" this ((this :f_commonStrings) :f_LOAD) _e)))))))
    
(set jm_isTooManyHighScores (fn jm_isTooManyHighScores [this]
        (if (and (not (nil? (JR/invoke this :jm_getList))) (< (JR/invoke (JR/invoke this :jm_getList) :jm_size) (this :f_MAXHIGHSCORES)))
            (do
            (break false))
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "HighScores RecordStore Max Reached: ") :jm_appendint (this :f_MAXHIGHSCORES)) :jm_toString) this "isTooManyHighScores")
            (break true)))))
    
(set jm_isBestScore (fn jm_isBestScore [this _newHighScore]
    (label jreturn
        (try
            (do
            (if (not (JR/invoke this :jm_isTooManyHighScores))
                (do
                (JR/invoke (this :f_logUtil) :jm_putF "Slot Available for a High Score" this "isBestScore")
                (return jreturn true))
                (do
                (var _list (JR/invoke this :jm_getList))
                (var _size (JR/invoke _list :jm_size))
                (do
                    (var _index 0)
                    (while (< _index _size)
                        (do
                    (var _highScore ((_list :f_objectArray) _index))
                    (if (= (JR/invoke (this :f_recordComparatorInterface) :jm_compare (JR/invoke _newHighScore :jm_getAsBytes) (JR/invoke _highScore :jm_getAsBytes)) (RecordComparator/jstatic_FOLLOWS))
                        (do
                        (JR/invoke (this :f_logUtil) :jm_putF "Obtained a High Score" this "isBestScore")
                        (return jreturn true))))
                        (do (set _index (JR/i32 (+ _index 1))))))))
            (JR/invoke (this :f_logUtil) :jm_putF "Not a High Score" this "isBestScore")
            (return jreturn false))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_ADD) _e)
            (error _e)))))))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (JR/invokeFrom HighScores/jproto this :jm_toString))
        (var _list (JR/invoke this :jm_getList))
        (var _size (JR/invoke _list :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (var _highScore ((_list :f_objectArray) _index))
            (JR/invoke _stringBuffer :jm_append (JR/invoke _highScore :jm_getScoreString))
            (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_COMMA_SEP)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto (table/setproto @{:java-type "RecordStoreHighScores" :java-interfaces [] :jm_getRecordId jm_getRecordId :types_jm_getRecordId_1 ["Any" "AbeClientInformationInterface" ]  :jm_getRecordId_1 jm_getRecordId :jm_addHighScore jm_addHighScore :types_jm_addHighScore_1 ["Any" "HighScore" ]  :jm_addHighScore_1 jm_addHighScore :jm_removeLowestHighScore jm_removeLowestHighScore :jm_removeLowestHighScore_0 jm_removeLowestHighScore :jm_load jm_load :jm_load_0 jm_load :jm_isTooManyHighScores jm_isTooManyHighScores :jm_isTooManyHighScores_0 jm_isTooManyHighScores :jm_isBestScore jm_isBestScore :types_jm_isBestScore_1 ["Any" "HighScore" ]  :jm_isBestScore_1 jm_isBestScore :jm_toString jm_toString :jm_toString_0 jm_toString} HighScores/jproto))


