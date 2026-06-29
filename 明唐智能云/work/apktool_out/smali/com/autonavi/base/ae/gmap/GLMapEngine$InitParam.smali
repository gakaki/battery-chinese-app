.class public Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;
.super Ljava/lang/Object;
.source "GLMapEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/base/ae/gmap/GLMapEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InitParam"
.end annotation


# instance fields
.field public mConfigContent:Ljava/lang/String;

.field public mConfigPath:Ljava/lang/String;

.field public mIntersectionResPath:Ljava/lang/String;

.field public mOfflineDataPath:Ljava/lang/String;

.field public mP3dCrossPath:Ljava/lang/String;

.field public mRootPath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1576
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 1578
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;->mRootPath:Ljava/lang/String;

    .line 1579
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;->mConfigPath:Ljava/lang/String;

    .line 1580
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;->mConfigContent:Ljava/lang/String;

    .line 1581
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;->mOfflineDataPath:Ljava/lang/String;

    .line 1582
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;->mP3dCrossPath:Ljava/lang/String;

    .line 1583
    iput-object v0, p0, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;->mIntersectionResPath:Ljava/lang/String;

    return-void
.end method
