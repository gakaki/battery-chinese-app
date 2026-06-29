package com.mtxny.ibms;

import android.view.View;
import android.widget.ImageView;
import android.widget.SeekBar;
import android.widget.TextView;
import butterknife.Unbinder;
import butterknife.internal.DebouncingOnClickListener;
import butterknife.internal.Utils;

/* JADX INFO: loaded from: classes2.dex */
public class Trajectory_ViewBinding implements Unbinder {
    private Trajectory target;
    private View view7f0900bc;
    private View view7f0900bd;
    private View view7f0900be;
    private View view7f0900bf;
    private View view7f09013e;

    public Trajectory_ViewBinding(Trajectory trajectory) {
        this(trajectory, trajectory.getWindow().getDecorView());
    }

    public Trajectory_ViewBinding(final Trajectory trajectory, View view) {
        this.target = trajectory;
        View viewFindRequiredView = Utils.findRequiredView(view, R.id.imageView26, "field 'iv_play' and method 'onPlayClick'");
        trajectory.iv_play = (ImageView) Utils.castView(viewFindRequiredView, R.id.imageView26, "field 'iv_play'", ImageView.class);
        this.view7f09013e = viewFindRequiredView;
        viewFindRequiredView.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.Trajectory_ViewBinding.1
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                trajectory.onPlayClick(view2);
            }
        });
        trajectory.seekBar = (SeekBar) Utils.findRequiredViewAsType(view, R.id.seekbar, "field 'seekBar'", SeekBar.class);
        trajectory.tv_actual_tips = (TextView) Utils.findRequiredViewAsType(view, R.id.tv_actual_tips, "field 'tv_actual_tips'", TextView.class);
        View viewFindRequiredView2 = Utils.findRequiredView(view, R.id.button_prev, "field 'button_prev' and method 'onClick'");
        trajectory.button_prev = (TextView) Utils.castView(viewFindRequiredView2, R.id.button_prev, "field 'button_prev'", TextView.class);
        this.view7f0900be = viewFindRequiredView2;
        viewFindRequiredView2.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.Trajectory_ViewBinding.2
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                trajectory.onClick(view2);
            }
        });
        View viewFindRequiredView3 = Utils.findRequiredView(view, R.id.button_next, "field 'button_next' and method 'onClick'");
        trajectory.button_next = (TextView) Utils.castView(viewFindRequiredView3, R.id.button_next, "field 'button_next'", TextView.class);
        this.view7f0900bd = viewFindRequiredView3;
        viewFindRequiredView3.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.Trajectory_ViewBinding.3
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                trajectory.onClick(view2);
            }
        });
        View viewFindRequiredView4 = Utils.findRequiredView(view, R.id.button_three, "field 'button_three' and method 'onClick'");
        trajectory.button_three = (TextView) Utils.castView(viewFindRequiredView4, R.id.button_three, "field 'button_three'", TextView.class);
        this.view7f0900bf = viewFindRequiredView4;
        viewFindRequiredView4.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.Trajectory_ViewBinding.4
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                trajectory.onClick(view2);
            }
        });
        View viewFindRequiredView5 = Utils.findRequiredView(view, R.id.button_custom, "field 'button_custom' and method 'onClick'");
        trajectory.button_custom = (TextView) Utils.castView(viewFindRequiredView5, R.id.button_custom, "field 'button_custom'", TextView.class);
        this.view7f0900bc = viewFindRequiredView5;
        viewFindRequiredView5.setOnClickListener(new DebouncingOnClickListener() { // from class: com.mtxny.ibms.Trajectory_ViewBinding.5
            @Override // butterknife.internal.DebouncingOnClickListener
            public void doClick(View view2) {
                trajectory.onClick(view2);
            }
        });
        trajectory.tv_total_lic = (TextView) Utils.findRequiredViewAsType(view, R.id.tv_total_lic, "field 'tv_total_lic'", TextView.class);
        trajectory.tv_date_range = (TextView) Utils.findRequiredViewAsType(view, R.id.tv_date_range, "field 'tv_date_range'", TextView.class);
    }

    @Override // butterknife.Unbinder
    public void unbind() {
        Trajectory trajectory = this.target;
        if (trajectory == null) {
            throw new IllegalStateException("Bindings already cleared.");
        }
        this.target = null;
        trajectory.iv_play = null;
        trajectory.seekBar = null;
        trajectory.tv_actual_tips = null;
        trajectory.button_prev = null;
        trajectory.button_next = null;
        trajectory.button_three = null;
        trajectory.button_custom = null;
        trajectory.tv_total_lic = null;
        trajectory.tv_date_range = null;
        this.view7f09013e.setOnClickListener(null);
        this.view7f09013e = null;
        this.view7f0900be.setOnClickListener(null);
        this.view7f0900be = null;
        this.view7f0900bd.setOnClickListener(null);
        this.view7f0900bd = null;
        this.view7f0900bf.setOnClickListener(null);
        this.view7f0900bf = null;
        this.view7f0900bc.setOnClickListener(null);
        this.view7f0900bc = null;
    }
}
