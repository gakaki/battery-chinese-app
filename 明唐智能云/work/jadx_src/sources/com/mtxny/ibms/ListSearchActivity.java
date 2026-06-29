package com.mtxny.ibms;

import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.PopupWindow;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.core.app.NotificationCompat;
import androidx.recyclerview.widget.LinearLayoutManager;
import butterknife.BindView;
import butterknife.ButterKnife;
import butterknife.OnClick;
import butterknife.Unbinder;
import com.chad.library.adapter.base.BaseQuickAdapter;
import com.chad.library.adapter.base.listener.OnItemClickListener;
import com.mtxny.ibms.adapter.PopupWindowAdapter;
import com.mtxny.ibms.base.BaseAct;
import com.mtxny.ibms.bean.ApplistBeanForList;
import com.mtxny.ibms.bean.DeviceInfoEvent;
import com.mtxny.ibms.bean.ScanResultBean;
import com.mtxny.ibms.constant.OtherConstant;
import com.mtxny.ibms.constant.SPKeyGlobal;
import com.mtxny.ibms.constant.URLConstant;
import com.mtxny.ibms.loading.LoadingDialog;
import com.mtxny.ibms.okhttp.CallBackUtil;
import com.mtxny.ibms.okhttp.OkhttpUtil;
import com.mtxny.ibms.recyclerview_fastscroll.views.FastScrollRecyclerView;
import com.mtxny.ibms.util.CommonUtils;
import com.mtxny.ibms.util.GsonUtil;
import com.mtxny.ibms.util.LogUtil;
import com.mtxny.ibms.util.PreferenceUtil;
import com.mtxny.ibms.util.ToastUtil;
import com.mtxny.ibms.widget.QSNotDataNetworkView;
import com.mtxny.ibms.zxingnew.ScanActivity;
import com.scwang.smartrefresh.layout.SmartRefreshLayout;
import com.scwang.smartrefresh.layout.api.RefreshLayout;
import com.scwang.smartrefresh.layout.listener.OnRefreshLoadmoreListener;
import com.xiaomi.mipush.sdk.Constants;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import okhttp3.Call;
import org.android.agoo.message.MessageService;
import org.greenrobot.eventbus.EventBus;
import org.greenrobot.eventbus.Subscribe;
import org.greenrobot.eventbus.ThreadMode;

/* JADX INFO: loaded from: classes2.dex */
public class ListSearchActivity extends BaseAct {
    private AppListAdapter adapter;

    @BindView(R.id.et_lsf_search)
    EditText et_lsf_search;

    @BindView(R.id.iv_lsf_back)
    ImageView iv_lsf_back;

    @BindView(R.id.iv_lsf_del)
    ImageView iv_lsf_del;

    @BindView(R.id.iv_lsf_more)
    ImageView iv_lsf_more;

    @BindView(R.id.iv_lsf_sacn)
    ImageView iv_lsf_sacn;

    @BindView(R.id.iv_lsf_search)
    ImageView iv_lsf_search;
    protected Unbinder mBinder;
    private PopupWindowAdapter mPopupAdapter;
    private PopupWindow mPopupWindow;
    private ListView popupListView;

    @BindView(R.id.qsNoDataView_lsf)
    QSNotDataNetworkView qsNoDataView_lsf;

    @BindView(R.id.rl_lsf)
    RelativeLayout rl_lsf;

    @BindView(R.id.rl_lsf1)
    RelativeLayout rl_lsf1;

    @BindView(R.id.ry_lsf)
    FastScrollRecyclerView ry_lsf;

    @BindView(R.id.smartRL_lsf)
    SmartRefreshLayout smartRL_lsf;
    private int mPage = 1;
    private String searchStr = "";
    private int mStatus = -1;
    private List<ApplistBeanForList.RowsData> rowsDataList = new ArrayList();
    private ArrayList<String> popupStringList = new ArrayList<>();

    static /* synthetic */ int access$408(ListSearchActivity listSearchActivity) {
        int i = listSearchActivity.mPage;
        listSearchActivity.mPage = i + 1;
        return i;
    }

    @Override // com.mtxny.ibms.base.BaseAct, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.list_search_fragment);
        this.mBinder = ButterKnife.bind(this);
        EventBus.getDefault().register(this);
        initEditSearch();
        initSmartRefreshLayout();
        addActivity(this);
        initPopupWindowData();
        this.iv_lsf_more.setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.ListSearchActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (ListSearchActivity.this.popupStringList.size() != 0) {
                    if (ListSearchActivity.this.mPopupWindow.isShowing()) {
                        ListSearchActivity.this.mPopupWindow.dismiss();
                        return;
                    } else {
                        ListSearchActivity.this.mPopupWindow.showAsDropDown(ListSearchActivity.this.rl_lsf1, 0, 0);
                        return;
                    }
                }
                ToastUtil.showMsg(ListSearchActivity.this.getString(R.string.str_no_hisData));
            }
        });
        this.iv_lsf_more.post(new Runnable() { // from class: com.mtxny.ibms.ListSearchActivity.2
            @Override // java.lang.Runnable
            public void run() {
                ListSearchActivity.this.initPopupWindow(ListSearchActivity.this.rl_lsf1.getWidth(), CommonUtils.getScreenWidth(ListSearchActivity.this.getBaseContext()) - ListSearchActivity.this.rl_lsf1.getRight());
            }
        });
        Bundle extras = getIntent().getExtras();
        if (extras != null) {
            this.searchStr = extras.getString("search_string", "");
            this.mStatus = extras.getInt("statu");
            if (this.searchStr.length() > 0) {
                this.et_lsf_search.setText(this.searchStr);
                LoadingDialog.show((Context) this, R.string.loadingFromInternet, false, (DialogInterface.OnClickListener) null);
                getSearchList();
                return;
            }
            return;
        }
        this.searchStr = "";
        this.mStatus = 0;
    }

    public void initEditSearch() {
        this.et_lsf_search.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.mtxny.ibms.-$$Lambda$ListSearchActivity$K0ZPuJKTAEvfi8twVDOgBJIwrps
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return this.f$0.lambda$initEditSearch$0$ListSearchActivity(textView, i, keyEvent);
            }
        });
        this.et_lsf_search.addTextChangedListener(new TextWatcher() { // from class: com.mtxny.ibms.ListSearchActivity.3
            @Override // android.text.TextWatcher
            public void afterTextChanged(Editable editable) {
            }

            @Override // android.text.TextWatcher
            public void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
            }

            @Override // android.text.TextWatcher
            public void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
                if (charSequence.toString().length() == 0 && i2 > 0) {
                    ListSearchActivity.this.clearList();
                    ListSearchActivity.this.iv_lsf_del.setVisibility(8);
                }
                if (charSequence.toString().length() > 0) {
                    ListSearchActivity.this.iv_lsf_del.setVisibility(0);
                }
            }
        });
    }

    public /* synthetic */ boolean lambda$initEditSearch$0$ListSearchActivity(TextView textView, int i, KeyEvent keyEvent) {
        if (i != 3) {
            return false;
        }
        String string = this.et_lsf_search.getText().toString();
        this.searchStr = string;
        String strReplace = string.replace(" ", "");
        this.searchStr = strReplace;
        if (strReplace.length() > 0) {
            if (!this.popupStringList.contains(this.searchStr)) {
                this.popupStringList.add(0, this.searchStr);
                if (this.popupStringList.size() > 10) {
                    ArrayList<String> arrayList = this.popupStringList;
                    arrayList.remove(arrayList.size() - 1);
                }
            } else {
                this.popupStringList.remove(this.searchStr);
                this.popupStringList.add(0, this.searchStr);
            }
            PreferenceUtil.commitString(OtherConstant.STR_SEARCH_LIST, this.popupStringList.toString().replaceAll("\\[|\\]", ""));
            CommonUtils.hideSoftKeyboard(this);
            getSearchList();
        } else {
            ToastUtil.showMsg(getString(R.string.str_input_number));
        }
        return true;
    }

    public void initSmartRefreshLayout() {
        this.adapter = new AppListAdapter(R.layout.list_bottom_fragment1_item, this.rowsDataList);
        this.ry_lsf.setLayoutManager(new LinearLayoutManager(this));
        this.ry_lsf.setAdapter(this.adapter);
        View viewInflate = getLayoutInflater().inflate(R.layout.no_data_view, (ViewGroup) null);
        viewInflate.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
        this.adapter.setEmptyView(viewInflate);
        this.adapter.setOnItemClickListener(new OnItemClickListener() { // from class: com.mtxny.ibms.ListSearchActivity.4
            @Override // com.chad.library.adapter.base.listener.OnItemClickListener
            public void onItemClick(BaseQuickAdapter<?, ?> baseQuickAdapter, View view, int i) {
                ApplistBeanForList.RowsData rowsData = (ApplistBeanForList.RowsData) ListSearchActivity.this.rowsDataList.get(i);
                int i2 = PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_IDENTITY, 0);
                int i3 = PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_COMPANY_ID, 0);
                if (i2 != 0 && ((i2 != 2 || i3 != 1) && rowsData.getStatus().equals(MessageService.MSG_ACCS_NOTIFY_CLICK))) {
                    ToastUtil.showMsg(ListSearchActivity.this.getString(R.string.str_not_enable));
                    return;
                }
                DeviceInfoEvent deviceInfoEvent = new DeviceInfoEvent();
                deviceInfoEvent.setData(rowsData);
                deviceInfoEvent.setType(2);
                EventBus.getDefault().post(deviceInfoEvent);
                ListSearchActivity.this.finish();
            }
        });
        this.smartRL_lsf.setOnRefreshLoadmoreListener(new OnRefreshLoadmoreListener() { // from class: com.mtxny.ibms.ListSearchActivity.5
            @Override // com.scwang.smartrefresh.layout.listener.OnLoadmoreListener
            public void onLoadmore(RefreshLayout refreshLayout) {
                ListSearchActivity.access$408(ListSearchActivity.this);
                ListSearchActivity.this.getSearchList();
            }

            @Override // com.scwang.smartrefresh.layout.listener.OnRefreshListener
            public void onRefresh(RefreshLayout refreshLayout) {
                ListSearchActivity.this.mPage = 1;
                ListSearchActivity.this.getSearchList();
            }
        });
        this.smartRL_lsf.setEnableRefresh(true);
        this.smartRL_lsf.setEnableLoadmore(true);
    }

    public void initPopupWindowData() {
        String strReplace = PreferenceUtil.getString(OtherConstant.STR_SEARCH_LIST, "").replace(" ", "");
        if (TextUtils.isEmpty(strReplace)) {
            return;
        }
        this.popupStringList = new ArrayList<>(Arrays.asList(strReplace.split(Constants.ACCEPT_TIME_SEPARATOR_SP)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void initPopupWindow(int i, int i2) {
        View viewInflate = LayoutInflater.from(this).inflate(R.layout.popup_list_view, (ViewGroup) null);
        PopupWindowAdapter popupWindowAdapter = new PopupWindowAdapter(this, this.popupStringList);
        this.mPopupAdapter = popupWindowAdapter;
        popupWindowAdapter.setDismissListener(new PopupWindowAdapter.onDismissListener() { // from class: com.mtxny.ibms.ListSearchActivity.6
            @Override // com.mtxny.ibms.adapter.PopupWindowAdapter.onDismissListener
            public void onDismissListener() {
                ListSearchActivity.this.mPopupWindow.dismiss();
            }
        });
        this.mPopupAdapter.setDelitemListener(new PopupWindowAdapter.onDelitemListener() { // from class: com.mtxny.ibms.ListSearchActivity.7
            @Override // com.mtxny.ibms.adapter.PopupWindowAdapter.onDelitemListener
            public void onDelitemListener(String str) {
                if (TextUtils.isEmpty(str) || ListSearchActivity.this.popupStringList.size() == 0) {
                    return;
                }
                ListSearchActivity.this.popupStringList.remove(str);
                PreferenceUtil.commitString(OtherConstant.STR_SEARCH_LIST, ListSearchActivity.this.popupStringList.toString().replaceAll("\\[|\\]", ""));
            }
        });
        ListView listView = (ListView) viewInflate.findViewById(R.id.lv_popup_window);
        this.popupListView = listView;
        listView.setAdapter((ListAdapter) this.mPopupAdapter);
        this.popupListView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: com.mtxny.ibms.ListSearchActivity.8
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i3, long j) {
                String string = ((TextView) view.findViewById(R.id.popup_item_text)).getText().toString();
                ListSearchActivity.this.mPopupWindow.dismiss();
                ListSearchActivity.this.popupStringList.remove(i3);
                ListSearchActivity.this.popupStringList.add(0, string);
                LogUtil.e("------test 3----", ListSearchActivity.this.popupStringList.toString());
                PreferenceUtil.commitString(OtherConstant.STR_SEARCH_LIST, ListSearchActivity.this.popupStringList.toString().replaceAll("\\[|\\]", ""));
                ListSearchActivity.this.mPopupAdapter.notifyDataSetChanged();
                ListSearchActivity.this.et_lsf_search.setText(string);
                if (string.length() > 0) {
                    ListSearchActivity.this.et_lsf_search.setSelection(string.length());
                    ListSearchActivity.this.et_lsf_search.setFocusable(true);
                    ListSearchActivity.this.et_lsf_search.setFocusableInTouchMode(true);
                    ListSearchActivity.this.et_lsf_search.requestFocus();
                }
            }
        });
        PopupWindow popupWindow = new PopupWindow(viewInflate, i, -2, true);
        this.mPopupWindow = popupWindow;
        popupWindow.setOutsideTouchable(true);
        this.mPopupWindow.setContentView(viewInflate);
        this.mPopupWindow.setFocusable(true);
    }

    @OnClick({R.id.iv_lsf_back, R.id.iv_lsf_del, R.id.iv_lsf_sacn, R.id.iv_lsf_search})
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.iv_lsf_back /* 2131296632 */:
                finish();
                break;
            case R.id.iv_lsf_del /* 2131296633 */:
                this.et_lsf_search.setText("");
                break;
            case R.id.iv_lsf_sacn /* 2131296635 */:
                Intent intent = new Intent(this, (Class<?>) ScanActivity.class);
                Bundle bundle = new Bundle();
                bundle.putString("type", "searchlist");
                intent.putExtras(bundle);
                startActivity(intent);
                break;
            case R.id.iv_lsf_search /* 2131296636 */:
                String string = this.et_lsf_search.getText().toString();
                this.searchStr = string;
                String strReplace = string.replace(" ", "");
                this.searchStr = strReplace;
                if (strReplace.length() > 0) {
                    if (!this.popupStringList.contains(this.searchStr)) {
                        this.popupStringList.add(0, this.searchStr);
                        if (this.popupStringList.size() > 10) {
                            this.popupStringList.remove(r4.size() - 1);
                        }
                    } else {
                        this.popupStringList.remove(this.searchStr);
                        this.popupStringList.add(0, this.searchStr);
                    }
                    PreferenceUtil.commitString(OtherConstant.STR_SEARCH_LIST, this.popupStringList.toString().replaceAll("\\[|\\]", ""));
                    LoadingDialog.show((Context) this, R.string.loadingFromInternet, false, (DialogInterface.OnClickListener) null);
                    getSearchList();
                } else {
                    ToastUtil.showMsg(getString(R.string.str_input_number));
                }
                break;
        }
    }

    public void getSearchList() {
        HashMap map = new HashMap();
        map.put(NotificationCompat.CATEGORY_STATUS, this.mStatus + "");
        map.put("device_ion", this.searchStr + "");
        map.put("page", String.valueOf(this.mPage));
        map.put("limit", "20");
        map.putAll(CommonUtils.getCommonParams());
        map.put("token", CommonUtils.getToken(map));
        OkhttpUtil.okHttpPost(URLConstant.APP_LIST, map, new CallBackUtil.CallBackString() { // from class: com.mtxny.ibms.ListSearchActivity.9
            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onFailure(Call call, Exception exc) {
                LoadingDialog.gone();
                ToastUtil.showMsg(ListSearchActivity.this.getString(R.string.internetWrong));
                if (ListSearchActivity.this.smartRL_lsf != null) {
                    try {
                        ListSearchActivity.this.smartRL_lsf.finishRefresh();
                        ListSearchActivity.this.smartRL_lsf.finishLoadmore();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }

            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onResponse(String str) {
                if (ListSearchActivity.this.smartRL_lsf != null) {
                    try {
                        ListSearchActivity.this.smartRL_lsf.finishRefresh();
                        ListSearchActivity.this.smartRL_lsf.finishLoadmore();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
                try {
                    ApplistBeanForList applistBeanForList = (ApplistBeanForList) GsonUtil.GsonToBean(str, ApplistBeanForList.class);
                    if (applistBeanForList == null) {
                        return;
                    }
                    if (applistBeanForList.getResult().equals("1")) {
                        LoadingDialog.gone();
                        if (applistBeanForList.getData().getRows().size() > 0) {
                            if (ListSearchActivity.this.mPage == 1) {
                                ListSearchActivity.this.rowsDataList.clear();
                            }
                            ListSearchActivity.this.rowsDataList.addAll(applistBeanForList.getData().getRows());
                            ListSearchActivity.this.adapter.notifyDataSetChanged();
                            return;
                        }
                        ToastUtil.showMsg(ListSearchActivity.this.getString(R.string.str_msg_no_more));
                        return;
                    }
                    LoadingDialog.gone();
                    ToastUtil.showMsg(applistBeanForList.getMessage());
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        });
    }

    public void clearList() {
        this.rowsDataList.clear();
        this.adapter.notifyDataSetChanged();
    }

    @Subscribe(threadMode = ThreadMode.MAIN)
    public void onReceiveScanResultBean(ScanResultBean scanResultBean) {
        if (scanResultBean == null || scanResultBean.getType() != 3) {
            return;
        }
        String result = scanResultBean.getResult();
        this.searchStr = result;
        this.et_lsf_search.setText(result);
        this.et_lsf_search.setSelection(this.searchStr.length());
        getSearchList();
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.mBinder.unbind();
        EventBus.getDefault().unregister(this);
    }
}
