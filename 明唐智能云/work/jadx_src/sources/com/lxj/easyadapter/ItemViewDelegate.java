package com.lxj.easyadapter;

/* JADX INFO: loaded from: classes2.dex */
public interface ItemViewDelegate<T> {
    void bind(ViewHolder viewHolder, T t, int i);

    int getLayoutId();

    boolean isForViewType(T t, int i);
}
