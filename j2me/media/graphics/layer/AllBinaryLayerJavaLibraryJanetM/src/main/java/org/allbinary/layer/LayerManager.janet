# Generated Code Do Not Modify
# package org.allbinary.layer

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- SynchObject/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/thread/SynchObject" "jnew_0" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- ABSystemWrapper/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/logic/ABSystemWrapper" "jm_getInstance" args))

# Java class LayerManager
(var jproto nil)
(var jnew_1 nil)
(var jm_contains nil)
(var jm_update nil)
(var jm_insert nil)
(var jm_append nil)
(var jm_appendAt nil)
(var jm_remove nil)
(var jm_getLayerAt nil)
(var jm_getSize nil)
(var jm_cleanup nil)
(var jm_paint nil)

    
(set jnew_1 (fn jnew_1 [_layerManagerLogging]
    (var this (JR/constructorTable @{:jclass "LayerManager" :jname "org.allbinary.layer.LayerManager" :f_logUtil nil :f_commonStrings nil :f_systemWrapper nil :f_tsUtil nil :f_layerManagerLogging nil :f_list nil :f_anyType nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_systemWrapper (ABSystemWrapper/jm_getInstance))
    (put this :f_tsUtil (TsUtil/jm_getInstance))
    
    (put this :f_list (BasicArrayListD/jnew_0))
    (put this :f_anyType (SynchObject/jnew_0))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (set (this :f_layerManagerLogging) _layerManagerLogging)
    this))
    
(set jm_contains (fn jm_contains [this _layerInterface]
        (JR/invoke (this :f_list) :jm_contains _layerInterface)))
    
(set jm_update (fn jm_update [this _layerInterface]
    (label jreturn
        (var _had (JR/invoke (this :f_list) :jm_remove _layerInterface))
        (if _had
            (do
            (var _nextLayerInterface nil)
            (var _size (JR/invoke (this :f_list) :jm_size))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set _nextLayerInterface (JR/invoke (this :f_list) :jm_get _index))
                (if (> (JR/invoke _layerInterface :jm_getZP) (JR/invoke _nextLayerInterface :jm_getZP))
                    (do
                    (JR/invoke (this :f_list) :jm_addAt _index _layerInterface)
                    (return jreturn))))
                    (do (set _index (JR/i32 (+ _index 1))))))
            (JR/invoke (this :f_list) :jm_add _layerInterface))))))
    
(set jm_insert (fn jm_insert [this _layerInterface]
    (label jreturn
        (var _nextLayerInterface nil)
        (var _size (JR/invoke (this :f_list) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _nextLayerInterface (JR/invoke (this :f_list) :jm_get _index))
            (if (> (JR/invoke _layerInterface :jm_getZP) (JR/invoke _nextLayerInterface :jm_getZP))
                (do
                (JR/invoke this :jm_appendAt _layerInterface _index)
                (return jreturn))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke this :jm_append _layerInterface))))
    
(set jm_append (fn jm_append [this _layerInterface]
        (JR/invoke (this :f_layerManagerLogging) :jm_append _layerInterface)
        (JR/invoke (this :f_list) :jm_add _layerInterface)))
    
(set jm_appendAt (fn jm_appendAt [this _layerInterface _index]
        (JR/invoke (this :f_layerManagerLogging) :jm_appendAt _layerInterface _index)
        (JR/invoke (this :f_list) :jm_addAt _index _layerInterface)))
    
(set jm_remove (fn jm_remove [this _layerInterface]
        (do
            (JR/invoke (this :f_layerManagerLogging) :jm_remove _layerInterface)
            (var _result (JR/invoke (this :f_list) :jm_remove _layerInterface))
            (JR/invoke (this :f_layerManagerLogging) :jm_removeResult this _layerInterface _result))))
    
(set jm_getLayerAt (fn jm_getLayerAt [this _index]
        (((this :f_list) :f_objectArray) _index)))
    
(set jm_getSize (fn jm_getSize [this]
        (JR/invoke (this :f_list) :jm_size)))
    
(set jm_cleanup (fn jm_cleanup [this]
        (do
            (JR/invoke (this :f_list) :jm_clear)
            (JR/invoke (this :f_layerManagerLogging) :jm_clear)
            (JR/invoke (this :f_tsUtil) :jm_gc)
            (JR/invoke (this :f_tsUtil) :jm_gc))))
    
(set jm_paint (fn jm_paint [this _g _x _y]
        (do
            (var _comp nil)
            (do
                (var _index (JR/invoke (this :f_list) :jm_size))
                (while (>= (set _index (JR/i32 (- _index 1))) 0)
                    (do
                (set _comp (((this :f_list) :f_objectArray) _index))
                (if (and (not (nil? _comp)) (JR/invoke _comp :jm_isVisible))
                    (do
                    (JR/invoke _comp :jm_paint _g)))))))))

(set jproto @{:java-type "LayerManager" :java-interfaces [] :jm_contains jm_contains :types_jm_contains_1 ["Any" "AllBinaryLayer" ]  :jm_contains_1 jm_contains :jm_update jm_update :types_jm_update_1 ["Any" "AllBinaryLayer" ]  :jm_update_1 jm_update :jm_insert jm_insert :types_jm_insert_1 ["Any" "AllBinaryLayer" ]  :jm_insert_1 jm_insert :jm_append jm_append :types_jm_append_1 ["Any" "AllBinaryLayer" ]  :jm_append_1 jm_append :jm_appendAt jm_appendAt :types_jm_appendAt_2 ["Any" "AllBinaryLayer" "INT" ]  :jm_appendAt_2 jm_appendAt :jm_remove jm_remove :types_jm_remove_1 ["Any" "AllBinaryLayer" ]  :jm_remove_1 jm_remove :jm_getLayerAt jm_getLayerAt :jm_getLayerAt_1 jm_getLayerAt :jm_getSize jm_getSize :jm_getSize_0 jm_getSize :jm_cleanup jm_cleanup :jm_cleanup_0 jm_cleanup :jm_paint jm_paint :types_jm_paint_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paint_3 jm_paint})


