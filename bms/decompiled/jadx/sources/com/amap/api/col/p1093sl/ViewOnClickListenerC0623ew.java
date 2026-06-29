package com.amap.api.col.p1093sl;

import android.content.Context;
import android.text.TextUtils;
import android.view.View;
import android.widget.TextView;
import com.amap.api.maps.offlinemap.OfflineMapManager;
import uni.UNI064073C.C3448R;

/* JADX INFO: renamed from: com.amap.api.col.3sl.ew */
/* JADX INFO: compiled from: BottomDialog.java */
/* JADX INFO: loaded from: classes.dex */
public final class ViewOnClickListenerC0623ew extends AbstractDialogC0624ex implements View.OnClickListener {

    /* JADX INFO: renamed from: a */
    private OfflineMapManager f942a;

    /* JADX INFO: renamed from: b */
    private View f943b;

    /* JADX INFO: renamed from: c */
    private TextView f944c;

    /* JADX INFO: renamed from: d */
    private TextView f945d;

    /* JADX INFO: renamed from: e */
    private TextView f946e;

    /* JADX INFO: renamed from: f */
    private TextView f947f;

    /* JADX INFO: renamed from: g */
    private int f948g;

    /* JADX INFO: renamed from: h */
    private String f949h;

    public ViewOnClickListenerC0623ew(Context context, OfflineMapManager offlineMapManager) {
        super(context);
        this.f942a = offlineMapManager;
    }

    @Override // com.amap.api.col.p1093sl.AbstractDialogC0624ex
    /* JADX INFO: renamed from: a */
    protected final void mo1765a() {
        View viewM1810a = C0630fc.m1810a(getContext(), C3448R.bool.abc_allow_stacked_button_bar);
        this.f943b = viewM1810a;
        setContentView(viewM1810a);
        this.f943b.setOnClickListener(new View.OnClickListener() { // from class: com.amap.api.col.3sl.ew.1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ViewOnClickListenerC0623ew.this.dismiss();
            }
        });
        this.f944c = (TextView) this.f943b.findViewById(C3448R.id.accessibility_custom_action_0);
        TextView textView = (TextView) this.f943b.findViewById(C3448R.id.accessibility_custom_action_1);
        this.f945d = textView;
        textView.setText("暂停下载");
        this.f946e = (TextView) this.f943b.findViewById(C3448R.id.accessibility_custom_action_10);
        this.f947f = (TextView) this.f943b.findViewById(C3448R.id.accessibility_custom_action_11);
        this.f945d.setOnClickListener(this);
        this.f946e.setOnClickListener(this);
        this.f947f.setOnClickListener(this);
    }

    /* JADX INFO: renamed from: a */
    public final void m1766a(int i, String str) {
        this.f944c.setText(str);
        if (i == 0) {
            this.f945d.setText("暂停下载");
            this.f945d.setVisibility(0);
            this.f946e.setText("取消下载");
        }
        if (i == 2) {
            this.f945d.setVisibility(8);
            this.f946e.setText("取消下载");
        } else if (i == -1 || i == 101 || i == 102 || i == 103) {
            this.f945d.setText("继续下载");
            this.f945d.setVisibility(0);
        } else if (i == 3) {
            this.f945d.setVisibility(0);
            this.f945d.setText("继续下载");
            this.f946e.setText("取消下载");
        } else if (i == 4) {
            this.f946e.setText("删除");
            this.f945d.setVisibility(8);
        }
        this.f948g = i;
        this.f949h = str;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        try {
            int id = view.getId();
            if (id != C3448R.id.accessibility_custom_action_1) {
                if (id != C3448R.id.accessibility_custom_action_10) {
                    if (id == C3448R.id.accessibility_custom_action_11) {
                        dismiss();
                        return;
                    }
                    return;
                } else {
                    if (TextUtils.isEmpty(this.f949h)) {
                        return;
                    }
                    this.f942a.remove(this.f949h);
                    dismiss();
                    return;
                }
            }
            int i = this.f948g;
            if (i == 0) {
                this.f945d.setText("继续下载");
                this.f942a.pauseByName(this.f949h);
            } else if (i == 3 || i == -1 || i == 101 || i == 102 || i == 103) {
                this.f945d.setText("暂停下载");
                this.f942a.downloadByCityName(this.f949h);
            }
            dismiss();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
