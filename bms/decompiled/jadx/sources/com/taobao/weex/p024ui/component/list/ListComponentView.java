package com.taobao.weex.p024ui.component.list;

import com.taobao.weex.p024ui.view.listview.WXRecyclerView;
import com.taobao.weex.p024ui.view.listview.adapter.RecyclerViewBaseAdapter;

/* JADX INFO: loaded from: classes2.dex */
public interface ListComponentView {
    WXRecyclerView getInnerView();

    RecyclerViewBaseAdapter getRecyclerViewBaseAdapter();

    void notifyStickyRemove(WXCell wXCell);

    void notifyStickyShow(WXCell wXCell);

    void setRecyclerViewBaseAdapter(RecyclerViewBaseAdapter recyclerViewBaseAdapter);

    void updateStickyView(int i);
}
