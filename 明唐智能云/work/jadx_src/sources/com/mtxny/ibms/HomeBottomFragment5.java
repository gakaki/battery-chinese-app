package com.mtxny.ibms;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import anetwork.channel.util.RequestConstant;
import butterknife.BindView;
import butterknife.ButterKnife;
import com.mtxny.ibms.PictureSelectorFragment;
import com.mtxny.ibms.appupdate.AppInnerDownLoder;
import com.mtxny.ibms.bean.VersionBean;
import com.mtxny.ibms.constant.SPKeyGlobal;
import com.mtxny.ibms.constant.URLConstant;
import com.mtxny.ibms.loading.LoadingDialog;
import com.mtxny.ibms.okhttp.CallBackUtil;
import com.mtxny.ibms.okhttp.OkhttpUtil;
import com.mtxny.ibms.util.CommonUtils;
import com.mtxny.ibms.util.GsonUtil;
import com.mtxny.ibms.util.LogUtil;
import com.mtxny.ibms.util.PreferenceUtil;
import com.mtxny.ibms.util.ToastUtil;
import java.util.HashMap;
import okhttp3.Call;

/* JADX INFO: loaded from: classes2.dex */
public class HomeBottomFragment5 extends PictureSelectorFragment {
    public boolean ignore = false;
    ImageView imageView;

    @BindView(R.id.rl_bindPhone)
    RelativeLayout rl_bindPhone;

    @BindView(R.id.secureSet)
    RelativeLayout secureSet;

    @BindView(R.id.tvPhone)
    TextView tvPhone;

    @BindView(R.id.tvVersion)
    TextView tvVersion;

    @Override // com.mtxny.ibms.PictureSelectorFragment, androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.home_bottom_fragment5, (ViewGroup) null);
        ButterKnife.bind(this, viewInflate);
        CommonUtils.switchLanguage(getActivity());
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        ImageView imageView = (ImageView) getActivity().findViewById(R.id.main_frag_picture_iv);
        this.imageView = imageView;
        imageView.setImageResource(R.drawable.new_icon_my_head);
        this.tvPhone.setText(PreferenceUtil.getString(SPKeyGlobal.KEY_USER_ACCOUNT, ""));
        TextView textView = (TextView) getActivity().findViewById(R.id.tvVersion);
        this.tvVersion = textView;
        textView.setText(CommonUtils.getVersionName(getActivity()));
        ((ImageView) getActivity().findViewById(R.id.back1)).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment5.this.startActivity(new Intent(HomeBottomFragment5.this.getActivity(), (Class<?>) Login_Activity.class));
            }
        });
        int i = PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_IDENTITY, 0);
        int i2 = PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_COMPANY_ID, 0);
        if (i == 2 && i2 != 1) {
            this.secureSet.setVisibility(0);
        }
        getActivity().findViewById(R.id.llWarranty).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_IDENTITY, 0) == 4) {
                    ToastUtil.showMsg(HomeBottomFragment5.this.getString(R.string.no_permission));
                } else {
                    HomeBottomFragment5.this.startActivity(new Intent(HomeBottomFragment5.this.getActivity(), (Class<?>) RepairListBottom.class));
                }
            }
        });
        getActivity().findViewById(R.id.rlChangePwd).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment5.this.startActivity(new Intent(HomeBottomFragment5.this.getActivity(), (Class<?>) PasswordChange.class));
            }
        });
        this.rl_bindPhone.setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment5.this.startActivity(new Intent(HomeBottomFragment5.this.getActivity(), (Class<?>) BindPhone.class));
            }
        });
        this.secureSet.setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String string = PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, "");
                Intent intent = new Intent(HomeBottomFragment5.this.getActivity(), (Class<?>) Web.class);
                intent.putExtra("title", HomeBottomFragment5.this.getString(R.string.str_secure_set));
                intent.putExtra("url", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/secureSetting?sid=" + string + "&getData=true");
                HomeBottomFragment5.this.startActivity(intent);
            }
        });
        int i3 = PreferenceUtil.getInt(SPKeyGlobal.KEY_LOGIN_IDENTITY, 0);
        if (i3 == 3 || i3 == 4) {
            this.rl_bindPhone.setVisibility(8);
        }
        getActivity().findViewById(R.id.llLangage).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment5.this.startActivity(new Intent(HomeBottomFragment5.this.getActivity(), (Class<?>) LanguageSettings.class));
            }
        });
        getActivity().findViewById(R.id.llSetting).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment5.this.startActivity(new Intent(HomeBottomFragment5.this.getActivity(), (Class<?>) NotificationSettings.class));
            }
        });
        getActivity().findViewById(R.id.rlAppVersion).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment5.this.getAppVersion();
            }
        });
        getActivity().findViewById(R.id.rlAbout).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent(HomeBottomFragment5.this.getActivity(), (Class<?>) Web.class);
                intent.putExtra("title", HomeBottomFragment5.this.getString(R.string.about_ting_and_tang));
                intent.putExtra("url", URLConstant.URL_ABOUTUS);
                HomeBottomFragment5.this.startActivity(intent);
            }
        });
        getActivity().findViewById(R.id.rlUserAgreement).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.10
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment5.this.startActivity(new Intent(HomeBottomFragment5.this.getActivity(), (Class<?>) UserAgreement.class));
            }
        });
        getActivity().findViewById(R.id.rlQuestion).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent(HomeBottomFragment5.this.getActivity(), (Class<?>) Web.class);
                String string = PreferenceUtil.getString(SPKeyGlobal.KEY_USER_SID, "");
                intent.putExtra("title", HomeBottomFragment5.this.getString(R.string.str_normal_question));
                intent.putExtra("url", "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/question?sid=" + string);
                HomeBottomFragment5.this.startActivity(intent);
            }
        });
        ((TextView) getActivity().findViewById(R.id.textView14)).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.12
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                HomeBottomFragment5.this.postPushUnbind();
                CommonUtils.logoutToLogin(HomeBottomFragment5.this.getActivity());
            }
        });
        initEvents();
    }

    public void initEvents() {
        this.imageView.setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.13
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
            }
        });
        setOnPictureSelectedListener(new PictureSelectorFragment.OnPictureSelectedListener() { // from class: com.mtxny.ibms.HomeBottomFragment5.14
            @Override // com.mtxny.ibms.PictureSelectorFragment.OnPictureSelectedListener
            public void onPictureSelected(Uri uri, Bitmap bitmap) {
                HomeBottomFragment5.this.imageView.setImageBitmap(bitmap);
                String strDecode = Uri.decode(uri.getEncodedPath());
                Toast.makeText(HomeBottomFragment5.this.getContext(), "图片已经保存到:" + strDecode, 1).show();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void getAppVersion() {
        LoadingDialog.show((Context) getActivity(), R.string.loadingFromInternet, false, (DialogInterface.OnClickListener) null);
        HashMap map = new HashMap();
        map.putAll(CommonUtils.getCommonParams());
        map.put("token", CommonUtils.getToken(map));
        OkhttpUtil.okHttpPost(URLConstant.GET_APP_VERSION, map, new AnonymousClass15());
    }

    /* JADX INFO: renamed from: com.mtxny.ibms.HomeBottomFragment5$15, reason: invalid class name */
    class AnonymousClass15 extends CallBackUtil.CallBackString {
        AnonymousClass15() {
        }

        @Override // com.mtxny.ibms.okhttp.CallBackUtil
        public void onFailure(Call call, Exception exc) {
            LoadingDialog.gone();
            ToastUtil.showMsg(HomeBottomFragment5.this.getActivity(), R.string.internetWrong);
        }

        @Override // com.mtxny.ibms.okhttp.CallBackUtil
        public void onResponse(String str) {
            LoadingDialog.gone();
            try {
                final VersionBean versionBean = (VersionBean) GsonUtil.GsonToBean(str, VersionBean.class);
                if (versionBean == null) {
                    LoadingDialog.gone();
                    ToastUtil.showMsg(HomeBottomFragment5.this.getActivity(), R.string.internetWrong);
                    return;
                }
                if (versionBean.getResult().equals("1")) {
                    if (!TextUtils.equals(CommonUtils.getVersionName(HomeBottomFragment5.this.getActivity()), versionBean.getData().getVersion())) {
                        final Dialog dialog = new Dialog(HomeBottomFragment5.this.getContext());
                        dialog.setCanceledOnTouchOutside(false);
                        dialog.setContentView(View.inflate(HomeBottomFragment5.this.getContext(), R.layout.message_tip, null));
                        dialog.show();
                        ((TextView) dialog.findViewById(R.id.message)).setText(HomeBottomFragment5.this.getString(R.string.has_new_version_do_you_update));
                        dialog.findViewById(R.id.submit).setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.-$$Lambda$HomeBottomFragment5$15$-uxZFgYEJ6a0WIv46iNwmNccYKs
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                this.f$0.lambda$onResponse$0$HomeBottomFragment5$15(dialog, versionBean, view);
                            }
                        });
                        TextView textView = (TextView) dialog.findViewById(R.id.cancel);
                        textView.setVisibility(0);
                        textView.setOnClickListener(new View.OnClickListener() { // from class: com.mtxny.ibms.-$$Lambda$HomeBottomFragment5$15$dpnyGND62h5Uwl1zdXhV6WJWlbk
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                this.f$0.lambda$onResponse$1$HomeBottomFragment5$15(dialog, view);
                            }
                        });
                        dialog.findViewById(R.id.divider).setVisibility(0);
                        return;
                    }
                    ToastUtil.showMsg(HomeBottomFragment5.this.getString(R.string.is_latest_version));
                    return;
                }
                ToastUtil.showMsg(versionBean.getMessage());
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        public /* synthetic */ void lambda$onResponse$0$HomeBottomFragment5$15(Dialog dialog, VersionBean versionBean, View view) {
            dialog.dismiss();
            HomeBottomFragment5.this.download(versionBean);
        }

        public /* synthetic */ void lambda$onResponse$1$HomeBottomFragment5$15(Dialog dialog, View view) {
            dialog.dismiss();
            HomeBottomFragment5.this.ignore = true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void download(VersionBean versionBean) {
        String str = String.format(getString(R.string.base_version_update_title), versionBean.getData().getVersion());
        AppInnerDownLoder.downLoadApk(getActivity(), versionBean.getData().getAndroid(), getString(R.string.app_name), str, getString(R.string.base_version_update_content));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void postPushUnbind() {
        HashMap map = new HashMap();
        map.putAll(CommonUtils.getCommonParams());
        map.put("token", CommonUtils.getToken(map));
        OkhttpUtil.okHttpPost(URLConstant.PUSH_UNBIND, map, new CallBackUtil.CallBackString() { // from class: com.mtxny.ibms.HomeBottomFragment5.16
            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onFailure(Call call, Exception exc) {
                LogUtil.e(RequestConstant.ENV_TEST, "---111--");
            }

            @Override // com.mtxny.ibms.okhttp.CallBackUtil
            public void onResponse(String str) {
                LogUtil.e(RequestConstant.ENV_TEST, "---2222--" + str);
            }
        });
    }
}
