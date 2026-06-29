.class Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;
.super Ljava/lang/Object;
.source "UniVerifyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/igetui/UniVerifyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PrivacyItemInfo"
.end annotation


# instance fields
.field private title:Ljava/lang/String;

.field private url:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 819
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/dcloud/feature/igetui/UniVerifyActivity$1;)V
    .locals 0

    .line 819
    invoke-direct {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;-><init>()V

    return-void
.end method


# virtual methods
.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 832
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 824
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->url:Ljava/lang/String;

    return-object v0
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 836
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->title:Ljava/lang/String;

    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0

    .line 828
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->url:Ljava/lang/String;

    return-void
.end method
