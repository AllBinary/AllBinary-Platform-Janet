# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input.form

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GroupCommonFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/identification/GroupCommonFactory" "jm_getInstance" args))
(defn- ABCustomItem/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/item/ABCustomItem" "jm_getNullInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- DirectionFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/direction/DirectionFactory" "jm_getInstance" args))
(defn- AllBinaryGameLayerManager/jstatic_ID [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/AllBinaryGameLayerManager" "jstatic_ID" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION [& args] (JR/call jfile "../../../../../org/allbinary/media/graphics/geography/map/SimpleGeographicMapCellPositionFactory" "jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION" args))

# Java class RTSFormInput
(var jproto nil)
(var jnew_1 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_processAtPoint nil)
(var jm_process nil)
(var jm_processGameSpecific nil)
(var jm_processSticky nil)
(var jm_processStickyGameSpecific nil)
(var jm_getItemAt nil)
(var jm_getIndexAt nil)
(var jm_getInstance nil)
(var jm_getSelectedGeographicCellPosition nil)
(var jm_setSelectedGeographicCellPosition nil)
(var jm_isStickyItemSelected nil)
(var jm_setStickyItemSelected nil)
(var jm_getSelectedStickyItem nil)
(var jm_setSelectedStickyItem nil)
(var jm_getSelectedStickyItemIndex nil)
(var jm_setSelectedStickyItemIndex nil)
(var jm_getHashtable nil)

    
(set jnew_1 (fn jnew_1 [_groupInterfaceArray]
    (var this (table/setproto @{:jclass "RTSFormInput" :f_logUtil nil :f_groupCommonFactory nil :f_hashtable nil :f_newUnconstructedRTSLayerInterfaceArray nil :f_groupInterfaceArray nil :f_selectedGeographicCellPosition nil :f_stickyItemSelected false :f_selectedStickyItemIndex 0 :f_selectedStickyItem nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_groupCommonFactory (GroupCommonFactory/jm_getInstance))
    (put this :f_hashtable (:jm_createHashtable (StdUtil/jm_getInstance)))
    (put this :f_newUnconstructedRTSLayerInterfaceArray (array/new-filled 7 nil))
    
    (put this :f_selectedGeographicCellPosition (SimpleGeographicMapCellPositionFactory/jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    
    
    (put this :f_selectedStickyItem (ABCustomItem/jm_getNullInstance))
        (var _size (length (this :f_newUnconstructedRTSLayerInterfaceArray)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set ((this :f_newUnconstructedRTSLayerInterfaceArray) _index) (CollidableDestroyableDamageableLayer/jm_getNullInstance)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_groupInterfaceArray) _groupInterfaceArray)
        (:jm_put (this :f_hashtable) ((DirectionFactory/jm_getInstance) :f_NAME) ((DirectionFactory/jm_getInstance) :f_DOWN))
        (if (not (nil? _groupInterfaceArray))
            (do
            (:jm_put (this :f_hashtable) ((this :f_groupCommonFactory) :f_ID) _groupInterfaceArray)))
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
    nil))
    
(set jm_processAtPoint (fn jm_processAtPoint [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point]
    (label jreturn
        (var _index (:jm_getIndexAt this _rtsPlayerLayerInterface _point))
        (if (< _index 0)
            (do
            (return jreturn)))
        (var _scrollSelectionForm (:jm_getCurrentScrollSelectionForm _rtsPlayerLayerInterface))
        (var _item (:jm_get _scrollSelectionForm _index))
        (if (nil? _item)
            (do
            (return jreturn)))
        (:jm_processGameSpecific this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index))))
    
(set jm_process (fn jm_process [this _layerManager]
        (:jm_setAllBinaryGameLayerManager this _layerManager)))
    
(set jm_processGameSpecific (fn jm_processGameSpecific [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index]
    nil))
    
(set jm_processSticky (fn jm_processSticky [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point]
    (label jreturn
        (var _index (:jm_getIndexAt this _rtsPlayerLayerInterface _point))
        (if (< _index 0)
            (do
            (return jreturn false)))
        (var _scrollSelectionForm (:jm_getCurrentScrollSelectionForm _rtsPlayerLayerInterface))
        (var _item (:jm_get _scrollSelectionForm _index))
        (if (nil? _item)
            (do
            (return jreturn false)))
        (:jm_processStickyGameSpecific this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index)
        (return jreturn true))))
    
(set jm_processStickyGameSpecific (fn jm_processStickyGameSpecific [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index]
    nil))
    
(set jm_getItemAt (fn jm_getItemAt [this _rtsPlayerLayerInterface _point]
    (label jreturn
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) "Point: ") (:jm_toString_1 (StringUtil/jm_getInstance) _point))) this "getItemAt")
        (var _scrollSelectionForm (:jm_getCurrentScrollSelectionForm _rtsPlayerLayerInterface))
        (return jreturn (:jm_getSelectedItem _scrollSelectionForm _point)))))
    
(set jm_getIndexAt (fn jm_getIndexAt [this _rtsPlayerLayerInterface _point]
    (label jreturn
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) "Point: ") (:jm_toString_1 (StringUtil/jm_getInstance) _point))) this "getItemAt")
        (var _scrollSelectionForm (:jm_getCurrentScrollSelectionForm _rtsPlayerLayerInterface))
        (return jreturn (:jm_getSelectedIndexForPoint _scrollSelectionForm _point)))))
    
(set jm_getInstance (fn jm_getInstance [this _layerManager _aItem _geographicMapCellPosition]
    (label jreturn
        (var _item _aItem)
        (var _layerInterfaceFactoryInterface (:jm_getLayerInterfaceFactoryInterface _item))
        (var _cellPoint (:jm_getPoint _geographicMapCellPosition))
        (if (not (nil? _layerInterfaceFactoryInterface))
            (do
            (:jm_put (this :f_hashtable) (AllBinaryGameLayerManager/jstatic_ID) _layerManager)
            (return jreturn (:jm_getNextInstance _layerInterfaceFactoryInterface (:jm_getHashtable this) (:jm_getX _cellPoint) (:jm_getY _cellPoint) (:jm_getZ _cellPoint)))))
        (return jreturn (CollidableDestroyableDamageableLayer/jm_getNullInstance)))))
    
(set jm_getSelectedGeographicCellPosition (fn jm_getSelectedGeographicCellPosition [this]
    (label jreturn
        (return jreturn (this :f_selectedGeographicCellPosition)))))
    
(set jm_setSelectedGeographicCellPosition (fn jm_setSelectedGeographicCellPosition [this _selectedGeographicCellPosition]
        (:jm_putF (this :f_logUtil) (:jm_toString (:jm_append (:jm_append (StringMaker/jnew_0) "Selected GeographicMapCellPosition: ") (:jm_toString _selectedGeographicCellPosition))) this "setSelectedGeographicCellPosition")
        (set (this :f_selectedGeographicCellPosition) _selectedGeographicCellPosition)))
    
(set jm_isStickyItemSelected (fn jm_isStickyItemSelected [this]
    (label jreturn
        (return jreturn (this :f_stickyItemSelected)))))
    
(set jm_setStickyItemSelected (fn jm_setStickyItemSelected [this _stickyItemSelected]
        (set (this :f_stickyItemSelected) _stickyItemSelected)))
    
(set jm_getSelectedStickyItem (fn jm_getSelectedStickyItem [this]
    (label jreturn
        (return jreturn (this :f_selectedStickyItem)))))
    
(set jm_setSelectedStickyItem (fn jm_setSelectedStickyItem [this _selectedStickyItem]
        (set (this :f_selectedStickyItem) _selectedStickyItem)))
    
(set jm_getSelectedStickyItemIndex (fn jm_getSelectedStickyItemIndex [this]
    (label jreturn
        (return jreturn (this :f_selectedStickyItemIndex)))))
    
(set jm_setSelectedStickyItemIndex (fn jm_setSelectedStickyItemIndex [this _selectedStickyItemIndex]
        (set (this :f_selectedStickyItemIndex) _selectedStickyItemIndex)))
    
(set jm_getHashtable (fn jm_getHashtable [this]
    (label jreturn
        (return jreturn (this :f_hashtable)))))

(set jproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_processAtPoint jm_processAtPoint :jm_process jm_process :jm_processGameSpecific jm_processGameSpecific :jm_processSticky jm_processSticky :jm_processStickyGameSpecific jm_processStickyGameSpecific :jm_getItemAt jm_getItemAt :jm_getIndexAt jm_getIndexAt :jm_getInstance jm_getInstance :jm_getSelectedGeographicCellPosition jm_getSelectedGeographicCellPosition :jm_setSelectedGeographicCellPosition jm_setSelectedGeographicCellPosition :jm_isStickyItemSelected jm_isStickyItemSelected :jm_setStickyItemSelected jm_setStickyItemSelected :jm_getSelectedStickyItem jm_getSelectedStickyItem :jm_setSelectedStickyItem jm_setSelectedStickyItem :jm_getSelectedStickyItemIndex jm_getSelectedStickyItemIndex :jm_setSelectedStickyItemIndex jm_setSelectedStickyItemIndex :jm_getHashtable jm_getHashtable})


