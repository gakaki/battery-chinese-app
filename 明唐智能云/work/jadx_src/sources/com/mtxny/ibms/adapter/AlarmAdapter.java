package com.mtxny.ibms.adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import com.mtxny.ibms.bean.AlarmInfoBean;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public class AlarmAdapter extends ArrayAdapter<AlarmInfoBean.DataBean.ItemBean> {
    private int resourceId;

    public AlarmAdapter(Context context, int i, List<AlarmInfoBean.DataBean.ItemBean> list) {
        super(context, i, list);
        this.resourceId = i;
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        getItem(i);
        View viewInflate = LayoutInflater.from(getContext()).inflate(this.resourceId, viewGroup, false);
        return viewInflate;
    }
}
