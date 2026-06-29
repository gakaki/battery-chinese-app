.class final Lcom/ali/ha/fulltrace/upload/UploadManager$SingleInstanceHolder;
.super Ljava/lang/Object;
.source "UploadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/ha/fulltrace/upload/UploadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SingleInstanceHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/ali/ha/fulltrace/upload/UploadManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 84
    new-instance v0, Lcom/ali/ha/fulltrace/upload/UploadManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ali/ha/fulltrace/upload/UploadManager;-><init>(Lcom/ali/ha/fulltrace/upload/UploadManager$1;)V

    sput-object v0, Lcom/ali/ha/fulltrace/upload/UploadManager$SingleInstanceHolder;->sInstance:Lcom/ali/ha/fulltrace/upload/UploadManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/ali/ha/fulltrace/upload/UploadManager;
    .locals 1

    .line 83
    sget-object v0, Lcom/ali/ha/fulltrace/upload/UploadManager$SingleInstanceHolder;->sInstance:Lcom/ali/ha/fulltrace/upload/UploadManager;

    return-object v0
.end method
