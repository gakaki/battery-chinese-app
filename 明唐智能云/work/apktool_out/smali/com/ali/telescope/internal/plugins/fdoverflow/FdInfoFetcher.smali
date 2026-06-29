.class public Lcom/ali/telescope/internal/plugins/fdoverflow/FdInfoFetcher;
.super Ljava/lang/Object;
.source "FdInfoFetcher.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native getCurrentFdNum()I
.end method

.method public static native getFdLimit()I
.end method

.method public static native getFileList()[Ljava/lang/String;
.end method
