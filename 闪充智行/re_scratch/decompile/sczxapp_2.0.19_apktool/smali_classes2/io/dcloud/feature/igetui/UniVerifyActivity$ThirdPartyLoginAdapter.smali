.class Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "UniVerifyActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/igetui/UniVerifyActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ThirdPartyLoginAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private final mData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mIconWidth:I

.field private final mWeakRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lio/dcloud/feature/igetui/UniVerifyActivity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;ILio/dcloud/feature/igetui/UniVerifyActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;",
            ">;I",
            "Lio/dcloud/feature/igetui/UniVerifyActivity;",
            ")V"
        }
    .end annotation

    .line 723
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 724
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->mData:Ljava/util/List;

    .line 725
    iput p2, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->mIconWidth:I

    .line 726
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->mWeakRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private getIconHeight(Ljava/lang/String;)I
    .locals 2

    .line 771
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 772
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 773
    const-string v1, "/data"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "/storage"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 776
    :cond_0
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 777
    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 779
    :cond_1
    :try_start_0
    iget-object v1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->mWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-virtual {v1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x0

    .line 780
    :try_start_1
    invoke-static {p1, v1, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_4

    .line 781
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catchall_0
    move-exception v1

    if-eqz p1, :cond_2

    .line 779
    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    throw v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 782
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 774
    :cond_3
    :goto_1
    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 785
    :cond_4
    :goto_2
    iget p1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 786
    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-float p1, p1

    int-to-float v0, v0

    div-float/2addr p1, v0

    .line 788
    iget v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->mIconWidth:I

    int-to-float v0, v0

    div-float/2addr v0, p1

    float-to-int p1, v0

    return p1
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 763
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->mData:Ljava/util/List;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 717
    check-cast p1, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;

    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->onBindViewHolder(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;I)V
    .locals 3

    .line 738
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;

    if-nez p2, :cond_0

    return-void

    .line 740
    :cond_0
    invoke-static {p1}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;->access$600(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;)Lio/dcloud/feature/igetui/MaskableImageView;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/feature/igetui/MaskableImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 741
    iget v1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->mIconWidth:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 742
    invoke-static {p2}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->access$700(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->getIconHeight(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 743
    invoke-static {p1}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;->access$600(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;)Lio/dcloud/feature/igetui/MaskableImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lio/dcloud/feature/igetui/MaskableImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 744
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->mWeakRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/feature/igetui/UniVerifyActivity;

    if-eqz v0, :cond_1

    .line 746
    invoke-static {p1}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;->access$600(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;)Lio/dcloud/feature/igetui/MaskableImageView;

    move-result-object v1

    invoke-static {p2}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->access$700(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lio/dcloud/feature/igetui/UniVerifyActivity;->access$800(Lio/dcloud/feature/igetui/UniVerifyActivity;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/dcloud/feature/igetui/MaskableImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 748
    :cond_1
    invoke-static {p1}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;->access$600(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;)Lio/dcloud/feature/igetui/MaskableImageView;

    move-result-object p1

    new-instance v0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter$1;

    invoke-direct {v0, p0, p2}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter$1;-><init>(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;)V

    invoke-virtual {p1, v0}, Lio/dcloud/feature/igetui/MaskableImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 717
    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;
    .locals 2

    .line 732
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lio/dcloud/feature/oauth/univerify/R$layout;->dcloud_oauth_univerify_viewholder_3rd_party_login:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 733
    new-instance p2, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;

    invoke-direct {p2, p1}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method
