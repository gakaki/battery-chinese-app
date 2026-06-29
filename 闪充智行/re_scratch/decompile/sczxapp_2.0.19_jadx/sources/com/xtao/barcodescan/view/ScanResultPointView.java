package com.xtao.barcodescan.view;

import OooO.InterfaceC0154OooO0oo;
import OooO.OooO0o;
import OooO.ViewOnClickListenerC0152OooO0o0;
import OooO.ViewOnClickListenerC0153OooO0oO;
import OooO0o.OooO00o;
import OooO0o.OooO0OO;
import OooO0oO.C0164OooO0OO;
import OooO0oo.AbstractC0170OooO0O0;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.google.mlkit.vision.barcode.common.Barcode;
import com.taobao.weex.WXEnvironment;
import com.xtao.barcodescan.R;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class ScanResultPointView extends FrameLayout {

    /* JADX INFO: renamed from: OooO, reason: collision with root package name */
    public final TextView f587OooO;

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public OooO0OO f588OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public List f589OooO0O0;

    /* JADX INFO: renamed from: OooO0OO, reason: collision with root package name */
    public InterfaceC0154OooO0oo f590OooO0OO;

    /* JADX INFO: renamed from: OooO0Oo, reason: collision with root package name */
    public int f591OooO0Oo;

    /* JADX INFO: renamed from: OooO0o, reason: collision with root package name */
    public int f592OooO0o;

    /* JADX INFO: renamed from: OooO0o0, reason: collision with root package name */
    public int f593OooO0o0;

    /* JADX INFO: renamed from: OooO0oO, reason: collision with root package name */
    public int f594OooO0oO;

    /* JADX INFO: renamed from: OooO0oo, reason: collision with root package name */
    public int f595OooO0oo;
    public final FrameLayout OooOO0;
    public final View OooOO0O;
    public final int OooOO0o;
    public Bitmap OooOOO;
    public final ImageView OooOOO0;
    public boolean OooOOOO;
    public int OooOOOo;

    public ScanResultPointView(Context context) {
        this(context, null);
    }

    public final void OooO00o(Bitmap bitmap, List list) {
        InterfaceC0154OooO0oo interfaceC0154OooO0oo;
        this.f589OooO0O0 = list;
        this.OooOOO = bitmap;
        Log.e(">>>>>>", "drawableResultPoint---start");
        this.OooOOO0.setImageBitmap(this.OooOOO);
        this.OooOO0.removeAllViews();
        List list2 = this.f589OooO0O0;
        if (list2 == null || list2.size() == 0) {
            InterfaceC0154OooO0oo interfaceC0154OooO0oo2 = this.f590OooO0OO;
            if (interfaceC0154OooO0oo2 != null) {
                ((C0164OooO0OO) interfaceC0154OooO0oo2).OooO00o();
                return;
            }
            return;
        }
        if (this.f588OooO00o == null) {
            this.f588OooO00o = new OooO0OO(new OooO00o());
        }
        if (this.f589OooO0O0.size() == 1) {
            this.f587OooO.setVisibility(4);
        } else {
            this.f587OooO.setVisibility(0);
        }
        for (int i = 0; i < this.f589OooO0O0.size(); i++) {
            Barcode barcode = (Barcode) this.f589OooO0O0.get(i);
            Rect boundingBox = barcode.getBoundingBox();
            int iCenterX = boundingBox.centerX();
            int iCenterY = boundingBox.centerY();
            if (this.OooOOOO) {
                iCenterX = (int) (iCenterX * 1.0f);
                iCenterY += ((int) (this.OooOOOo - (this.OooOOO.getHeight() / 1.0f))) / 2;
            }
            View viewInflate = LayoutInflater.from(getContext()).inflate(R.layout.mn_scan_result_point_item_view, (ViewGroup) null);
            RelativeLayout relativeLayout = (RelativeLayout) viewInflate.findViewById(R.id.rl_root);
            ImageView imageView = (ImageView) viewInflate.findViewById(R.id.iv_point_bg);
            ImageView imageView2 = (ImageView) viewInflate.findViewById(R.id.iv_point_arrow);
            int i2 = this.f592OooO0o;
            relativeLayout.setLayoutParams(new RelativeLayout.LayoutParams(i2, i2));
            relativeLayout.setX(iCenterX - (this.f592OooO0o / 2.0f));
            relativeLayout.setY(iCenterY - (this.f592OooO0o / 2.0f));
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(this.f594OooO0oO);
            gradientDrawable.setShape(0);
            gradientDrawable.setStroke(this.f595OooO0oo, this.f593OooO0o0);
            gradientDrawable.setColor(this.f591OooO0Oo);
            imageView.setImageDrawable(gradientDrawable);
            ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
            int i3 = this.f592OooO0o;
            layoutParams.width = i3;
            layoutParams.height = i3;
            imageView.setLayoutParams(layoutParams);
            if (this.f589OooO0O0.size() > 1) {
                ViewGroup.LayoutParams layoutParams2 = imageView2.getLayoutParams();
                int i4 = this.f592OooO0o / 2;
                layoutParams2.width = i4;
                layoutParams2.height = i4;
                imageView2.setLayoutParams(layoutParams2);
                imageView2.setVisibility(0);
            } else {
                imageView2.setVisibility(8);
            }
            imageView.setOnClickListener(new ViewOnClickListenerC0153OooO0oO(this, barcode));
            this.OooOO0.addView(viewInflate);
        }
        int childCount = this.OooOO0.getChildCount();
        Log.e(">>>>>>", "fl_result_point_root---childCount：" + childCount);
        if (childCount <= 0 && (interfaceC0154OooO0oo = this.f590OooO0OO) != null) {
            ((C0164OooO0OO) interfaceC0154OooO0oo).OooO00o();
        }
        Log.e(">>>>>>", "drawableResultPoint---end");
    }

    public void setOnResultPointClickListener(InterfaceC0154OooO0oo interfaceC0154OooO0oo) {
        this.f590OooO0OO = interfaceC0154OooO0oo;
    }

    public void setScanConfig(OooO0OO oooO0OO) {
        this.f588OooO00o = oooO0OO;
        if (oooO0OO == null) {
            return;
        }
        Context context = getContext();
        this.f588OooO00o.getClass();
        float f = 0;
        this.f594OooO0oO = AbstractC0170OooO0O0.OooO00o(context, f);
        Context context2 = getContext();
        this.f588OooO00o.getClass();
        this.f592OooO0o = AbstractC0170OooO0O0.OooO00o(context2, f);
        Context context3 = getContext();
        this.f588OooO00o.getClass();
        this.f595OooO0oo = AbstractC0170OooO0O0.OooO00o(context3, f);
        this.f588OooO00o.getClass();
        this.f588OooO00o.getClass();
        if (this.f592OooO0o == 0) {
            this.f592OooO0o = AbstractC0170OooO0O0.OooO00o(getContext(), 36.0f);
        }
        if (this.f594OooO0oO == 0) {
            this.f594OooO0oO = AbstractC0170OooO0O0.OooO00o(getContext(), 36.0f);
        }
        if (this.f595OooO0oo == 0) {
            this.f595OooO0oo = AbstractC0170OooO0O0.OooO00o(getContext(), 3.0f);
        }
        this.f591OooO0Oo = !TextUtils.isEmpty(null) ? Color.parseColor(null) : getContext().getResources().getColor(R.color.mn_scan_viewfinder_laser_result_point);
        this.f593OooO0o0 = !TextUtils.isEmpty(null) ? Color.parseColor(null) : getContext().getResources().getColor(R.color.mn_scan_viewfinder_laser_result_point_border);
    }

    public ScanResultPointView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ScanResultPointView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.OooOOOO = false;
        this.OooOOOo = 0;
        View viewInflate = LayoutInflater.from(getContext()).inflate(R.layout.mn_scan_result_point_view, this);
        View viewFindViewById = viewInflate.findViewById(R.id.fakeStatusBar2);
        this.OooOO0O = viewFindViewById;
        ImageView imageView = (ImageView) viewInflate.findViewById(R.id.iv_show_result);
        this.OooOOO0 = imageView;
        TextView textView = (TextView) viewInflate.findViewById(R.id.tv_cancle);
        this.f587OooO = textView;
        this.OooOO0 = (FrameLayout) viewInflate.findViewById(R.id.fl_result_point_root);
        Context context2 = getContext();
        int dimensionPixelSize = context2.getResources().getDimensionPixelSize(context2.getResources().getIdentifier("status_bar_height", "dimen", WXEnvironment.OS));
        this.OooOO0o = dimensionPixelSize;
        ViewGroup.LayoutParams layoutParams = viewFindViewById.getLayoutParams();
        layoutParams.height = dimensionPixelSize;
        viewFindViewById.setLayoutParams(layoutParams);
        textView.setOnClickListener(new ViewOnClickListenerC0152OooO0o0(this));
        imageView.setOnClickListener(new OooO0o());
    }
}
