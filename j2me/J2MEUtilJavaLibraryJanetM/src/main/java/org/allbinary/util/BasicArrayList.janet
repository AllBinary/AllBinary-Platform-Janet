# Generated Code Do Not Modify
# package org.allbinary.util

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(import ../../../java/lang/System :as System)
(defn- ArrayUtil/jm_getInstance [& args] (JR/call jfile "./ArrayUtil" "jm_getInstance" args))
(defn- BasicArrayListS/jnew_1 [& args] (JR/call jfile "./BasicArrayListS" "jnew_1" args))

#This is a very fast and simple resizable list.
# Java class BasicArrayList
(var jproto nil)
(var jcell_SIZE :jnone)
(var jstatic_SIZE nil)
(var jsetstatic_SIZE nil)
(var jnew_1 nil)
(var jm_addAt nil)
(var jm_add nil)
(var jm_removeAt nil)
(var jm_remove nil)
(var jm_removeAll2 nil)
(var jm_addAll2 nil)
(var jm_addAllList nil)
(var jm_addAll nil)
(var jm_ensureCapacity nil)
(var jm_trimToSize nil)
(var jm_indexOf nil)
(var jm_lastIndexOf nil)
(var jm_get nil)
(var jm_set nil)
(var jm_clear nil)
(var jm_size nil)
(var jm_isEmpty nil)
(var jm_contains nil)
(var jm_toArray nil)
(var jm_toArrayType nil)
(var jm_clone nil)
(var jm_toString nil)

(set jstatic_SIZE (fn jstatic_SIZE []
  (when (= jcell_SIZE :jnone) (set jcell_SIZE ", Size: "))
  jcell_SIZE))
(set jsetstatic_SIZE (fn jsetstatic_SIZE [value] (set jcell_SIZE value)))

    
(set jnew_1 (fn jnew_1 [_objectArray]
    (var this (JR/constructorTable @{:jclass "BasicArrayList" :jname "org.allbinary.util.BasicArrayList" :f_arrayUtil nil :f_objectArray nil :f_currentIndex 0} jproto))
    (put this :f_arrayUtil (ArrayUtil/jm_getInstance))
    
    (put this :f_currentIndex 0)
        (set (this :f_objectArray) _objectArray)
    this))
    
(set jm_addAt (fn jm_addAt [this _index _element]
        (if (or (> _index (this :f_currentIndex)) (< _index 0))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append ((CommonLabels/jm_getInstance) :f_INDEX_LABEL))
            (JR/invoke _stringBuffer :jm_appendint _index)
            (JR/invoke _stringBuffer :jm_append (jstatic_SIZE))
            (JR/invoke _stringBuffer :jm_appendint (this :f_currentIndex))
            (error (JR/newException "IndexOutOfBoundsException" (JR/invoke _stringBuffer :jm_toString)))))
        (JR/invoke this :jm_ensureCapacity (JR/i32 (+ (this :f_currentIndex) 1)))
        (JR/arraycopy (this :f_objectArray) _index (this :f_objectArray) (JR/i32 (+ _index 1)) (JR/i32 (- (this :f_currentIndex) _index)))
        (set ((this :f_objectArray) _index) _element)
        (set (this :f_currentIndex) (JR/i32 (+ (this :f_currentIndex) 1)))))
    
(set jm_add (fn jm_add [this _anyType]
        (JR/invoke this :jm_ensureCapacity (JR/i32 (+ (this :f_currentIndex) 1)))
        (set ((this :f_objectArray) (do (def jold (this :f_currentIndex)) (set (this :f_currentIndex) (JR/i32 (+ (this :f_currentIndex) 1))) jold)) _anyType)
        true))
    
(set jm_removeAt (fn jm_removeAt [this _index]
        (if (>= _index (this :f_currentIndex))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append ((CommonLabels/jm_getInstance) :f_INDEX_LABEL))
            (JR/invoke _stringBuffer :jm_appendint _index)
            (JR/invoke _stringBuffer :jm_append (jstatic_SIZE))
            (JR/invoke _stringBuffer :jm_appendint (this :f_currentIndex))
            (error (JR/newException "IndexOutOfBoundsException" (JR/invoke _stringBuffer :jm_toString)))))
        (var _oldValue ((this :f_objectArray) _index))
        (var _numMoved (JR/i32 (- (JR/i32 (- (this :f_currentIndex) _index)) 1)))
        (if (> _numMoved 0)
            (do
            (JR/arraycopy (this :f_objectArray) (JR/i32 (+ _index 1)) (this :f_objectArray) _index _numMoved)))
        (set ((this :f_objectArray) (set (this :f_currentIndex) (JR/i32 (- (this :f_currentIndex) 1)))) nil)
        _oldValue))
    
(set jm_remove (fn jm_remove [this _anyType]
    (label jreturn
        (if (nil? _anyType)
            (do
            (do
                (var _index 0)
                (while (< _index (this :f_currentIndex))
                    (do
                (if (nil? ((this :f_objectArray) _index))
                    (do
                    (var _numMoved (JR/i32 (- (JR/i32 (- (this :f_currentIndex) _index)) 1)))
                    (if (> _numMoved 0)
                        (do
                        (JR/arraycopy (this :f_objectArray) (JR/i32 (+ _index 1)) (this :f_objectArray) _index _numMoved)))
                    (set ((this :f_objectArray) (set (this :f_currentIndex) (JR/i32 (- (this :f_currentIndex) 1)))) nil)
                    (return jreturn true))))
                    (do (set _index (JR/i32 (+ _index 1)))))))
            (do
            (do
                (var _index 0)
                (while (< _index (this :f_currentIndex))
                    (do
                (if (or (= _anyType ((this :f_objectArray) _index)) (= _anyType ((this :f_objectArray) _index)))
                    (do
                    (var _numMoved (JR/i32 (- (JR/i32 (- (this :f_currentIndex) _index)) 1)))
                    (if (> _numMoved 0)
                        (do
                        (JR/arraycopy (this :f_objectArray) (JR/i32 (+ _index 1)) (this :f_objectArray) _index _numMoved)))
                    (set ((this :f_objectArray) (set (this :f_currentIndex) (JR/i32 (- (this :f_currentIndex) 1)))) nil)
                    (return jreturn true))))
                    (do (set _index (JR/i32 (+ _index 1))))))))
        (return jreturn false))))
    
(set jm_removeAll2 (fn jm_removeAll2 [this _list]
        (var _result true)
        (var _size (JR/invoke _list :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (if (JR/invoke this :jm_remove (JR/invoke _list :jm_get _index))
                (do
                nil)
                (do
                (set _result false))))
                (do (set _index (JR/i32 (+ _index 1))))))
        _result))
    
(set jm_addAll2 (fn jm_addAll2 [this _list]
        (JR/invoke this :jm_ensureCapacity (JR/add (this :f_currentIndex) (_list :f_currentIndex) true))
        (var _listSize (_list :f_currentIndex))
        (do
            (var _index 0)
            (while (< _index _listSize)
                (do
            (set ((this :f_objectArray) (do (def jold (this :f_currentIndex)) (set (this :f_currentIndex) (JR/i32 (+ (this :f_currentIndex) 1))) jold)) ((_list :f_objectArray) _index)))
                (do (set _index (JR/i32 (+ _index 1))))))
        true))
    
(set jm_addAllList (fn jm_addAllList [this _list]
        (var _newObjectArray (JR/invoke _list :jm_toArray))
        (JR/invoke this :jm_addAll _newObjectArray)))
    
(set jm_addAll (fn jm_addAll [this _newObjectArray]
        (var _numSize (length _newObjectArray))
        (JR/invoke this :jm_ensureCapacity (JR/i32 (+ (this :f_currentIndex) _numSize)))
        (JR/arraycopy _newObjectArray 0 (this :f_objectArray) (this :f_currentIndex) _numSize)
        (set (this :f_currentIndex) (JR/i32 (+ (this :f_currentIndex) _numSize)))
        (not= _numSize 0)))
    
(set jm_ensureCapacity (fn jm_ensureCapacity [this _minSize]
        (var _oldCapacity (length (this :f_objectArray)))
        (if (> _minSize _oldCapacity)
            (do
            (var _newCapacity (JR/i32 (+ (brshift (JR/i32 (* _oldCapacity 3)) 1) 1)))
            (if (< _newCapacity _minSize)
                (do
                (set _newCapacity _minSize)))
            (set (this :f_objectArray) (JR/invoke (this :f_arrayUtil) :jm_copyOf (this :f_objectArray) _newCapacity))))))
    
(set jm_trimToSize (fn jm_trimToSize [this]
        (var _oldCapacity (length (this :f_objectArray)))
        (if (< (this :f_currentIndex) _oldCapacity)
            (do
            (set (this :f_objectArray) (JR/invoke (this :f_arrayUtil) :jm_copyOf (this :f_objectArray) (this :f_currentIndex)))))))
    
(set jm_indexOf (fn jm_indexOf [this _anyType]
    (label jreturn
        (if (nil? _anyType)
            (do
            (do
                (var _i 0)
                (while (< _i (this :f_currentIndex))
                    (do
                (if (nil? ((this :f_objectArray) _i))
                    (do
                    (return jreturn _i))))
                    (do (set _i (JR/i32 (+ _i 1)))))))
            (do
            (do
                (var _i 0)
                (while (< _i (this :f_currentIndex))
                    (do
                (if (= _anyType ((this :f_objectArray) _i))
                    (do
                    (return jreturn _i))))
                    (do (set _i (JR/i32 (+ _i 1))))))))
        (return jreturn (JR/i32 (- 1))))))
    
(set jm_lastIndexOf (fn jm_lastIndexOf [this _anyType]
    (label jreturn
        (if (nil? _anyType)
            (do
            (do
                (var _i (JR/i32 (- (this :f_currentIndex) 1)))
                (while (>= _i 0)
                    (do
                (if (nil? ((this :f_objectArray) _i))
                    (do
                    (return jreturn _i))))
                    (do (set _i (JR/i32 (- _i 1)))))))
            (do
            (do
                (var _i (JR/i32 (- (this :f_currentIndex) 1)))
                (while (>= _i 0)
                    (do
                (if (= _anyType ((this :f_objectArray) _i))
                    (do
                    (return jreturn _i))))
                    (do (set _i (JR/i32 (- _i 1))))))))
        (return jreturn (JR/i32 (- 1))))))
    
(set jm_get (fn jm_get [this _index]
        (if (>= _index (this :f_currentIndex))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append ((CommonLabels/jm_getInstance) :f_INDEX_LABEL))
            (JR/invoke _stringBuffer :jm_appendint _index)
            (JR/invoke _stringBuffer :jm_append (jstatic_SIZE))
            (JR/invoke _stringBuffer :jm_appendint (this :f_currentIndex))
            (error (JR/newException "IndexOutOfBoundsException" (JR/invoke _stringBuffer :jm_toString)))))
        ((this :f_objectArray) _index)))
    
(set jm_set (fn jm_set [this _index _element]
        (if (>= _index (this :f_currentIndex))
            (do
            (var _stringBuffer (StringMaker/jnew_0))
            (JR/invoke _stringBuffer :jm_append ((CommonLabels/jm_getInstance) :f_INDEX_LABEL))
            (JR/invoke _stringBuffer :jm_appendint _index)
            (JR/invoke _stringBuffer :jm_append (jstatic_SIZE))
            (JR/invoke _stringBuffer :jm_appendint (this :f_currentIndex))
            (error (JR/newException "IndexOutOfBoundsException" (JR/invoke _stringBuffer :jm_toString)))))
        (var _oldValue ((this :f_objectArray) _index))
        (set ((this :f_objectArray) _index) _element)
        _oldValue))
    
(set jm_clear (fn jm_clear [this]
        (do
            (var _i 0)
            (while (< _i (this :f_currentIndex))
                (do
            (set ((this :f_objectArray) _i) nil))
                (do (set _i (JR/i32 (+ _i 1))))))
        (set (this :f_currentIndex) 0)))
    
(set jm_size (fn jm_size [this]
        (this :f_currentIndex)))
    
(set jm_isEmpty (fn jm_isEmpty [this]
        (= (this :f_currentIndex) 0)))
    
(set jm_contains (fn jm_contains [this _anyType]
        (>= (JR/invoke this :jm_indexOf _anyType) 0)))
    
(set jm_toArray (fn jm_toArray [this]
        (JR/invoke (this :f_arrayUtil) :jm_copyOf (this :f_objectArray) (this :f_currentIndex))))
    
(set jm_toArrayType (fn jm_toArrayType [this _objectArray]
        (if (< (length _objectArray) (this :f_currentIndex))
            (do
            (break (JR/invoke (this :f_arrayUtil) :jm_copyOfType (this :f_objectArray) (this :f_currentIndex) (JR/classOf _objectArray)))))
        (JR/arraycopy (this :f_objectArray) 0 _objectArray 0 (this :f_currentIndex))
        (if (> (length _objectArray) (this :f_currentIndex))
            (do
            (set (_objectArray (this :f_currentIndex)) nil)))
        (break _objectArray)))
    
(set jm_clone (fn jm_clone [this]
        (var _size (JR/invoke this :jm_size))
        (var _list (BasicArrayListS/jnew_1 _size))
        (var _anyType nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _anyType ((this :f_objectArray) _index))
            (JR/invoke _list :jm_add _anyType))
                (do (set _index (JR/i32 (+ _index 1))))))
        _list))
    
(set jm_toString (fn jm_toString [this]
        (var _COMMA_SEP ((CommonSeps/jm_getInstance) :f_COMMA_SEP))
        (var _stringBuffer (StringMaker/jnew_0))
        (do
            (var _index 0)
            (while (< _index (this :f_currentIndex))
                (do
            (JR/invoke _stringBuffer :jm_append (JR/toString ((this :f_objectArray) _index)))
            (JR/invoke _stringBuffer :jm_append _COMMA_SEP))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "BasicArrayList" :java-interfaces [] :jm_addAt jm_addAt :types_jm_addAt_2 ["Any" "INT" "Any" ]  :jm_addAt_2 jm_addAt :jm_add jm_add :types_jm_add_1 ["Any" "Any" ]  :jm_add_1 jm_add :jm_removeAt jm_removeAt :jm_removeAt_1 jm_removeAt :jm_remove jm_remove :types_jm_remove_1 ["Any" "Any" ]  :jm_remove_1 jm_remove :jm_removeAll2 jm_removeAll2 :types_jm_removeAll2_1 ["Any" "BasicArrayList" ]  :jm_removeAll2_1 jm_removeAll2 :jm_addAll2 jm_addAll2 :types_jm_addAll2_1 ["Any" "BasicArrayList" ]  :jm_addAll2_1 jm_addAll2 :jm_addAllList jm_addAllList :types_jm_addAllList_1 ["Any" "BasicArrayList" ]  :jm_addAllList_1 jm_addAllList :jm_addAll jm_addAll :jm_addAll_1 jm_addAll :jm_ensureCapacity jm_ensureCapacity :jm_ensureCapacity_1 jm_ensureCapacity :jm_trimToSize jm_trimToSize :jm_trimToSize_0 jm_trimToSize :jm_indexOf jm_indexOf :types_jm_indexOf_1 ["Any" "Any" ]  :jm_indexOf_1 jm_indexOf :jm_lastIndexOf jm_lastIndexOf :types_jm_lastIndexOf_1 ["Any" "Any" ]  :jm_lastIndexOf_1 jm_lastIndexOf :jm_get jm_get :jm_get_1 jm_get :jm_set jm_set :types_jm_set_2 ["Any" "INT" "Any" ]  :jm_set_2 jm_set :jm_clear jm_clear :jm_clear_0 jm_clear :jm_size jm_size :jm_size_0 jm_size :jm_isEmpty jm_isEmpty :jm_isEmpty_0 jm_isEmpty :jm_contains jm_contains :types_jm_contains_1 ["Any" "Any" ]  :jm_contains_1 jm_contains :jm_toArray jm_toArray :jm_toArray_0 jm_toArray :jm_toArrayType jm_toArrayType :jm_toArrayType_1 jm_toArrayType :jm_clone jm_clone :jm_clone_0 jm_clone :jm_toString jm_toString :jm_toString_0 jm_toString})


