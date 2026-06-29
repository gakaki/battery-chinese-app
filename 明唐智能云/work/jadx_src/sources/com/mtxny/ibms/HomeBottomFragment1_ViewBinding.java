package com.mtxny.ibms;

import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import butterknife.Unbinder;
import butterknife.internal.DebouncingOnClickListener;
import butterknife.internal.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class HomeBottomFragment1_ViewBinding implements Unbinder {
    private HomeBottomFragment1 target;
    private View view7f0901ac;
    private View view7f0901ae;
    private View view7f0901af;
    private View view7f0901b0;
    private View view7f0901b1;
    private View view7f0901b3;
    private View view7f0901b6;
    private View view7f0901b7;
    private View view7f0901b8;
    private View view7f0901ba;

    public HomeBottomFragment1_ViewBinding(final HomeBottomFragment1 homeBottomFragment1, View view) {
        this.target = homeBottomFragment1;
        homeBottomFragment1.tvDeviceNo = (TextView) Utils.findRequiredViewAsType(view, R.id.tvDeviceNo, "field 'tvDeviceNo'", TextView.class);
        homeBottomFragment1.ll_banner = (LinearLayout) Utils.findRequiredViewAsType(view, R.id.ll_banner, "field 'll_banner'", LinearLayout.class);
        homeBottomFragment1.tv_banner = (TextView) Utils.findRequiredViewAsType(view, R.id.tv_banner, "field 'tv_banner'", TextView.class);
        homeBottomFragment1.iv_banner_close = (ImageView) Utils.findRequiredViewAsType(view, R.id.iv_banner_close, "field 'iv_banner_close'", ImageView.class);
        View viewFindRequiredView = Utils.findRequiredView(view, R.id.ll_bms, "method 'onViewClick'");
        this.view7f0901ac = viewFindRequiredView;
        viewFindRequiredView.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1_ViewBinding.1
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                homeBottomFragment1.onViewClick(view2);
            }
        });
        View viewFindRequiredView2 = Utils.findRequiredView(view, R.id.ll_instructions, "method 'onViewClick'");
        this.view7f0901b3 = viewFindRequiredView2;
        viewFindRequiredView2.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1_ViewBinding.2
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                homeBottomFragment1.onViewClick(view2);
            }
        });
        View viewFindRequiredView3 = Utils.findRequiredView(view, R.id.ll_navigation, "method 'onViewClick'");
        this.view7f0901b6 = viewFindRequiredView3;
        viewFindRequiredView3.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1_ViewBinding.3
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                homeBottomFragment1.onViewClick(view2);
            }
        });
        View viewFindRequiredView4 = Utils.findRequiredView(view, R.id.ll_trajectory, "method 'onViewClick'");
        this.view7f0901ba = viewFindRequiredView4;
        viewFindRequiredView4.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1_ViewBinding.4
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                homeBottomFragment1.onViewClick(view2);
            }
        });
        View viewFindRequiredView5 = Utils.findRequiredView(view, R.id.ll_fence, "method 'onViewClick'");
        this.view7f0901b1 = viewFindRequiredView5;
        viewFindRequiredView5.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1_ViewBinding.5
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                homeBottomFragment1.onViewClick(view2);
            }
        });
        View viewFindRequiredView6 = Utils.findRequiredView(view, R.id.ll_orders, "method 'onViewClick'");
        this.view7f0901b7 = viewFindRequiredView6;
        viewFindRequiredView6.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1_ViewBinding.6
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                homeBottomFragment1.onViewClick(view2);
            }
        });
        View viewFindRequiredView7 = Utils.findRequiredView(view, R.id.ll_statistics, "method 'onViewClick'");
        this.view7f0901b8 = viewFindRequiredView7;
        viewFindRequiredView7.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1_ViewBinding.7
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                homeBottomFragment1.onViewClick(view2);
            }
        });
        View viewFindRequiredView8 = Utils.findRequiredView(view, R.id.ll_details, "method 'onViewClick'");
        this.view7f0901b0 = viewFindRequiredView8;
        viewFindRequiredView8.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1_ViewBinding.8
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                homeBottomFragment1.onViewClick(view2);
            }
        });
        View viewFindRequiredView9 = Utils.findRequiredView(view, R.id.ll_cancel_defense, "method 'onViewClick'");
        this.view7f0901ae = viewFindRequiredView9;
        viewFindRequiredView9.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1_ViewBinding.9
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                homeBottomFragment1.onViewClick(view2);
            }
        });
        View viewFindRequiredView10 = Utils.findRequiredView(view, R.id.ll_defense, "method 'onViewClick'");
        this.view7f0901af = viewFindRequiredView10;
        viewFindRequiredView10.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment1_ViewBinding.10
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                homeBottomFragment1.onViewClick(view2);
            }
        });
    }

    @Override // butterknife.Unbinder
    public void unbind() {
        HomeBottomFragment1 homeBottomFragment1 = this.target;
        if (homeBottomFragment1 == null) {
            throw new IllegalStateException("Bindings already cleared.");
        }
        this.target = null;
        homeBottomFragment1.tvDeviceNo = null;
        homeBottomFragment1.ll_banner = null;
        homeBottomFragment1.tv_banner = null;
        homeBottomFragment1.iv_banner_close = null;
        this.view7f0901ac.setOnClickListener(null);
        this.view7f0901ac = null;
        this.view7f0901b3.setOnClickListener(null);
        this.view7f0901b3 = null;
        this.view7f0901b6.setOnClickListener(null);
        this.view7f0901b6 = null;
        this.view7f0901ba.setOnClickListener(null);
        this.view7f0901ba = null;
        this.view7f0901b1.setOnClickListener(null);
        this.view7f0901b1 = null;
        this.view7f0901b7.setOnClickListener(null);
        this.view7f0901b7 = null;
        this.view7f0901b8.setOnClickListener(null);
        this.view7f0901b8 = null;
        this.view7f0901b0.setOnClickListener(null);
        this.view7f0901b0 = null;
        this.view7f0901ae.setOnClickListener(null);
        this.view7f0901ae = null;
        this.view7f0901af.setOnClickListener(null);
        this.view7f0901af = null;
    }
}
