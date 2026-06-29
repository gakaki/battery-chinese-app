package com.local.sczxbattery;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.PixelFormat;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

public final class OverlayService extends Service {
    private static final String CHANNEL_ID = "sczx_battery_monitor";
    private static final long REFRESH_INTERVAL_MS = 60_000L;

    private WindowManager windowManager;
    private View overlay;
    private TextView socText;
    private TextView detailText;
    private Button refreshButton;
    private Handler handler;
    private final Runnable refreshRunnable = new Runnable() {
        @Override
        public void run() {
            refresh();
            handler.postDelayed(this, REFRESH_INTERVAL_MS);
        }
    };

    @Override
    public void onCreate() {
        super.onCreate();
        handler = new Handler(Looper.getMainLooper());
        createNotificationChannel();
        startForeground(42, buildNotification("正在监控电池电量"));
        buildOverlay();
        handler.post(refreshRunnable);
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        refresh();
        return START_STICKY;
    }

    @Override
    public void onDestroy() {
        handler.removeCallbacksAndMessages(null);
        if (windowManager != null && overlay != null) {
            windowManager.removeView(overlay);
        }
        super.onDestroy();
    }

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    private void buildOverlay() {
        windowManager = (WindowManager) getSystemService(WINDOW_SERVICE);
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.HORIZONTAL);
        root.setGravity(Gravity.CENTER_VERTICAL);
        root.setPadding(28, 18, 28, 18);
        root.setBackgroundColor(Color.argb(232, 18, 24, 28));

        socText = new TextView(this);
        socText.setText("--%");
        socText.setTextColor(Color.rgb(45, 214, 51));
        socText.setTextSize(28);
        root.addView(socText, new LinearLayout.LayoutParams(150, -2));

        detailText = new TextView(this);
        detailText.setText("等待刷新");
        detailText.setTextColor(Color.WHITE);
        detailText.setTextSize(13);
        root.addView(detailText, new LinearLayout.LayoutParams(0, -2, 1));

        refreshButton = new Button(this);
        refreshButton.setText("刷新");
        refreshButton.setOnClickListener(v -> refresh());
        root.addView(refreshButton, new LinearLayout.LayoutParams(120, -2));

        Button closeButton = new Button(this);
        closeButton.setText("×");
        closeButton.setOnClickListener(v -> stopSelf());
        root.addView(closeButton, new LinearLayout.LayoutParams(80, -2));

        int type = Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
                ? WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                : WindowManager.LayoutParams.TYPE_PHONE;
        WindowManager.LayoutParams params = new WindowManager.LayoutParams(
                WindowManager.LayoutParams.MATCH_PARENT,
                WindowManager.LayoutParams.WRAP_CONTENT,
                type,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                PixelFormat.TRANSLUCENT);
        params.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
        params.y = 0;

        root.setOnTouchListener(new DragTouchListener(params));
        overlay = root;
        windowManager.addView(overlay, params);
    }

    private void refresh() {
        refreshButton.setEnabled(false);
        refreshButton.setText("...");
        new Thread(() -> {
            try {
                SharedPreferences prefs = getSharedPreferences("sczx_config", MODE_PRIVATE);
                BatterySnapshot snapshot = new BatteryApiClient(prefs).fetchSnapshot();
                handler.post(() -> renderSnapshot(snapshot));
            } catch (Exception e) {
                handler.post(() -> renderError(e.getMessage()));
            }
        }).start();
    }

    private void renderSnapshot(BatterySnapshot snapshot) {
        refreshButton.setEnabled(true);
        refreshButton.setText("刷新");
        socText.setText(snapshot.socText());
        socText.setTextColor(snapshot.soc != null && snapshot.soc <= 15 ? Color.rgb(255, 141, 29) : Color.rgb(45, 214, 51));
        detailText.setText(snapshot.detailText() + "\n" + BatterySnapshot.safe(snapshot.batteryCode));
    }

    private void renderError(String message) {
        refreshButton.setEnabled(true);
        refreshButton.setText("刷新");
        socText.setText("--%");
        socText.setTextColor(Color.rgb(244, 67, 54));
        detailText.setText(message == null ? "请求失败" : message);
    }

    private void createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            NotificationChannel channel = new NotificationChannel(CHANNEL_ID, "闪充电量悬浮窗", NotificationManager.IMPORTANCE_LOW);
            getSystemService(NotificationManager.class).createNotificationChannel(channel);
        }
    }

    private Notification buildNotification(String text) {
        Notification.Builder builder = Build.VERSION.SDK_INT >= Build.VERSION_CODES.O
                ? new Notification.Builder(this, CHANNEL_ID)
                : new Notification.Builder(this);
        return builder
                .setContentTitle("闪充电量悬浮窗")
                .setContentText(text)
                .setSmallIcon(android.R.drawable.ic_dialog_info)
                .build();
    }

    private final class DragTouchListener implements View.OnTouchListener {
        private final WindowManager.LayoutParams params;
        private int startX;
        private int startY;
        private float touchX;
        private float touchY;
        private boolean moved;

        DragTouchListener(WindowManager.LayoutParams params) {
            this.params = params;
        }

        @Override
        public boolean onTouch(View view, MotionEvent event) {
            switch (event.getAction()) {
                case MotionEvent.ACTION_DOWN:
                    startX = params.x;
                    startY = params.y;
                    touchX = event.getRawX();
                    touchY = event.getRawY();
                    moved = false;
                    return false;
                case MotionEvent.ACTION_MOVE:
                    float dx = event.getRawX() - touchX;
                    float dy = event.getRawY() - touchY;
                    if (Math.abs(dx) < 12 && Math.abs(dy) < 12) return false;
                    moved = true;
                    params.x = startX + (int) (event.getRawX() - touchX);
                    params.y = Math.max(0, startY + (int) (event.getRawY() - touchY));
                    windowManager.updateViewLayout(overlay, params);
                    return true;
                default:
                    return moved;
            }
        }
    }
}
