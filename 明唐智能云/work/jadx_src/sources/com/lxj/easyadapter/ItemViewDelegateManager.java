package com.lxj.easyadapter;

import androidx.collection.SparseArrayCompat;

/* JADX INFO: loaded from: classes2.dex */
public class ItemViewDelegateManager<T> {
    SparseArrayCompat<ItemViewDelegate<T>> delegates = new SparseArrayCompat<>();

    public int getItemViewDelegateCount() {
        return this.delegates.size();
    }

    public ItemViewDelegateManager<T> addDelegate(ItemViewDelegate<T> itemViewDelegate) {
        int size = this.delegates.size();
        if (itemViewDelegate != null) {
            this.delegates.put(size, itemViewDelegate);
        }
        return this;
    }

    public ItemViewDelegateManager<T> addDelegate(int i, ItemViewDelegate<T> itemViewDelegate) {
        if (this.delegates.get(i) != null) {
            throw new IllegalArgumentException("An ItemViewDelegate is already registered for the viewType = " + i + ". Already registered ItemViewDelegate is " + this.delegates.get(i));
        }
        this.delegates.put(i, itemViewDelegate);
        return this;
    }

    public ItemViewDelegateManager<T> removeDelegate(ItemViewDelegate<T> itemViewDelegate) {
        if (itemViewDelegate == null) {
            throw new NullPointerException("ItemViewDelegate is null");
        }
        int iIndexOfValue = this.delegates.indexOfValue(itemViewDelegate);
        if (iIndexOfValue >= 0) {
            this.delegates.removeAt(iIndexOfValue);
        }
        return this;
    }

    public ItemViewDelegateManager<T> removeDelegate(int i) {
        int iIndexOfKey = this.delegates.indexOfKey(i);
        if (iIndexOfKey >= 0) {
            this.delegates.removeAt(iIndexOfKey);
        }
        return this;
    }

    public int getItemViewType(T t, int i) {
        for (int size = this.delegates.size() - 1; size >= 0; size--) {
            if (this.delegates.valueAt(size).isForViewType(t, i)) {
                return this.delegates.keyAt(size);
            }
        }
        throw new IllegalArgumentException("No ItemViewDelegate added that matches position=" + i + " in data source");
    }

    public void convert(ViewHolder viewHolder, T t, int i) {
        int size = this.delegates.size();
        for (int i2 = 0; i2 < size; i2++) {
            ItemViewDelegate<T> itemViewDelegateValueAt = this.delegates.valueAt(i2);
            if (itemViewDelegateValueAt.isForViewType(t, i)) {
                itemViewDelegateValueAt.bind(viewHolder, t, i);
                return;
            }
        }
        throw new IllegalArgumentException("No ItemViewDelegateManager added that matches position=" + i + " in data source");
    }

    public ItemViewDelegate getItemViewDelegate(int i) {
        return this.delegates.get(i);
    }

    public int getItemLayoutId(int i) {
        return getItemViewDelegate(i).getLayoutId();
    }

    public int getItemViewType(ItemViewDelegate itemViewDelegate) {
        return this.delegates.indexOfValue(itemViewDelegate);
    }
}
