Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F8D606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 16:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROCNxYKp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18D4A10E762;
	Fri,  4 Dec 2026 16:19:43 +0000 (UTC)
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com
 [209.85.161.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1090610E0CF
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 16:19:37 +0000 (UTC)
Received: by mail-oo1-f41.google.com with SMTP id
 006d021491bc7-6dd8e918218so17269eaf.1
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 08:19:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401176; cv=none;
 d=google.com; s=arc-20260327;
 b=Jp4ZApQkBtwCg1h4cuk7HLD7BxVSa0qNzdfawQ7XUTfeYwZaDGs1A8cJcKMIvTOUVa
 LlW7ZoeHNo0w1PiuXLNhpkJ5Bss2isQLnY1I+JBBgUXrROGXLfYp99IKNDd2NcYug+tM
 4aWGN4ugv0DSgna2YHpTd5qH/TumssqZec1+44Q5z2VTZOsyer6E4t13ta/8FaqicrCI
 mgjjx5wKAf12MjNtpQq/AajQJyoy6jud3fEhanUdmnX9V5BO8uUBQIIqt1bVqbILZ3cW
 iOX7FEMhiIbbu2GsOmgn/SXIiG2VXv5GI7X/oTYl0YJhG5vKOx665/FOvp1Twn4QdlTV
 HMbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=6tiv8jUIDsAf5tcp6bWpFkWZzJJCJ8BU8rYXPLcUX/c=;
 fh=yOFbcYdm4HDo8TRYPYDhXEvSpqZ/dcZEcioWJ5jeazY=;
 b=eRXFTPpK95AQjJoqBh8d5X+dqyXx5vgrqFyOegUDzFZ6n1wMg9uIg2BGTwW/4X3/KA
 0frwrmfDnSqgpQbNrll3LToIWKHQFPELrXq3MsuZqKyjtYXwRRXEPOHLMMiQERVxfCXx
 9gYaOCmhEVJzkLhhc+FhSGUCuegCsNkQHsinLseP26KC+cKN1UxLGr9VPEMcjnzquGs7
 jgOk9nXFyLt7jgEXzSM9yqC50eVCwI042F51Jlok4TWaCiypw+ZEYGZKTMIiytOTh9wl
 BQgjvXEeysjdDKUR6j0audfXBdVppig0YNrMAZbFrlNYuUwqdIBrlRKiNK3vObp3AJRQ
 xUyw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796401176; x=1797005976; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6tiv8jUIDsAf5tcp6bWpFkWZzJJCJ8BU8rYXPLcUX/c=;
 b=ROCNxYKpJk1/ik1M9w5xsqYse/z1ZJucs6SZ5DprbWroO3HisYBDQhw8DyCYnoNlML
 7I+isVFk42uDJoyCaB5Y5EidVD/QHgJgOfULOLg6QrZUnk0yvZZ8EHfCua4lfhM0vmUK
 Ddd9L9di52dmkyHHLCXle/UYkoEhfsiUCL69Yv/1Bm5uKrIC98GJtp1VLc0bkZEKeVYT
 L4KdHrIi2zCRuTjSqzWVCDN7mzZk0OPhzaQooVRa9gFA7A0EvUrMlRfmP6HV+6W0vyVa
 8kwlW6L/TQQR1rpBS8K88O6gw8zVeoqVgfM1nk/SyjxODP7rRemlsFhtJ3aeMsvCiFQI
 x/IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796401176; x=1797005976;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6tiv8jUIDsAf5tcp6bWpFkWZzJJCJ8BU8rYXPLcUX/c=;
 b=NncaZ0pU/8aOZJ/eI2f001Oe7Ti3ftPpUv1bSo9CJPUeQtoH0yZME8b0zfNMD280bA
 kxRkygPsyFhsQKIpKGGfUUN46UQqeoLSc9k2stCRJ4wSOpIT7OyHGCMprrDE7LjdNpBK
 e2V/7geGn5klvPqr8VAUIqYlfwcPvaBPfXF+2DjUzZenX253H2wZZ7eEx/LxFwDSyf3W
 O3NvHLz+uDx/WYe3ShEl0ReqKfqmy/XwqOqOLsKHIN5+KzzFn6jKluzDO8Xn/gxfakv7
 9LcrtBNJs5sqHfURC4glPNmLT0Y60I6UFFTXH2bA3joslZRE3KNMmMj5YI/SBGN1ZWN+
 xTqA==
X-Gm-Message-State: APuU4Z+Vnm2Yb4p8cnWj8px2S0ox8xX7Jr1FqT9SlVDG1aDDcXzWrEvq
 8v0U0rX8wj18k1mZ0nyzYN7R1Y7zABVLWNn5eNFkD8FRmZhwEiTpf5rCyexgEYSU5LqaNwfc1gW
 fX2e4BpH9uaD4jrf9VNlzLOnhmMWUNuY=
X-Gm-Gg: AZFdTZezwRfRmJA1ZNtM5Ncx1MHWl4wEx7uYKVvnB3kxWENRTji9tRudL8lQKKEa7P/
 9MJEot69s0vClfMXFawR9cG1f05ND2gBwdgT1twLQw4Sr3EANmZ9RV9GohcwN7o9ABQ4UibscJB
 VMcLyBebDBBJ8eenGrXir4Jb/610roeD4ro2NOg0lK7X2vELPAs8uH4MgsQ1YDQNe/EtqUR91w8
 wdTlZI+HVpM5eMs47U2ko/ksTaliM0hKwDhWS33aM/QX64olLPnDtrmPAGHsFh9GIXKxtL9gcF+
 BNnG3OFguTVLaDs29MmV4dEUvE+GXfxGja6oei7r/x6TTthbITVzjd0R16dGH32mZf/mNiAA+28
 FYZsCmlOQPiNynn6og2yIT2psUjAbDRwbqomSA3A62LsMLJKkYODXQOtww1hKprH44AMJWQI0xO
 cu+UFJ356goIHC7th4I+k5SIAadRt6zONnhz5XXpgS/RQ0UQzBFTmjh3uDW4I=
X-Received: by 2002:a05:6820:8941:b0:70c:bf79:3e6e with SMTP id
 006d021491bc7-71bf18d23e4mr2370764eaf.0.1796401176145; Fri, 04 Dec 2026
 08:19:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204142408.988734-1-Frank.Min@amd.com>
 <20261204142408.988734-3-Frank.Min@amd.com>
In-Reply-To: <20261204142408.988734-3-Frank.Min@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 4 Dec 2026 11:19:24 -0500
X-Gm-Features: Aa3M54rw8BUdvPweaBHYsEuUCkJcGIvi-nOxgWBKIjDGJ5VygYkAb6pKtH_5hGI
Message-ID: <CADnq5_M66HpSzDmebnoCmYSdCpqHR9ytFyc+_LrM79wtQgGNnA@mail.gmail.com>
Subject: Re: [PATCH 3/9] drm/amdgpu: update table info retrieval from
 discovery binary
To: Frank Min <Frank.Min@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Hawking Zhang <Hawking.Zhang@amd.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 9:41=E2=80=AFAM Frank Min <Frank.Min@amd.com> wrote:
>
> Update table info retrieval from discovery binary to align with
> discovery table update.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>
> Reviewed-By: Hawking Zhang <Hawking.Zhang@amd.com>

Please double check Sashiko's comments.  Note that this patch caused
regressions in CI for IP discovery parsing when I checked it.  I
didn't check to see if you changed anything from the original patch.

Alex

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 47 +++++++++++++------
>  1 file changed, 33 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_discovery.c
> index 6fba2560a2abe..50b0112825c42 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> @@ -609,18 +609,36 @@ amdgpu_discovery_get_table_info_from_bin(uint8_t *d=
iscovery_bin,
>                                          uint16_t table_id)
>  {
>         struct binary_header *bhdr =3D (struct binary_header *)discovery_=
bin;
> -       struct binary_header_v2 *bhdrv2;
> -
> -       switch (bhdr->version_major) {
> -       case 2:
> -               bhdrv2 =3D (struct binary_header_v2 *)discovery_bin;
> -               return &bhdrv2->table_list[table_id];
> -       case 1:
> +       struct binary_header_v2 *bhdrv2 =3D (struct binary_header_v2 *)di=
scovery_bin;
> +       uint16_t version =3D le16_to_cpu(bhdr->version_major);
> +       uint16_t binary_size =3D le16_to_cpu(bhdr->binary_size);
> +       struct table_info *table_list;
> +       uint16_t num_tables, i;
> +       size_t table_offset;
> +
> +       switch (version) {
>         case 0:
> -               return &bhdr->table_list[table_id];
> +       case 1:
> +               table_list =3D bhdr->table_list;
> +               num_tables =3D ARRAY_SIZE(bhdr->table_list);
> +               break;
> +       case 2:
> +               table_list =3D bhdrv2->table_list;
> +               num_tables =3D le16_to_cpu(bhdrv2->num_tables);
> +               break;
>         default:
>                 return NULL;
>         }
> +
> +       table_offset =3D (uint8_t *)table_list - discovery_bin;
> +       if (table_offset + num_tables * sizeof(*table_list) > binary_size=
)
> +               return NULL;
> +
> +       for (i =3D 0; i < num_tables; i++)
> +               if (le16_to_cpu(table_list[i].table_id) =3D=3D table_id)
> +                       return &table_list[i];
> +
> +       return NULL;
>  }
>
>  static int amdgpu_discovery_get_table_info(struct amdgpu_device *adev,
> @@ -633,8 +651,8 @@ static int amdgpu_discovery_get_table_info(struct amd=
gpu_device *adev,
>         *info =3D amdgpu_discovery_get_table_info_from_bin(adev->discover=
y.bin,
>                                                          table_id);
>         if (!*info) {
> -               dev_err(adev->dev, "Invalid ip discovery table version %d=
\n",
> -                       bhdr->version_major);
> +               dev_err(adev->dev, "Not found table for header version %d=
 table id %d\n",
> +                       bhdr->version_major, table_id);
>                 return -EINVAL;
>         }
>
> @@ -645,15 +663,16 @@ static int amdgpu_discovery_table_check(struct amdg=
pu_device *adev,
>                                         uint8_t *discovery_bin,
>                                         uint16_t table_id)
>  {
> -       int r, act_val, exp_val, table_size;
> +       int act_val, exp_val, table_size;
>         uint16_t offset, checksum;
>         struct table_info *info;
>         bool check_table =3D true;
>         char *table_name;
>
> -       r =3D amdgpu_discovery_get_table_info(adev, &info, table_id);
> -       if (r)
> -               return r;
> +       info =3D amdgpu_discovery_get_table_info_from_bin(discovery_bin, =
table_id);
> +       if (!info)
> +               return 0;
> +
>         offset =3D le16_to_cpu(info->offset);
>         checksum =3D le16_to_cpu(info->checksum);
>
> --
> 2.43.0
>
