Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2AD606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 23:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oqJh9Ue0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CEAD10F0EE;
	Thu, 17 Dec 2026 23:02:57 +0000 (UTC)
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com
 [209.85.210.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D0EC10F0EE
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 23:02:50 +0000 (UTC)
Received: by mail-ot1-f41.google.com with SMTP id
 46e09a7af769-8661aa3ff7dso187403a34.2
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 15:02:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548570; cv=none;
 d=google.com; s=arc-20260327;
 b=ZsHa/1Ws3OoGhhNIgRZwUEq+PYgYgOZRSh/A0Ay0ZwxdXMVsTC0ojAixeOcYzS0dzv
 RJfC3sqHTdAbBSdY4nradogSOEzj4XPlpwJl79NTEQfCfdriMLan3AcWwK6POg3bvPoi
 xkqrqzxxW2J6ypiA6NunCMlzQoeGEqZEWrUGPi7HEZbU/gekaxSkEax/raGQ+eK9+ilq
 o7jlNkpQw/D8gRZvwhwzhgmakdXYgtkxhz9iqcB/BBV3WGqScr90Vc2+gm80nOJy+h88
 IF4wMs+/b5oUYHq5fQtdVX/DGqlFxOVqUzym8jPxSfW0e6GbseSO6WQxUtOI8RDRNsGt
 NPfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
 fh=oFt7fZoLiD0fEPqmptVF1vC8grcFQsKgSPYssrb42f0=;
 b=VRqnUXJ0MXMFiS10mKgOkiAzs+xl38bE6DmFPVZAu4Bnxd78aJpAu2mMFOW63V47nD
 IozwFTsvHwu2gp7DUEnT2xUN/wfZwniZGUcGgsJqNV87JPjS8phucv8Jd8j4XcQyaYAt
 2mNnm/MHrNAOcilAqhCgRyLcubUzjEjuT+n8tAW1N6gU8USpsLz1ehZitNpblTHWdbAH
 bw+dGb36VAHod+xxLeeCwwnQR+8EOXvuwKpCK51NMzWBxLKc0JjSRhorRVEX9vy/axG3
 URVTScKkazAY/bwh4kIgQfSyxOfpuTV5gecEOI+bZqKebhanKys5LUzhKF43zYvQvzwT
 X2XA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797548570; x=1798153370; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
 b=oqJh9Ue0FH94lRd2Rte+ataDFbMre6MNGVIPr9ocgh3iwFSek4N2mYS4D/6WztAlGw
 66b6n0/2R0BRLRohm/L47pVHBw0f7xsv1sdgIUMv4Hibu9N2Q0rRwX41w2N4joSkBrQ+
 ZvKnHMGS3bZal61LiZGGuAP6BxHnBE14r+4Z2oGEs/EJTWYx2ojRCLLOXUEPMBtjzIMP
 jIR1CRkIo803PVhZC8sNl2TC34xP7jsJfKMmZ5Fr5WfnXpN2Cyuk9eTacyvAWAOovgzT
 jbJ1QSSQV6kmvW9boeuz90q0z22z7Ue/HiGewMDkuWiSYwY5yaOl4tbLa1oAnHm/caS4
 RuYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797548570; x=1798153370;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
 b=JG2juw+Ud4QMoF28hJD7nzjeInpxLXpk+W+xbtZ2tg+rs5gyhsSG98eF630Y4Ejh6Q
 n23CUCw68MxxhO59BtCmLyxKa/A0cLiOBJsIjkAuSsKRBMTuYNRBU7VGOaTI+8z50wGp
 uNzUSwIxOR6cvvS05RG33ODTa7oST6bMNp0AYRCUfMw6eBc4YKt4kV1aFNmiTCinv7CS
 CAfao1Pnm8iMkAN9OD0/AMjcjMc7x0IpNgK77uAZ193WCXSLADPNAXmxVT0seytrNK1P
 lq9Ibo+40FF9EasKz8i4J8WnaETq7vklTSjScYmj6O0VSyyfWrKyIYqfPMS9zIkHSAV/
 0nwQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFqgYIyT/IsauYxDk/VuYumy2zP7m34558Wd9ar5D9//dYEXR3G7PgfOOWrmOAmbbP01tC0v+Gq@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHX38lI7bbyzK6JO0EY5iiIxvjBA0UkDSAX6Xzu2f7rX6Sr3B9d
 qxyc96redCfwcqB0vVEaWn2a/tWz4X4a+DO5xn5EDr9BtiqDz2jR/xj/ch3MHbUnT20se4qDlQy
 sjFRUNdg4+8t/BEYE0a9xTGtUGIAYbtE=
X-Gm-Gg: AZFdTZferKdElHaMRSDk89pyHxf3FKOKRYAKQYZylbsiXjOiDMAEnvMT3fnQW7Iuy3F
 lxlaaBIgNPtqQGZYaVFSoLt84HsJLexo8lDYjUBC1j4iFy2QEHEHb1bka9EdX0VmF3oHYmfVoId
 9I+QUO6/pJn5jxd8UlxpfI/jo5Xw2uj3xq19Y4iOQ6QjRtDqKZO0dATCa3GDfpP1SNg7CetiPKL
 0SXrLHNPNCcA74ZEJxXRkEDpa8BVQo/6LLN/pndtazfMc2urHp5xIJFQlfO7tlPHXrPiKtQlEBA
 x0LElpQ5pn4X/glJFJeYlLiB6mTkxQAOvAFF7N4ICtU/DH7S87OtAVjiykgSRXY8Bhm7D4M9HvJ
 TAPmeEsdEhS3ZbauAOISbYyKalc+LOmPjUslJELhDgpSzgcsvw7cP7xGhHCoQDP3WesRgv5UGYz
 25WsKgGp6SdYyZoddANyO8Fz0EjK1JPh8i0sDXz5yGwbxy3zLpT1/qDIbbmR+V6opWlOIEOu+JJ
 kmUX16+bg==
X-Received: by 2002:a05:6830:2b25:b0:863:d804:ec11 with SMTP id
 46e09a7af769-8663025d633mr4592896a34.0.1797548569765; Thu, 17 Dec 2026
 15:02:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com>
 <SeEyHbrY-au9fKktK-R-N-OVEwCNGwk0t8aMaQ06MobRSAl-D0Fb7tN7s8xLHKfgtB-5DpplqVU0f11szvH0IbUe09-jMQWd9CkS1_xA2dM=@protonmail.com>
In-Reply-To: <SeEyHbrY-au9fKktK-R-N-OVEwCNGwk0t8aMaQ06MobRSAl-D0Fb7tN7s8xLHKfgtB-5DpplqVU0f11szvH0IbUe09-jMQWd9CkS1_xA2dM=@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 18:02:37 -0500
X-Gm-Features: Aa3M54oCfQT7XwlFcW68a4-_X64DvTaRE2NJgSxTDIhBDIUfK5jjzvjkkKKZaBg
Message-ID: <CADnq5_NK4q0wLFZi-v8M81aiV+nCOL7qz5G+ZmTrFyrOO_sKOQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/amdgpu: count both wave limit writes in gfx8/gfx9
 compute frames
To: =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Nirmoy Das <nirmoyd@nvidia.com>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed and applied.  Sorry for the delay, I'm way behind on patch
review these days due to the increased volume.

Thanks,

Alex

On Thu, Dec 17, 2026 at 12:05=E2=80=AFAM Eren =C3=96zen <erenozen@protonmai=
l.com> wrote:
>
> Hi Alex, Christian,
>
> Gentle ping on this series. Both patches still apply cleanly to
> amd-staging-drm-next (e7b61e848adb).
>
> Thanks,
> Eren
>
