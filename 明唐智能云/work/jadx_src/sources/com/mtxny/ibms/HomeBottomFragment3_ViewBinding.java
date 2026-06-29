package com.mtxny.ibms;

import android.view.View;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import butterknife.Unbinder;
import butterknife.internal.DebouncingOnClickListener;
import butterknife.internal.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class HomeBottomFragment3_ViewBinding implements Unbinder {
    private HomeBottomFragment3 target;
    private View view7f09016e;

    public HomeBottomFragment3_ViewBinding(final HomeBottomFragment3 homeBottomFragment3, View view) {
        this.target = homeBottomFragment3;
        View viewFindRequiredView = Utils.findRequiredView(view, R.id.ivScan, "field 'ivScan' and method 'onClick'");
        homeBottomFragment3.ivScan = (ImageView) Utils.castView(viewFindRequiredView, R.id.ivScan, "field 'ivScan'", ImageView.class);
        this.view7f09016e = viewFindRequiredView;
        viewFindRequiredView.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment3_ViewBinding.1
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                homeBottomFragment3.onClick(view2);
            }
        });
        homeBottomFragment3.progressBar = (ProgressBar) Utils.findRequiredViewAsType(view, R.id.progressBar, "field 'progressBar'", ProgressBar.class);
        homeBottomFragment3.etSearch = (EditText) Utils.findRequiredViewAsType(view, R.id.etSearch, "field 'etSearch'", EditText.class);
        homeBottomFragment3.rlAlertDetail = (RelativeLayout) Utils.findRequiredViewAsType(view, R.id.rlAlertDetail, "field 'rlAlertDetail'", RelativeLayout.class);
        homeBottomFragment3.rlRoot = (RelativeLayout) Utils.findRequiredViewAsType(view, R.id.rl_root, "field 'rlRoot'", RelativeLayout.class);
    }

    @Override // butterknife.Unbinder
    public void unbind() {
        HomeBottomFragment3 homeBottomFragment3 = this.target;
        if (homeBottomFragment3 == null) {
            throw new IllegalStateException("Bindings already cleared.");
        }
        this.target = null;
        homeBottomFragment3.ivScan = null;
        homeBottomFragment3.progressBar = null;
        homeBottomFragment3.etSearch = null;
        homeBottomFragment3.rlAlertDetail = null;
        homeBottomFragment3.rlRoot = null;
        this.view7f09016e.setOnClickListener(null);
        this.view7f09016e = null;
    }
}
