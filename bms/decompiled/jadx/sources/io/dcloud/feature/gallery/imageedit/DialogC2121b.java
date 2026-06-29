package io.dcloud.feature.gallery.imageedit;

import android.app.Dialog;
import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.view.Window;
import android.widget.EditText;
import android.widget.RadioGroup;
import android.widget.TextView;
import io.dcloud.base.C1853R;
import io.dcloud.feature.gallery.imageedit.p046c.C2125d;
import io.dcloud.feature.gallery.imageedit.view.IMGColorGroup;
import java.lang.reflect.Field;

/* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.b */
/* JADX INFO: loaded from: classes2.dex */
public class DialogC2121b extends Dialog implements View.OnClickListener, RadioGroup.OnCheckedChangeListener {

    /* JADX INFO: renamed from: a */
    private EditText f5639a;

    /* JADX INFO: renamed from: b */
    private a f5640b;

    /* JADX INFO: renamed from: c */
    private C2125d f5641c;

    /* JADX INFO: renamed from: d */
    private IMGColorGroup f5642d;

    /* JADX INFO: renamed from: e */
    private int f5643e;

    /* JADX INFO: renamed from: f */
    private TextView f5644f;

    /* JADX INFO: renamed from: io.dcloud.feature.gallery.imageedit.b$a */
    public interface a {
        /* JADX INFO: renamed from: a */
        void mo5900a(C2125d c2125d);
    }

    public DialogC2121b(Context context, a aVar) {
        super(context, C1853R.style.ImageTextDialog);
        this.f5643e = -1;
        setContentView(C1853R.layout.image_text_dialog);
        this.f5640b = aVar;
        Window window = getWindow();
        if (window != null) {
            window.setLayout(-1, -1);
        }
    }

    /* JADX INFO: renamed from: b */
    private void m5917b() {
        try {
            Field declaredField = TextView.class.getDeclaredField("mCursorDrawableRes");
            declaredField.setAccessible(true);
            declaredField.set(this.f5639a, Integer.valueOf(C1853R.drawable.image_edit_cursor));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: a */
    public void m5918a(C2125d c2125d) {
        this.f5641c = c2125d;
    }

    @Override // android.widget.RadioGroup.OnCheckedChangeListener
    public void onCheckedChanged(RadioGroup radioGroup, int i) {
        this.f5643e = this.f5642d.getCheckColor();
        if (!this.f5644f.isSelected()) {
            this.f5639a.setTextColor(this.f5643e);
            this.f5639a.setBackgroundColor(0);
        } else {
            if (this.f5643e == -1) {
                this.f5639a.setTextColor(-16777216);
            } else {
                this.f5639a.setTextColor(-1);
            }
            this.f5639a.setBackgroundColor(this.f5643e);
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int id = view.getId();
        if (id == C1853R.id.tv_done) {
            m5916a();
            this.f5643e = -1;
            this.f5639a.setBackgroundColor(0);
            return;
        }
        if (id == C1853R.id.tv_cancel) {
            dismiss();
            this.f5643e = -1;
            this.f5639a.setBackgroundColor(0);
        } else if (id == C1853R.id.textview_1) {
            view.setSelected(!view.isSelected());
            if (!view.isSelected()) {
                this.f5639a.setTextColor(this.f5643e);
                this.f5639a.setBackgroundColor(0);
            } else {
                if (this.f5643e == -1) {
                    this.f5639a.setTextColor(-16777216);
                } else {
                    this.f5639a.setTextColor(-1);
                }
                this.f5639a.setBackgroundColor(this.f5643e);
            }
        }
    }

    @Override // android.app.Dialog
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        IMGColorGroup iMGColorGroup = (IMGColorGroup) findViewById(C1853R.id.cg_colors);
        this.f5642d = iMGColorGroup;
        iMGColorGroup.setOnCheckedChangeListener(this);
        this.f5639a = (EditText) findViewById(C1853R.id.et_text);
        findViewById(C1853R.id.tv_cancel).setOnClickListener(this);
        findViewById(C1853R.id.tv_done).setOnClickListener(this);
        TextView textView = (TextView) findViewById(C1853R.id.textview_1);
        this.f5644f = textView;
        textView.setOnClickListener(this);
        this.f5644f.setSelected(false);
    }

    @Override // android.app.Dialog
    protected void onStart() {
        super.onStart();
        this.f5639a.setPadding(30, 30, 30, 30);
        C2125d c2125d = this.f5641c;
        if (c2125d != null) {
            this.f5639a.setText(c2125d.m6000c());
            int iM5999b = this.f5641c.m5999b();
            this.f5643e = iM5999b;
            this.f5639a.setTextColor(iM5999b);
            m5917b();
            int iM5998a = this.f5641c.m5998a();
            if (iM5998a == 0) {
                this.f5644f.setSelected(false);
                this.f5639a.setBackgroundColor(0);
            } else {
                this.f5643e = iM5998a;
                this.f5639a.setBackgroundColor(iM5998a);
                this.f5644f.setSelected(true);
            }
            if (!this.f5641c.m6001d()) {
                EditText editText = this.f5639a;
                editText.setSelection(editText.length());
            }
            this.f5641c = null;
        } else {
            this.f5639a.setText("");
            this.f5644f.setSelected(false);
        }
        getCurrentFocus();
        this.f5642d.setCheckColor(this.f5643e);
        this.f5639a.requestFocus();
    }

    /* JADX INFO: renamed from: a */
    private void m5916a() {
        int i;
        int i2;
        String string = this.f5639a.getText().toString();
        if (!TextUtils.isEmpty(string) && this.f5640b != null) {
            if (this.f5644f.isSelected()) {
                i2 = this.f5643e;
                i = -1;
                if (i2 == -1) {
                    i = -16777216;
                }
            } else {
                i = this.f5643e;
                i2 = 0;
            }
            this.f5640b.mo5900a(new C2125d(string, i, i2));
        }
        dismiss();
    }
}
