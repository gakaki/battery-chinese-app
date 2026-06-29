package com.lxj.easyadapter;

import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public abstract class CommonAdapter<T> extends MultiItemTypeAdapter<T> {
    protected int mLayoutId;

    protected abstract void bind(ViewHolder viewHolder, T t, int i);

    public CommonAdapter(final int i, List<T> list) {
        super(list);
        this.mLayoutId = i;
        this.mDatas = list;
        addItemViewDelegate(new ItemViewDelegate<T>() { // from class: com.lxj.easyadapter.CommonAdapter.1
            @Override // com.lxj.easyadapter.ItemViewDelegate
            public boolean isForViewType(T t, int i2) {
                return true;
            }

            @Override // com.lxj.easyadapter.ItemViewDelegate
            public int getLayoutId() {
                return i;
            }

            @Override // com.lxj.easyadapter.ItemViewDelegate
            public void bind(ViewHolder viewHolder, T t, int i2) {
                CommonAdapter.this.bind(viewHolder, t, i2);
            }
        });
    }
}
