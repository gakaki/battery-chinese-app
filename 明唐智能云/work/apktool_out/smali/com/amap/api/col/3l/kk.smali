.class public final Lcom/amap/api/col/3l/kk;
.super Ljava/lang/Object;
.source "AmapContext.java"


# static fields
.field public static a:Z = false

.field private static volatile b:Lcom/amap/api/col/3l/ky;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a()V
    .locals 0

    return-void
.end method

.method public static a(Lcom/amap/api/col/3l/ky;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 34
    sput-object p0, Lcom/amap/api/col/3l/kk;->b:Lcom/amap/api/col/3l/ky;

    :cond_0
    return-void
.end method

.method public static b()Lcom/amap/api/col/3l/ky;
    .locals 1

    .line 39
    sget-object v0, Lcom/amap/api/col/3l/kk;->b:Lcom/amap/api/col/3l/ky;

    return-object v0
.end method
