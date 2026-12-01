# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- CollidableDestroyableDamageableLayer/jm_getNullInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/layer/special/CollidableDestroyableDamageableLayer" "jm_getNullInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(import ./RTSFormInput :as RTSFormInput)
(defn- WaypointRTSFormInput/jnew_2 [& args] (JR/call jfile "./WaypointRTSFormInput" "jnew_2" args))
(defn- UnitRTSFormInput/jnew_1 [& args] (JR/call jfile "./UnitRTSFormInput" "jnew_1" args))

# Java class CompositeRTSFormInput
(var jproto nil)
(var jnew_3 nil)
(var jm_setAllBinaryGameLayerManager nil)
(var jm_processAtPoint nil)
(var jm_processGameSpecific nil)
(var jm_processSticky nil)
(var jm_processStickyGameSpecific nil)
(var jm_getSelectedStickyItemIndex nil)
(var jm_isStickyItemSelected nil)
(var jm_setStickyItemSelected nil)
(var jm_getSelectedStickyItem nil)
(var jm_setSelectedStickyItem nil)

    
(set jnew_3 (fn jnew_3 [_groupInterface _isPrimaryWaypointCreator _itemIndex]
    (var this (table/setproto @{:jclass "CompositeRTSFormInput" :f_rtsFormInputArray nil :f_itemIndex nil :f_isPrimaryWaypointCreator false} jproto))
    
    
    
        (JR/superInit this (RTSFormInput/jnew_1 _groupInterface))
        (set (this :f_itemIndex) _itemIndex)
        (set (this :f_isPrimaryWaypointCreator) _isPrimaryWaypointCreator)
        (set (this :f_rtsFormInputArray) (array/new-filled 2 nil))
        (set ((this :f_rtsFormInputArray) 0) (WaypointRTSFormInput/jnew_2 (this :f_groupInterfaceArray) _isPrimaryWaypointCreator))
        (set ((this :f_rtsFormInputArray) 1) (UnitRTSFormInput/jnew_1 (this :f_groupInterfaceArray)))
    this))
    
(set jm_setAllBinaryGameLayerManager (fn jm_setAllBinaryGameLayerManager [this _allBinaryGameLayerManager]
        ((get RTSFormInput/jproto :jm_setAllBinaryGameLayerManager) this _allBinaryGameLayerManager)
        (var _geographicMapCompositeInterface _allBinaryGameLayerManager)
        (var _geographicMapInterface ((:jm_getGeographicMapInterface _geographicMapCompositeInterface) 0))
        (var _size (length (this :f_rtsFormInputArray)))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/className ((this :f_rtsFormInputArray) _index)))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_processAtPoint (fn jm_processAtPoint [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point]
        (var _scrollSelectionForm (:jm_getCurrentScrollSelectionForm _rtsPlayerLayerInterface))
        (var _index (:jm_getSelectedIndexForPoint _scrollSelectionForm _point))
        (if (and (:jm_isStickyItemSelected this) (= _associatedRtsLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance)))
            (do
            (if (<= (:jm_getSelectedStickyItemIndex this) ((this :f_itemIndex) 0))
                (do
                (JR/className ((this :f_rtsFormInputArray) 0)))))
            (if (> _index ((this :f_itemIndex) 0))
            (do
            (JR/className ((this :f_rtsFormInputArray) 1)))))))
    
(set jm_processGameSpecific (fn jm_processGameSpecific [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index]
        (var _commonStrings (CommonStrings/jm_getInstance))
        (JR/className (this :f_logUtil))
        (if (and (:jm_isStickyItemSelected this) (= _associatedRtsLayer (CollidableDestroyableDamageableLayer/jm_getNullInstance)))
            (do
            (if (<= (:jm_getSelectedStickyItemIndex this) ((this :f_itemIndex) 0))
                (do
                (JR/className ((this :f_rtsFormInputArray) 0)))))
            (if (> _index ((this :f_itemIndex) 0))
            (do
            (JR/className ((this :f_rtsFormInputArray) 1)))))))
    
(set jm_processSticky (fn jm_processSticky [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _point]
    (label jreturn
        (return jreturn (JR/className ((this :f_rtsFormInputArray) 0))))))
    
(set jm_processStickyGameSpecific (fn jm_processStickyGameSpecific [this _associatedRtsLayer _rtsPlayerLayerInterface _layerManager _item _index]
        (JR/className ((this :f_rtsFormInputArray) 0))))
    
(set jm_getSelectedStickyItemIndex (fn jm_getSelectedStickyItemIndex [this]
    (label jreturn
        (return jreturn (JR/className ((this :f_rtsFormInputArray) 0))))))
    
(set jm_isStickyItemSelected (fn jm_isStickyItemSelected [this]
    (label jreturn
        (return jreturn (JR/className ((this :f_rtsFormInputArray) 0))))))
    
(set jm_setStickyItemSelected (fn jm_setStickyItemSelected [this _stickyItemSelected]
        (JR/className ((this :f_rtsFormInputArray) 0))))
    
(set jm_getSelectedStickyItem (fn jm_getSelectedStickyItem [this]
    (label jreturn
        (return jreturn (JR/className ((this :f_rtsFormInputArray) 0))))))
    
(set jm_setSelectedStickyItem (fn jm_setSelectedStickyItem [this _selectedStickyItem]
        (JR/className ((this :f_rtsFormInputArray) 0))))

(set jproto (table/setproto @{:jm_setAllBinaryGameLayerManager jm_setAllBinaryGameLayerManager :jm_processAtPoint jm_processAtPoint :jm_processGameSpecific jm_processGameSpecific :jm_processSticky jm_processSticky :jm_processStickyGameSpecific jm_processStickyGameSpecific :jm_getSelectedStickyItemIndex jm_getSelectedStickyItemIndex :jm_isStickyItemSelected jm_isStickyItemSelected :jm_setStickyItemSelected jm_setStickyItemSelected :jm_getSelectedStickyItem jm_getSelectedStickyItem :jm_setSelectedStickyItem jm_setSelectedStickyItem} RTSFormInput/jproto))


