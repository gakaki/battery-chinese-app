package com.mtxny.ibms;

import android.content.Context;
import android.graphics.Color;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.TextView;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class FruitAdapter333 extends ArrayAdapter<Fruit333> {
    private int resourceId;

    public FruitAdapter333(Context context, int i, List<Fruit333> list) {
        super(context, i, list);
        this.resourceId = i;
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        Fruit333 item = getItem(i);
        View viewInflate = LayoutInflater.from(getContext()).inflate(this.resourceId, viewGroup, false);
        ((TextView) viewInflate.findViewById(R.id.textView43)).setText(item.gettext1());
        ((TextView) viewInflate.findViewById(R.id.textView44)).setText(item.gettext2());
        TextView textView = (TextView) viewInflate.findViewById(R.id.textView45);
        textView.setText(item.gettext3());
        ((TextView) viewInflate.findViewById(R.id.textView46)).setText(item.gettext4());
        if (textView.getText().toString().contains("成功")) {
            textView.setTextColor(Color.parseColor("#FF0384E6"));
        }
        return viewInflate;
    }
}
