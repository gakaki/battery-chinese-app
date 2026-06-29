.class public interface abstract Lcom/dcloud/android/downloader/callback/DownloadListener;
.super Ljava/lang/Object;
.source "r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9"


# virtual methods
.method public abstract onDownloadFailed(Lcom/dcloud/android/downloader/domain/DownloadInfo;Lcom/dcloud/android/downloader/exception/DownloadException;)V
.end method

.method public abstract onDownloadSuccess(Lcom/dcloud/android/downloader/domain/DownloadInfo;)V
.end method

.method public abstract onDownloading(JJ)V
.end method

.method public abstract onPaused()V
.end method

.method public abstract onRemoved()V
.end method

.method public abstract onStart()V
.end method

.method public abstract onWaited()V
.end method
