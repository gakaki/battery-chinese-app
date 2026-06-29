package com.amap.api.col.p1093sl;

import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.AbsListView;
import android.widget.AutoCompleteTextView;
import android.widget.ExpandableListView;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.RelativeLayout;
import android.widget.Toast;
import com.amap.api.maps.offlinemap.DownLoadExpandListView;
import com.amap.api.maps.offlinemap.OfflineMapCity;
import com.amap.api.maps.offlinemap.OfflineMapManager;
import com.amap.api.maps.offlinemap.OfflineMapProvince;
import com.amap.api.offlineservice.AbstractC0931a;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import uni.UNI064073C.C3448R;

/* JADX INFO: renamed from: com.amap.api.col.3sl.fa */
/* JADX INFO: compiled from: OfflineMapPage.java */
/* JADX INFO: loaded from: classes.dex */
public final class ViewOnTouchListenerC0628fa extends AbstractC0931a implements TextWatcher, View.OnTouchListener, AbsListView.OnScrollListener, OfflineMapManager.OfflineLoadedListener, OfflineMapManager.OfflineMapDownloadListener {

    /* JADX INFO: renamed from: b */
    private ImageView f969b;

    /* JADX INFO: renamed from: c */
    private RelativeLayout f970c;

    /* JADX INFO: renamed from: d */
    private DownLoadExpandListView f971d;

    /* JADX INFO: renamed from: e */
    private ListView f972e;

    /* JADX INFO: renamed from: f */
    private ExpandableListView f973f;

    /* JADX INFO: renamed from: g */
    private ImageView f974g;

    /* JADX INFO: renamed from: h */
    private ImageView f975h;

    /* JADX INFO: renamed from: i */
    private AutoCompleteTextView f976i;

    /* JADX INFO: renamed from: j */
    private RelativeLayout f977j;

    /* JADX INFO: renamed from: k */
    private RelativeLayout f978k;

    /* JADX INFO: renamed from: l */
    private ImageView f979l;

    /* JADX INFO: renamed from: m */
    private ImageView f980m;

    /* JADX INFO: renamed from: n */
    private RelativeLayout f981n;

    /* JADX INFO: renamed from: p */
    private C0621eu f983p;

    /* JADX INFO: renamed from: r */
    private C0620et f985r;

    /* JADX INFO: renamed from: s */
    private C0622ev f986s;

    /* JADX INFO: renamed from: x */
    private ViewOnClickListenerC0623ew f991x;

    /* JADX INFO: renamed from: o */
    private List<OfflineMapProvince> f982o = new ArrayList();

    /* JADX INFO: renamed from: q */
    private OfflineMapManager f984q = null;

    /* JADX INFO: renamed from: t */
    private boolean f987t = true;

    /* JADX INFO: renamed from: u */
    private boolean f988u = true;

    /* JADX INFO: renamed from: v */
    private int f989v = -1;

    /* JADX INFO: renamed from: w */
    private long f990w = 0;

    /* JADX INFO: renamed from: y */
    private boolean f992y = true;

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
    }

    @Override // android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }

    @Override // com.amap.api.maps.offlinemap.OfflineMapManager.OfflineMapDownloadListener
    public final void onCheckUpdate(boolean z, String str) {
    }

    @Override // android.widget.AbsListView.OnScrollListener
    public final void onScroll(AbsListView absListView, int i, int i2, int i3) {
    }

    @Override // android.widget.AbsListView.OnScrollListener
    public final void onScrollStateChanged(AbsListView absListView, int i) {
        if (i == 2) {
            this.f992y = false;
        } else {
            this.f992y = true;
        }
    }

    @Override // com.amap.api.offlineservice.AbstractC0931a
    /* JADX INFO: renamed from: b */
    public final void mo1800b() {
        View viewM1810a = C0630fc.m1810a(this.f3151a, C3448R.bool.abc_action_bar_embed_tabs);
        DownLoadExpandListView downLoadExpandListView = (DownLoadExpandListView) viewM1810a.findViewById(C3448R.id.META);
        this.f971d = downLoadExpandListView;
        downLoadExpandListView.setOnTouchListener(this);
        this.f977j = (RelativeLayout) viewM1810a.findViewById(C3448R.id.ALT);
        this.f974g = (ImageView) viewM1810a.findViewById(C3448R.id.FUNCTION);
        this.f977j.setOnClickListener(this.f3151a);
        this.f978k = (RelativeLayout) viewM1810a.findViewById(C3448R.id.SYM);
        this.f975h = (ImageView) viewM1810a.findViewById(C3448R.id.accessibility_action_clickable_span);
        this.f978k.setOnClickListener(this.f3151a);
        this.f981n = (RelativeLayout) viewM1810a.findViewById(C3448R.id.SHIFT);
        ImageView imageView = (ImageView) this.f970c.findViewById(C3448R.id.accessibility_custom_action_21);
        this.f969b = imageView;
        imageView.setOnClickListener(this.f3151a);
        this.f980m = (ImageView) this.f970c.findViewById(C3448R.id.accessibility_custom_action_23);
        ImageView imageView2 = (ImageView) this.f970c.findViewById(C3448R.id.accessibility_custom_action_25);
        this.f979l = imageView2;
        imageView2.setOnClickListener(new View.OnClickListener() { // from class: com.amap.api.col.3sl.fa.1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                try {
                    ViewOnTouchListenerC0628fa.this.f976i.setText("");
                    ViewOnTouchListenerC0628fa.this.f979l.setVisibility(8);
                    ViewOnTouchListenerC0628fa.this.m1799a(false);
                    RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) ViewOnTouchListenerC0628fa.this.f980m.getLayoutParams();
                    layoutParams.leftMargin = ViewOnTouchListenerC0628fa.this.m3955a(95.0f);
                    ViewOnTouchListenerC0628fa.this.f980m.setLayoutParams(layoutParams);
                    ViewOnTouchListenerC0628fa.this.f976i.setPadding(ViewOnTouchListenerC0628fa.this.m3955a(105.0f), 0, 0, 0);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
        this.f970c.findViewById(C3448R.id.accessibility_custom_action_26).setOnTouchListener(this);
        AutoCompleteTextView autoCompleteTextView = (AutoCompleteTextView) this.f970c.findViewById(C3448R.id.accessibility_custom_action_24);
        this.f976i = autoCompleteTextView;
        autoCompleteTextView.addTextChangedListener(this);
        this.f976i.setOnTouchListener(this);
        this.f972e = (ListView) this.f970c.findViewById(C3448R.id.accessibility_custom_action_28);
        ExpandableListView expandableListView = (ExpandableListView) this.f970c.findViewById(C3448R.id.accessibility_custom_action_27);
        this.f973f = expandableListView;
        expandableListView.addHeaderView(viewM1810a);
        this.f973f.setOnTouchListener(this);
        this.f973f.setOnScrollListener(this);
        try {
            OfflineMapManager offlineMapManager = new OfflineMapManager(this.f3151a, this);
            this.f984q = offlineMapManager;
            offlineMapManager.setOnOfflineLoadedListener(this);
        } catch (Exception e) {
            Log.e("OfflineMapPage", "e=".concat(String.valueOf(e)));
        }
        m1795i();
        C0621eu c0621eu = new C0621eu(this.f982o, this.f984q, this.f3151a);
        this.f983p = c0621eu;
        this.f973f.setAdapter(c0621eu);
        this.f973f.setOnGroupCollapseListener(this.f983p);
        this.f973f.setOnGroupExpandListener(this.f983p);
        this.f973f.setGroupIndicator(null);
        if (this.f987t) {
            this.f975h.setBackgroundResource(C3448R.attr.actionBarDivider);
            this.f973f.setVisibility(0);
        } else {
            this.f975h.setBackgroundResource(C3448R.attr.actionBarSplitStyle);
            this.f973f.setVisibility(8);
        }
        if (this.f988u) {
            this.f974g.setBackgroundResource(C3448R.attr.actionBarDivider);
            this.f971d.setVisibility(0);
        } else {
            this.f974g.setBackgroundResource(C3448R.attr.actionBarSplitStyle);
            this.f971d.setVisibility(8);
        }
    }

    /* JADX INFO: renamed from: f */
    private void m1792f() {
        try {
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f980m.getLayoutParams();
            layoutParams.leftMargin = m3955a(18.0f);
            this.f980m.setLayoutParams(layoutParams);
            this.f976i.setPadding(m3955a(30.0f), 0, 0, 0);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.amap.api.offlineservice.AbstractC0931a
    /* JADX INFO: renamed from: a */
    public final void mo1797a(View view) {
        try {
            int id = view.getId();
            if (id == C3448R.id.accessibility_custom_action_21) {
                this.f3151a.closeScr();
                return;
            }
            if (id == C3448R.id.ALT) {
                if (this.f988u) {
                    this.f971d.setVisibility(8);
                    this.f974g.setBackgroundResource(C3448R.attr.actionBarSplitStyle);
                    this.f988u = false;
                    return;
                } else {
                    this.f971d.setVisibility(0);
                    this.f974g.setBackgroundResource(C3448R.attr.actionBarDivider);
                    this.f988u = true;
                    return;
                }
            }
            if (id == C3448R.id.SYM) {
                if (this.f987t) {
                    this.f983p.m1762b();
                    this.f975h.setBackgroundResource(C3448R.attr.actionBarSplitStyle);
                    this.f987t = false;
                } else {
                    this.f983p.m1761a();
                    this.f975h.setBackgroundResource(C3448R.attr.actionBarDivider);
                    this.f987t = true;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // com.amap.api.offlineservice.AbstractC0931a
    /* JADX INFO: renamed from: d */
    public final RelativeLayout mo1802d() {
        if (this.f970c == null) {
            this.f970c = (RelativeLayout) C0630fc.m1810a(this.f3151a, 2130903044);
        }
        return this.f970c;
    }

    @Override // com.amap.api.offlineservice.AbstractC0931a
    /* JADX INFO: renamed from: e */
    public final void mo1803e() {
        this.f984q.destroy();
    }

    /* JADX INFO: renamed from: g */
    private void m1793g() {
        m1795i();
        C0622ev c0622ev = new C0622ev(this.f984q, this.f3151a);
        this.f986s = c0622ev;
        this.f972e.setAdapter((ListAdapter) c0622ev);
    }

    /* JADX INFO: renamed from: h */
    private void m1794h() {
        C0620et c0620et = new C0620et(this.f3151a, this, this.f984q, this.f982o);
        this.f985r = c0620et;
        this.f971d.setAdapter(c0620et);
        this.f985r.notifyDataSetChanged();
    }

    /* JADX INFO: renamed from: a */
    public final void m1798a(OfflineMapCity offlineMapCity) {
        try {
            if (this.f991x == null) {
                this.f991x = new ViewOnClickListenerC0623ew(this.f3151a, this.f984q);
            }
            this.f991x.m1766a(offlineMapCity.getState(), offlineMapCity.getCity());
            this.f991x.show();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: renamed from: i */
    private void m1795i() {
        ArrayList<OfflineMapProvince> offlineMapProvinceList = this.f984q.getOfflineMapProvinceList();
        this.f982o.clear();
        this.f982o.add(null);
        ArrayList<OfflineMapCity> arrayList = new ArrayList<>();
        ArrayList<OfflineMapCity> arrayList2 = new ArrayList<>();
        ArrayList<OfflineMapCity> arrayList3 = new ArrayList<>();
        for (int i = 0; i < offlineMapProvinceList.size(); i++) {
            OfflineMapProvince offlineMapProvince = offlineMapProvinceList.get(i);
            if (offlineMapProvince.getCityList().size() != 1) {
                this.f982o.add(i + 1, offlineMapProvince);
            } else {
                String provinceName = offlineMapProvince.getProvinceName();
                if (provinceName.contains("香港")) {
                    arrayList2.addAll(offlineMapProvince.getCityList());
                } else if (provinceName.contains("澳门")) {
                    arrayList2.addAll(offlineMapProvince.getCityList());
                } else if (provinceName.contains("全国概要图")) {
                    arrayList3.addAll(0, offlineMapProvince.getCityList());
                } else {
                    arrayList3.addAll(offlineMapProvince.getCityList());
                }
            }
        }
        OfflineMapProvince offlineMapProvince2 = new OfflineMapProvince();
        offlineMapProvince2.setProvinceName("基本功能包+直辖市");
        offlineMapProvince2.setCityList(arrayList3);
        this.f982o.set(0, offlineMapProvince2);
        OfflineMapProvince offlineMapProvince3 = new OfflineMapProvince();
        offlineMapProvince3.setProvinceName("直辖市");
        offlineMapProvince3.setCityList(arrayList);
        OfflineMapProvince offlineMapProvince4 = new OfflineMapProvince();
        offlineMapProvince4.setProvinceName("港澳");
        offlineMapProvince4.setCityList(arrayList2);
        this.f982o.add(offlineMapProvince4);
    }

    @Override // com.amap.api.maps.offlinemap.OfflineMapManager.OfflineMapDownloadListener
    public final void onDownload(int i, int i2, String str) {
        if (i == 101) {
            try {
                Toast.makeText(this.f3151a, "网络异常", 0).show();
                this.f984q.pause();
            } catch (Exception e) {
                e.printStackTrace();
                return;
            }
        }
        if (i == 2) {
            this.f985r.m1758a();
        }
        if (this.f989v == i) {
            if (System.currentTimeMillis() - this.f990w > 1200) {
                if (this.f992y) {
                    this.f985r.notifyDataSetChanged();
                }
                this.f990w = System.currentTimeMillis();
                return;
            }
            return;
        }
        C0621eu c0621eu = this.f983p;
        if (c0621eu != null) {
            c0621eu.notifyDataSetChanged();
        }
        C0620et c0620et = this.f985r;
        if (c0620et != null) {
            c0620et.notifyDataSetChanged();
        }
        C0622ev c0622ev = this.f986s;
        if (c0622ev != null) {
            c0622ev.notifyDataSetChanged();
        }
        this.f989v = i;
    }

    @Override // com.amap.api.maps.offlinemap.OfflineMapManager.OfflineMapDownloadListener
    public final void onRemove(boolean z, String str, String str2) {
        C0620et c0620et = this.f985r;
        if (c0620et != null) {
            c0620et.m1759b();
        }
    }

    @Override // com.amap.api.maps.offlinemap.OfflineMapManager.OfflineLoadedListener
    public final void onVerifyComplete() {
        m1793g();
        m1794h();
    }

    @Override // com.amap.api.offlineservice.AbstractC0931a
    /* JADX INFO: renamed from: c */
    public final boolean mo1801c() {
        try {
            if (this.f972e.getVisibility() == 0) {
                this.f976i.setText("");
                this.f979l.setVisibility(8);
                m1799a(false);
                return false;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return super.mo1801c();
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        m1796j();
        if (view.getId() != C3448R.id.accessibility_custom_action_24) {
            return false;
        }
        m1792f();
        return false;
    }

    @Override // android.text.TextWatcher
    public final void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        if (TextUtils.isEmpty(charSequence)) {
            m1799a(false);
            this.f979l.setVisibility(8);
            return;
        }
        this.f979l.setVisibility(0);
        ArrayList arrayList = new ArrayList();
        List<OfflineMapProvince> list = this.f982o;
        if (list != null && list.size() > 0) {
            ArrayList<OfflineMapCity> arrayList2 = new ArrayList();
            Iterator<OfflineMapProvince> it = this.f982o.iterator();
            while (it.hasNext()) {
                arrayList2.addAll(it.next().getCityList());
            }
            for (OfflineMapCity offlineMapCity : arrayList2) {
                String city = offlineMapCity.getCity();
                String pinyin = offlineMapCity.getPinyin();
                String jianpin = offlineMapCity.getJianpin();
                if (charSequence.length() == 1) {
                    if (jianpin.startsWith(String.valueOf(charSequence))) {
                        arrayList.add(offlineMapCity);
                    }
                } else if (jianpin.startsWith(String.valueOf(charSequence)) || pinyin.startsWith(String.valueOf(charSequence)) || city.startsWith(String.valueOf(charSequence))) {
                    arrayList.add(offlineMapCity);
                }
            }
        }
        if (arrayList.size() > 0) {
            m1799a(true);
            Collections.sort(arrayList, new Comparator<OfflineMapCity>() { // from class: com.amap.api.col.3sl.fa.2
                @Override // java.util.Comparator
                public final /* synthetic */ int compare(OfflineMapCity offlineMapCity2, OfflineMapCity offlineMapCity3) {
                    return m1804a(offlineMapCity2, offlineMapCity3);
                }

                /* JADX INFO: renamed from: a */
                private static int m1804a(OfflineMapCity offlineMapCity2, OfflineMapCity offlineMapCity3) {
                    char[] charArray = offlineMapCity2.getJianpin().toCharArray();
                    char[] charArray2 = offlineMapCity3.getJianpin().toCharArray();
                    return (charArray[0] >= charArray2[0] && charArray[1] >= charArray2[1]) ? 0 : 1;
                }
            });
            C0622ev c0622ev = this.f986s;
            if (c0622ev != null) {
                c0622ev.m1764a(arrayList);
                this.f986s.notifyDataSetChanged();
                return;
            }
            return;
        }
        Toast.makeText(this.f3151a, "未找到相关城市", 0).show();
    }

    /* JADX INFO: renamed from: a */
    public final void m1799a(boolean z) {
        if (z) {
            this.f977j.setVisibility(8);
            this.f978k.setVisibility(8);
            this.f971d.setVisibility(8);
            this.f973f.setVisibility(8);
            this.f981n.setVisibility(8);
            this.f972e.setVisibility(0);
            return;
        }
        this.f977j.setVisibility(0);
        this.f978k.setVisibility(0);
        this.f981n.setVisibility(0);
        this.f971d.setVisibility(this.f988u ? 0 : 8);
        this.f973f.setVisibility(this.f987t ? 0 : 8);
        this.f972e.setVisibility(8);
    }

    /* JADX INFO: renamed from: j */
    private void m1796j() {
        AutoCompleteTextView autoCompleteTextView = this.f976i;
        if (autoCompleteTextView == null || !autoCompleteTextView.isFocused()) {
            return;
        }
        this.f976i.clearFocus();
        InputMethodManager inputMethodManager = (InputMethodManager) this.f3151a.getSystemService("input_method");
        if (inputMethodManager == null || !inputMethodManager.isActive()) {
            return;
        }
        inputMethodManager.hideSoftInputFromWindow(this.f976i.getWindowToken(), 2);
    }
}
