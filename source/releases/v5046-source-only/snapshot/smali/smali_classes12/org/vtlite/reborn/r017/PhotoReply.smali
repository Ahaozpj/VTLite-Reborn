.class public final Lorg/vtlite/reborn/r017/PhotoReply;
.super Lcom/vk/api/sdk/exceptions/VKApiException;
.source "PhotoReply.java"


# static fields
.field static final ANGLE:I = 0x2

.field static final EMPTY:I = 0x1

.field static final GATEWAY:I = 0x4

.field static final HTTP:I = 0x5

.field static final SHAPE:I = 0x3


# instance fields
.field final kind:I


# direct methods
.method private constructor <init>(I)V
    .registers 4

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "R017_PHOTO_REPLY_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/vk/api/sdk/exceptions/VKApiException;-><init>(Ljava/lang/String;)V

    iput p1, p0, Lorg/vtlite/reborn/r017/PhotoReply;->kind:I

    return-void
.end method

.method public static check(ILjava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/vtlite/reborn/r017/PhotoReply;
        }
    .end annotation

    .line 17
    const/16 v0, 0xc8

    if-lt p0, v0, :cond_61

    const/16 v0, 0x12c

    if-lt p0, v0, :cond_9

    goto :goto_61

    .line 18
    :cond_9
    const/4 p0, 0x1

    if-eqz p1, :cond_5b

    .line 19
    const/4 v0, 0x0

    .line 20
    :goto_d
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_30

    .line 21
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 22
    const v2, 0xfeff

    if-eq v1, v2, :cond_2d

    const/16 v2, 0x20

    if-eq v1, v2, :cond_2d

    const/16 v2, 0xa

    if-eq v1, v2, :cond_2d

    const/16 v2, 0xd

    if-eq v1, v2, :cond_2d

    const/16 v2, 0x9

    if-eq v1, v2, :cond_2d

    goto :goto_30

    .line 20
    :cond_2d
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 24
    :cond_30
    :goto_30
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eq v0, v1, :cond_55

    .line 25
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v1, 0x3c

    if-eq p0, v1, :cond_4e

    .line 26
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x7b

    if-ne p0, v0, :cond_47

    .line 27
    return-object p1

    .line 26
    :cond_47
    new-instance p0, Lorg/vtlite/reborn/r017/PhotoReply;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lorg/vtlite/reborn/r017/PhotoReply;-><init>(I)V

    throw p0

    .line 25
    :cond_4e
    new-instance p0, Lorg/vtlite/reborn/r017/PhotoReply;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lorg/vtlite/reborn/r017/PhotoReply;-><init>(I)V

    throw p0

    .line 24
    :cond_55
    new-instance p1, Lorg/vtlite/reborn/r017/PhotoReply;

    invoke-direct {p1, p0}, Lorg/vtlite/reborn/r017/PhotoReply;-><init>(I)V

    throw p1

    .line 18
    :cond_5b
    new-instance p1, Lorg/vtlite/reborn/r017/PhotoReply;

    invoke-direct {p1, p0}, Lorg/vtlite/reborn/r017/PhotoReply;-><init>(I)V

    throw p1

    .line 17
    :cond_61
    :goto_61
    new-instance p1, Lorg/vtlite/reborn/r017/PhotoReply;

    const/16 v0, 0x1f6

    if-eq p0, v0, :cond_72

    const/16 v0, 0x1f7

    if-eq p0, v0, :cond_72

    const/16 v0, 0x1f8

    if-ne p0, v0, :cond_70

    goto :goto_72

    :cond_70
    const/4 p0, 0x5

    goto :goto_73

    :cond_72
    :goto_72
    const/4 p0, 0x4

    :goto_73
    invoke-direct {p1, p0}, Lorg/vtlite/reborn/r017/PhotoReply;-><init>(I)V

    throw p1
.end method

.method static retryable(Ljava/lang/Throwable;)Z
    .registers 6

    .line 30
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    return v1

    .line 31
    :cond_c
    nop

    .line 32
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_f
    const/4 v3, 0x1

    if-eqz p0, :cond_64

    const/16 v4, 0xc

    if-ge v0, v4, :cond_64

    .line 33
    instance-of v4, p0, Ljava/lang/InterruptedException;

    if-nez v4, :cond_63

    instance-of v4, p0, Ljava/util/concurrent/CancellationException;

    if-nez v4, :cond_63

    instance-of v4, p0, Ljavax/net/ssl/SSLException;

    if-nez v4, :cond_63

    instance-of v4, p0, Ljava/lang/SecurityException;

    if-nez v4, :cond_63

    instance-of v4, p0, Lcom/vk/api/sdk/exceptions/VKLocalIOException;

    if-nez v4, :cond_63

    instance-of v4, p0, Ljava/io/FileNotFoundException;

    if-nez v4, :cond_63

    instance-of v4, p0, Lcom/vk/api/sdk/exceptions/VKApiExecutionException;

    if-eqz v4, :cond_33

    goto :goto_63

    .line 36
    :cond_33
    instance-of v4, p0, Lorg/vtlite/reborn/r017/PhotoReply;

    if-eqz v4, :cond_46

    .line 37
    move-object v2, p0

    check-cast v2, Lorg/vtlite/reborn/r017/PhotoReply;

    iget v2, v2, Lorg/vtlite/reborn/r017/PhotoReply;->kind:I

    .line 38
    const/4 v4, 0x5

    if-eq v2, v4, :cond_45

    const/4 v4, 0x3

    if-ne v2, v4, :cond_43

    goto :goto_45

    .line 39
    :cond_43
    const/4 v2, 0x1

    goto :goto_46

    .line 38
    :cond_45
    :goto_45
    return v1

    .line 41
    :cond_46
    :goto_46
    instance-of v4, p0, Ljava/net/SocketTimeoutException;

    if-nez v4, :cond_56

    instance-of v4, p0, Ljava/net/UnknownHostException;

    if-nez v4, :cond_56

    instance-of v4, p0, Ljava/net/ConnectException;

    if-nez v4, :cond_56

    instance-of v4, p0, Ljava/io/EOFException;

    if-eqz v4, :cond_57

    .line 42
    :cond_56
    const/4 v2, 0x1

    .line 43
    :cond_57
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    .line 44
    if-ne p0, v3, :cond_5e

    return v1

    .line 45
    :cond_5e
    nop

    .line 32
    add-int/lit8 v0, v0, 0x1

    move-object p0, v3

    goto :goto_f

    .line 35
    :cond_63
    :goto_63
    return v1

    .line 47
    :cond_64
    if-nez p0, :cond_69

    if-eqz v2, :cond_69

    const/4 v1, 0x1

    :cond_69
    return v1
.end method
