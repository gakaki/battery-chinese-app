.class public Lio/dcloud/feature/igetui/UniVerifyActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "UniVerifyActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;,
        Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;,
        Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginItemDecoration;,
        Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;,
        Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;
    }
.end annotation


# instance fields
.field private fullScreen:Z

.field private isCenterHint:Z

.field private isLoading:Z

.field private mBtnLogin:Landroidx/appcompat/widget/AppCompatButton;

.field private mBtnOtherLogin:Landroidx/appcompat/widget/AppCompatButton;

.field private mCbPrivacyProtocol:Landroidx/appcompat/widget/AppCompatCheckBox;

.field private mFl3rdPartyLogin:Landroid/widget/FrameLayout;

.field private mIvBackground:Landroidx/appcompat/widget/AppCompatImageView;

.field private mIvClose:Landroidx/appcompat/widget/AppCompatImageView;

.field private mIvLoading:Landroidx/appcompat/widget/AppCompatImageView;

.field private mIvLogo:Landroidx/appcompat/widget/AppCompatImageView;

.field private mRlPage:Landroid/widget/RelativeLayout;

.field private mRv3rdPartyLogin:Landroidx/recyclerview/widget/RecyclerView;

.field private mTvPhoneNumber:Landroidx/appcompat/widget/AppCompatTextView;

.field private mTvPrivacyProtocol:Landroidx/appcompat/widget/AppCompatTextView;

.field private mTvSlogan:Landroidx/appcompat/widget/AppCompatTextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 84
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 100
    iput-boolean v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->fullScreen:Z

    .line 105
    iput-boolean v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->isLoading:Z

    .line 112
    iput-boolean v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->isCenterHint:Z

    return-void
.end method

.method static synthetic access$200(Lio/dcloud/feature/igetui/UniVerifyActivity;)Landroidx/appcompat/widget/AppCompatCheckBox;
    .locals 0

    .line 84
    iget-object p0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mCbPrivacyProtocol:Landroidx/appcompat/widget/AppCompatCheckBox;

    return-object p0
.end method

.method static synthetic access$300(Lio/dcloud/feature/igetui/UniVerifyActivity;)Z
    .locals 0

    .line 84
    iget-boolean p0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->isCenterHint:Z

    return p0
.end method

.method static synthetic access$400(Lio/dcloud/feature/igetui/UniVerifyActivity;)V
    .locals 0

    .line 84
    invoke-direct {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->startLoading()V

    return-void
.end method

.method static synthetic access$500(Lio/dcloud/feature/igetui/UniVerifyActivity;)V
    .locals 0

    .line 84
    invoke-direct {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->endLoading()V

    return-void
.end method

.method static synthetic access$800(Lio/dcloud/feature/igetui/UniVerifyActivity;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 84
    invoke-direct {p0, p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->generateResourceDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private appendHrefTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 522
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    .line 523
    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 524
    new-instance p2, Lio/dcloud/feature/igetui/UniVerifyActivity$3;

    invoke-direct {p2, p0, p3}, Lio/dcloud/feature/igetui/UniVerifyActivity$3;-><init>(Lio/dcloud/feature/igetui/UniVerifyActivity;Ljava/lang/String;)V

    .line 538
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p3

    const/16 v1, 0x21

    .line 524
    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 539
    new-instance p2, Landroid/text/style/StyleSpan;

    const/4 p3, 0x1

    invoke-direct {p2, p3}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p3

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 540
    new-instance p2, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {p2, p4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p3

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method private appendNormalTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;I)V
    .locals 2

    .line 547
    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    .line 548
    invoke-virtual {p1, p2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 549
    new-instance p2, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {p2, p3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p3

    const/16 v1, 0x21

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method private endLoading()V
    .locals 2

    .line 710
    iget-boolean v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->isLoading:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 711
    iput-boolean v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->isLoading:Z

    .line 712
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvLoading:Landroidx/appcompat/widget/AppCompatImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setVisibility(I)V

    .line 713
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvLoading:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v0}, Landroidx/appcompat/widget/AppCompatImageView;->clearAnimation()V

    .line 714
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnLogin:Landroidx/appcompat/widget/AppCompatButton;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatButton;->setEnabled(Z)V

    return-void
.end method

.method private generatePrivacyTerms(Ljava/lang/String;Ljava/lang/String;IILjava/util/List;)Landroid/text/SpannableStringBuilder;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II",
            "Ljava/util/List<",
            "Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;",
            ">;)",
            "Landroid/text/SpannableStringBuilder;"
        }
    .end annotation

    .line 495
    invoke-static {}, Lcom/g/gysdk/GYManager;->getInstance()Lcom/g/gysdk/GYManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/GYManager;->getPreLoginResult()Lcom/g/gysdk/GyPreloginResult;

    move-result-object v0

    .line 496
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 497
    invoke-direct {p0, v1, p1, p3}, Lio/dcloud/feature/igetui/UniVerifyActivity;->appendNormalTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;I)V

    .line 499
    invoke-virtual {v0}, Lcom/g/gysdk/GyPreloginResult;->getPrivacyName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Lcom/g/gysdk/GyPreloginResult;->getPrivacyUrl()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, p1, v0, p4}, Lio/dcloud/feature/igetui/UniVerifyActivity;->appendHrefTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;Ljava/lang/String;I)V

    .line 500
    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    .line 501
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v2, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_default_scheme_hint_solt_and:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, p1, p3}, Lio/dcloud/feature/igetui/UniVerifyActivity;->appendNormalTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;I)V

    .line 502
    invoke-interface {p5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;

    invoke-virtual {p1}, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;

    invoke-virtual {p5}, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->getUrl()Ljava/lang/String;

    move-result-object p5

    invoke-direct {p0, v1, p1, p5, p4}, Lio/dcloud/feature/igetui/UniVerifyActivity;->appendHrefTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 503
    :cond_0
    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p1

    const/4 v3, 0x2

    if-ne p1, v3, :cond_1

    .line 504
    const-string/jumbo p1, "\u3001"

    invoke-direct {p0, v1, p1, p3}, Lio/dcloud/feature/igetui/UniVerifyActivity;->appendNormalTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;I)V

    .line 505
    invoke-interface {p5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;

    invoke-virtual {p1}, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;

    invoke-virtual {v0}, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, p1, v0, p4}, Lio/dcloud/feature/igetui/UniVerifyActivity;->appendHrefTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;Ljava/lang/String;I)V

    .line 506
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_default_scheme_hint_solt_and:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, p1, p3}, Lio/dcloud/feature/igetui/UniVerifyActivity;->appendNormalTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;I)V

    .line 507
    invoke-interface {p5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;

    invoke-virtual {p1}, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;

    invoke-virtual {p5}, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->getUrl()Ljava/lang/String;

    move-result-object p5

    invoke-direct {p0, v1, p1, p5, p4}, Lio/dcloud/feature/igetui/UniVerifyActivity;->appendHrefTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;Ljava/lang/String;I)V

    .line 509
    :cond_1
    :goto_0
    invoke-direct {p0, v1, p2, p3}, Lio/dcloud/feature/igetui/UniVerifyActivity;->appendNormalTerms(Landroid/text/SpannableStringBuilder;Ljava/lang/String;I)V

    return-object v1
.end method

.method private generateResourceDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 668
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 671
    :cond_0
    const-string v0, "/data"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "/storage"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 678
    :cond_1
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 679
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 681
    :cond_2
    :try_start_0
    invoke-virtual {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 682
    :try_start_1
    invoke-static {p1, v1}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_3

    .line 683
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_3
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p1, :cond_4

    .line 681
    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_0
    throw v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 684
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return-object v1

    .line 672
    :cond_5
    :goto_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 673
    invoke-static {p1}, Landroid/graphics/drawable/Drawable;->createFromPath(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    :cond_6
    return-object v1
.end method

.method private initData()V
    .locals 48

    move-object/from16 v1, p0

    .line 180
    const-string v0, "#FFFFFFFF"

    :try_start_0
    invoke-virtual {v1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    .line 182
    const-string v3, "uni_verify_style"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 184
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 185
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    goto :goto_0

    .line 187
    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v2, v3

    .line 191
    :goto_0
    const-string v3, "backgroundColor"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 192
    const-string v4, "backgroundImage"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 195
    const-string v5, "icon"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 196
    const-string v6, ""

    if-nez v5, :cond_1

    move-object v7, v6

    goto :goto_1

    :cond_1
    :try_start_1
    const-string v7, "path"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 197
    :goto_1
    const-string/jumbo v8, "width"

    const/high16 v9, 0x42700000    # 60.0f

    const/high16 v10, 0x3f800000    # 1.0f

    if-nez v5, :cond_2

    :try_start_2
    invoke-static {v1, v9}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v11

    goto :goto_2

    .line 198
    :cond_2
    const-string v11, "60px"

    invoke-virtual {v5, v8, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v10, v9}, Lio/dcloud/common/util/PdrUtil;->parseFloat(Ljava/lang/String;FF)F

    move-result v11

    invoke-static {v1, v11}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v11
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 199
    :goto_2
    const-string v12, "height"

    if-nez v5, :cond_3

    :try_start_3
    invoke-static {v1, v9}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    goto :goto_3

    .line 200
    :cond_3
    const-string v13, "60px"

    invoke-virtual {v5, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v10, v9}, Lio/dcloud/common/util/PdrUtil;->parseFloat(Ljava/lang/String;FF)F

    move-result v5

    invoke-static {v1, v5}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    .line 203
    :goto_3
    const-string v9, "closeIcon"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_4

    move-object v9, v6

    goto :goto_4

    .line 204
    :cond_4
    const-string v13, "path"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 207
    :goto_4
    const-string v13, "phoneNum"

    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 208
    const-string v14, "#FF202020"

    if-nez v13, :cond_5

    :try_start_4
    invoke-direct {v1, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;)I

    move-result v14

    goto :goto_5

    .line 209
    :cond_5
    const-string v15, "color"

    invoke-virtual {v13, v15, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v1, v15, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v14
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 210
    :goto_5
    const-string v15, "fontSize"

    if-nez v13, :cond_6

    const/16 v13, 0x12

    move/from16 v17, v14

    goto :goto_6

    .line 211
    :cond_6
    :try_start_5
    const-string v10, "18px"

    invoke-virtual {v13, v15, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v13, 0x12

    move/from16 v17, v14

    const/4 v14, 0x1

    invoke-static {v10, v14, v13}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;II)I

    move-result v13

    .line 214
    :goto_6
    const-string v10, "slogan"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 215
    const-string v14, "#FFBBBBBB"

    if-nez v10, :cond_7

    :try_start_6
    invoke-direct {v1, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;)I

    move-result v14

    move/from16 v18, v13

    goto :goto_7

    :cond_7
    move/from16 v18, v13

    .line 216
    const-string v13, "color"

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v13, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    :goto_7
    if-nez v10, :cond_8

    move/from16 v20, v14

    const/16 v13, 0xb

    goto :goto_8

    .line 218
    :cond_8
    const-string v13, "11px"

    invoke-virtual {v10, v15, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move/from16 v20, v14

    const/16 v13, 0xb

    const/4 v14, 0x1

    invoke-static {v10, v14, v13}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;II)I

    move-result v10

    move v13, v10

    .line 221
    :goto_8
    const-string v10, "authButton"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 222
    const-string v14, "#FF1AAC4E"

    if-nez v10, :cond_9

    :try_start_7
    invoke-direct {v1, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;)I

    move-result v21

    move/from16 v47, v21

    move/from16 v21, v13

    move/from16 v13, v47

    goto :goto_9

    :cond_9
    move/from16 v21, v13

    .line 223
    const-string v13, "normalColor"

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v13, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    :goto_9
    if-nez v10, :cond_a

    .line 224
    invoke-direct {v1, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;)I

    move-result v14

    move/from16 v22, v13

    goto :goto_a

    :cond_a
    move/from16 v22, v13

    .line 225
    const-string v13, "highlightColor"

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v13, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    :goto_a
    const/high16 v13, 0x43960000    # 300.0f

    if-nez v10, :cond_b

    .line 226
    invoke-static {v1, v13}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v23

    move-object/from16 v25, v9

    move/from16 v24, v14

    move/from16 v9, v23

    goto :goto_b

    .line 227
    :cond_b
    const-string v13, "300px"

    invoke-virtual {v10, v8, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v25, v9

    move/from16 v24, v14

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v14, 0x43960000    # 300.0f

    invoke-static {v13, v9, v14}, Lio/dcloud/common/util/PdrUtil;->parseFloat(Ljava/lang/String;FF)F

    move-result v13

    invoke-static {v1, v13}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    :goto_b
    const/high16 v13, 0x423c0000    # 47.0f

    if-nez v10, :cond_c

    .line 228
    invoke-static {v1, v13}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v14

    move/from16 v26, v9

    goto :goto_c

    .line 229
    :cond_c
    const-string v14, "47px"

    invoke-virtual {v10, v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move/from16 v26, v9

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v14, v9, v13}, Lio/dcloud/common/util/PdrUtil;->parseFloat(Ljava/lang/String;FF)F

    move-result v14

    invoke-static {v1, v14}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v14
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 230
    :goto_c
    const-string v9, "textColor"

    if-nez v10, :cond_d

    const/4 v0, -0x1

    goto :goto_d

    .line 231
    :cond_d
    :try_start_8
    invoke-virtual {v10, v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v13, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 232
    :goto_d
    const-string v13, "title"

    if-nez v10, :cond_e

    :try_start_9
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v28

    move/from16 v29, v14

    invoke-virtual/range {v28 .. v28}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v14

    move/from16 v28, v0

    sget v0, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_default_login_btn_text:I

    invoke-virtual {v14, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_e
    move/from16 v28, v0

    move/from16 v29, v14

    .line 233
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v14, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_default_login_btn_text:I

    invoke-virtual {v0, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_e
    const/high16 v14, 0x41c00000    # 24.0f

    if-nez v10, :cond_f

    .line 234
    invoke-static {v1, v14}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v10

    move-object/from16 v31, v0

    goto :goto_f

    .line 235
    :cond_f
    const-string v14, "borderRadius"

    move-object/from16 v31, v0

    const-string v0, "24px"

    invoke-virtual {v10, v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v10, 0x41c00000    # 24.0f

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v0, v14, v10}, Lio/dcloud/common/util/PdrUtil;->parseFloat(Ljava/lang/String;FF)F

    move-result v0

    invoke-static {v1, v0}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v10

    .line 238
    :goto_f
    const-string v0, "otherLoginButton"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 239
    const-string/jumbo v14, "visible"

    move/from16 v33, v10

    const/4 v10, 0x1

    invoke-virtual {v0, v14, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v14

    if-eqz v14, :cond_10

    goto :goto_10

    :cond_10
    const/4 v14, 0x0

    goto :goto_11

    :cond_11
    move/from16 v33, v10

    :goto_10
    const/4 v14, 0x1

    :goto_11
    if-nez v0, :cond_12

    const/4 v10, 0x0

    goto :goto_12

    .line 241
    :cond_12
    const-string v10, "normalColor"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10, v6}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    :goto_12
    if-nez v0, :cond_13

    move/from16 v34, v14

    const/4 v14, 0x0

    goto :goto_13

    :cond_13
    move/from16 v34, v14

    .line 243
    const-string v14, "highlightColor"

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v1, v14, v6}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    :goto_13
    if-nez v0, :cond_14

    move-object/from16 v35, v6

    const/high16 v6, 0x43960000    # 300.0f

    .line 244
    invoke-static {v1, v6}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    move/from16 v23, v14

    goto :goto_14

    :cond_14
    move-object/from16 v35, v6

    .line 245
    const-string v6, "300px"

    invoke-virtual {v0, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move/from16 v23, v14

    const/high16 v8, 0x43960000    # 300.0f

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v6, v14, v8}, Lio/dcloud/common/util/PdrUtil;->parseFloat(Ljava/lang/String;FF)F

    move-result v6

    invoke-static {v1, v6}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    :goto_14
    if-nez v0, :cond_15

    const/high16 v8, 0x423c0000    # 47.0f

    .line 246
    invoke-static {v1, v8}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v8

    goto :goto_15

    :cond_15
    const/high16 v8, 0x423c0000    # 47.0f

    .line 247
    const-string v14, "47px"

    invoke-virtual {v0, v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v12, v14, v8}, Lio/dcloud/common/util/PdrUtil;->parseFloat(Ljava/lang/String;FF)F

    move-result v8

    invoke-static {v1, v8}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v8
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    .line 248
    :goto_15
    const-string v12, "#FF656565"

    if-nez v0, :cond_16

    :try_start_a
    invoke-direct {v1, v12}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;)I

    move-result v12

    goto :goto_16

    .line 249
    :cond_16
    invoke-virtual {v0, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v1, v14, v12}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v12

    :goto_16
    if-nez v0, :cond_17

    .line 250
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v14

    invoke-virtual {v14}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v14

    move/from16 v27, v8

    sget v8, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_default_switch_btn_text:I

    invoke-virtual {v14, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_17

    :cond_17
    move/from16 v27, v8

    .line 251
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v8

    invoke-virtual {v8}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v8

    sget v14, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_default_switch_btn_text:I

    invoke-virtual {v8, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v13, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_17
    if-nez v0, :cond_18

    const/high16 v14, 0x41c00000    # 24.0f

    .line 252
    invoke-static {v1, v14}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    move/from16 v36, v6

    goto :goto_18

    .line 253
    :cond_18
    const-string v14, "borderRadius"

    move/from16 v36, v6

    const-string v6, "24px"

    invoke-virtual {v0, v14, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v14, 0x41c00000    # 24.0f

    invoke-static {v0, v6, v14}, Lio/dcloud/common/util/PdrUtil;->parseFloat(Ljava/lang/String;FF)F

    move-result v0

    invoke-static {v1, v0}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    .line 256
    :goto_18
    const-string v6, "privacyTerms"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_19

    .line 257
    const-string v14, "isCenterHint"

    move/from16 v30, v12

    const/4 v12, 0x0

    invoke-virtual {v6, v14, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v14

    if-eqz v14, :cond_1a

    const/4 v12, 0x1

    goto :goto_19

    :cond_19
    move/from16 v30, v12

    :cond_1a
    const/4 v12, 0x0

    :goto_19
    iput-boolean v12, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->isCenterHint:Z

    if-eqz v6, :cond_1c

    .line 258
    const-string v12, "defaultCheckBoxState"

    const/4 v14, 0x1

    invoke-virtual {v6, v12, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v12

    if-eqz v12, :cond_1b

    goto :goto_1a

    :cond_1b
    const/4 v14, 0x0

    goto :goto_1b

    :cond_1c
    :goto_1a
    const/4 v14, 0x1

    :goto_1b
    if-nez v6, :cond_1d

    move-object/from16 v12, v35

    goto :goto_1c

    .line 259
    :cond_1d
    const-string v12, "uncheckedImage"

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    :goto_1c
    if-nez v6, :cond_1e

    move-object/from16 v37, v35

    move/from16 v35, v14

    goto :goto_1d

    :cond_1e
    move/from16 v35, v14

    .line 260
    const-string v14, "checkedImage"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    move-object/from16 v37, v14

    .line 261
    :goto_1d
    const-string v14, "#FF8A8B90"

    if-nez v6, :cond_1f

    :try_start_b
    invoke-direct {v1, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;)I

    move-result v9

    goto :goto_1e

    .line 262
    :cond_1f
    invoke-virtual {v6, v9, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v1, v9, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    :goto_1e
    if-nez v6, :cond_20

    .line 263
    const-string v14, "#FF1D4788"

    invoke-direct {v1, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;)I

    move-result v14

    move/from16 v38, v9

    goto :goto_1f

    .line 264
    :cond_20
    const-string v14, "termsColor"

    move/from16 v38, v9

    const-string v9, "#FF1D4788"

    invoke-virtual {v6, v14, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v14, "#FF1D4788"

    invoke-direct {v1, v9, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->parseColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v14

    :goto_1f
    if-nez v6, :cond_21

    const/high16 v9, 0x41400000    # 12.0f

    .line 265
    invoke-static {v1, v9}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    move-object/from16 v40, v12

    move/from16 v39, v14

    goto :goto_20

    .line 266
    :cond_21
    const-string v9, "checkBoxSize"

    move/from16 v39, v14

    const-string v14, "12px"

    invoke-virtual {v6, v9, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/16 v14, 0xc

    move-object/from16 v40, v12

    const/4 v12, 0x1

    invoke-static {v9, v12, v14}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;II)I

    move-result v9

    int-to-float v9, v9

    invoke-static {v1, v9}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    :goto_20
    if-nez v6, :cond_22

    .line 267
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v12

    invoke-virtual {v12}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v12

    sget v14, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_default_scheme_hint_prefix:I

    invoke-virtual {v12, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    move/from16 v41, v9

    goto :goto_21

    .line 268
    :cond_22
    const-string v12, "prefix"

    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v14

    invoke-virtual {v14}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v14

    move/from16 v41, v9

    sget v9, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_default_scheme_hint_prefix:I

    invoke-virtual {v14, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v12, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    :goto_21
    if-nez v6, :cond_23

    .line 269
    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v9

    invoke-virtual {v9}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v9

    sget v14, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_default_scheme_hint_suffix:I

    invoke-virtual {v9, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v42, v12

    goto :goto_22

    .line 270
    :cond_23
    const-string v9, "suffix"

    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v14

    invoke-virtual {v14}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v14

    move-object/from16 v42, v12

    sget v12, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_default_scheme_hint_suffix:I

    invoke-virtual {v14, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_22
    if-nez v6, :cond_24

    const/16 v12, 0xb

    goto :goto_23

    .line 272
    :cond_24
    const-string v12, "11px"

    invoke-virtual {v6, v15, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/16 v14, 0xb

    const/4 v15, 0x1

    invoke-static {v12, v15, v14}, Lio/dcloud/common/util/PdrUtil;->parseInt(Ljava/lang/String;II)I

    move-result v12

    .line 273
    :goto_23
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    if-eqz v6, :cond_28

    .line 275
    const-string v15, "privacyItems"

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_28

    move-object/from16 v19, v9

    const/4 v15, 0x0

    .line 277
    :goto_24
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v15, v9, :cond_29

    .line 278
    invoke-virtual {v6, v15}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_26

    move-object/from16 v43, v6

    move-object/from16 v44, v13

    :cond_25
    :goto_25
    move/from16 v45, v15

    goto :goto_26

    :cond_26
    move-object/from16 v43, v6

    .line 280
    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v44, v13

    .line 281
    const-string v13, "url"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 282
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-nez v13, :cond_25

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_27

    goto :goto_25

    .line 284
    :cond_27
    new-instance v13, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;

    move/from16 v45, v15

    const/4 v15, 0x0

    invoke-direct {v13, v15}, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;-><init>(Lio/dcloud/feature/igetui/UniVerifyActivity$1;)V

    .line 285
    invoke-virtual {v13, v6}, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->setTitle(Ljava/lang/String;)V

    .line 286
    invoke-virtual {v13, v9}, Lio/dcloud/feature/igetui/UniVerifyActivity$PrivacyItemInfo;->setUrl(Ljava/lang/String;)V

    .line 287
    invoke-interface {v14, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_26
    add-int/lit8 v15, v45, 0x1

    move-object/from16 v6, v43

    move-object/from16 v13, v44

    goto :goto_24

    :cond_28
    move-object/from16 v19, v9

    .line 293
    :cond_29
    const-string v6, "buttons"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_2a

    const/high16 v6, 0x42340000    # 45.0f

    .line 294
    invoke-static {v1, v6}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    :goto_27
    move v9, v6

    goto :goto_28

    .line 295
    :cond_2a
    const-string v6, "iconWidth"

    const-string v9, "45px"

    invoke-virtual {v2, v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v9, 0x42340000    # 45.0f

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v6, v13, v9}, Lio/dcloud/common/util/PdrUtil;->parseFloat(Ljava/lang/String;FF)F

    move-result v6

    invoke-static {v1, v6}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    goto :goto_27

    .line 296
    :goto_28
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    if-eqz v2, :cond_2c

    .line 298
    const-string v6, "list"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_2c

    const/4 v6, 0x0

    .line 300
    :goto_29
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v15

    if-ge v6, v15, :cond_2c

    .line 301
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    if-nez v15, :cond_2b

    move-object/from16 v43, v2

    move/from16 v44, v6

    move/from16 v46, v9

    move-object/from16 v45, v14

    const/high16 v9, 0x3f800000    # 1.0f

    goto :goto_2a

    :cond_2b
    move-object/from16 v43, v2

    .line 303
    new-instance v2, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;

    move/from16 v44, v6

    const/4 v6, 0x0

    invoke-direct {v2, v6}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;-><init>(Lio/dcloud/feature/igetui/UniVerifyActivity$1;)V

    .line 304
    const-string v6, "iconWidth"

    move-object/from16 v45, v14

    const-string v14, "45px"

    invoke-virtual {v15, v6, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v14, 0x42340000    # 45.0f

    move/from16 v46, v9

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v6, v9, v14}, Lio/dcloud/common/util/PdrUtil;->parseFloat(Ljava/lang/String;FF)F

    move-result v6

    invoke-static {v1, v6}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v6}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->setIconWidth(I)V

    .line 305
    const-string v6, "iconPath"

    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->setIconPath(Ljava/lang/String;)V

    .line 306
    const-string v6, "onclick"

    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->setOnclick(Ljava/lang/String;)V

    .line 307
    const-string v6, "__cb__"

    invoke-virtual {v15, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v2, v6}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->set__cb__Obj(Lorg/json/JSONObject;)V

    .line 308
    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2a
    add-int/lit8 v6, v44, 0x1

    move-object/from16 v2, v43

    move-object/from16 v14, v45

    move/from16 v9, v46

    goto :goto_29

    :cond_2c
    move/from16 v46, v9

    move-object/from16 v45, v14

    .line 314
    iget-boolean v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->fullScreen:Z

    if-eqz v2, :cond_2f

    .line 315
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 316
    sget-boolean v2, Lio/dcloud/common/util/BaseInfo;->isImmersive:Z

    if-eqz v2, :cond_2d

    .line 317
    invoke-direct {v1, v3}, Lio/dcloud/feature/igetui/UniVerifyActivity;->setStatusBarBackground(I)V

    .line 319
    :cond_2d
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mRlPage:Landroid/widget/RelativeLayout;

    invoke-virtual {v2, v3}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    goto :goto_2b

    .line 321
    :cond_2e
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvBackground:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatImageView;->setVisibility(I)V

    .line 322
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvBackground:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-direct {v1, v4}, Lio/dcloud/feature/igetui/UniVerifyActivity;->generateResourceDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2b

    .line 325
    :cond_2f
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v4, 0x41200000    # 10.0f

    .line 327
    invoke-static {v1, v4}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    invoke-static {v1, v4}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    .line 328
    invoke-static {v1, v4}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v14

    int-to-float v14, v14

    invoke-static {v1, v4}, Lio/dcloud/common/util/DensityUtils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    const/16 v15, 0x8

    new-array v15, v15, [F

    const/16 v32, 0x0

    aput v6, v15, v32

    const/16 v16, 0x1

    aput v9, v15, v16

    const/4 v6, 0x2

    aput v14, v15, v6

    const/4 v6, 0x3

    aput v4, v15, v6

    const/4 v4, 0x4

    const/4 v6, 0x0

    aput v6, v15, v4

    const/4 v4, 0x5

    aput v6, v15, v4

    const/4 v4, 0x6

    aput v6, v15, v4

    const/4 v4, 0x7

    aput v6, v15, v4

    .line 326
    invoke-virtual {v2, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 332
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 333
    iget-object v3, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mRlPage:Landroid/widget/RelativeLayout;

    invoke-virtual {v3, v2}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 336
    :goto_2b
    invoke-direct {v1, v7}, Lio/dcloud/feature/igetui/UniVerifyActivity;->generateResourceDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-nez v2, :cond_30

    .line 338
    invoke-virtual {v1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 339
    invoke-virtual {v1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    .line 340
    iget-object v4, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvLogo:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v3, v2}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_2c

    .line 342
    :cond_30
    iget-object v3, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvLogo:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v3, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 344
    :goto_2c
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvLogo:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v2}, Landroidx/appcompat/widget/AppCompatImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 345
    iput v11, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    .line 346
    iput v5, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 347
    iget-object v3, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvLogo:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v3, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v6, v25

    .line 350
    invoke-direct {v1, v6}, Lio/dcloud/feature/igetui/UniVerifyActivity;->generateResourceDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-nez v2, :cond_31

    .line 352
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvClose:Landroidx/appcompat/widget/AppCompatImageView;

    sget v3, Lio/dcloud/feature/oauth/univerify/R$drawable;->dcloud_oauth_univerify_icon_close:I

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V

    goto :goto_2d

    .line 354
    :cond_31
    iget-object v3, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvClose:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v3, v2}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 358
    :goto_2d
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvPhoneNumber:Landroidx/appcompat/widget/AppCompatTextView;

    move/from16 v14, v17

    invoke-virtual {v2, v14}, Landroidx/appcompat/widget/AppCompatTextView;->setTextColor(I)V

    .line 359
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvPhoneNumber:Landroidx/appcompat/widget/AppCompatTextView;

    move/from16 v3, v18

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setTextSize(F)V

    .line 362
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvSlogan:Landroidx/appcompat/widget/AppCompatTextView;

    move/from16 v14, v20

    invoke-virtual {v2, v14}, Landroidx/appcompat/widget/AppCompatTextView;->setTextColor(I)V

    .line 363
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvSlogan:Landroidx/appcompat/widget/AppCompatTextView;

    move/from16 v3, v21

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatTextView;->setTextSize(F)V

    .line 368
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move/from16 v3, v22

    .line 369
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    move/from16 v3, v33

    int-to-float v3, v3

    .line 370
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 371
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move/from16 v14, v24

    .line 372
    invoke-virtual {v4, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 373
    invoke-virtual {v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 374
    new-instance v3, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v5, 0x10100a7

    .line 375
    filled-new-array {v5}, [I

    move-result-object v5

    invoke-virtual {v3, v5, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v4, 0x0

    .line 376
    new-array v5, v4, [I

    invoke-virtual {v3, v5, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 377
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnLogin:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 378
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnLogin:Landroidx/appcompat/widget/AppCompatButton;

    move-object/from16 v3, v31

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatButton;->setText(Ljava/lang/CharSequence;)V

    .line 379
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnLogin:Landroidx/appcompat/widget/AppCompatButton;

    move/from16 v3, v28

    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatButton;->setTextColor(I)V

    .line 380
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnLogin:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v2}, Landroidx/appcompat/widget/AppCompatButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    move/from16 v9, v26

    .line 381
    iput v9, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    move/from16 v14, v29

    .line 382
    iput v14, v2, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 383
    iget-object v3, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnLogin:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v3, v2}, Landroidx/appcompat/widget/AppCompatButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 388
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 389
    invoke-virtual {v2, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v0, v0

    .line 390
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 391
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    move/from16 v14, v23

    .line 392
    invoke-virtual {v3, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 393
    invoke-virtual {v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 394
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v4, 0x10100a7

    .line 395
    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v0, v4, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v4, 0x0

    .line 396
    new-array v3, v4, [I

    invoke-virtual {v0, v3, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 397
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnOtherLogin:Landroidx/appcompat/widget/AppCompatButton;

    if-eqz v34, :cond_32

    const/4 v3, 0x0

    goto :goto_2e

    :cond_32
    const/16 v3, 0x8

    :goto_2e
    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatButton;->setVisibility(I)V

    .line 398
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnOtherLogin:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v2, v0}, Landroidx/appcompat/widget/AppCompatButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 399
    iget-object v0, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnOtherLogin:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v0, v8}, Landroidx/appcompat/widget/AppCompatButton;->setText(Ljava/lang/CharSequence;)V

    .line 400
    iget-object v0, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnOtherLogin:Landroidx/appcompat/widget/AppCompatButton;

    move/from16 v2, v30

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatButton;->setTextColor(I)V

    .line 401
    iget-object v0, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnOtherLogin:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v0}, Landroidx/appcompat/widget/AppCompatButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    move/from16 v6, v36

    .line 402
    iput v6, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    move/from16 v8, v27

    .line 403
    iput v8, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    .line 404
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnOtherLogin:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v2, v0}, Landroidx/appcompat/widget/AppCompatButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v0, v40

    .line 407
    invoke-direct {v1, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->generateResourceDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    move-object/from16 v14, v37

    .line 408
    invoke-direct {v1, v14}, Lio/dcloud/feature/igetui/UniVerifyActivity;->generateResourceDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-nez v0, :cond_33

    .line 411
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lio/dcloud/feature/oauth/univerify/R$drawable;->dcloud_oauth_univerify_icon_privacy_unchecked:I

    invoke-static {v4, v5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    :cond_33
    if-nez v2, :cond_34

    .line 414
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lio/dcloud/feature/oauth/univerify/R$drawable;->dcloud_oauth_univerify_icon_privacy_checked:I

    invoke-static {v4, v5}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 416
    :cond_34
    new-instance v3, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v4, 0x10100a0

    .line 417
    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v4, 0x0

    .line 418
    new-array v2, v4, [I

    invoke-virtual {v3, v2, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 419
    iget-object v0, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mCbPrivacyProtocol:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {v0, v3}, Landroidx/appcompat/widget/AppCompatCheckBox;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 420
    iget-object v0, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mCbPrivacyProtocol:Landroidx/appcompat/widget/AppCompatCheckBox;

    move/from16 v2, v35

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatCheckBox;->setChecked(Z)V

    .line 421
    iget-object v0, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mCbPrivacyProtocol:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {v0}, Landroidx/appcompat/widget/AppCompatCheckBox;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    move/from16 v9, v41

    .line 422
    iput v9, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 423
    iput v9, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 424
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mCbPrivacyProtocol:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {v2, v0}, Landroidx/appcompat/widget/AppCompatCheckBox;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    iget-object v0, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvPrivacyProtocol:Landroidx/appcompat/widget/AppCompatTextView;

    move-object/from16 v3, v19

    move/from16 v4, v38

    move/from16 v5, v39

    move-object/from16 v2, v42

    move-object/from16 v6, v45

    invoke-direct/range {v1 .. v6}, Lio/dcloud/feature/igetui/UniVerifyActivity;->generatePrivacyTerms(Ljava/lang/String;Ljava/lang/String;IILjava/util/List;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setText(Ljava/lang/CharSequence;)V

    .line 426
    iget-object v0, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvPrivacyProtocol:Landroidx/appcompat/widget/AppCompatTextView;

    int-to-float v2, v12

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatTextView;->setTextSize(F)V

    .line 429
    iget-object v0, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mFl3rdPartyLogin:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-eqz v34, :cond_35

    .line 431
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnOtherLogin:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v2}, Landroidx/appcompat/widget/AppCompatButton;->getId()I

    move-result v2

    const/4 v3, 0x3

    invoke-virtual {v0, v3, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    goto :goto_2f

    .line 433
    :cond_35
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnLogin:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v2}, Landroidx/appcompat/widget/AppCompatButton;->getId()I

    move-result v2

    const/4 v3, 0x3

    invoke-virtual {v0, v3, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 435
    :goto_2f
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mFl3rdPartyLogin:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 436
    invoke-virtual {v1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 438
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v2

    mul-int v9, v46, v2

    sub-int/2addr v0, v9

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v2

    const/16 v16, 0x1

    add-int/lit8 v2, v2, 0x1

    div-int/2addr v0, v2

    .line 439
    iget-object v2, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mRv3rdPartyLogin:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v3, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginItemDecoration;

    invoke-direct {v3, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginItemDecoration;-><init>(I)V

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 440
    iget-object v0, v1, Lio/dcloud/feature/igetui/UniVerifyActivity;->mRv3rdPartyLogin:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;

    move/from16 v6, v46

    invoke-direct {v2, v13, v6, v1}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;-><init>(Ljava/util/List;ILio/dcloud/feature/igetui/UniVerifyActivity;)V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 442
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private initView()V
    .locals 3

    .line 447
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->rl_page:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mRlPage:Landroid/widget/RelativeLayout;

    .line 448
    iget-boolean v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->fullScreen:Z

    if-eqz v0, :cond_0

    .line 449
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->iv_background:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvBackground:Landroidx/appcompat/widget/AppCompatImageView;

    .line 451
    :cond_0
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->iv_close:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvClose:Landroidx/appcompat/widget/AppCompatImageView;

    .line 452
    new-instance v1, Lio/dcloud/feature/igetui/UniVerifyActivity$1;

    invoke-direct {v1, p0}, Lio/dcloud/feature/igetui/UniVerifyActivity$1;-><init>(Lio/dcloud/feature/igetui/UniVerifyActivity;)V

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 460
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->iv_logo:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvLogo:Landroidx/appcompat/widget/AppCompatImageView;

    .line 461
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->tv_phone_number:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatTextView;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvPhoneNumber:Landroidx/appcompat/widget/AppCompatTextView;

    .line 462
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->tv_slogan:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatTextView;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvSlogan:Landroidx/appcompat/widget/AppCompatTextView;

    .line 463
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->tv_privacy_protocol:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatTextView;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvPrivacyProtocol:Landroidx/appcompat/widget/AppCompatTextView;

    .line 464
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatTextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 465
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvPrivacyProtocol:Landroidx/appcompat/widget/AppCompatTextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatTextView;->setHighlightColor(I)V

    .line 466
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->btn_login:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatButton;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnLogin:Landroidx/appcompat/widget/AppCompatButton;

    .line 467
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->iv_loading:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatImageView;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvLoading:Landroidx/appcompat/widget/AppCompatImageView;

    .line 468
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->tv_other_login:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatButton;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnOtherLogin:Landroidx/appcompat/widget/AppCompatButton;

    .line 469
    new-instance v2, Lio/dcloud/feature/igetui/UniVerifyActivity$2;

    invoke-direct {v2, p0}, Lio/dcloud/feature/igetui/UniVerifyActivity$2;-><init>(Lio/dcloud/feature/igetui/UniVerifyActivity;)V

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 477
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->cb_privacy_protocol:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mCbPrivacyProtocol:Landroidx/appcompat/widget/AppCompatCheckBox;

    .line 478
    iget-boolean v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->fullScreen:Z

    if-eqz v0, :cond_1

    .line 479
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->fl_3rd_party_login:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mFl3rdPartyLogin:Landroid/widget/FrameLayout;

    .line 480
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->rv_3rd_party_login:I

    invoke-virtual {p0, v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mRv3rdPartyLogin:Landroidx/recyclerview/widget/RecyclerView;

    .line 481
    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v2, p0, v1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    :cond_1
    return-void
.end method

.method private parseColor(Ljava/lang/String;)I
    .locals 1

    .line 557
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 558
    :cond_0
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private parseColor(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 567
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 569
    :cond_0
    :try_start_0
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    .line 571
    :catch_0
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private setImmersive()V
    .locals 3

    .line 579
    invoke-virtual {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x4000000

    .line 581
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    const/high16 v1, -0x80000000

    .line 582
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 584
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    const/16 v1, 0x2500

    goto :goto_0

    :cond_0
    const/16 v1, 0x500

    .line 587
    :goto_0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/4 v1, 0x0

    .line 588
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    return-void
.end method

.method private setStatusBarBackground(I)V
    .locals 1

    .line 598
    invoke-static {p1}, Lio/dcloud/common/util/PdrUtil;->checkStatusbarColor(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 601
    :cond_0
    invoke-virtual {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 603
    invoke-virtual {v0, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    return-void
.end method

.method private startLoading()V
    .locals 9

    .line 695
    iget-boolean v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->isLoading:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 696
    iput-boolean v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->isLoading:Z

    .line 697
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvLoading:Landroidx/appcompat/widget/AppCompatImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatImageView;->setVisibility(I)V

    .line 698
    new-instance v2, Landroid/view/animation/RotateAnimation;

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    const/high16 v4, 0x43b40000    # 360.0f

    const/4 v5, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    invoke-direct/range {v2 .. v8}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    const-wide/16 v3, 0x3e8

    .line 699
    invoke-virtual {v2, v3, v4}, Landroid/view/animation/RotateAnimation;->setDuration(J)V

    .line 700
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v2, v0}, Landroid/view/animation/RotateAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const/4 v0, -0x1

    .line 701
    invoke-virtual {v2, v0}, Landroid/view/animation/RotateAnimation;->setRepeatCount(I)V

    .line 702
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mIvLoading:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/AppCompatImageView;->startAnimation(Landroid/view/animation/Animation;)V

    .line 703
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnLogin:Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/AppCompatButton;->setEnabled(Z)V

    return-void
.end method

.method private startLogin()V
    .locals 4

    .line 611
    new-instance v0, Lcom/g/gysdk/EloginActivityParam;

    invoke-direct {v0}, Lcom/g/gysdk/EloginActivityParam;-><init>()V

    .line 612
    invoke-virtual {v0, p0}, Lcom/g/gysdk/EloginActivityParam;->setActivity(Landroid/app/Activity;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvPhoneNumber:Landroidx/appcompat/widget/AppCompatTextView;

    .line 613
    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setNumberTextview(Landroid/widget/TextView;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvSlogan:Landroidx/appcompat/widget/AppCompatTextView;

    .line 614
    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setSloganTextview(Landroid/widget/TextView;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mBtnLogin:Landroidx/appcompat/widget/AppCompatButton;

    .line 615
    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setLoginButton(Landroid/view/View;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mCbPrivacyProtocol:Landroidx/appcompat/widget/AppCompatCheckBox;

    .line 616
    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setPrivacyCheckbox(Landroid/widget/CheckBox;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mTvPrivacyProtocol:Landroidx/appcompat/widget/AppCompatTextView;

    .line 617
    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setPrivacyTextview(Landroid/widget/TextView;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    new-instance v1, Lio/dcloud/feature/igetui/UniVerifyActivity$5;

    invoke-direct {v1, p0}, Lio/dcloud/feature/igetui/UniVerifyActivity$5;-><init>(Lio/dcloud/feature/igetui/UniVerifyActivity;)V

    .line 618
    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setUiErrorListener(Lcom/g/gysdk/EloginActivityParam$UIErrorListener;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    new-instance v1, Lio/dcloud/feature/igetui/UniVerifyActivity$4;

    invoke-direct {v1, p0}, Lio/dcloud/feature/igetui/UniVerifyActivity$4;-><init>(Lio/dcloud/feature/igetui/UniVerifyActivity;)V

    .line 625
    invoke-virtual {v0, v1}, Lcom/g/gysdk/EloginActivityParam;->setLoginOnClickListener(Landroid/view/View$OnClickListener;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v0

    .line 639
    invoke-static {}, Lcom/g/gysdk/GYManager;->getInstance()Lcom/g/gysdk/GYManager;

    move-result-object v1

    new-instance v2, Lio/dcloud/feature/igetui/UniVerifyActivity$6;

    invoke-direct {v2, p0}, Lio/dcloud/feature/igetui/UniVerifyActivity$6;-><init>(Lio/dcloud/feature/igetui/UniVerifyActivity;)V

    const/16 v3, 0x1388

    invoke-virtual {v1, v0, v3, v2}, Lcom/g/gysdk/GYManager;->eAccountLogin(Lcom/g/gysdk/EloginActivityParam;ILcom/g/gysdk/GyCallBack;)V

    return-void
.end method


# virtual methods
.method public getPrivacyTermsCheckState()Z
    .locals 1

    .line 173
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->mCbPrivacyProtocol:Landroidx/appcompat/widget/AppCompatCheckBox;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 174
    :cond_0
    invoke-virtual {v0}, Landroidx/appcompat/widget/AppCompatCheckBox;->isChecked()Z

    move-result v0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 117
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 118
    invoke-virtual {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "fullScreen"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity;->fullScreen:Z

    if-eqz p1, :cond_1

    .line 121
    sget p1, Lio/dcloud/feature/oauth/univerify/R$style;->UniVerify_FullScreen_Style:I

    invoke-virtual {p0, p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->setTheme(I)V

    .line 122
    sget-boolean p1, Lio/dcloud/common/util/BaseInfo;->isImmersive:Z

    if-eqz p1, :cond_0

    .line 123
    invoke-direct {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->setImmersive()V

    .line 125
    :cond_0
    sget p1, Lio/dcloud/feature/oauth/univerify/R$layout;->dcloud_oauth_univerify_activity_login_fullscreen:I

    invoke-virtual {p0, p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->setContentView(I)V

    goto :goto_0

    .line 127
    :cond_1
    sget p1, Lio/dcloud/feature/oauth/univerify/R$style;->UniVerify_Float_Style:I

    invoke-virtual {p0, p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->setTheme(I)V

    .line 128
    sget p1, Lio/dcloud/feature/oauth/univerify/R$layout;->dcloud_oauth_univerify_activity_login_float:I

    invoke-virtual {p0, p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->setContentView(I)V

    .line 129
    invoke-virtual {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setLayout(II)V

    .line 130
    invoke-virtual {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x50

    invoke-virtual {p1, v0}, Landroid/view/Window;->setGravity(I)V

    .line 132
    :goto_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-eq p1, v0, :cond_2

    const/4 p1, 0x1

    .line 133
    invoke-virtual {p0, p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->setRequestedOrientation(I)V

    .line 135
    :cond_2
    invoke-direct {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->initView()V

    .line 136
    invoke-direct {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->initData()V

    .line 137
    invoke-direct {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->startLogin()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 154
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 156
    new-instance v0, Landroid/content/Intent;

    const-string v1, "login_page_closed"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 157
    invoke-static {p0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 158
    invoke-direct {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->endLoading()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 163
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 164
    invoke-virtual {p0, p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->setIntent(Landroid/content/Intent;)V

    .line 165
    invoke-direct {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->initData()V

    .line 166
    invoke-direct {p0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->startLogin()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 148
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 149
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/common/util/RuningAcitvityUtil;->removeRuningActivity(Ljava/lang/String;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 142
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 143
    invoke-static {p0}, Lio/dcloud/common/util/RuningAcitvityUtil;->putRuningActivity(Landroid/app/Activity;)V

    return-void
.end method
