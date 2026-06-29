package com.mtxny.ibms.adapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.ImageView;
import android.widget.TextView;
import com.mtxny.ibms.R;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public class PopupWindowAdapter extends BaseAdapter {
    private onDelitemListener delitemListener;
    private onDismissListener dismissListener;
    private ArrayList<String> list;
    private Context mContext;

    public interface onDelitemListener {
        void onDelitemListener(String str);
    }

    public interface onDismissListener {
        void onDismissListener();
    }

    @Override // android.widget.Adapter
    public long getItemId(int i) {
        return i;
    }

    public PopupWindowAdapter(Context context, ArrayList arrayList) {
        this.mContext = context;
        this.list = arrayList;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.list.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i) {
        return this.list.get(i);
    }

    @Override // android.widget.Adapter
    public View getView(final int i, View view, ViewGroup viewGroup) {
        View viewInflate;
        ViewHolder viewHolder;
        if (view == null) {
            viewHolder = new ViewHolder();
            viewInflate = LayoutInflater.from(this.mContext).inflate(R.layout.popup_list_view_item, (ViewGroup) null);
            viewHolder.tv = (TextView) viewInflate.findViewById(R.id.popup_item_text);
            viewHolder.iv = (ImageView) viewInflate.findViewById(R.id.popup_iv_del);
            viewInflate.setTag(viewHolder);
        } else {
            viewInflate = view;
            viewHolder = (ViewHolder) view.getTag();
        }
        viewHolder.tv.setText(this.list.get(i));
        viewHolder.iv.setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.adapter.PopupWindowAdapter.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                if (PopupWindowAdapter.this.delitemListener != null) {
                    PopupWindowAdapter.this.delitemListener.onDelitemListener((String) PopupWindowAdapter.this.list.get(i));
                }
                PopupWindowAdapter.this.notifyDataSetChanged();
                if (PopupWindowAdapter.this.list.size() != 0 || PopupWindowAdapter.this.dismissListener == null) {
                    return;
                }
                PopupWindowAdapter.this.dismissListener.onDismissListener();
            }
        });
        return viewInflate;
    }

    static class ViewHolder {
        ImageView iv;
        TextView tv;

        ViewHolder() {
        }
    }

    public void setDelitemListener(onDelitemListener ondelitemlistener) {
        this.delitemListener = ondelitemlistener;
    }

    public void setDismissListener(onDismissListener ondismisslistener) {
        this.dismissListener = ondismisslistener;
    }
}
