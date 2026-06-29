.class Lio/dcloud/net/JsUpload$UploadFile;
.super Ljava/lang/Object;
.source "r8-map-id-4693bad0aaa94051d701483b5008bd96bc8e944ba1f0761f87775fd00bab3ef9"

# interfaces
.implements Lio/dcloud/net/JsUpload$UploadItem;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/net/JsUpload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "UploadFile"
.end annotation


# instance fields
.field mFileInputS:Ljava/io/InputStream;

.field mFileSize:J

.field mFilename:Ljava/lang/String;

.field mMimetype:Ljava/lang/String;

.field mRange:Ljava/lang/String;

.field final synthetic this$0:Lio/dcloud/net/JsUpload;


# direct methods
.method constructor <init>(Lio/dcloud/net/JsUpload;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lio/dcloud/net/JsUpload$UploadFile;->this$0:Lio/dcloud/net/JsUpload;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
