package com.mtxny.ibms.appupdate;

import android.app.DownloadManager;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Environment;
import androidx.core.app.NotificationCompat;

/* JADX INFO: loaded from: classes2.dex */
public class FileDownloadManager {
    private static FileDownloadManager instance;
    private Context context;
    private DownloadManager downloadManager;

    private FileDownloadManager(Context context) {
        this.downloadManager = (DownloadManager) context.getSystemService("download");
        this.context = context.getApplicationContext();
    }

    public static FileDownloadManager getInstance(Context context) {
        if (instance == null) {
            instance = new FileDownloadManager(context);
        }
        return instance;
    }

    public long startDownload(String str, String str2, String str3, String str4) {
        DownloadManager.Request request = new DownloadManager.Request(Uri.parse(str));
        request.setAllowedNetworkTypes(2);
        request.setNotificationVisibility(1);
        request.setDestinationInExternalFilesDir(this.context, Environment.DIRECTORY_DOWNLOADS, str4 + ".apk");
        request.setTitle(str2);
        request.setDescription(str3);
        return this.downloadManager.enqueue(request);
    }

    public String getDownloadPath(long j) {
        Cursor cursorQuery = this.downloadManager.query(new DownloadManager.Query().setFilterById(j));
        if (cursorQuery == null) {
            return null;
        }
        try {
            if (cursorQuery.moveToFirst()) {
                return cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("local_uri"));
            }
            return null;
        } finally {
            cursorQuery.close();
        }
    }

    public Uri getDownloadUri(long j) {
        return this.downloadManager.getUriForDownloadedFile(j);
    }

    public DownloadManager getDownloadManager() {
        return this.downloadManager;
    }

    public int getDownloadStatus(long j) {
        Cursor cursorQuery = this.downloadManager.query(new DownloadManager.Query().setFilterById(j));
        if (cursorQuery == null) {
            return -1;
        }
        try {
            if (cursorQuery.moveToFirst()) {
                return cursorQuery.getInt(cursorQuery.getColumnIndexOrThrow(NotificationCompat.CATEGORY_STATUS));
            }
            return -1;
        } finally {
            cursorQuery.close();
        }
    }
}
