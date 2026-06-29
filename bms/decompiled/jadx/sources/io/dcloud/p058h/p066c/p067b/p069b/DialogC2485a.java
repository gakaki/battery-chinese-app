package io.dcloud.p058h.p066c.p067b.p069b;

import android.app.Dialog;
import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import io.dcloud.base.C1853R;

/* JADX INFO: renamed from: io.dcloud.h.c.b.b.a */
/* JADX INFO: loaded from: classes2.dex */
public class DialogC2485a extends Dialog {

    /* JADX INFO: renamed from: a */
    Button f6410a;

    /* JADX INFO: renamed from: b */
    Button f6411b;

    public DialogC2485a(Context context) {
        super(context);
        requestWindowFeature(1);
        LinearLayout linearLayout = (LinearLayout) LayoutInflater.from(getContext()).inflate(C1853R.layout.dcloud_ad_wm_alert_layout, (ViewGroup) null);
        this.f6410a = (Button) linearLayout.findViewById(C1853R.id.dcloud_ad_wm_close);
        this.f6411b = (Button) linearLayout.findViewById(C1853R.id.dcloud_ad_wm_abandon);
        setContentView(linearLayout);
        getWindow().setBackgroundDrawable(new ColorDrawable(0));
    }

    /* JADX INFO: renamed from: a */
    public DialogC2485a m6637a(View.OnClickListener onClickListener) {
        if (onClickListener != null) {
            this.f6411b.setOnClickListener(onClickListener);
        }
        return this;
    }

    /* JADX INFO: renamed from: b */
    public DialogC2485a m6638b(View.OnClickListener onClickListener) {
        if (onClickListener != null) {
            this.f6410a.setOnClickListener(onClickListener);
        }
        return this;
    }
}
