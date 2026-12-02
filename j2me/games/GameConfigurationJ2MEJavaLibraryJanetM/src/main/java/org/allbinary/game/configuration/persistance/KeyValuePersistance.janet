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
# package org.allbinary.game.configuration.persistance

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../java/io/ByteArrayInputStream :as ByteArrayInputStream)
(import ../../../../../java/io/ByteArrayOutputStream :as ByteArrayOutputStream)
(import ../../../../../java/io/DataInputStream :as DataInputStream)
(import ../../../../../java/io/DataOutputStream :as DataOutputStream)
(defn- RecordStore/jm_openRecordStore [& args] (JR/call jfile "../../../../../javax/microedition/rms/RecordStore" "jm_openRecordStore" args))
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- ABHashtable/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/ABHashtable" "jnew_0" args))
(defn- HashtableUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/util/HashtableUtil" "jm_getInstance" args))
(import ./BasicPersitance :as BasicPersitance)
(defn- NullRecordStore/jstatic_NULL_RECORD_STORE [& args] (JR/call jfile "./NullRecordStore" "jstatic_NULL_RECORD_STORE" args))
(defn- NullRecordFilter/jstatic_NULL_RECORD_FILTER [& args] (JR/call jfile "./NullRecordFilter" "jstatic_NULL_RECORD_FILTER" args))
(defn- NullRecordComparator/jstatic_NULL_RECORD_COMPARATOR [& args] (JR/call jfile "./NullRecordComparator" "jstatic_NULL_RECORD_COMPARATOR" args))

# Java class KeyValuePersistance
(var jproto nil)
(var jnew_1 nil)
(var jm_loadAll nil)
(var jm_loadAllSize nil)
(var jm_save nil)
(var jm_get nil)

    
(set jnew_1 (fn jnew_1 [_recordId]
    (var this (JR/constructorTable @{:jclass "KeyValuePersistance" :jname "org.allbinary.game.configuration.persistance.KeyValuePersistance" :f_tsUtil nil} jproto))
        (JR/initReceiver this BasicPersitance/jproto BasicPersitance/jnew_1 _recordId)
    (put this :f_tsUtil (TsUtil/jm_getInstance))
    this))
    
(set jm_loadAll (fn jm_loadAll [this _abeClientInformation]
        (JR/invoke this :jm_loadAllSize _abeClientInformation 1)))
    
(set jm_loadAllSize (fn jm_loadAllSize [this _abeClientInformation _size]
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
            (var _hashtable nil)
            (var _name nil)
            (var _value nil)
            (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
            (var _stringBuffer (StringMaker/jnew_0))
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
                    (set _hashtable (ABHashtable/jnew_0))
                    (do
                        (var _index 0)
                        (while (< _index _size)
                            (do
                        (set _name (JR/invoke _inputStream :jm_readUTF))
                        (JR/invoke _inputStream :jm_readUTF)
                        (set _value (JR/invoke _inputStream :jm_readUTF))
                        (JR/invoke _hashtable :jm_put _name _value))
                            (do (set _index (JR/i32 (+ _index 1))))))
                    (JR/invoke (this :f_valueList) :jm_add _hashtable)
                    (JR/invoke (this :f_idList) :jm_add (JR/invoke _smallIntegerSingletonFactory :jm_getAt _id))))))))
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
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_persistanceStrings) :f_SAVING)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _hashtable)) :jm_toString) this ((this :f_commonStrings) :f_SAVE))
            (set _recordStore (RecordStore/jm_openRecordStore (JR/invoke this :jm_getRecordId _abeClientInformation) true))
            (var _byteArrayOutputStream (ByteArrayOutputStream/jnew_0))
            (var _outputStream (DataOutputStream/jnew_1 _byteArrayOutputStream))
            (var _value nil)
            (var _commonSeps (CommonSeps/jm_getInstance))
            (var _objectArray (JR/invoke (HashtableUtil/jm_getInstance) :jm_getKeysAsArray _hashtable))
            (var _anyType nil)
            (var _size (length _objectArray))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (JR/invoke _outputStream :jm_writeUTF (_objectArray _index))
                (JR/invoke _outputStream :jm_writeUTF (_commonSeps :f_EQUALS))
                (set _anyType (_objectArray _index))
                (set _value (JR/invoke _hashtable :jm_get _anyType))
                (JR/invoke _outputStream :jm_writeUTF _value))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (var _tsUtil (TsUtil/jm_getInstance))
            (var _savedGameBytes (JR/invoke _tsUtil :jm_getByteArray (JR/invoke _byteArrayOutputStream :jm_toString)))
            (JR/invoke _recordStore :jm_addRecord _savedGameBytes 0 (length _savedGameBytes)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (error _e)))))))
    
(set jm_get (fn jm_get [this _index]
        (var _hashtable (((this :f_valueList) :f_objectArray) _index))
        _hashtable))

(set jproto (table/setproto @{:java-type "KeyValuePersistance" :java-interfaces [] :jm_loadAll jm_loadAll :types_jm_loadAll_1 ["Any" "AbeClientInformationInterface" ]  :jm_loadAll_1 jm_loadAll :jm_loadAllSize jm_loadAllSize :types_jm_loadAllSize_2 ["Any" "AbeClientInformationInterface" "INT" ]  :jm_loadAllSize_2 jm_loadAllSize :jm_save jm_save :types_jm_save_2 ["Any" "AbeClientInformationInterface" "ABHashtable" ]  :jm_save_2 jm_save :jm_get jm_get :jm_get_1 jm_get} BasicPersitance/jproto))


