.class final Lcom/amap/api/col/3sl/fa$2;
.super Ljava/lang/Object;
.source "OfflineMapPage.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/fa;->onTextChanged(Ljava/lang/CharSequence;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/amap/api/maps/offlinemap/OfflineMapCity;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/fa;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/fa;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/fa$2;->a:Lcom/amap/api/col/3sl/fa;

    .line 489
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Lcom/amap/api/maps/offlinemap/OfflineMapCity;Lcom/amap/api/maps/offlinemap/OfflineMapCity;)I
    .locals 4

    .line 492
    invoke-virtual {p0}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getJianpin()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 493
    invoke-virtual {p1}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getJianpin()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    const/4 v0, 0x0

    .line 494
    aget-char v1, p0, v0

    aget-char v2, p1, v0

    const/4 v3, 0x1

    if-ge v1, v2, :cond_0

    return v3

    .line 497
    :cond_0
    aget-char p0, p0, v3

    aget-char p1, p1, v3

    if-ge p0, p1, :cond_1

    return v3

    :cond_1
    return v0
.end method


# virtual methods
.method public final synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 489
    check-cast p1, Lcom/amap/api/maps/offlinemap/OfflineMapCity;

    check-cast p2, Lcom/amap/api/maps/offlinemap/OfflineMapCity;

    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/fa$2;->a(Lcom/amap/api/maps/offlinemap/OfflineMapCity;Lcom/amap/api/maps/offlinemap/OfflineMapCity;)I

    move-result p1

    return p1
.end method
