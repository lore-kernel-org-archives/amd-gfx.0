Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40D6606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 16:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MOlYsJZV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50EF610F480;
	Mon,  7 Dec 2026 16:17:59 +0000 (UTC)
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com
 [209.85.161.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C4AA10F47F
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 16:17:53 +0000 (UTC)
Received: by mail-oo1-f52.google.com with SMTP id
 006d021491bc7-71ac9be615eso100702eaf.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 07 Dec 2026 08:17:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660272; cv=none;
 d=google.com; s=arc-20260327;
 b=oTcLX/s2naUaoZwIqGGDJp38v81dk0yi4jHOJMa7SKh1cEgiwKdYS8cqsErgwhpTbB
 M4uKx/ytP0tccOUzesFLhABRvrPrCYP9tjLgEfLFdocQwB1j/nChYFmmZ6+g4E6Wpao0
 mtaJpz0ejp3wkx/+D2127N9f2vgcoyY6ry4mIdp53WNohMG70/yZo2SIcpEITJDsFVEr
 AB3rOocZ9AKjuimGHevcOcwsyeq2X660hBrmwyW4/zQWDumtd7eJb3XGPBXSh8Vv9c4g
 rrZAvLMC6PDCylOxEUKL/ixxdBd2gy77+gBvaY/fBpWZ5tYXdge9cWqLgWQIKU9VY2x4
 paYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=m54j0r2o9o8kyu9Fu4OputFOyEYtxRqHkSMCzb0+ohM=;
 fh=hhFMl328JdU5tcwRNb2YoctU5lp+suKdPpcbMrancSY=;
 b=VaElWjuqlJDBSHZmoTCfy88qYBz8ReZsIPXNuBj3VFu4jny7L9CD8IrI4JUT4cVJ/Z
 4QeV39MSNrdlmfMVjloGcYOZ2GUHiED/wjTzwYcXq5KV2PflmQa3uD4R13GrPvUOQVBU
 WUhzd2WPMobzAPpJVHHuKThrXrckWb9+MD2F7pzF1n6+lElBkhkYVHvZskDu0dGgDEnd
 bwlZgwzo6PCU2oDX+XLaJ/w1wOYx8WlqZrfBIZCaJewBck7+O0J5gDMu35IRMP4Zg56H
 j3DELkKsUid/WY8pcBE3P8u5xdDksP0HXZI0RAZdEratbpASTcrn1MT40m3Hg6uEQloR
 L2Ow==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796660272; x=1797265072; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=m54j0r2o9o8kyu9Fu4OputFOyEYtxRqHkSMCzb0+ohM=;
 b=MOlYsJZV5FBDPi/MDzeeCuaW4Vxe4MY9Arbtoz3Bb8GkRfbWVKqwKM+3Hr+ELRhJwS
 izJckghxIcz8rVkE2J8M4riXkUI1BY1ABc6ccPJL8TuvzawFD66JROsuDMMR3LcQ/hR9
 s8Vix73vux+4NczxjehzcbzhMMBRYBbIUcquiVYxd/DA+/TLyzthrc0N5E1XiNzGY17G
 diMBRTXCjT4egG1rnOsUkA0mVsDYvtezs5+GzcZO2U4rZWjfFYd0WuH9zm67vI9hV3ni
 /lHRF/Oe01Ada8teTvNvo/aQy5nO9jdRQ/hGuZVNp767l0RdlQ6z1Jw9EJLkFhBxF+F0
 iFhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796660272; x=1797265072;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=m54j0r2o9o8kyu9Fu4OputFOyEYtxRqHkSMCzb0+ohM=;
 b=aCDq7dhpv3zOKm0d4MS1iT/vt03aVaxtOA6CzXCO4ZKWXQHtCjh9YB77NeO9XYWSuL
 yK4NguLcEjfqQUUkABjxueNkI/6ZXu4JrStYx56r+gIYrhhDksg9OIcK8f1kelKuE6Ph
 9MhGfNfbf8CuZ5RqPnlODgAn5bpnTiJYrMAH2XbcHh4MtxXjhlnNbpIIF8glQI/DXXN9
 P8Se1kErV8G3v8TKLHORmNOzGMLYCjBygIuGAbmjmKO+nO29/jADrMhESOedJ2GsuszF
 0TP+Ll4oCagX9Txed3orc/C2CFuBudhlRqbaVK3kqrTPOoZQcBTlA738vE69sjD8VroF
 HpzA==
X-Gm-Message-State: APuU4Z+FDBCAYE9wkVYSleeQFnSs1tKKZUSWMIxmROPM18t88teXL1EE
 zQjTpi0NWeqWBH9j2GjBvtoJ0mxo1KZmzNCAkr2tlCedpIdjU7PvFcqd2j1uc6KMhf6Wcd4Vcb5
 eYA/wkcWi5A/vsoY2RiPpIrJxX4i4rNw=
X-Gm-Gg: AZFdTZcoY2Jojt9ajtHPoU8BSH+mkcLt2xOrkkzzAWGyH8997jPOcgsggKAG5EeH6Kl
 9AwNTzBgmGW1ICDRJnQlCdC9JZYl2OdrI1rSVhgzLzx7OiQd3TlPPD3cTsGZ1FGVl4LufLuWXxY
 RX7lQ1OCLAZhSOirQaDbniNPHwcXghV1PeyZXSG+7A4g2YmM49FipceOBjV0YvsY1qB0CJkhRg2
 bVJIOxcEeAUw7m6pMao7BR+MQnYKQpdUxNiZCSxvxrMjz2vgy47MEHCRqHqKgTIVOwi48xN5F2F
 IVoE1RuLqw28FRNgOYS91rMzLKVNIgr0KNcll+Zq1SlenU/EidIF9fBArmvvpi5Lsc608WG4qjO
 rppl7ZM4TpNeI58KF32maaScqSIT8VTm1QHoc7vpbj2V+dosJXr0lX2QYGpJPaj/Twh2eEmtHgA
 m7mvOt2DV9794J4zoluNMExkoYegzXmlqtdppuzI/ZstzJlbU4QoVUGKc6QWk=
X-Received: by 2002:a4a:e64d:0:b0:71a:fbe0:a6d4 with SMTP id
 006d021491bc7-71bfae40cfcmr6761541eaf.1.1796660272379; Mon, 07 Dec 2026
 08:17:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123041850.2586764-1-lijo.lazar@amd.com>
In-Reply-To: <20261123041850.2586764-1-lijo.lazar@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Mon, 7 Dec 2026 11:17:41 -0500
X-Gm-Features: Aa3M54pKBWI92R6_x69HhBE2giEl_nEd6P8QiYnPM8HdbzUqNfSLKmTCQLee5FM
Message-ID: <CADnq5_MMf30bOooozqXTk6UXBv9opGxCJpZaYcff_Qh9Jim0bA@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/pm: Use min/2 as deep sleep threshold
To: Lijo Lazar <lijo.lazar@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Hawking.Zhang@amd.com, 
 Alexander.Deucher@amd.com, Asad.Kamal@amd.com, kevinyang.wang@amd.com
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 12:36=E2=80=AFAM Lijo Lazar <lijo.lazar@amd.com> wr=
ote:
>
> Deep sleep clock levels are lower than min clock/2. Report as deep sleep
> level only if current clock is lower than half of min clock.
>
> Show current, min, max in ascending order for fine grained clock.

Presumably this is to avoid clocks that are actually the min, but may
not be exactly the min due to slight differences in frequency?

Acked-by: Alex Deucher <alexander.deucher@amd.com>

>
> Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
> ---
>  drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c | 26 ++++++++++++++++++++------
>  1 file changed, 20 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c b/drivers/gpu/drm/amd=
/pm/swsmu/smu_cmn.c
> index 4b31c99ab7e9..b83ee7cf56e3 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
> @@ -1428,8 +1428,8 @@ int smu_cmn_print_dpm_clk_levels(struct smu_context=
 *smu,
>         min_clk =3D SMU_DPM_TABLE_MIN(dpm_table);
>         max_clk =3D SMU_DPM_TABLE_MAX(dpm_table);
>
> -       /* A clock below DPM0 is reported as a special deep-sleep level. =
*/
> -       is_deep_sleep =3D cur_clk < min_clk;
> +       /* Deep sleep threshold is half of the min clock */
> +       is_deep_sleep =3D cur_clk < min_clk / 2;
>         if (is_deep_sleep) {
>                 size +=3D sysfs_emit_at(buf, size, "S: %uMhz *\n", cur_cl=
k);
>                 level_index =3D 1;
> @@ -1475,11 +1475,25 @@ int smu_cmn_print_dpm_clk_levels(struct smu_conte=
xt *smu,
>                         } else if (smu_cmn_freqs_match(cur_clk, max_clk))=
 {
>                                 lvl =3D 1;
>                         } else {
> -                               /* NOTE: use index '1' to show current cl=
ock value */
> -                               lvl =3D 1;
>                                 count =3D 3;
> -                               freq_values[1] =3D cur_clk;
> -                               freq_values[2] =3D max_clk;
> +                               /*
> +                                * Current clock may lie outside [min, ma=
x].
> +                                * Print values in ascending order.
> +                                */
> +                               if (cur_clk < min_clk) {
> +                                       freq_values[0] =3D cur_clk;
> +                                       freq_values[1] =3D min_clk;
> +                                       freq_values[2] =3D max_clk;
> +                                       lvl =3D 0;
> +                               } else if (cur_clk > max_clk) {
> +                                       freq_values[2] =3D cur_clk;
> +                                       lvl =3D 2;
> +                               } else {
> +                                       freq_values[0] =3D min_clk;
> +                                       freq_values[1] =3D cur_clk;
> +                                       freq_values[2] =3D max_clk;
> +                                       lvl =3D 1;
> +                               }
>                         }
>                 }
>
> --
> 2.49.0
>
