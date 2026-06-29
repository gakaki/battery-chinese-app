package com.qingfeng.bms

import android.annotation.SuppressLint
import android.content.Context
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Build
import android.provider.Settings
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.view.WindowManager
import android.widget.LinearLayout
import android.widget.TextView
import kotlin.math.roundToInt

class DynamicIslandOverlay(private val context: Context) {
    private val windowManager: WindowManager = context.getSystemService(WindowManager::class.java)
    private var rootView: LinearLayout? = null
    private var socText: TextView? = null
    private var detailText: TextView? = null
    private var params: WindowManager.LayoutParams? = null
    private var attached = false

    fun update(state: BmsUiState) {
        if (!Settings.canDrawOverlays(context)) {
            hide()
            return
        }

        if (!state.isConnected && !state.isScanning && state.statusLine == "已断开") {
            hide()
            return
        }

        ensureView()
        val telemetry = state.telemetry
        val hasAlarm = state.alarms.isNotEmpty()
        val accent = when {
            hasAlarm -> Color.rgb(255, 91, 91)
            telemetry.soc in 1..20 -> Color.rgb(255, 180, 65)
            state.isConnected -> Color.rgb(65, 216, 153)
            else -> Color.rgb(154, 166, 180)
        }

        socText?.text = if (state.isConnected) "${telemetry.soc}%" else "BMS"
        socText?.setTextColor(accent)
        detailText?.text = if (state.isConnected) {
            "${"%.2f".format(telemetry.totalVoltage)}V · ${"%.2f".format(telemetry.current)}A · ${telemetry.statusText}"
        } else {
            state.statusLine
        }
        rootView?.background = capsuleBackground(accent)

        val view = rootView ?: return
        val layoutParams = params ?: return
        if (!attached) {
            runCatching {
                windowManager.addView(view, layoutParams)
                attached = true
            }
        } else {
            runCatching { windowManager.updateViewLayout(view, layoutParams) }
        }
    }

    fun hide() {
        val view = rootView ?: return
        if (attached) {
            runCatching { windowManager.removeView(view) }
            attached = false
        }
    }

    @SuppressLint("ClickableViewAccessibility")
    private fun ensureView() {
        if (rootView != null && params != null) return

        val soc = TextView(context).apply {
            textSize = 18f
            typeface = Typeface.DEFAULT_BOLD
            includeFontPadding = false
            minWidth = dp(48)
            gravity = Gravity.CENTER
        }
        val detail = TextView(context).apply {
            textSize = 12f
            setTextColor(Color.WHITE)
            includeFontPadding = false
            maxLines = 1
        }
        socText = soc
        detailText = detail

        rootView = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(16), dp(9), dp(16), dp(9))
            elevation = dp(8).toFloat()
            addView(soc, LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT))
            addView(detail, LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT).apply {
                leftMargin = dp(8)
            })
            setOnTouchListener(DragTouchListener())
        }

        params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.WRAP_CONTENT,
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY,
            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN or
                WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
            PixelFormat.TRANSLUCENT,
        ).apply {
            gravity = Gravity.TOP or Gravity.CENTER_HORIZONTAL
            y = statusBarHeight() + dp(6)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
            }
        }
    }

    private fun capsuleBackground(accent: Int): GradientDrawable {
        return GradientDrawable().apply {
            shape = GradientDrawable.RECTANGLE
            cornerRadius = dp(28).toFloat()
            setColor(Color.argb(238, 12, 18, 16))
            setStroke(dp(1), accent)
        }
    }

    private fun statusBarHeight(): Int {
        val resourceId = context.resources.getIdentifier("status_bar_height", "dimen", "android")
        return if (resourceId > 0) context.resources.getDimensionPixelSize(resourceId) else dp(24)
    }

    private fun dp(value: Int): Int {
        return (value * context.resources.displayMetrics.density).roundToInt()
    }

    private inner class DragTouchListener : View.OnTouchListener {
        private var startX = 0
        private var startY = 0
        private var downRawX = 0f
        private var downRawY = 0f

        override fun onTouch(view: View, event: MotionEvent): Boolean {
            val layoutParams = params ?: return false
            when (event.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    startX = layoutParams.x
                    startY = layoutParams.y
                    downRawX = event.rawX
                    downRawY = event.rawY
                    return true
                }
                MotionEvent.ACTION_MOVE -> {
                    layoutParams.x = startX + (event.rawX - downRawX).roundToInt()
                    layoutParams.y = (startY + (event.rawY - downRawY).roundToInt()).coerceAtLeast(0)
                    val viewToMove = rootView ?: return false
                    runCatching { windowManager.updateViewLayout(viewToMove, layoutParams) }
                    return true
                }
                MotionEvent.ACTION_UP,
                MotionEvent.ACTION_CANCEL -> return true
            }
            return false
        }
    }
}
