package com.local.sczxbattery;

import android.Manifest;
import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

public final class MainActivity extends Activity {
    private SharedPreferences prefs;
    private EditText phoneInput;
    private EditText smsCodeInput;
    private EditText baseUrlInput;
    private EditText tokenInput;
    private EditText operatorInput;
    private EditText batteryCodeInput;
    private EditText bmsSnInput;
    private TextView loginStatusText;

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        prefs = getSharedPreferences("sczx_config", MODE_PRIVATE);
        setContentView(buildContent());
        loadValues();
        requestNotificationPermission();
    }

    private View buildContent() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(40, 36, 40, 36);

        TextView title = new TextView(this);
        title.setText("闪充电量悬浮窗");
        title.setTextSize(24);
        title.setGravity(Gravity.CENTER_HORIZONTAL);
        root.addView(title, new LinearLayout.LayoutParams(-1, -2));

        phoneInput = input("手机号");
        smsCodeInput = input("短信验证码");
        root.addView(phoneInput);
        root.addView(smsCodeInput);

        LinearLayout authRow = new LinearLayout(this);
        authRow.setOrientation(LinearLayout.HORIZONTAL);
        Button sendCode = new Button(this);
        sendCode.setText("获取验证码");
        sendCode.setOnClickListener(v -> sendSmsCode());
        authRow.addView(sendCode, new LinearLayout.LayoutParams(0, -2, 1));

        Button login = new Button(this);
        login.setText("登录并保存 Token");
        login.setOnClickListener(v -> loginAndSaveToken());
        authRow.addView(login, new LinearLayout.LayoutParams(0, -2, 1));
        root.addView(authRow, new LinearLayout.LayoutParams(-1, -2));

        loginStatusText = new TextView(this);
        loginStatusText.setText("请用手机号验证码登录，Token 会保存在本机。");
        loginStatusText.setTextSize(13);
        root.addView(loginStatusText, new LinearLayout.LayoutParams(-1, -2));

        baseUrlInput = input("Base URL");
        tokenInput = input("App-Token（登录后自动保存，可手动覆盖）");
        operatorInput = input("operator 可选");
        batteryCodeInput = input("电池编码");
        bmsSnInput = input("BMS 编码，可留空");

        root.addView(baseUrlInput);
        root.addView(tokenInput);
        root.addView(operatorInput);
        root.addView(batteryCodeInput);
        root.addView(bmsSnInput);

        Button save = new Button(this);
        save.setText("保存配置");
        save.setOnClickListener(v -> saveValues());
        root.addView(save, new LinearLayout.LayoutParams(-1, -2));

        Button start = new Button(this);
        start.setText("启动悬浮窗");
        start.setOnClickListener(v -> startOverlay());
        root.addView(start, new LinearLayout.LayoutParams(-1, -2));

        Button stop = new Button(this);
        stop.setText("停止悬浮窗");
        stop.setOnClickListener(v -> stopService(new Intent(this, OverlayService.class)));
        root.addView(stop, new LinearLayout.LayoutParams(-1, -2));

        TextView hint = new TextView(this);
        hint.setText("接口来自 APK 2.0.19 反编译结果。请只使用你自己账号的有效 App-Token。");
        hint.setTextSize(13);
        root.addView(hint, new LinearLayout.LayoutParams(-1, -2));

        return root;
    }

    private EditText input(String hint) {
        EditText editText = new EditText(this);
        editText.setHint(hint);
        editText.setSingleLine(true);
        return editText;
    }

    private void loadValues() {
        phoneInput.setText(prefs.getString("phone", ""));
        baseUrlInput.setText(prefs.getString("baseUrl", BatteryApiClient.DEFAULT_BASE_URL));
        tokenInput.setText(prefs.getString("token", ""));
        operatorInput.setText(prefs.getString("operator", ""));
        batteryCodeInput.setText(prefs.getString("batteryCode", BatteryApiClient.DEFAULT_BATTERY_CODE));
        bmsSnInput.setText(prefs.getString("bmsSn", ""));
    }

    private void saveValues() {
        prefs.edit()
                .putString("phone", phoneInput.getText().toString().trim())
                .putString("baseUrl", baseUrlInput.getText().toString().trim())
                .putString("token", tokenInput.getText().toString().trim())
                .putString("operator", operatorInput.getText().toString().trim())
                .putString("batteryCode", batteryCodeInput.getText().toString().trim())
                .putString("bmsSn", bmsSnInput.getText().toString().trim())
                .apply();
        Toast.makeText(this, "已保存", Toast.LENGTH_SHORT).show();
    }

    private void sendSmsCode() {
        String phone = phoneInput.getText().toString().trim();
        if (phone.isEmpty()) {
            Toast.makeText(this, "请先填写手机号", Toast.LENGTH_SHORT).show();
            return;
        }
        saveBaseFieldsOnly();
        loginStatusText.setText("正在发送验证码...");
        new Thread(() -> {
            try {
                new BatteryApiClient(prefs).sendSmsCode(phone);
                runOnUiThread(() -> loginStatusText.setText("验证码已发送，请查看短信"));
            } catch (Exception e) {
                runOnUiThread(() -> loginStatusText.setText(e.getMessage() == null ? "发送失败" : e.getMessage()));
            }
        }).start();
    }

    private void loginAndSaveToken() {
        String phone = phoneInput.getText().toString().trim();
        String code = smsCodeInput.getText().toString().trim();
        if (phone.isEmpty()) {
            Toast.makeText(this, "请先填写手机号", Toast.LENGTH_SHORT).show();
            return;
        }
        if (code.isEmpty()) {
            Toast.makeText(this, "请输入短信验证码", Toast.LENGTH_SHORT).show();
            return;
        }
        saveBaseFieldsOnly();
        loginStatusText.setText("正在登录并保存 Token...");
        new Thread(() -> {
            try {
                String savedToken = new BatteryApiClient(prefs).loginWithSmsCode(phone, code);
                prefs.edit().putString("token", savedToken).putString("phone", phone).apply();
                runOnUiThread(() -> {
                    tokenInput.setText(savedToken);
                    smsCodeInput.setText("");
                    loginStatusText.setText("Token 已保存，可以启动悬浮窗");
                    Toast.makeText(this, "登录成功，Token 已保存", Toast.LENGTH_SHORT).show();
                });
            } catch (Exception e) {
                runOnUiThread(() -> loginStatusText.setText(e.getMessage() == null ? "登录失败" : e.getMessage()));
            }
        }).start();
    }

    private void saveBaseFieldsOnly() {
        prefs.edit()
                .putString("phone", phoneInput.getText().toString().trim())
                .putString("baseUrl", baseUrlInput.getText().toString().trim())
                .putString("operator", operatorInput.getText().toString().trim())
                .putString("batteryCode", batteryCodeInput.getText().toString().trim())
                .putString("bmsSn", bmsSnInput.getText().toString().trim())
                .apply();
    }

    private void startOverlay() {
        saveValues();
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M && !Settings.canDrawOverlays(this)) {
            Intent intent = new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                    Uri.parse("package:" + getPackageName()));
            startActivity(intent);
            Toast.makeText(this, "请先授权悬浮窗权限", Toast.LENGTH_LONG).show();
            return;
        }
        Intent intent = new Intent(this, OverlayService.class);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            startForegroundService(intent);
        } else {
            startService(intent);
        }
    }

    private void requestNotificationPermission() {
        if (Build.VERSION.SDK_INT >= 33) {
            requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS}, 1001);
        }
    }
}
