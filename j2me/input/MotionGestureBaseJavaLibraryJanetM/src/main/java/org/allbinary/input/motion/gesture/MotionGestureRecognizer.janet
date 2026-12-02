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
# package org.allbinary.input.motion.gesture

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Line/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/Line" "jnew_2" args))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- MotionGestureConfigurationFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/gesture/configuration/MotionGestureConfigurationFactory" "jm_getInstance" args))
(defn- BasicMotionGesturesHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/gesture/observer/BasicMotionGesturesHandler" "jm_getInstance" args))
(defn- MotionEventCircularPool/jm_createPool [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/gesture/observer/MotionEventCircularPool" "jm_createPool" args))
(defn- MovedMotionGesturesHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/gesture/observer/MovedMotionGesturesHandler" "jm_getInstance" args))
(defn- ScrolledMotionGesturesHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/motion/gesture/observer/ScrolledMotionGesturesHandler" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- J2SEMath/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/math/J2SEMath" "jm_getInstance" args))
(defn- BasicEventHandler/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/util/event/handler/BasicEventHandler" "jnew_0" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../../java/lang/Math :as Math)
(defn- TouchMotionGestureFactory/jm_getInstance [& args] (JR/call jfile "./TouchMotionGestureFactory" "jm_getInstance" args))

# Java class MotionGestureRecognizer
(var jproto nil)
(var jnew_1 nil)
(var jm_processPressedMotionEvent nil)
(var jm_processReleasedMotionEvent nil)
(var jm_processDraggedMotionEvent nil)
(var jm_processMovedMotionEvent nil)
(var jm_processScrolledMotionEvent nil)
(var jm_getMotionGesturesHandler nil)

    
(set jnew_1 (fn jnew_1 [_id]
    (var this (JR/constructorTable @{:jclass "MotionGestureRecognizer" :jname "org.allbinary.input.motion.gesture.MotionGestureRecognizer" :f_logUtil nil :f_j2seMath nil :f_origin nil :f_previous nil :f_intermediate nil :f_line nil :f_motionGesturesHandler nil :f_movedMotionGesturesHandler nil :f_scrolledMotionGesturesHandler nil :f_motionEventCircularPool nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_j2seMath (J2SEMath/jm_getInstance))
    (put this :f_origin ((PointFactory/jm_getInstance) :f_ZERO_ZERO))
    (put this :f_previous (this :f_origin))
    (put this :f_intermediate (this :f_origin))
    (put this :f_line (Line/jnew_2 (this :f_origin) (this :f_origin)))
    
    
    
    
        (set (this :f_motionEventCircularPool) (MotionEventCircularPool/jm_createPool _id))
        (var _motionGesturesHandler (BasicEventHandler/jnew_0))
        (var _movedMotionGesturesHandler _motionGesturesHandler)
        (var _scrolledMotionGesturesHandler _motionGesturesHandler)
        (try
            (do
            (set _motionGesturesHandler (BasicMotionGesturesHandler/jm_getInstance))
            (set _movedMotionGesturesHandler (MovedMotionGesturesHandler/jm_getInstance))
            (set _scrolledMotionGesturesHandler (ScrolledMotionGesturesHandler/jm_getInstance)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (var _commonStrings (CommonStrings/jm_getInstance))
            (JR/invoke (this :f_logUtil) :jm_put (_commonStrings :f_EXCEPTION) this (_commonStrings :f_CONSTRUCTOR) _e))))
        (set (this :f_motionGesturesHandler) _motionGesturesHandler)
        (set (this :f_movedMotionGesturesHandler) _movedMotionGesturesHandler)
        (set (this :f_scrolledMotionGesturesHandler) _scrolledMotionGesturesHandler)
    this))
    
(set jm_processPressedMotionEvent (fn jm_processPressedMotionEvent [this _current _deviceId _button]
        (set (this :f_intermediate) (this :f_origin))
        (set (this :f_previous) (this :f_origin))
        (var _event (JR/invoke (this :f_motionEventCircularPool) :jm_getInstance ((TouchMotionGestureFactory/jm_getInstance) :f_PRESSED)))
        (JR/invoke _event :jm_setPreviousPoint (this :f_previous))
        (JR/invoke _event :jm_setCurrentPoint _current)
        (JR/invoke (this :f_motionGesturesHandler) :jm_fireEvent _event)
        true))
    
(set jm_processReleasedMotionEvent (fn jm_processReleasedMotionEvent [this _current _deviceId _button]
        (var _event (JR/invoke (this :f_motionEventCircularPool) :jm_getInstance ((TouchMotionGestureFactory/jm_getInstance) :f_RELEASED)))
        (JR/invoke _event :jm_setPreviousPoint (this :f_previous))
        (JR/invoke _event :jm_setCurrentPoint _current)
        (JR/invoke (this :f_motionGesturesHandler) :jm_fireEvent _event)
        true))
    
(set jm_processDraggedMotionEvent (fn jm_processDraggedMotionEvent [this _current _deviceId _buttonMask]
        (if (or (= (this :f_previous) (this :f_origin)) (= (this :f_intermediate) (this :f_origin)))
            (do
            (set (this :f_previous) _current)
            (set (this :f_intermediate) _current)
            (break)))
        (JR/invoke (this :f_line) :jm_setP1 (this :f_previous))
        (JR/invoke (this :f_line) :jm_setP2 _current)
        (var _minimumMotionGesture (JR/invoke (MotionGestureConfigurationFactory/jm_getInstance) :jm_getMinimumMotionGesture))
        (if (and (< (JR/invoke (this :f_j2seMath) :jm_abs (JR/invoke (this :f_line) :jm_getDeltaX)) _minimumMotionGesture) (< (JR/invoke (this :f_j2seMath) :jm_abs (JR/invoke (this :f_line) :jm_getDeltaY)) _minimumMotionGesture))
            (do
            (set (this :f_intermediate) _current)
            (break)))
        (var _gradient (JR/invoke (this :f_line) :jm_getGradient))
        (var _absGradient (JR/invoke (this :f_j2seMath) :jm_abs _gradient))
        (var _conf (MotionGestureConfigurationFactory/jm_getInstance))
        (var _touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
        (var _newMotionGesture (_touchMotionGestureFactory :f_NO_MOTION))
        (var _diagonalToleranceHigher 12.0)
        (var _diagonalToleranceLower 12.0)
        (if (JR/invoke _conf :jm_isDiagonalMotionGestureAllowed)
            (do
            (set _diagonalToleranceHigher (JR/i32 (- 90 (JR/invoke _conf :jm_getDiagonalTolerance))))
            (set _diagonalToleranceLower (JR/invoke _conf :jm_getDiagonalTolerance))))
        (if (> _absGradient (math/tan (* _diagonalToleranceHigher (/ math/pi 180))))
            (do
            (if (> (JR/invoke (this :f_line) :jm_getDeltaY) 0)
                (do
                (set _newMotionGesture (_touchMotionGestureFactory :f_UP)))
                (do
                (set _newMotionGesture (_touchMotionGestureFactory :f_DOWN)))))
            (do
            (if (< _absGradient (math/tan (* _diagonalToleranceLower (/ math/pi 180))))
                (do
                (if (> (JR/invoke (this :f_line) :jm_getDeltaX) 0)
                    (do
                    (set _newMotionGesture (_touchMotionGestureFactory :f_LEFT)))
                    (do
                    (set _newMotionGesture (_touchMotionGestureFactory :f_RIGHT)))))
                (do
                (if (> _gradient 0)
                    (do
                    (if (> (JR/invoke (this :f_line) :jm_getDeltaX) 0)
                        (do
                        (set _newMotionGesture (_touchMotionGestureFactory :f_DIAGONAL_UP_LEFT)))
                        (do
                        (set _newMotionGesture (_touchMotionGestureFactory :f_DIAGONAL_DOWN_RIGHT)))))
                    (do
                    (if (> (JR/invoke (this :f_line) :jm_getDeltaX) 0)
                        (do
                        (set _newMotionGesture (_touchMotionGestureFactory :f_DIAGONAL_DOWN_LEFT)))
                        (do
                        (set _newMotionGesture (_touchMotionGestureFactory :f_DIAGONAL_UP_RIGHT))))))))))
        (set (this :f_previous) _current)
        (set (this :f_intermediate) _current)
        (var _event (JR/invoke (this :f_motionEventCircularPool) :jm_getInstance _newMotionGesture))
        (JR/invoke _event :jm_setPreviousPoint (this :f_previous))
        (JR/invoke _event :jm_setCurrentPoint _current)
        (JR/invoke (this :f_motionGesturesHandler) :jm_fireEvent _event)
        (break)))
    
(set jm_processMovedMotionEvent (fn jm_processMovedMotionEvent [this _current _deviceId _button]
        (var _event (JR/invoke (this :f_motionEventCircularPool) :jm_getInstance ((TouchMotionGestureFactory/jm_getInstance) :f_NO_MOTION)))
        (JR/invoke _event :jm_setPreviousPoint (this :f_previous))
        (JR/invoke _event :jm_setCurrentPoint _current)
        (JR/invoke (this :f_movedMotionGesturesHandler) :jm_fireEvent _event)
        true))
    
(set jm_processScrolledMotionEvent (fn jm_processScrolledMotionEvent [this _current _deviceId _button]
        (var _touchMotionGestureFactory (TouchMotionGestureFactory/jm_getInstance))
        (var _newMotionGesture (_touchMotionGestureFactory :f_NO_MOTION))
        (if (> _button 0)
            (do
            (set _newMotionGesture (_touchMotionGestureFactory :f_SCROLL_UP)))
            (if (< _button 0)
            (do
            (set _newMotionGesture (_touchMotionGestureFactory :f_SCROLL_DOWN)))))
        (var _event (JR/invoke (this :f_motionEventCircularPool) :jm_getInstance _newMotionGesture))
        (JR/invoke _event :jm_setPreviousPoint (this :f_previous))
        (JR/invoke _event :jm_setCurrentPoint _current)
        (JR/invoke (this :f_scrolledMotionGesturesHandler) :jm_fireEvent _event)
        true))
    
(set jm_getMotionGesturesHandler (fn jm_getMotionGesturesHandler [this]
        (this :f_motionGesturesHandler)))

(set jproto @{:java-type "MotionGestureRecognizer" :java-interfaces [] :jm_processPressedMotionEvent jm_processPressedMotionEvent :types_jm_processPressedMotionEvent_3 ["Any" "GPoint" "INT" "INT" ]  :jm_processPressedMotionEvent_3 jm_processPressedMotionEvent :jm_processReleasedMotionEvent jm_processReleasedMotionEvent :types_jm_processReleasedMotionEvent_3 ["Any" "GPoint" "INT" "INT" ]  :jm_processReleasedMotionEvent_3 jm_processReleasedMotionEvent :jm_processDraggedMotionEvent jm_processDraggedMotionEvent :types_jm_processDraggedMotionEvent_3 ["Any" "GPoint" "INT" "INT" ]  :jm_processDraggedMotionEvent_3 jm_processDraggedMotionEvent :jm_processMovedMotionEvent jm_processMovedMotionEvent :types_jm_processMovedMotionEvent_3 ["Any" "GPoint" "INT" "INT" ]  :jm_processMovedMotionEvent_3 jm_processMovedMotionEvent :jm_processScrolledMotionEvent jm_processScrolledMotionEvent :types_jm_processScrolledMotionEvent_3 ["Any" "GPoint" "INT" "INT" ]  :jm_processScrolledMotionEvent_3 jm_processScrolledMotionEvent :jm_getMotionGesturesHandler jm_getMotionGesturesHandler :jm_getMotionGesturesHandler_0 jm_getMotionGesturesHandler})


