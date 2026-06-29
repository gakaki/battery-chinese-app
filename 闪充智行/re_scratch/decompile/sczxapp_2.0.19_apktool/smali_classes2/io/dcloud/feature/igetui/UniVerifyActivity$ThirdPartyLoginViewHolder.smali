.class Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "UniVerifyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/igetui/UniVerifyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ThirdPartyLoginViewHolder"
.end annotation


# instance fields
.field private final mIv3rdPartyLogin:Lio/dcloud/feature/igetui/MaskableImageView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 797
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 798
    sget v0, Lio/dcloud/feature/oauth/univerify/R$id;->btn_3rd_party_login:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lio/dcloud/feature/igetui/MaskableImageView;

    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;->mIv3rdPartyLogin:Lio/dcloud/feature/igetui/MaskableImageView;

    return-void
.end method

.method static synthetic access$600(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;)Lio/dcloud/feature/igetui/MaskableImageView;
    .locals 0

    .line 792
    iget-object p0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;->mIv3rdPartyLogin:Lio/dcloud/feature/igetui/MaskableImageView;

    return-object p0
.end method
