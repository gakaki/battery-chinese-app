.class public Lcom/autonavi/base/ae/gmap/GLEngineIDController;
.super Ljava/lang/Object;
.source "GLEngineIDController.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "GLEngineIDController"

.field private static sController:Lcom/autonavi/base/ae/gmap/GLEngineIDController;


# instance fields
.field private engineIDIndex:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 6
    new-instance v0, Lcom/autonavi/base/ae/gmap/GLEngineIDController;

    invoke-direct {v0}, Lcom/autonavi/base/ae/gmap/GLEngineIDController;-><init>()V

    sput-object v0, Lcom/autonavi/base/ae/gmap/GLEngineIDController;->sController:Lcom/autonavi/base/ae/gmap/GLEngineIDController;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2710

    .line 9
    iput v0, p0, Lcom/autonavi/base/ae/gmap/GLEngineIDController;->engineIDIndex:I

    return-void
.end method

.method public static getController()Lcom/autonavi/base/ae/gmap/GLEngineIDController;
    .locals 1

    .line 15
    sget-object v0, Lcom/autonavi/base/ae/gmap/GLEngineIDController;->sController:Lcom/autonavi/base/ae/gmap/GLEngineIDController;

    return-object v0
.end method


# virtual methods
.method public declared-synchronized generate()I
    .locals 1

    monitor-enter p0

    .line 19
    :try_start_0
    iget v0, p0, Lcom/autonavi/base/ae/gmap/GLEngineIDController;->engineIDIndex:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/autonavi/base/ae/gmap/GLEngineIDController;->engineIDIndex:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
