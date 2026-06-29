.class public Lcom/autonavi/base/ae/gmap/bean/InitStorageParam$Holder;
.super Ljava/lang/Object;
.source "InitStorageParam.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/base/ae/gmap/bean/InitStorageParam;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Holder"
.end annotation


# static fields
.field private static sPath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 42
    sget-object v0, Lcom/autonavi/base/ae/gmap/bean/InitStorageParam$Holder;->sPath:Ljava/lang/String;

    return-object v0
.end method

.method public static initPath(Ljava/lang/String;)V
    .locals 2

    .line 46
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 47
    new-instance p0, Ljava/io/File;

    const-string v1, "mapcache"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 49
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 50
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 51
    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    .line 53
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "terrain_dem_files"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    .line 55
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    .line 57
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/autonavi/base/ae/gmap/bean/InitStorageParam$Holder;->sPath:Ljava/lang/String;

    :cond_2
    return-void
.end method
