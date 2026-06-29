package com.xtao.barcodescan.view;

import OooO.InterfaceC0151OooO0Oo;
import OooO.OooO00o;
import OooO.OooO0O0;
import OooO0o.OooO0OO;
import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.xtao.barcodescan.R;

/* JADX INFO: loaded from: classes2.dex */
public class ScanActionMenuView extends FrameLayout {

    /* JADX INFO: renamed from: OooO, reason: collision with root package name */
    public OooO0OO f578OooO;

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public final LinearLayout f579OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public final ImageView f580OooO0O0;

    /* JADX INFO: renamed from: OooO0OO, reason: collision with root package name */
    public final TextView f581OooO0OO;

    /* JADX INFO: renamed from: OooO0Oo, reason: collision with root package name */
    public final LinearLayout f582OooO0Oo;

    /* JADX INFO: renamed from: OooO0o, reason: collision with root package name */
    public final RelativeLayout f583OooO0o;

    /* JADX INFO: renamed from: OooO0o0, reason: collision with root package name */
    public final LinearLayout f584OooO0o0;

    /* JADX INFO: renamed from: OooO0oO, reason: collision with root package name */
    public final LinearLayout f585OooO0oO;

    /* JADX INFO: renamed from: OooO0oo, reason: collision with root package name */
    public InterfaceC0151OooO0Oo f586OooO0oo;

    public ScanActionMenuView(Context context) {
        this(context, null);
    }

    public void setOnScanActionMenuListener(InterfaceC0151OooO0Oo interfaceC0151OooO0Oo) {
        this.f586OooO0oo = interfaceC0151OooO0Oo;
    }

    public ScanActionMenuView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ScanActionMenuView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        LayoutInflater.from(getContext()).inflate(R.layout.mn_scan_action_menu, this);
        LinearLayout linearLayout = (LinearLayout) findViewById(R.id.btn_scan_light);
        this.f579OooO00o = linearLayout;
        this.f580OooO0O0 = (ImageView) findViewById(R.id.iv_scan_light);
        this.f581OooO0OO = (TextView) findViewById(R.id.tv_scan_light);
        LinearLayout linearLayout2 = (LinearLayout) findViewById(R.id.btn_close);
        this.f582OooO0Oo = linearLayout2;
        LinearLayout linearLayout3 = (LinearLayout) findViewById(R.id.btn_photo);
        this.f584OooO0o0 = linearLayout3;
        RelativeLayout relativeLayout = (RelativeLayout) findViewById(R.id.rl_default_menu);
        this.f583OooO0o = relativeLayout;
        LinearLayout linearLayout4 = (LinearLayout) findViewById(R.id.ll_custom_view);
        this.f585OooO0oO = linearLayout4;
        relativeLayout.setVisibility(8);
        linearLayout4.setVisibility(8);
        linearLayout.setOnClickListener(new OooO00o(this));
        linearLayout2.setOnClickListener(new OooO0O0(this));
        linearLayout3.setOnClickListener(new OooO.OooO0OO(this));
    }
}
