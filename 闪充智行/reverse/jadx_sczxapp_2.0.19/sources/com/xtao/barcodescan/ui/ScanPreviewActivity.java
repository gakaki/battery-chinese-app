package com.xtao.barcodescan.ui;

import OooO0o.OooO00o;
import OooO0o.OooO0OO;
import OooO0o0.C0161OooO0o0;
import OooO0o0.RunnableC0157OooO00o;
import OooO0oO.C0162OooO00o;
import OooO0oO.C0163OooO0O0;
import OooO0oO.C0164OooO0OO;
import OooO0oO.OooO;
import OooO0oO.OooOO0;
import OooO0oo.C0169OooO00o;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.RelativeLayout;
import androidx.appcompat.app.AppCompatActivity;
import androidx.camera.core.Camera;
import androidx.camera.lifecycle.ProcessCameraProvider;
import androidx.camera.view.PreviewView;
import androidx.core.content.ContextCompat;
import com.google.common.util.concurrent.ListenableFuture;
import com.hjq.permissions.Permission;
import com.taobao.weex.WXEnvironment;
import com.xtao.barcodescan.R;
import com.xtao.barcodescan.view.ScanActionMenuView;
import com.xtao.barcodescan.view.ScanResultPointView;
import com.xtao.barcodescan.view.ViewfinderView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes2.dex */
public class ScanPreviewActivity extends AppCompatActivity {
    public static WeakReference OooOO0O;

    /* JADX INFO: renamed from: OooO, reason: collision with root package name */
    public ScanActionMenuView f569OooO;

    /* JADX INFO: renamed from: OooO00o, reason: collision with root package name */
    public ScanPreviewActivity f570OooO00o;

    /* JADX INFO: renamed from: OooO0O0, reason: collision with root package name */
    public boolean f571OooO0O0 = false;

    /* JADX INFO: renamed from: OooO0OO, reason: collision with root package name */
    public OooO0OO f572OooO0OO;

    /* JADX INFO: renamed from: OooO0Oo, reason: collision with root package name */
    public C0161OooO0o0 f573OooO0Oo;

    /* JADX INFO: renamed from: OooO0o, reason: collision with root package name */
    public PreviewView f574OooO0o;

    /* JADX INFO: renamed from: OooO0o0, reason: collision with root package name */
    public View f575OooO0o0;

    /* JADX INFO: renamed from: OooO0oO, reason: collision with root package name */
    public ViewfinderView f576OooO0oO;

    /* JADX INFO: renamed from: OooO0oo, reason: collision with root package name */
    public ScanResultPointView f577OooO0oo;
    public RelativeLayout OooOO0;

    public final void OooO00o() {
        if (this.f571OooO0O0) {
            this.f571OooO0O0 = false;
            ScanActionMenuView scanActionMenuView = this.f569OooO;
            scanActionMenuView.f580OooO0O0.setImageResource(R.drawable.mn_icon_scan_flash_light_off);
            scanActionMenuView.f581OooO0OO.setText(scanActionMenuView.f578OooO.OooOOo);
            Camera camera = this.f573OooO0Oo.f50OooO0OO;
            if (camera != null) {
                camera.getCameraControl().enableTorch(false);
            }
        }
        OooOO0O = null;
        this.f576OooO0oO.OooO00o();
        this.f573OooO0Oo.OooO00o();
        this.OooOO0.removeView(this.f576OooO0oO);
        this.OooOO0.removeView(this.f574OooO0o);
        this.OooOO0.removeView(this.f569OooO);
        finish();
        int i = this.f572OooO0OO.OooOO0;
        if (i == 0) {
            i = R.anim.mn_scan_activity_bottom_out;
        }
        overridePendingTransition(0, i);
    }

    public final void OooO0O0() {
        int i = Build.VERSION.SDK_INT;
        if (i >= 33) {
            if (checkSelfPermission(Permission.READ_MEDIA_IMAGES) != 0) {
                requestPermissions(new String[]{Permission.READ_MEDIA_IMAGES}, 10012);
                return;
            }
        } else if (i >= 23 && checkSelfPermission(Permission.READ_EXTERNAL_STORAGE) != 0) {
            requestPermissions(new String[]{Permission.WRITE_EXTERNAL_STORAGE, Permission.READ_EXTERNAL_STORAGE}, 10012);
            return;
        }
        Intent intent = new Intent();
        intent.setAction("android.intent.action.PICK");
        intent.setType("image/*");
        startActivityForResult(intent, 10010);
    }

    /* JADX WARN: Removed duplicated region for block: B:52:0x00c0 A[Catch: IOException -> 0x00bc, TRY_LEAVE, TryCatch #8 {IOException -> 0x00bc, blocks: (B:48:0x00b8, B:52:0x00c0), top: B:60:0x00b8 }] */
    /* JADX WARN: Removed duplicated region for block: B:60:0x00b8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void onActivityResult(int r10, int r11, android.content.Intent r12) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 201
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.xtao.barcodescan.ui.ScanPreviewActivity.onActivityResult(int, int, android.content.Intent):void");
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public final void onBackPressed() {
        if (this.f577OooO0oo.getVisibility() != 0) {
            setResult(2, new Intent());
            OooO00o();
        } else {
            this.f573OooO0Oo.OooOO0.f17OooO0OO = true;
            this.f577OooO0oo.OooOO0.removeAllViews();
            this.f577OooO0oo.setVisibility(8);
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().addFlags(128);
        setContentView(R.layout.mn_scan_activity_scan_preview);
        this.f570OooO00o = this;
        OooOO0O = new WeakReference(this);
        OooO0OO oooO0OO = (OooO0OO) getIntent().getSerializableExtra("INTENT_KEY_CONFIG_MODEL");
        this.f572OooO0OO = oooO0OO;
        if (oooO0OO == null) {
            this.f572OooO0OO = new OooO0OO(new OooO00o());
        }
        this.OooOO0 = (RelativeLayout) findViewById(R.id.rl_act_root);
        PreviewView previewView = (PreviewView) findViewById(R.id.previewView);
        this.f574OooO0o = previewView;
        previewView.setScaleType(PreviewView.ScaleType.FILL_CENTER);
        this.f575OooO0o0 = findViewById(R.id.fakeStatusBar);
        this.f576OooO0oO = (ViewfinderView) findViewById(R.id.viewfinderView);
        this.f569OooO = (ScanActionMenuView) findViewById(R.id.action_menu_view);
        this.f577OooO0oo = (ScanResultPointView) findViewById(R.id.result_point_view);
        this.f569OooO.setOnScanActionMenuListener(new C0163OooO0O0(this));
        this.f577OooO0oo.setOnResultPointClickListener(new C0164OooO0OO(this));
        this.f576OooO0oO.setScanConfig(this.f572OooO0OO);
        this.f577OooO0oo.setScanConfig(this.f572OooO0OO);
        ScanActionMenuView scanActionMenuView = this.f569OooO;
        OooO0OO oooO0OO2 = this.f572OooO0OO;
        scanActionMenuView.f578OooO = oooO0OO2;
        oooO0OO2.getClass();
        scanActionMenuView.f583OooO0o.setVisibility(0);
        OooO0OO oooO0OO3 = scanActionMenuView.f578OooO;
        boolean z = oooO0OO3.OooOOO;
        scanActionMenuView.f581OooO0OO.setText(oooO0OO3.OooOOo);
        if (z) {
            scanActionMenuView.f579OooO00o.setVisibility(0);
        } else {
            scanActionMenuView.f579OooO00o.setVisibility(8);
        }
        if (!scanActionMenuView.f578OooO.f34OooO00o) {
            scanActionMenuView.f584OooO0o0.setVisibility(8);
        }
        C0161OooO0o0 c0161OooO0o0 = new C0161OooO0o0((Context) OooOO0O.get(), this.f574OooO0o);
        this.f573OooO0Oo = c0161OooO0o0;
        OooO0OO oooO0OO4 = this.f572OooO0OO;
        c0161OooO0o0.OooOO0o = oooO0OO4;
        C0169OooO00o c0169OooO00o = c0161OooO0o0.OooOOO0;
        c0169OooO00o.f70OooO0Oo = oooO0OO4.f35OooO0O0;
        c0169OooO00o.f71OooO0o0 = oooO0OO4.f36OooO0OO;
        c0161OooO0o0.OooOO0O = new C0162OooO00o(this);
        int i = Build.VERSION.SDK_INT;
        Window window = ((Activity) new WeakReference(this).get()).getWindow();
        window.addFlags(Integer.MIN_VALUE);
        window.setStatusBarColor(0);
        window.getDecorView().setSystemUiVisibility(1280);
        ScanPreviewActivity scanPreviewActivity = this.f570OooO00o;
        int dimensionPixelSize = scanPreviewActivity.getResources().getDimensionPixelSize(scanPreviewActivity.getResources().getIdentifier("status_bar_height", "dimen", WXEnvironment.OS));
        ViewGroup.LayoutParams layoutParams = this.f575OooO0o0.getLayoutParams();
        layoutParams.height = dimensionPixelSize;
        this.f575OooO0o0.setLayoutParams(layoutParams);
        this.f572OooO0OO.getClass();
        this.f575OooO0o0.setBackgroundColor(Color.parseColor(this.f572OooO0OO.OooOOOo));
        if (i < 23) {
            C0161OooO0o0 c0161OooO0o02 = this.f573OooO0Oo;
            ListenableFuture<ProcessCameraProvider> processCameraProvider = ProcessCameraProvider.getInstance(c0161OooO0o02.f47OooO);
            c0161OooO0o02.f48OooO00o = processCameraProvider;
            processCameraProvider.addListener(new RunnableC0157OooO00o(c0161OooO0o02), ContextCompat.getMainExecutor(c0161OooO0o02.f47OooO));
            return;
        }
        if (checkSelfPermission(Permission.CAMERA) != 0) {
            requestPermissions(new String[]{Permission.CAMERA}, 10011);
            return;
        }
        C0161OooO0o0 c0161OooO0o03 = this.f573OooO0Oo;
        ListenableFuture<ProcessCameraProvider> processCameraProvider2 = ProcessCameraProvider.getInstance(c0161OooO0o03.f47OooO);
        c0161OooO0o03.f48OooO00o = processCameraProvider2;
        processCameraProvider2.addListener(new RunnableC0157OooO00o(c0161OooO0o03), ContextCompat.getMainExecutor(c0161OooO0o03.f47OooO));
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onDestroy() {
        this.f573OooO0Oo.OooO00o();
        super.onDestroy();
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public final void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (i != 10011) {
            if (i == 10012) {
                if (iArr[0] == 0) {
                    OooO0O0();
                } else {
                    new AlertDialog.Builder(this).setMessage(R.string.bar_goto_setting).setPositiveButton(R.string.bar_sure, new OooOO0(this)).setNegativeButton(R.string.bar_cancel, new OooO()).create().show();
                }
            }
        } else if (iArr[0] == 0) {
            C0161OooO0o0 c0161OooO0o0 = this.f573OooO0Oo;
            ListenableFuture<ProcessCameraProvider> processCameraProvider = ProcessCameraProvider.getInstance(c0161OooO0o0.f47OooO);
            c0161OooO0o0.f48OooO00o = processCameraProvider;
            processCameraProvider.addListener(new RunnableC0157OooO00o(c0161OooO0o0), ContextCompat.getMainExecutor(c0161OooO0o0.f47OooO));
        } else {
            new AlertDialog.Builder(this).setMessage(R.string.bar_goto_setting).setPositiveButton(R.string.bar_sure, new OooOO0(this)).setNegativeButton(R.string.bar_cancel, new OooO()).create().show();
        }
        super.onRequestPermissionsResult(i, strArr, iArr);
    }
}
