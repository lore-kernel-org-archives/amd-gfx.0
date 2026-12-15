Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694C3606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 21:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQoLf1my
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3071810EDD8;
	Tue, 15 Dec 2026 21:09:19 +0000 (UTC)
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com
 [209.85.167.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24E5B10EDD6
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 21:09:12 +0000 (UTC)
Received: by mail-oi1-f169.google.com with SMTP id
 5614622812f47-4b2b01478d0so170241b6e.2
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 13:09:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797368951; cv=none;
 d=google.com; s=arc-20260327;
 b=IEwUGWSQjHcwWDSZIFACzvTRtHhieun3lfFYIrXIxH9Vts1ZiDe0DMSCUmhdGmCNjZ
 BXRQNFAPMbkKhtPjg3HjYeWcN3eq2sumJhb69IccJaJXlopdTp8eeUL7suXiAIhMj7Z1
 Fa+H0vxklUeEbO6J1lR3Y0zdmPbKDiFWqhy+ySPRUXVMgggHsupMnrsJJxhNYsnpKg5z
 6ASgkMJEL6tU/AedW1XAELLSmaJf9MoYQIsFxCdRcUIgjAPWWl3v5MqMRFCTgYfJgIq0
 7N3Z8riL+sm72Oqb2f1aU1iJOvUZlwg51Ke+BXwwqP83PQCGqcsn4fH/2wWr3Qq8Q4qJ
 5pjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=4qfEsvmUYCgimFWuPGfx5kC4EV4JmepOl9oCynlWE68=;
 fh=SISRlT54odFb0urPK4jvTOt32t5ehwyK0P+TNMTEYcA=;
 b=CIvTCnsDzoxU5uGISsaE/RQynlJUhFeL828OS8JH3MnoViewcg6vk3sw3QEoknTzLx
 IrgBEcS3m08SshyavOTNo6KeMgkHvtHscmxA5loadgNZsPIv8kapAIfYZiuQOL5H6cs+
 i5s+1nNYRVDokVQOYGUyBBWUh+WzYEFjExqJZhNao2LXdsqEwKNv2s/566Y1cElUrVHG
 8+rDFcGuDQ//aXdGVHrtZjZwc5VTnu5rPcIZbF4mWq6vdHLPVzDXqGWnjZ4cID3cL6nx
 JuZ78BAMXXA4ldHUC5J0fMgO+Eg6gavRxcQrDC6224rmt/fEkl1syT/NqRjYT8girzdj
 oI/A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797368951; x=1797973751; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4qfEsvmUYCgimFWuPGfx5kC4EV4JmepOl9oCynlWE68=;
 b=uQoLf1myf7otCi8CwpgLmCGFJZMB5dv+X0a6RXjaUwFg6hMjPDSOl/r7ZJruM25n8r
 h1Uvlv/49rvSBGfU+rSYH78bqTOfrdsiqLBrQM4po5dmh77KNWGvYy0uVNnaJKxWt7cd
 eCgBNC9AdX3yiJooPpAhiRLxKY/fuqC/PnoLe+TWyuklkM7CGZ3I6a4hRqyGL/GZrVuZ
 X2tSGdV9sm23tyRlGSuQcMCTgmoYlGFeWtNPbBWK6ZA6up0v3UjnEwgGwrWtVX5sl6O9
 x8pjMIXgAcyKXEegT51UXctQjLer7vwI1twzMZhlaJ7nQEk1XWKLMbehBJPiiIglIlIU
 9mhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797368951; x=1797973751;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4qfEsvmUYCgimFWuPGfx5kC4EV4JmepOl9oCynlWE68=;
 b=EEulvahfYE2lQ6pXuyVd766LshS46vFUf71BfcSl+VJUoeyIwWG4h+0Qaw8/8q/Wy2
 TvkC9YE1V05ynzEiWy0jflleg1kqOs0pYul+Bk8zS4mQuplSyJlcPRf9Na3h8NyM6isk
 ukug5IKOM/dLYvYOYM2ik7ehQOEUcg56v3ZTi+b7RRPcUmu5YMpZv8RZj1DdqGfx0Rbk
 EW8dkKltUXieaJ8oc7B56dVJTDu8HBNiA+G3DkB7aRfs7pceai8IY/RGUotityeXo8Ae
 3Os23hihiks54QKbPwEbxdTWIuVqx3ZGy/KUED60Vd9tiH7lKMghqVVi94Lb+XQq35sB
 4LgA==
X-Forwarded-Encrypted: i=1;
 AL+hErHa7ibUPtRbh/4Y0SjQ6YDWcCheyI/7+b/90UTGUqmkEfH6QqnTftoVGb5KRODYeBIzEZewdKIS@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE2yMgc410KNnqA2FgJXOef7Lg2fuEmmBw/59IsZcADC/aGave+
 ueuO/wL8ndu0jlCbP32eQ3rlWF93CVIclnvqZR5U8lQxZt2lblrmdf2zu0u1uMQrYsJyfEEgtbO
 IM075r7dVi3IG6gkUSboMubkFlRlQi9U=
X-Gm-Gg: AZFdTZdtG2mlErcZ+Pk5tkC9xytJHe0ir9da8cfyRvHSH7RUo20g5cTm2c4PXRHW5GK
 DFEsVDFOUvrcqrrbqKjPIv8PshtnMXOdXIqC4/M7ZkFPJ0o+E2A+uAc7bgAxMv/uANrGYxpSjV0
 kWA7Cg1i39f1L+0HvWX3blPpKVqQgFoKzE27mDdIiJzetW21fwA4rtRkzsXVoeO9lAsT0J2wCLV
 6VIG6v6JYdnZ5w9I0Hgm/Tx7UtrwFvr+K/3VORGYK7n+XAaMNvSBF84mgEh6AgpFqVR73YKH/F5
 Aw1+XOTXUE8JA/HOucJ3DWr+bsqRGgnd8oBAegKOun1AYOTvHZDHffYpVvBjaVaVFgJ/KVMYLK2
 0BeA44FSWsb4ENQ34jx70tGBHkoXXt9Fxit+Gqi8khaRmoxFfF/qLivFSZuLPrgZkOTMabevYTc
 YLjXC+6szf+4cKlhoJ3ipT8TaSRdF2pJBNb5t6M5Se1POE1TVdRucF0XeE7Mw=
X-Received: by 2002:a05:6808:871c:b0:57e:b862:3856 with SMTP id
 5614622812f47-581e56aa82emr1141543b6e.3.1797368951139; Tue, 15 Dec 2026
 13:09:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-amdgpu-gart-unmap-v3-1-91da7fd2c7a0@gmail.com>
In-Reply-To: <20261215-amdgpu-gart-unmap-v3-1-91da7fd2c7a0@gmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 15 Dec 2026 16:08:59 -0500
X-Gm-Features: Aa3M54qbVGvNcI47whDoliesXThpLYEHw88Sd-MaGbPq6xbrwj2m80D2utJMCgw
Message-ID: <CADnq5_OezoxugkhANnxtr+Hnx0ytcvZOhA9qyLwp4CmUNgB0Vg@mail.gmail.com>
Subject: Re: [PATCH v3] drm/amdgpu: unmap GART dma pages before free
To: shyckless@gmail.com
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 michail.tatas@gmail.com, simona@ffwll.ch, amd-gfx@lists.freedesktop.org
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed and applied.  Thanks!

On Tue, Dec 15, 2026 at 10:23=E2=80=AFAM Suyuan Wang via B4 Relay
<devnull+shyckless.gmail.com@kernel.org> wrote:
>
> From: Michail Tatas <michail.tatas@gmail.com>
>
> amdgpu_gart_table_ram_alloc() maps the GART dma pages
> and neither the error path nor amdgpu_gart_table_ram_free()
> unmaps those pages before freeing them, which could leave
> the device writing to freed memory.
>
> Fix by unmapping the GART dma pages before freeing them.
>
> Fixes: c9a502e981a9 ("drm/amdgpu: Allocate GART table in RAM for AMD APU"=
)
> Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
> [Suyuan Wang: rebased, added the Fixes tag]
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> v2 was sent on 24 September and has had no reply. I am resending it
> rebased on the GART fix below, with a Fixes tag. Michail is still the
> author.
>
> This applies on top of "drm/amdgpu: Unreserve the GART BO before
> freeing it on bind failure", which Alex has applied. That patch changes
> the code just before the error labels here.
>
> Changes in v3:
> - Rebase on next-20261211 plus the patch above.
> - Add a Fixes tag.
>
> Changes in v2:
> - Fixed a null dereference possibility based on review
>   from sashiko
>
> v2: https://lore.kernel.org/all/arVDZbkfZbzfvKO4@michalis-linux/
> v1: https://lore.kernel.org/all/arKhDFCSoPDNYaxX@michalis-linux/
>
> Compile tested on x86_64 (W=3D1). This code is only used when the GART
> table is in system memory (gmc_v9_0 with real_vram_size =3D=3D 0), and I
> don't have such a system.
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/a=
md/amdgpu/amdgpu_gart.c
> index c4c21dbbbdbf..116c646b86a8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
> @@ -209,6 +209,8 @@ int amdgpu_gart_table_ram_alloc(struct amdgpu_device =
*adev)
>  error_resv:
>         amdgpu_bo_unreserve(bo);
>  error:
> +       dma_unmap_page(&adev->pdev->dev, dma_addr, adev->gart.table_size,
> +                      DMA_BIDIRECTIONAL);
>         amdgpu_bo_unref(&bo);
>         if (sg) {
>                 sg_free_table(sg);
> @@ -240,6 +242,8 @@ void amdgpu_gart_table_ram_free(struct amdgpu_device =
*adev)
>                 amdgpu_bo_unreserve(adev->gart.bo);
>         }
>         amdgpu_bo_unref(&adev->gart.bo);
> +       dma_unmap_page(&adev->pdev->dev, sg_dma_address(sg->sgl), adev->g=
art.table_size,
> +                      DMA_BIDIRECTIONAL);
>         sg_free_table(sg);
>         kfree(sg);
>         p =3D virt_to_page(adev->gart.ptr);
>
>
>
>
