Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2439606A6A7
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 16:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNKEbpfk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 299C910EBE8;
	Fri,  4 Dec 2026 16:21:44 +0000 (UTC)
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com
 [209.85.161.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D3F810EBE8
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 16:21:38 +0000 (UTC)
Received: by mail-oo1-f48.google.com with SMTP id
 006d021491bc7-71ad3b9de7aso27660eaf.3
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 08:21:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401298; cv=none;
 d=google.com; s=arc-20260327;
 b=aiyV1E7wZRGcTe/vnM6avBK+HuavFKalpaQjM19XjbuPbdhH0f8yPCan4CU+ayXqTb
 8osvQNsUs7vPobHC69xcYZr5JOmnH4ZncFgqm0BgzSS8Ov/NA6sXV7ZEO1PAjx05pnw2
 i1bm87LDb2wgWeA31NCghAIQQcglWXlUrQZ6VlAVFNe/IM75cd1c7YVZdSLb1nGZ/Ukt
 NbPiPe1mTdCJhXHn/s3tEVeIxh87a9aSvEHkvlPbo12qD9CFTvZlvCoLms3n3m5pem7x
 l8PHFdnk0lLEp6j0Yezc/L4UOT/4kf/NPgty8W1zs+IwlLIIVB+JIPOtlMVvep42SOvx
 Qs8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rftnLKxHS7+zpZme7EYzS2C1wCz1KokSsOlEXWgs1+8=;
 fh=BHklnE+uXducJfhFjs0P/QUyub1pLp6ie07u9ArxtS0=;
 b=d/lbFJZJeaBY0rQ6cwkRA5xVOqX2i0sFlc66oldC6UTBYjRANzDu1Rxlo2jDJFIrH9
 D5XcVhZARVbyB1G1KVQfQqbvriJsMUANFDTbbO9pXXA9+gZIwF/NxxgkIaV5TuE1Akrd
 /K5EuKywctD98nPZtKiVVlK5yd3HL8t4HqvlPN+zjxGpY02hxlbM29gvfXgWOMojr1l5
 j4/rfvDiZedi3G+bfFs6FlVt7rw60xEHGmRnE+MsTfzrV346HwMyzlDirr3RXSR17IqT
 svxc8//a6/OKhyl9emyr6JUxQqBg+0Nlfa8WtW2X6GskoaISYhq0BAEr6BtGooXcgnA5
 QsNA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796401298; x=1797006098; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rftnLKxHS7+zpZme7EYzS2C1wCz1KokSsOlEXWgs1+8=;
 b=zNKEbpfkVI9H9rvFUM0OwfkRhDaLh1+v68tMP+G3utf3dHpAfoT+emNKrNaprWImx9
 LcpxXMrmabo8xjIUhaf+fd2CENFpcKl2R3//YkjAJ7UD+QElszoogN3azoCwEdtTS0vM
 sODGyS9rufMQHi2FHqVnz/ERGCZaP4+3KorqUYvpBVSacnjZ8IW2fRhLR5rFhHF4s3Sk
 VsSdfezAn+kHXkhIfByzqhWLxpOwNxmfd95kJ8VsOE50hq7y7vdeKcviZKGx/LhNZ8L7
 ZiZVQ1UYadbrt5gjpvrlyA/1NCxmwg+vADne7LKJE/P5pN8Y3mJN2iLGXbDTx4lYA5Y5
 i2Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796401298; x=1797006098;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rftnLKxHS7+zpZme7EYzS2C1wCz1KokSsOlEXWgs1+8=;
 b=u18fI4Kfqkcke3UYlUdxeTii3WtQDpc4leqmBWKZ9BvTKuKFtVGg+3sZiEU+EgUOgl
 KVz4fhKQPtHvNqwI6XZe1UhI04IpZLqJxazMnvIroWQKGap4pd7w3CRHkeudUugqf2As
 mbGhgc1FjgflBpeTE8kbAm37gWQO/FZ4vLg7WotQU1EPAx0qP41/z5ufr0a1ipH3IrU4
 If/83JHNraYE5cQXT7gOjuvYLylkSDPd2r4kqglQZWBOfzmP0iFSha3Jly0OLtgrU/6T
 H0jzFj9b8164q319EsRFbvVEaygdE93U3V22Pl8yS6U71eEeQC5Pv6A66XttsHVuntj8
 81KA==
X-Gm-Message-State: APuU4Z/5Sm5+yPcwZMhkzxQzEHXWdu9/V+nM+zWZymR+KbATEiSjXAdE
 xCVJH89O9jiRcr7EbSf+H/9TdLMIB0fzj/kX2bWQrXe+1JHjsfYLqM2DIDV1hlij5qhCe8fruPf
 m0dSXvxHRheFCsOqZxTDx9xW9RRAutF0Eiw==
X-Gm-Gg: AZFdTZeW6Mb0ovRY6TfYGqNvxIODW+IQmFQlN7FMSv81UlIzB3PZg2vpgMxQnTmDWYw
 YWOtwgq5E7PbINanfKFwjLjsdfRTmXey+r2FGbvdlA6+UBZ0Zb0Id6BieVBc/ryyQOy9fkKBvg7
 48CRawHKiWRrqy8K/9vfZycvPzln+nWvjAGWqWU9vcDppBmFWHaNtRxOUY6+3F0d5TDgqeVWHk2
 UApdRkPNRU8LqBaBDjABvzQDqpaKxFHuHIs196WMPbdS3o5di09Kn1DnTe2GBn0LmMl0BlpcyJk
 5YColMZOSWyIxm+4kS+Ks0I2NwPW1IdcIGJLSYvcjMYEQNIaJOJOkwe3D7ksf3/iuA5W5PnrmV/
 0/BpO/ORXMI5BrCMtOEssNNaay8AkFA33UeZAxaPc5RYrjmnpPUbd+JWOukrrFAKD1lgAEDkaQk
 PAZ6OBwTMRKA/WLadrcLZS62JsLKYd0sapmu14awhOL5n4M3r96qXXapp499s=
X-Received: by 2002:a05:6820:2a9:b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71bf2031ae3mr2561709eaf.2.1796401297390; Fri, 04 Dec 2026
 08:21:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204142408.988734-1-Frank.Min@amd.com>
 <20261204142408.988734-4-Frank.Min@amd.com>
In-Reply-To: <20261204142408.988734-4-Frank.Min@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 4 Dec 2026 11:21:24 -0500
X-Gm-Features: Aa3M54qQjbGRCXj_6Gx2gIm90cG4--WzhZL195GqFTXkcep3Ih2vkoTDpEbrKlA
Message-ID: <CADnq5_OjKs-nYM0U0AvSzTrkXWDLhwqckHwQ-qBnuVLxujMZ6g@mail.gmail.com>
Subject: Re: [PATCH 4/9] drm/amdgpu: add lsdma v8 fw query interface
To: Frank Min <Frank.Min@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Kevin Wang <kevin.wang@amd.com>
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
> Add lsdma v8 fw query interface.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>
> Reviewed-by: Kevin Wang <kevin.wang@amd.com>

This should come after patch 5 to avoid breaking the build.  WIth that fixe=
d:
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 14 ++++++++++++++
>  include/uapi/drm/amdgpu_drm.h           |  2 ++
>  2 files changed, 16 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_kms.c
> index 75fc49fb4b319..e6872352e0035 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> @@ -332,6 +332,10 @@ static int amdgpu_firmware_info(struct drm_amdgpu_in=
fo_firmware *fw_info,
>                 fw_info->ver =3D adev->sdma.instance[query_fw->index].fw_=
version;
>                 fw_info->feature =3D adev->sdma.instance[query_fw->index]=
.feature_version;
>                 break;
> +       case AMDGPU_INFO_FW_LSDMA:
> +               fw_info->ver =3D adev->lsdma.fw_version;
> +               fw_info->feature =3D adev->lsdma.feature_version;
> +               break;
>         case AMDGPU_INFO_FW_SOS:
>                 fw_info->ver =3D adev->psp.sos.fw_version;
>                 fw_info->feature =3D adev->psp.sos.feature_version;
> @@ -2028,6 +2032,16 @@ static int amdgpu_debugfs_firmware_info_show(struc=
t seq_file *m, void *unused)
>                            i, fw_info.feature, fw_info.ver);
>         }
>
> +       /* LSDMA */
> +       if (adev->lsdma.fw) {
> +               query_fw.fw_type =3D AMDGPU_INFO_FW_LSDMA;
> +               ret =3D amdgpu_firmware_info(&fw_info, &query_fw, adev);
> +               if (ret)
> +                       return ret;
> +               seq_printf(m, "LSDMA feature version: %u, firmware versio=
n: 0x%08x\n",
> +                          fw_info.feature, fw_info.ver);
> +       }
> +
>         /* VCN */
>         query_fw.fw_type =3D AMDGPU_INFO_FW_VCN;
>         ret =3D amdgpu_firmware_info(&fw_info, &query_fw, adev);
> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.=
h
> index a9aa08c8d3095..37eeef7f43145 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -1228,6 +1228,8 @@ struct drm_amdgpu_cs_chunk_cp_gfx_shadow {
>         #define AMDGPU_INFO_FW_VPE              0x1c
>         /* Subquery id: Query MP5 firmware version */
>         #define AMDGPU_INFO_FW_MP5              0x1d
> +       /* Subquery id: Query LSDMA firmware version */
> +       #define AMDGPU_INFO_FW_LSDMA            0x1e
>
>  /* number of bytes moved for TTM migration */
>  #define AMDGPU_INFO_NUM_BYTES_MOVED            0x0f
> --
> 2.43.0
>
