package com.dcloud.android.p019v4.view.accessibility;

import android.graphics.Rect;
import android.view.accessibility.AccessibilityWindowInfo;
import androidx.core.view.inputmethod.EditorInfoCompat$$ExternalSyntheticApiModelOutline0;

/* JADX INFO: loaded from: classes.dex */
class AccessibilityWindowInfoCompatApi21 {
    AccessibilityWindowInfoCompatApi21() {
    }

    public static void getBoundsInScreen(Object obj, Rect rect) {
        EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).getBoundsInScreen(rect);
    }

    public static Object getChild(Object obj, int i) {
        return EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).getChild(i);
    }

    public static int getChildCount(Object obj) {
        return EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).getChildCount();
    }

    public static int getId(Object obj) {
        return EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).getId();
    }

    public static int getLayer(Object obj) {
        return EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).getLayer();
    }

    public static Object getParent(Object obj) {
        return EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).getParent();
    }

    public static Object getRoot(Object obj) {
        return EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).getRoot();
    }

    public static int getType(Object obj) {
        return EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).getType();
    }

    public static boolean isAccessibilityFocused(Object obj) {
        return EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).isAccessibilityFocused();
    }

    public static boolean isActive(Object obj) {
        return EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).isActive();
    }

    public static boolean isFocused(Object obj) {
        return EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).isFocused();
    }

    public static Object obtain() {
        return AccessibilityWindowInfo.obtain();
    }

    public static void recycle(Object obj) {
        EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj).recycle();
    }

    public static Object obtain(Object obj) {
        return AccessibilityWindowInfo.obtain(EditorInfoCompat$$ExternalSyntheticApiModelOutline0.m595m(obj));
    }
}
