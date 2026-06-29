.class public Lcom/taobao/sophix/aidl/DownloadService;
.super Landroid/app/Service;
.source "Sophix"


# instance fields
.field private final a:Lcom/taobao/sophix/aidl/a$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 20
    new-instance v0, Lcom/taobao/sophix/aidl/DownloadService$1;

    invoke-direct {v0, p0}, Lcom/taobao/sophix/aidl/DownloadService$1;-><init>(Lcom/taobao/sophix/aidl/DownloadService;)V

    iput-object v0, p0, Lcom/taobao/sophix/aidl/DownloadService;->a:Lcom/taobao/sophix/aidl/a$a;

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 40
    iget-object p1, p0, Lcom/taobao/sophix/aidl/DownloadService;->a:Lcom/taobao/sophix/aidl/a$a;

    return-object p1
.end method
