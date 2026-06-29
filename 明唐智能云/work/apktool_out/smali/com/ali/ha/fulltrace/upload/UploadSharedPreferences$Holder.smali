.class Lcom/ali/ha/fulltrace/upload/UploadSharedPreferences$Holder;
.super Ljava/lang/Object;
.source "UploadSharedPreferences.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/ha/fulltrace/upload/UploadSharedPreferences;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final instance:Lcom/ali/ha/fulltrace/upload/UploadSharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Lcom/ali/ha/fulltrace/upload/UploadSharedPreferences;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ali/ha/fulltrace/upload/UploadSharedPreferences;-><init>(Lcom/ali/ha/fulltrace/upload/UploadSharedPreferences$1;)V

    sput-object v0, Lcom/ali/ha/fulltrace/upload/UploadSharedPreferences$Holder;->instance:Lcom/ali/ha/fulltrace/upload/UploadSharedPreferences;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100()Lcom/ali/ha/fulltrace/upload/UploadSharedPreferences;
    .locals 1

    .line 14
    sget-object v0, Lcom/ali/ha/fulltrace/upload/UploadSharedPreferences$Holder;->instance:Lcom/ali/ha/fulltrace/upload/UploadSharedPreferences;

    return-object v0
.end method
