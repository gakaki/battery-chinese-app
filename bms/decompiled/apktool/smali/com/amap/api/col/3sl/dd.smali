.class public final Lcom/amap/api/col/3sl/dd;
.super Ljava/lang/Object;
.source "AndroidAssets.java"


# static fields
.field static b:Lcom/amap/api/col/3sl/dd;


# instance fields
.field a:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/dd;->a:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 1

    .line 50
    new-instance v0, Lcom/amap/api/col/3sl/dd;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/dd;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/amap/api/col/3sl/dd;->b:Lcom/amap/api/col/3sl/dd;

    return-void
.end method
