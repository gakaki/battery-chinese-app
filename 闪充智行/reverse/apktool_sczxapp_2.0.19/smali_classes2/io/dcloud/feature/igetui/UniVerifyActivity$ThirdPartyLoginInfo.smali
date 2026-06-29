.class Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;
.super Ljava/lang/Object;
.source "UniVerifyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/igetui/UniVerifyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ThirdPartyLoginInfo"
.end annotation


# instance fields
.field private __cb__Obj:Lorg/json/JSONObject;

.field private iconPath:Ljava/lang/String;

.field private iconWidth:I

.field private onclick:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 843
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/dcloud/feature/igetui/UniVerifyActivity$1;)V
    .locals 0

    .line 843
    invoke-direct {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;-><init>()V

    return-void
.end method

.method static synthetic access$700(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;)Ljava/lang/String;
    .locals 0

    .line 843
    iget-object p0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->iconPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;)Lorg/json/JSONObject;
    .locals 0

    .line 843
    iget-object p0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->__cb__Obj:Lorg/json/JSONObject;

    return-object p0
.end method


# virtual methods
.method public getIconPath()Ljava/lang/String;
    .locals 1

    .line 857
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->iconPath:Ljava/lang/String;

    return-object v0
.end method

.method public getIconWidth()I
    .locals 1

    .line 849
    iget v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->iconWidth:I

    return v0
.end method

.method public getOnclick()Ljava/lang/String;
    .locals 1

    .line 865
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->onclick:Ljava/lang/String;

    return-object v0
.end method

.method public get__cb__Obj()Lorg/json/JSONObject;
    .locals 1

    .line 873
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->__cb__Obj:Lorg/json/JSONObject;

    return-object v0
.end method

.method public setIconPath(Ljava/lang/String;)V
    .locals 0

    .line 861
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->iconPath:Ljava/lang/String;

    return-void
.end method

.method public setIconWidth(I)V
    .locals 0

    .line 853
    iput p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->iconWidth:I

    return-void
.end method

.method public setOnclick(Ljava/lang/String;)V
    .locals 0

    .line 869
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->onclick:Ljava/lang/String;

    return-void
.end method

.method public set__cb__Obj(Lorg/json/JSONObject;)V
    .locals 0

    .line 877
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->__cb__Obj:Lorg/json/JSONObject;

    return-void
.end method
