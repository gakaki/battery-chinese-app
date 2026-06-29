.class public Lcom/amap/api/col/s/ee;
.super Ljava/lang/Object;
.source "OfflineLocManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/s/ee$a;
    }
.end annotation


# static fields
.field static a:I = 0x3e8

.field static b:Z = false

.field static c:I = 0x14

.field static d:I = 0x0

.field private static e:Ljava/lang/ref/WeakReference; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/amap/api/col/s/eb;",
            ">;"
        }
    .end annotation
.end field

.field private static f:I = 0xa


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 33
    sget-object v0, Lcom/amap/api/col/s/ee;->e:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 2

    .line 207
    invoke-static {}, Lcom/amap/api/col/s/ex;->a()Lcom/amap/api/col/s/ex;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/s/ee$a;

    invoke-direct {v1, p0}, Lcom/amap/api/col/s/ee$a;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/ex;->b(Lcom/amap/api/col/s/ey;)V

    return-void
.end method

.method static synthetic b()I
    .locals 1

    .line 33
    sget v0, Lcom/amap/api/col/s/ee;->f:I

    return v0
.end method
