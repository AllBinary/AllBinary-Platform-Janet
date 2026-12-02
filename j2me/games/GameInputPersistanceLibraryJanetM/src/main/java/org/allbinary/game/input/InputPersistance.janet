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
(import ../../../../java/io/ByteArrayInputStream :as ByteArrayInputStream)
(import ../../../../java/io/ByteArrayOutputStream :as ByteArrayOutputStream)
(import ../../../../java/io/DataInputStream :as DataInputStream)
(import ../../../../java/io/DataOutputStream :as DataOutputStream)
(defn- RecordStore/jm_openRecordStore [& args] (JR/call jfile "../../../../javax/microedition/rms/RecordStore" "jm_openRecordStore" args))
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(import ../../../../org/allbinary/game/configuration/persistance/BasicPersitance :as BasicPersitance)
(defn- NullRecordComparator/jstatic_NULL_RECORD_COMPARATOR [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/NullRecordComparator" "jstatic_NULL_RECORD_COMPARATOR" args))
(defn- NullRecordFilter/jstatic_NULL_RECORD_FILTER [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/NullRecordFilter" "jstatic_NULL_RECORD_FILTER" args))
(defn- NullRecordStore/jstatic_NULL_RECORD_STORE [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/persistance/NullRecordStore" "jstatic_NULL_RECORD_STORE" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- HashtableUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/util/HashtableUtil" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- GameKeyMappingFactory/jm_getInstance [& args] (JR/call jfile "./GameKeyMappingFactory" "jm_getInstance" args))
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "./InputFactory" "jm_getInstance" args))

#GameInputPersistanceLibrary
# Java class InputPersistance
(var jproto nil)
(var jnew_1 nil)
(var jm_loadAll nil)
(var jm_save nil)

    
(set jnew_1 (fn jnew_1 [_name]
    (var this (JR/constructorTable @{:jclass "InputPersistance" :jname "org.allbinary.game.input.InputPersistance" :f_tsUtil nil :f_hashtableUtil nil} jproto))
        (JR/initReceiver this BasicPersitance/jproto BasicPersitance/jnew_1 _name)
    (put this :f_tsUtil (TsUtil/jm_getInstance))
    (put this :f_hashtableUtil (HashtableUtil/jm_getInstance))
    this))
    
(set jm_loadAll (fn jm_loadAll [this _abeClientInformation]
        (var _recordStore (NullRecordStore/jstatic_NULL_RECORD_STORE))
        (defer (do
            (if (not (nil? _recordStore))
                (do
                (PreLogUtil/jm_put ((this :f_persistanceStrings) :f_CLOSING_RECORDSTORE) this ((this :f_persistanceStrings) :f_LOAD_ALL))
                (JR/invoke _recordStore :jm_closeRecordStore))))
            (try
            (do
            (set _recordStore (RecordStore/jm_openRecordStore (JR/invoke this :jm_getRecordId _abeClientInformation) true))
            (var _recordEnum (JR/invoke _recordStore :jm_enumerateRecords (NullRecordFilter/jstatic_NULL_RECORD_FILTER) (NullRecordComparator/jstatic_NULL_RECORD_COMPARATOR) true))
            (var _gameActionInputId 0)
            (var _inputId 0)
            (var _gameActionInput nil)
            (var _input nil)
            (var _hashtable nil)
            (var _gameKeyFactory (GameKeyMappingFactory/jm_getInstance))
            (var _stringBuffer (StringMaker/jnew_0))
            (var _inputFactory (InputFactory/jm_getInstance))
            (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
            (var _stdUtil (StdUtil/jm_getInstance))
            (var _recordAsBytes nil)
            (var _byteArrayInputStream nil)
            (var _inputStream nil)
            (do
                (while (JR/invoke _recordEnum :jm_hasNextElement)
                    (do
                (var _id (JR/invoke _recordEnum :jm_nextRecordId))
                (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke _stringBuffer :jm_append ((this :f_persistanceStrings) :f_LOADING_ID)) :jm_appendint _id) :jm_toString) this ((this :f_persistanceStrings) :f_LOAD_ALL))
                (set _recordAsBytes (JR/invoke (this :f_tsUtil) :jm_getRecord _recordStore _id))
                (if (not (nil? _recordAsBytes))
                    (do
                    (set _byteArrayInputStream (ByteArrayInputStream/jnew_1 _recordAsBytes))
                    (set _inputStream (DataInputStream/jnew_1 _byteArrayInputStream))
                    (set _hashtable (JR/invoke _stdUtil :jm_createHashtable))
                    (var _value 0)
                    (do
                        (while (> (JR/invoke _inputStream :jm_available) 0)
                            (do
                        (var _gameActionInputIdAsString (JR/invoke _inputStream :jm_readUTF))
                        (set _value (Integer/jm_parseInt _gameActionInputIdAsString))
                        (set _gameActionInputId _value)
                        (JR/invoke _inputStream :jm_readUTF)
                        (set _value (Integer/jm_parseInt (JR/invoke _inputStream :jm_readUTF)))
                        (set _inputId _value)
                        (set _gameActionInput (JR/invoke _gameKeyFactory :jm_getGameKey (JR/i32 _gameActionInputId)))
                        (set _input (JR/invoke _inputFactory :jm_getInstanceById (JR/i32 _inputId)))
                        (if (or (= _input (_inputFactory :f_NO_INPUT)) (nil? _gameActionInput))
                            (do
                            (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
                            (if (= _input (_inputFactory :f_NO_INPUT))
                                (do
                                (JR/invoke _stringBuffer :jm_append ((this :f_persistanceStrings) :f_ERROR_LOADING_ID))
                                (JR/invoke _stringBuffer :jm_appendlong _inputId)
                                (JR/invoke _stringBuffer :jm_append ((this :f_persistanceStrings) :f_GAME_ACTION_INPUT))
                                (JR/invoke _stringBuffer :jm_appendlong _gameActionInputId)
                                (PreLogUtil/jm_put (JR/invoke _stringBuffer :jm_toString) this ((this :f_persistanceStrings) :f_LOAD_ALL))))
                            (if (nil? _gameActionInput)
                                (do
                                (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
                                (JR/invoke _stringBuffer :jm_append ((this :f_persistanceStrings) :f_ERROR_LOADING))
                                (JR/invoke _stringBuffer :jm_appendlong _gameActionInputId)
                                (JR/invoke _stringBuffer :jm_append ((this :f_persistanceStrings) :f_ID))
                                (JR/invoke _stringBuffer :jm_appendlong _inputId)
                                (PreLogUtil/jm_put (JR/invoke _stringBuffer :jm_toString) this ((this :f_persistanceStrings) :f_LOAD_ALL)))))
                            (do
                            nil))
                        (JR/invoke _hashtable :jm_put _input _gameActionInput))))
                    (JR/invoke (this :f_valueList) :jm_add _hashtable)
                    (JR/invoke (this :f_idList) :jm_add (JR/invoke _smallIntegerSingletonFactory :jm_getAt _id)))
                    (do
                    nil))))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (error _e)))))))
    
(set jm_save (fn jm_save [this _abeClientInformation _hashtable]
        (var _recordStore (NullRecordStore/jstatic_NULL_RECORD_STORE))
        (defer (do
            (if (not (nil? _recordStore))
                (do
                (PreLogUtil/jm_put ((this :f_persistanceStrings) :f_CLOSING_RECORDSTORE) this ((this :f_commonStrings) :f_SAVE))
                (JR/invoke _recordStore :jm_closeRecordStore))))
            (try
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (PreLogUtil/jm_put (JR/invoke (JR/invoke (JR/invoke _stringBuffer :jm_append ((this :f_persistanceStrings) :f_SAVING)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _hashtable)) :jm_toString) this ((this :f_commonStrings) :f_SAVE))
            (set _recordStore (RecordStore/jm_openRecordStore (JR/invoke this :jm_getRecordId _abeClientInformation) true))
            (var _byteArrayOutputStream (ByteArrayOutputStream/jnew_0))
            (var _outputStream (DataOutputStream/jnew_1 _byteArrayOutputStream))
            (var _gameActionInput nil)
            (var _list nil)
            (var _input nil)
            (var _savedGameBytes nil)
            (var _commonSeps (CommonSeps/jm_getInstance))
            (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
            (var _inputObjectArray (JR/invoke (this :f_hashtableUtil) :jm_getKeysAsArray _hashtable))
            (var _size (length _inputObjectArray))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set _gameActionInput (_inputObjectArray _index))
                (set _list (JR/invoke _hashtable :jm_get (_inputObjectArray _index)))
                (do
                    (var _index2 0)
                    (while (< _index2 (JR/invoke _list :jm_size))
                        (do
                    (var _gameActionInputIdAsString (JR/toString (JR/invoke _smallIntegerSingletonFactory :jm_getAt (JR/invoke _gameActionInput :jm_getId))))
                    (JR/invoke _outputStream :jm_writeUTF _gameActionInputIdAsString)
                    (JR/invoke _outputStream :jm_writeUTF (_commonSeps :f_EQUALS))
                    (set _input ((_list :f_objectArray) _index2))
                    (var _inputIdAsString (JR/toString (JR/invoke _smallIntegerSingletonFactory :jm_getAt (JR/invoke _input :jm_getId))))
                    (JR/invoke _outputStream :jm_writeUTF _inputIdAsString))
                        (do (set _index2 (JR/i32 (+ _index2 1)))))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (set _savedGameBytes (JR/invoke _byteArrayOutputStream :jm_toByteArray))
            (JR/invoke _recordStore :jm_addRecord _savedGameBytes 0 (length _savedGameBytes)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (error _e)))))))

(set jproto (table/setproto @{:java-type "InputPersistance" :java-interfaces [] :jm_loadAll jm_loadAll :types_jm_loadAll_1 ["Any" "AbeClientInformationInterface" ]  :jm_loadAll_1 jm_loadAll :jm_save jm_save :types_jm_save_2 ["Any" "AbeClientInformationInterface" "ABHashtable" ]  :jm_save_2 jm_save} BasicPersitance/jproto))


