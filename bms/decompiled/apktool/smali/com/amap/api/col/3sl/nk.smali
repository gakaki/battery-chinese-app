.class public final Lcom/amap/api/col/3sl/nk;
.super Ljava/lang/Object;
.source "AmapContext.java"


# static fields
.field public static a:Z = false

.field private static volatile b:Lcom/amap/api/col/3sl/ny;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a()V
    .locals 0

    return-void
.end method

.method public static a(Lcom/amap/api/col/3sl/ny;)V
    .locals 0

    if-eqz p0, :cond_0

    sput-object p0, Lcom/amap/api/col/3sl/nk;->b:Lcom/amap/api/col/3sl/ny;

    :cond_0
    return-void
.end method

.method public static b()Lcom/amap/api/col/3sl/ny;
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/nk;->b:Lcom/amap/api/col/3sl/ny;

    return-object v0
.end method
