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
# package org.allbinary.game.layer.identification

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- LayerManagerEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/layer/event/LayerManagerEventHandler" "jm_getInstance" args))
(import ../../../../../org/allbinary/layer/event/LayerManagerEventListener :as LayerManagerEventListener)
(defn- ForcedLogUtil/jm_log [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/ForcedLogUtil" "jm_log" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- EventStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/EventStrings" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))

# Java class GroupLayerManagerListener
(var jproto nil)
(var jcell_SINGLETON :jnone)
(var jstatic_SINGLETON nil)
(var jsetstatic_SINGLETON nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_clear nil)
(var jm_getGroupSizeFromInterface nil)
(var jm_getGroupSize nil)
(var jm_getList nil)
(var jm_getListById nil)
(var jm_getGroupSizeById nil)
(var jm_areAllOtherGroupsEmpty nil)
(var jm_isIdInList nil)
(var jm_areAllOtherGroupsLessThan nil)
(var jm_init nil)
(var jm_onEvent nil)
(var jm_onCreateLayerManagerEvent nil)
(var jm_onDeleteLayerManagerEvent nil)
(var jm_log nil)

(set jstatic_SINGLETON (fn jstatic_SINGLETON []
  (when (= jcell_SINGLETON :jnone) (set jcell_SINGLETON (jnew_0)))
  jcell_SINGLETON))
(set jsetstatic_SINGLETON (fn jsetstatic_SINGLETON [value] (set jcell_SINGLETON value)))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_SINGLETON)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GroupLayerManagerListener" :jname "org.allbinary.game.layer.identification.GroupLayerManagerListener" :f_logUtil nil :f_list nil} jproto))
    (JR/initReceiver this LayerManagerEventListener/jproto LayerManagerEventListener/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_list (BasicArrayListD/jnew_0))
        (JR/invoke (LayerManagerEventHandler/jm_getInstance) :jm_addListener this)
    this))
    
(set jm_clear (fn jm_clear [this]
        (var _groupList nil)
        (var _size (JR/invoke (this :f_list) :jm_size))
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (set _groupList (((this :f_list) :f_objectArray) _index))
            (JR/invoke _groupList :jm_clear))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_getGroupSizeFromInterface (fn jm_getGroupSizeFromInterface [this _groupInterfaceCompositeInterface]
        (var _groupInterfaceArray (JR/invoke _groupInterfaceCompositeInterface :jm_getGroupInterface))
        (JR/invoke this :jm_getGroupSize (_groupInterfaceArray 0))))
    
(set jm_getGroupSize (fn jm_getGroupSize [this _groupInterface]
        (var _id (JR/invoke _groupInterface :jm_getGroupId))
        (JR/invoke this :jm_getGroupSizeById _id)))
    
(set jm_getList (fn jm_getList [this _groupInterface]
        (var _id (JR/invoke _groupInterface :jm_getGroupId))
        (JR/invoke this :jm_getListById _id)))
    
(set jm_getListById (fn jm_getListById [this _groupId]
        (var _groupList (((this :f_list) :f_objectArray) _groupId))
        _groupList))
    
(set jm_getGroupSizeById (fn jm_getGroupSizeById [this _groupId]
        (var _groupList (((this :f_list) :f_objectArray) _groupId))
        (var _size (JR/invoke _groupList :jm_size))
        _size))
    
(set jm_areAllOtherGroupsEmpty (fn jm_areAllOtherGroupsEmpty [this _groupInterface]
    (label jreturn
        (var _id (JR/invoke _groupInterface :jm_getGroupId))
        (var _size (JR/invoke (this :f_list) :jm_size))
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (if (not= _id _index)
                (do
                (var _groupSize (JR/invoke this :jm_getGroupSizeById _index))
                (if (not= _groupSize 0)
                    (do
                    (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Group Size: ") :jm_appendint _groupSize) :jm_toString) this "areAllOtherGroupsEmpty")
                    (return jreturn false))))))
                (do (set _index (JR/i32 (- _index 1))))))
        (return jreturn true))))
    
(set jm_isIdInList (fn jm_isIdInList [this _id _excludeGroupList]
    (label jreturn
        (var _size (JR/invoke _excludeGroupList :jm_size))
        (var _groupInterfaceArray nil)
        (var _groupInterface nil)
        (var _groupId 0)
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (set _groupInterfaceArray ((_excludeGroupList :f_objectArray) _index))
            (var _size2 (length _groupInterfaceArray))
            (do
                (var _index2 0)
                (while (< _index2 _size2)
                    (do
                (set _groupInterface (_groupInterfaceArray _index2))
                (set _groupId (JR/invoke _groupInterface :jm_getGroupId))
                (if (= _groupId _id)
                    (do
                    (return jreturn true))))
                    (do (set _index2 (JR/i32 (+ _index2 1)))))))
                (do (set _index (JR/i32 (- _index 1))))))
        (return jreturn false))))
    
(set jm_areAllOtherGroupsLessThan (fn jm_areAllOtherGroupsLessThan [this _excludeGroupList _maxSize]
    (label jreturn
        (var _size (JR/invoke (this :f_list) :jm_size))
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (if (not (JR/invoke this :jm_isIdInList _index _excludeGroupList))
                (do
                (var _groupSize (JR/invoke this :jm_getGroupSizeById _index))
                (if (>= _groupSize _maxSize)
                    (do
                    (return jreturn false))))))
                (do (set _index (JR/i32 (- _index 1))))))
        (return jreturn true))))
    
(set jm_init (fn jm_init [this _total]
        (do
            (while (<= (JR/invoke (this :f_list) :jm_size) (JR/i32 (+ _total 1)))
                (do
            (JR/invoke (this :f_list) :jm_add (BasicArrayListD/jnew_0)))))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (ForcedLogUtil/jm_log ((EventStrings/jm_getInstance) :f_PERFORMANCE_MESSAGE) this)))
    
(set jm_onCreateLayerManagerEvent (fn jm_onCreateLayerManagerEvent [this _layerManagerEvent]
        (var _layerInterface (JR/invoke _layerManagerEvent :jm_getLayerInterface))
        (var _groupInterfaceArray (JR/invoke _layerInterface :jm_getGroupInterface))
        (var _size (length _groupInterfaceArray))
        (var _id 0)
        (var _groupList nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _id (JR/invoke (_groupInterfaceArray _index) :jm_getGroupId))
            (set _groupList (((this :f_list) :f_objectArray) _id))
            (if (nil? _groupList)
                (do
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "id: ") :jm_appendint _id) :jm_toString) this "onCreateLayerManagerEvent")))
            (if (not (JR/invoke _groupList :jm_contains _layerInterface))
                (do
                (JR/invoke _groupList :jm_add _layerInterface))
                (do
                nil)))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_onDeleteLayerManagerEvent (fn jm_onDeleteLayerManagerEvent [this _layerManagerEvent]
        (var _layerInterface (JR/invoke _layerManagerEvent :jm_getLayerInterface))
        (var _groupInterfaceArray (JR/invoke _layerInterface :jm_getGroupInterface))
        (var _size (length _groupInterfaceArray))
        (var _id 0)
        (var _groupList nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _id (JR/invoke (_groupInterfaceArray _index) :jm_getGroupId))
            (set _groupList (((this :f_list) :f_objectArray) _id))
            (JR/invoke _groupList :jm_remove _layerInterface))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_log (fn jm_log [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (var _GROUP "Group: ")
        (var _SPACE ((CommonSeps/jm_getInstance) :f_SPACE))
        (var _TOTAL_LABEL ((CommonLabels/jm_getInstance) :f_TOTAL_LABEL))
        (var _size (JR/invoke (this :f_list) :jm_size))
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (var _groupList (((this :f_list) :f_objectArray) _index))
            (JR/invoke _stringBuffer :jm_append _GROUP)
            (JR/invoke _stringBuffer :jm_appendint _index)
            (JR/invoke _stringBuffer :jm_append _SPACE)
            (JR/invoke _stringBuffer :jm_append _TOTAL_LABEL)
            (JR/invoke _stringBuffer :jm_appendint (JR/invoke _groupList :jm_size))
            (JR/invoke _stringBuffer :jm_append _SPACE))
                (do (set _index (JR/i32 (- _index 1))))))
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this "log")))

(set jproto (table/setproto @{:java-type "GroupLayerManagerListener" :java-interfaces [] :jm_clear jm_clear :jm_clear_0 jm_clear :jm_getGroupSizeFromInterface jm_getGroupSizeFromInterface :types_jm_getGroupSizeFromInterface_1 ["Any" "GroupInterfaceCompositeInterface" ]  :jm_getGroupSizeFromInterface_1 jm_getGroupSizeFromInterface :jm_getGroupSize jm_getGroupSize :types_jm_getGroupSize_1 ["Any" "Group" ]  :jm_getGroupSize_1 jm_getGroupSize :jm_getList jm_getList :types_jm_getList_1 ["Any" "Group" ]  :jm_getList_1 jm_getList :jm_getListById jm_getListById :jm_getListById_1 jm_getListById :jm_getGroupSizeById jm_getGroupSizeById :jm_getGroupSizeById_1 jm_getGroupSizeById :jm_areAllOtherGroupsEmpty jm_areAllOtherGroupsEmpty :types_jm_areAllOtherGroupsEmpty_1 ["Any" "Group" ]  :jm_areAllOtherGroupsEmpty_1 jm_areAllOtherGroupsEmpty :jm_isIdInList jm_isIdInList :types_jm_isIdInList_2 ["Any" "INT" "BasicArrayList" ]  :jm_isIdInList_2 jm_isIdInList :jm_areAllOtherGroupsLessThan jm_areAllOtherGroupsLessThan :types_jm_areAllOtherGroupsLessThan_2 ["Any" "BasicArrayList" "INT" ]  :jm_areAllOtherGroupsLessThan_2 jm_areAllOtherGroupsLessThan :jm_init jm_init :jm_init_1 jm_init :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_onCreateLayerManagerEvent jm_onCreateLayerManagerEvent :types_jm_onCreateLayerManagerEvent_1 ["Any" "LayerManagerEvent" ]  :jm_onCreateLayerManagerEvent_1 jm_onCreateLayerManagerEvent :jm_onDeleteLayerManagerEvent jm_onDeleteLayerManagerEvent :types_jm_onDeleteLayerManagerEvent_1 ["Any" "LayerManagerEvent" ]  :jm_onDeleteLayerManagerEvent_1 jm_onDeleteLayerManagerEvent :jm_log jm_log :jm_log_0 jm_log} LayerManagerEventListener/jproto))


