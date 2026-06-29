.class public Lcom/taobao/sophix/aidl/c;
.super Ljava/lang/Object;
.source "Sophix"

# interfaces
.implements Lcom/taobao/sophix/listener/PatchLoadStatusListener;


# instance fields
.field private a:Lcom/taobao/sophix/aidl/b;


# direct methods
.method public constructor <init>(Lcom/taobao/sophix/aidl/b;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/taobao/sophix/aidl/c;->a:Lcom/taobao/sophix/aidl/b;

    return-void
.end method


# virtual methods
.method public onLoad(IILjava/lang/String;I)V
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/taobao/sophix/aidl/c;->a:Lcom/taobao/sophix/aidl/b;

    if-eqz v0, :cond_0

    .line 21
    :try_start_0
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/taobao/sophix/aidl/b;->a(IILjava/lang/String;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
