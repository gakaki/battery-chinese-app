package com.kevin.dialog;

import android.app.Dialog;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.drawable.ColorDrawable;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import androidx.fragment.app.DialogFragment;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.huawei.hms.push.constant.RemoteMessageConst;
import com.umeng.analytics.pro.d;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: BaseDialog.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0010\u0015\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\b&\u0018\u0000 72\u00020\u0001:\u00017B\u0005¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00002\b\b\u0001\u0010\u0003\u001a\u00020\u0004J\u000e\u0010\u0015\u001a\u00020\u00002\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\u00002\u0006\u0010\u0016\u001a\u00020\bJ\u000e\u0010\t\u001a\u00020\u00002\u0006\u0010\u0016\u001a\u00020\bJ$\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u001eH&J\u000e\u0010\n\u001a\u00020\u00002\u0006\u0010\n\u001a\u00020\bJ\u000e\u0010\u000b\u001a\u00020\u00002\u0006\u0010\u000b\u001a\u00020\u0006J\u0010\u0010\f\u001a\u00020\u00002\b\b\u0001\u0010\f\u001a\u00020\u0004J\u0010\u0010\u000f\u001a\u00020\u00002\b\b\u0001\u0010\u000f\u001a\u00020\u0004J\u0012\u0010\u001f\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u0012\u0010#\u001a\u00020$2\b\u0010!\u001a\u0004\u0018\u00010\"H\u0016J&\u0010%\u001a\u0004\u0018\u00010\u00182\u0006\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u001e2\b\u0010!\u001a\u0004\u0018\u00010\"H\u0016J\u0010\u0010&\u001a\u00020 2\u0006\u0010'\u001a\u00020\"H\u0016J\b\u0010(\u001a\u00020 H\u0016J&\u0010\u0010\u001a\u00020\u00002\u0006\u0010)\u001a\u00020\u00062\u0006\u0010*\u001a\u00020\u00062\u0006\u0010+\u001a\u00020\u00062\u0006\u0010,\u001a\u00020\u0006J\u0006\u0010-\u001a\u00020 J\u0010\u0010.\u001a\u00020\u00062\u0006\u0010/\u001a\u00020\u0006H\u0002J\u0010\u00100\u001a\u00020 2\u0006\u00101\u001a\u00020$H\u0002J\u0018\u00102\u001a\u00020 2\u0006\u00103\u001a\u0002042\u0006\u00105\u001a\u000206H\u0016J\u0010\u0010\u0012\u001a\u00020\u00002\b\b\u0001\u0010\u0012\u001a\u00020\u0004J\u000e\u0010\u0013\u001a\u00020\u00002\u0006\u0010\u0013\u001a\u00020\u0006J\u000e\u0010\u0014\u001a\u00020\u00002\u0006\u0010\u0014\u001a\u00020\u0006R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0011\u0010\r\u001a\u00020\b8F¢\u0006\u0006\u001a\u0004\b\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000¨\u00068"}, d2 = {"Lcom/kevin/dialog/BaseDialog;", "Landroidx/fragment/app/DialogFragment;", "()V", "alpha", "", "animStyle", "", "canceledBack", "", "canceledOnTouchOutside", "dimEnabled", "gravity", "height", "isShowing", "()Z", "offsetY", "padding", "", "width", "x", "y", "animations", "cancel", "createView", "Landroid/view/View;", d.R, "Landroid/content/Context;", "inflater", "Landroid/view/LayoutInflater;", "container", "Landroid/view/ViewGroup;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onCreateDialog", "Landroid/app/Dialog;", "onCreateView", "onSaveInstanceState", "outState", "onStart", "left", "top", "right", "bottom", "remove", "scaleValue", "pxVal", "setDialog", "dialog", "show", "manager", "Landroidx/fragment/app/FragmentManager;", RemoteMessageConst.Notification.TAG, "", "Companion", "dialog_release"}, k = 1, mv = {1, 1, 13})
public abstract class BaseDialog extends DialogFragment {
    private int animStyle;
    private float height;
    private float offsetY;
    private int[] padding;
    private int x;
    private int y;
    private static final String SAVED_GRAVITY = "SAVED_GRAVITY";
    private static final String SAVED_TOUCH_OUT = "SAVED_TOUCH_OUT";
    private static final String SAVED_CANCELED_BACK = "SAVED_CANCELED_BACK";
    private static final String SAVED_WIDTH = "SAVED_WIDTH";
    private static final String SAVED_HEIGHT = "SAVED_HEIGHT";
    private static final String SAVED_OFFSET_Y = "SAVED_OFFSET_Y";
    private static final String SAVED_PADDING = "SAVED_PADDING";
    private static final String SAVED_ANIM_STYLE = "SAVED_ANIM_STYLE";
    private static final String SAVED_DIM_ENABLED = "SAVED_DIM_ENABLED";
    private static final String SAVED_ALPHA = "SAVED_ALPHA";
    private static final String SAVED_X = "SAVED_X";
    private static final String SAVED_Y = "SAVED_Y";
    private int gravity = 17;
    private boolean canceledOnTouchOutside = true;
    private boolean canceledBack = true;
    private float width = 0.9f;
    private boolean dimEnabled = true;
    private float alpha = 1.0f;

    public abstract View createView(Context context, LayoutInflater inflater, ViewGroup container);

    public final boolean isShowing() {
        if (getDialog() != null) {
            Dialog dialog = getDialog();
            Intrinsics.checkExpressionValueIsNotNull(dialog, "dialog");
            if (dialog.isShowing()) {
                return true;
            }
        }
        return false;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setStyle(1, 0);
        if (savedInstanceState != null) {
            this.gravity = savedInstanceState.getInt(SAVED_GRAVITY);
            this.canceledOnTouchOutside = savedInstanceState.getBoolean(SAVED_TOUCH_OUT);
            this.canceledBack = savedInstanceState.getBoolean(SAVED_CANCELED_BACK);
            this.width = savedInstanceState.getFloat(SAVED_WIDTH);
            this.height = savedInstanceState.getFloat(SAVED_HEIGHT);
            this.offsetY = savedInstanceState.getFloat(SAVED_OFFSET_Y);
            this.padding = savedInstanceState.getIntArray(SAVED_PADDING);
            this.animStyle = savedInstanceState.getInt(SAVED_ANIM_STYLE);
            this.dimEnabled = savedInstanceState.getBoolean(SAVED_DIM_ENABLED);
            this.alpha = savedInstanceState.getFloat(SAVED_ALPHA);
            this.x = savedInstanceState.getInt(SAVED_X);
            this.y = savedInstanceState.getInt(SAVED_Y);
        }
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onSaveInstanceState(Bundle outState) {
        Intrinsics.checkParameterIsNotNull(outState, "outState");
        super.onSaveInstanceState(outState);
        outState.putInt(SAVED_GRAVITY, this.gravity);
        outState.putBoolean(SAVED_TOUCH_OUT, this.canceledOnTouchOutside);
        outState.putBoolean(SAVED_CANCELED_BACK, this.canceledBack);
        outState.putFloat(SAVED_WIDTH, this.width);
        outState.putFloat(SAVED_HEIGHT, this.height);
        outState.putFloat(SAVED_OFFSET_Y, this.offsetY);
        int[] iArr = this.padding;
        if (iArr != null) {
            outState.putIntArray(SAVED_PADDING, iArr);
        }
        outState.putInt(SAVED_ANIM_STYLE, this.animStyle);
        outState.putBoolean(SAVED_DIM_ENABLED, this.dimEnabled);
        outState.putFloat(SAVED_ALPHA, this.alpha);
        outState.putInt(SAVED_X, this.x);
        outState.putInt(SAVED_Y, this.y);
    }

    @Override // androidx.fragment.app.DialogFragment
    public Dialog onCreateDialog(Bundle savedInstanceState) {
        Dialog dialogOnCreateDialog = super.onCreateDialog(savedInstanceState);
        Intrinsics.checkExpressionValueIsNotNull(dialogOnCreateDialog, "super.onCreateDialog(savedInstanceState)");
        Window window = dialogOnCreateDialog.getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(0));
        }
        Window window2 = dialogOnCreateDialog.getWindow();
        if (window2 != null) {
            window2.requestFeature(1);
        }
        return dialogOnCreateDialog;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater inflater, ViewGroup container, Bundle savedInstanceState) {
        Intrinsics.checkParameterIsNotNull(inflater, "inflater");
        View viewCreateView = createView(getContext(), inflater, container);
        viewCreateView.setAlpha(this.alpha);
        return viewCreateView;
    }

    @Override // androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public void onStart() {
        Dialog dialog = getDialog();
        if (dialog != null) {
            dialog.setCanceledOnTouchOutside(this.canceledOnTouchOutside);
            dialog.setCancelable(this.canceledBack);
            setDialog(dialog);
        }
        super.onStart();
    }

    private final void setDialog(Dialog dialog) {
        Window window = dialog.getWindow();
        if (window == null) {
            Intrinsics.throwNpe();
        }
        window.setBackgroundDrawableResource(android.R.color.transparent);
        WindowManager.LayoutParams attributes = window.getAttributes();
        DisplayMetrics displayMetrics = new DisplayMetrics();
        FragmentActivity activity = getActivity();
        if (activity == null) {
            Intrinsics.throwNpe();
        }
        Intrinsics.checkExpressionValueIsNotNull(activity, "activity!!");
        WindowManager windowManager = activity.getWindowManager();
        Intrinsics.checkExpressionValueIsNotNull(windowManager, "activity!!.windowManager");
        windowManager.getDefaultDisplay().getMetrics(displayMetrics);
        attributes.width = (int) (displayMetrics.widthPixels * this.width);
        if (this.height > 0) {
            attributes.height = (int) (displayMetrics.heightPixels * this.height);
        }
        attributes.gravity = this.gravity;
        attributes.x = this.x;
        attributes.y = this.y;
        if (this.offsetY != 0.0f) {
            attributes.y = (int) (displayMetrics.heightPixels * this.offsetY);
        }
        int[] iArr = this.padding;
        if (iArr != null) {
            if (iArr == null) {
                Intrinsics.throwNpe();
            }
            attributes.width = -1;
            window.getDecorView().setPadding(scaleValue(iArr[0]), scaleValue(iArr[1]), scaleValue(iArr[2]), scaleValue(iArr[3]));
        }
        int i = this.animStyle;
        if (i != 0) {
            window.setWindowAnimations(i);
        }
        if (this.dimEnabled) {
            window.addFlags(2);
        } else {
            window.clearFlags(2);
        }
        window.setAttributes(attributes);
    }

    @Override // androidx.fragment.app.DialogFragment
    public void show(FragmentManager manager, String tag) {
        Intrinsics.checkParameterIsNotNull(manager, "manager");
        Intrinsics.checkParameterIsNotNull(tag, "tag");
        if (isAdded()) {
            return;
        }
        FragmentTransaction fragmentTransactionBeginTransaction = manager.beginTransaction();
        Intrinsics.checkExpressionValueIsNotNull(fragmentTransactionBeginTransaction, "manager.beginTransaction()");
        fragmentTransactionBeginTransaction.setTransition(4097);
        fragmentTransactionBeginTransaction.add(this, tag);
        fragmentTransactionBeginTransaction.commitAllowingStateLoss();
    }

    public final void remove() {
        FragmentManager fragmentManager = getFragmentManager();
        FragmentTransaction fragmentTransactionBeginTransaction = fragmentManager != null ? fragmentManager.beginTransaction() : null;
        if (fragmentTransactionBeginTransaction != null) {
            fragmentTransactionBeginTransaction.remove(this);
        }
        if (fragmentTransactionBeginTransaction != null) {
            fragmentTransactionBeginTransaction.addToBackStack(null);
        }
    }

    public final BaseDialog gravity(int gravity) {
        this.gravity = gravity;
        return this;
    }

    public final BaseDialog canceledOnTouchOutside(boolean cancel) {
        this.canceledOnTouchOutside = cancel;
        return this;
    }

    public final BaseDialog canceledBack(boolean cancel) {
        this.canceledBack = cancel;
        return this;
    }

    public final BaseDialog width(float width) {
        this.width = width;
        return this;
    }

    public final BaseDialog height(float height) {
        this.height = height;
        return this;
    }

    public final BaseDialog offsetY(float offsetY) {
        this.offsetY = offsetY;
        return this;
    }

    public final BaseDialog padding(int left, int top, int right, int bottom) {
        this.padding = new int[]{left, top, right, bottom};
        return this;
    }

    public final BaseDialog animations(int animStyle) {
        this.animStyle = animStyle;
        return this;
    }

    public final BaseDialog dimEnabled(boolean dimEnabled) {
        this.dimEnabled = dimEnabled;
        return this;
    }

    public final BaseDialog alpha(float alpha) {
        this.alpha = alpha;
        return this;
    }

    public final BaseDialog x(int x) {
        this.x = x;
        return this;
    }

    public final BaseDialog y(int y) {
        this.y = y;
        return this;
    }

    private final int scaleValue(int pxVal) {
        float f = pxVal;
        Context context = getContext();
        if (context == null) {
            Intrinsics.throwNpe();
        }
        Intrinsics.checkExpressionValueIsNotNull(context, "context!!");
        Resources resources = context.getResources();
        Intrinsics.checkExpressionValueIsNotNull(resources, "context!!.resources");
        return (int) TypedValue.applyDimension(2, f, resources.getDisplayMetrics());
    }
}
