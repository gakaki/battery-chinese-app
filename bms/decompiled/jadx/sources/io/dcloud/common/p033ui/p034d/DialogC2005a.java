package io.dcloud.common.p033ui.p034d;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.graphics.drawable.ColorDrawable;
import android.view.Display;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.TextView;
import io.dcloud.base.C1853R;

/* JADX INFO: renamed from: io.dcloud.common.ui.d.a */
/* JADX INFO: loaded from: classes2.dex */
public class DialogC2005a extends Dialog {

    /* JADX INFO: renamed from: a */
    private final Context f5252a;

    /* JADX INFO: renamed from: b */
    private TextView f5253b;

    /* JADX INFO: renamed from: c */
    private TextView f5254c;

    /* JADX INFO: renamed from: d */
    private Button f5255d;

    /* JADX INFO: renamed from: e */
    private Button f5256e;

    /* JADX INFO: renamed from: io.dcloud.common.ui.d.a$a */
    class a implements View.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ View.OnClickListener f5257a;

        a(View.OnClickListener onClickListener) {
            this.f5257a = onClickListener;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            View.OnClickListener onClickListener = this.f5257a;
            if (onClickListener != null) {
                onClickListener.onClick(view);
                DialogC2005a.this.dismiss();
            }
        }
    }

    /* JADX INFO: renamed from: io.dcloud.common.ui.d.a$b */
    class b implements View.OnClickListener {

        /* JADX INFO: renamed from: a */
        final /* synthetic */ View.OnClickListener f5259a;

        b(View.OnClickListener onClickListener) {
            this.f5259a = onClickListener;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            View.OnClickListener onClickListener = this.f5259a;
            if (onClickListener != null) {
                onClickListener.onClick(view);
                DialogC2005a.this.cancel();
            }
        }
    }

    public DialogC2005a(Context context) {
        super(context);
        this.f5252a = context;
        m5592a();
    }

    /* JADX INFO: renamed from: a */
    private void m5592a() {
        requestWindowFeature(1);
        setContentView(C1853R.layout.dcloud_sample_dialog);
        m5593b();
        getWindow().setBackgroundDrawable(new ColorDrawable(0));
        m5594c();
        setCanceledOnTouchOutside(false);
        setCancelable(false);
    }

    /* JADX INFO: renamed from: b */
    private void m5593b() {
        this.f5253b = (TextView) findViewById(C1853R.id.tv_sample_dialog_title);
        this.f5254c = (TextView) findViewById(C1853R.id.tv_sample_dialog_content);
        this.f5255d = (Button) findViewById(C1853R.id.btn_sample_dialog_sure);
        this.f5256e = (Button) findViewById(C1853R.id.btn_sample_dialog_cancel);
    }

    /* JADX INFO: renamed from: c */
    private void m5594c() {
        Display defaultDisplay = ((Activity) this.f5252a).getWindowManager().getDefaultDisplay();
        if (this.f5252a.getResources().getConfiguration().orientation == 1) {
            TextView textView = this.f5254c;
            double height = defaultDisplay.getHeight();
            Double.isNaN(height);
            textView.setMaxHeight((int) (height * 0.6d));
            return;
        }
        TextView textView2 = this.f5254c;
        double height2 = defaultDisplay.getHeight();
        Double.isNaN(height2);
        textView2.setMaxHeight((int) (height2 * 0.5d));
    }

    /* JADX INFO: renamed from: b */
    public void m5598b(int i) {
        Window window = getWindow();
        WindowManager.LayoutParams attributes = window.getAttributes();
        attributes.x = 0;
        attributes.y = 0;
        window.setLayout(i, attributes.height);
    }

    /* JADX INFO: renamed from: a */
    public void m5595a(int i) {
        this.f5254c.setGravity(i);
    }

    /* JADX INFO: renamed from: a */
    public void m5596a(String str) {
        this.f5254c.setText(str);
    }

    /* JADX INFO: renamed from: a */
    public void m5597a(String str, View.OnClickListener onClickListener) {
        this.f5256e.setVisibility(0);
        this.f5256e.setText(str);
        this.f5256e.setOnClickListener(new b(onClickListener));
    }

    /* JADX INFO: renamed from: b */
    public void m5599b(String str) {
        this.f5253b.setText(str);
    }

    /* JADX INFO: renamed from: b */
    public void m5600b(String str, View.OnClickListener onClickListener) {
        this.f5255d.setVisibility(0);
        this.f5255d.setText(str);
        this.f5255d.setOnClickListener(new a(onClickListener));
    }
}
