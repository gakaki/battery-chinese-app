package com.mtxny.ibms;

import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import butterknife.Unbinder;
import butterknife.internal.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class HomeBottomFragment5_ViewBinding implements Unbinder {
    private HomeBottomFragment5 target;

    public HomeBottomFragment5_ViewBinding(HomeBottomFragment5 homeBottomFragment5, View view) {
        this.target = homeBottomFragment5;
        homeBottomFragment5.tvVersion = (TextView) Utils.findRequiredViewAsType(view, R.id.tvVersion, "field 'tvVersion'", TextView.class);
        homeBottomFragment5.tvPhone = (TextView) Utils.findRequiredViewAsType(view, R.id.tvPhone, "field 'tvPhone'", TextView.class);
        homeBottomFragment5.rl_bindPhone = (RelativeLayout) Utils.findRequiredViewAsType(view, R.id.rl_bindPhone, "field 'rl_bindPhone'", RelativeLayout.class);
        homeBottomFragment5.secureSet = (RelativeLayout) Utils.findRequiredViewAsType(view, R.id.secureSet, "field 'secureSet'", RelativeLayout.class);
    }

    @Override // butterknife.Unbinder
    public void unbind() {
        HomeBottomFragment5 homeBottomFragment5 = this.target;
        if (homeBottomFragment5 == null) {
            throw new IllegalStateException("Bindings already cleared.");
        }
        this.target = null;
        homeBottomFragment5.tvVersion = null;
        homeBottomFragment5.tvPhone = null;
        homeBottomFragment5.rl_bindPhone = null;
        homeBottomFragment5.secureSet = null;
    }
}
