.class final Lorg/vtlite/reborn/experimental/ExperimentalIcon;
.super Ljava/lang/Object;
.source "ExperimentalIcon.java"


# static fields
.field private static final ASSET:Ljava/lang/String; = "reborn/experimental/reborn_experimental_bug28.png"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fromStream(Landroid/content/res/Resources;Ljava/io/InputStream;)Landroid/graphics/drawable/Drawable;
    .registers 5

    .line 23
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 24
    const/4 v1, 0x0

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 25
    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 26
    if-eqz p1, :cond_2d

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/16 v2, 0x70

    if-ne v0, v2, :cond_2d

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-eq v0, v2, :cond_1e

    goto :goto_2d

    .line 27
    :cond_1e
    const/16 v0, 0x280

    invoke-virtual {p1, v0}, Landroid/graphics/Bitmap;->setDensity(I)V

    .line 28
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v0, p0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 29
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/BitmapDrawable;->setFilterBitmap(Z)V

    .line 30
    return-object v0

    .line 26
    :cond_2d
    :goto_2d
    return-object v1
.end method

.method static preferred(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 15
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "reborn/experimental/reborn_experimental_bug28.png"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_a} :catch_29
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_a} :catch_27

    .line 16
    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, v0}, Lorg/vtlite/reborn/experimental/ExperimentalIcon;->fromStream(Landroid/content/res/Resources;Ljava/io/InputStream;)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_1b

    .line 17
    if-nez p0, :cond_15

    move-object p0, p1

    .line 18
    :cond_15
    if-eqz v0, :cond_1a

    :try_start_17
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1a} :catch_29
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_1a} :catch_27

    .line 17
    :cond_1a
    return-object p0

    .line 15
    :catchall_1b
    move-exception p0

    if-eqz v0, :cond_26

    :try_start_1e
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_26

    :catchall_22
    move-exception v0

    :try_start_23
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    :goto_26
    throw p0
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_27} :catch_29
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_27} :catch_27

    .line 18
    :catch_27
    move-exception p0

    goto :goto_2a

    :catch_29
    move-exception p0

    .line 19
    :goto_2a
    return-object p1
.end method
